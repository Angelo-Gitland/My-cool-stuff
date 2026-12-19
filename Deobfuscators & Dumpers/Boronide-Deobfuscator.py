"""Static Boronide constant/string extraction from the supplied local dumper."""

import json
import re


def fold_sun_tzu_expressions(lua_code):
    result = re.sub(
        r"\(\(function\(A\)\s*return\s*\(\s*#A\s*-\s*(\d+)\s*\)\s*end\)\(\'([^\']+)\'\)\)",
        lambda match: str(len(match.group(2)) - int(match.group(1))),
        lua_code,
    )
    result = re.sub(
        r"\(\s*#\(\'([^\']+)\'\)\s*-\s*(\d+)\s*\)",
        lambda match: str(len(match.group(1)) - int(match.group(2))),
        result,
    )
    return re.sub(
        r"#\(\'([^\']+)\'\)",
        lambda match: str(len(match.group(1))),
        result,
    )


def parse_lua_string_bytes(escaped_string):
    values = []
    index = 0
    while index < len(escaped_string):
        char = escaped_string[index]
        if char != "\\":
            values.append(ord(char))
            index += 1
            continue

        index += 1
        if index >= len(escaped_string):
            raise ValueError("Lua string ends with an incomplete escape.")
        if escaped_string[index].isdigit():
            digits = []
            while (
                index < len(escaped_string)
                and escaped_string[index].isdigit()
                and len(digits) < 3
            ):
                digits.append(escaped_string[index])
                index += 1
            value = int("".join(digits))
            if value > 255:
                raise ValueError("Lua decimal string escape exceeds 255.")
            values.append(value)
            continue

        char = escaped_string[index]
        simple_escapes = {
            "a": 7,
            "b": 8,
            "f": 12,
            "n": 10,
            "r": 13,
            "t": 9,
            "v": 11,
            "\\": 92,
            '"': 34,
            "'": 39,
        }
        values.append(simple_escapes.get(char, ord(char)))
        index += 1
    return values


def xor_decrypt_bytes(byte_values, key):
    if not key:
        return "".join(chr(value) for value in byte_values)
    key_bytes = [ord(char) for char in key]
    return "".join(
        chr(value ^ key_bytes[index % len(key_bytes)])
        for index, value in enumerate(byte_values)
    )


def extract_keys_from_preamble(code):
    folded = fold_sun_tzu_expressions(code[:40000])
    base_match = re.search(
        r'local\s+([A-Za-z0-9_]+)\s*=\s*"([A-Za-z0-9_]{8,24})"',
        folded,
    )
    if base_match is None:
        return {"base_key": None, "key_B": None, "key_D": None}

    base_name = base_match.group(1)
    base_key = base_match.group(2)
    key_b_match = re.search(
        r'local\s+[A-Za-z0-9_]+\s*=\s*[A-Za-z0-9_]+\s*'
        r'\(\s*"([^"]+)"\s*,\s*'
        + re.escape(base_name)
        + r"\s*\)",
        folded,
    )
    if key_b_match is None:
        return {"base_key": base_key, "key_B": None, "key_D": None}

    key_b = xor_decrypt_bytes(
        parse_lua_string_bytes(key_b_match.group(1)),
        base_key,
    )
    key_d_match = re.search(
        r'local\s+[A-Za-z0-9_]+\s*=\s*[A-Za-z0-9_]+\s*'
        r'\(\s*"([^"]+)"\s*,\s*[A-Za-z0-9_]+\s*\)',
        folded[key_b_match.end():key_b_match.end() + 1500],
    )
    key_d = None
    if key_d_match is not None:
        key_d = xor_decrypt_bytes(
            parse_lua_string_bytes(key_d_match.group(1)),
            key_b,
        )
    return {"base_key": base_key, "key_B": key_b, "key_D": key_d}


def decrypt_constant(raw_string, key_d, key_b):
    first_pass = xor_decrypt_bytes(
        parse_lua_string_bytes(raw_string),
        key_d,
    )
    return xor_decrypt_bytes([ord(char) for char in first_pass], key_b)


BORONIDE_TABLE_MARKER = "[(b._iBU6U)]={"


def dump_constants(input_path, output_path=None):
    with open(input_path, "r", encoding="utf-8", errors="ignore") as source_file:
        source = source_file.read()

    keys = extract_keys_from_preamble(source)
    key_b, key_d = keys["key_B"], keys["key_D"]
    if not key_b or not key_d:
        raise ValueError("Could not extract Boronide keys.")

    constants = []
    seen = set()
    position = source.find(BORONIDE_TABLE_MARKER)
    while position != -1:
        end_position = source.find("}}", position)
        if end_position == -1:
            raise ValueError("Boronide constant table is unterminated.")
        chunk = source[position:end_position + 2]
        for match in re.finditer(r'\{("([^"]+)"|([0-9.\-]+))\}', chunk):
            value = (
                decrypt_constant(match.group(2), key_d, key_b)
                if match.group(2) is not None
                else match.group(3)
            )
            if value not in seen:
                seen.add(value)
                constants.append(value)
        position = source.find(BORONIDE_TABLE_MARKER, end_position + 2)

    for match in re.finditer(r'c\s*\(\s*"([^"]+)"\s*\)\s*\(\s*\)', source):
        value = decrypt_constant(match.group(1), key_d, key_b)
        if value not in seen:
            seen.add(value)
            constants.append(value)

    if output_path:
        with open(output_path, "w", encoding="utf-8") as output_file:
            for value in constants:
                output_file.write(repr(value) + "\n")
    return constants


def is_boronide_script(source):
    source = str(source or "")
    if not re.search(
        r"\[\s*\(\s*b\._iBU6U\s*\)\s*\]\s*=\s*\{",
        source[:200000],
        re.IGNORECASE,
    ):
        return False
    keys = extract_keys_from_preamble(source)
    return bool(keys["key_B"] and keys["key_D"])


def format_constants_report(constants):
    if not constants:
        raise ValueError("No Boronide constants were recovered.")
    rows = [
        f"[{index:04d}] {json.dumps(str(value), ensure_ascii=False)}"
        for index, value in enumerate(constants, 1)
    ]
    return (
        "Boronide decrypted constants\n"
        "Static string/constant extraction only; control flow is not rebuilt.\n\n"
        + "\n".join(rows)
        + "\n"
    )
