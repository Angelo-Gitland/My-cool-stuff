-- Kn4ght Deobfuscator tool by LLH Lua Land! | .gg/Zame2JAGDr
--  Clown to Kn4ght for stealing our obfuscator! ez
-- https://kn4ght-obfuscator.base44.app/

def deobfuscate_kn4ght(source):
    import re

    if not isinstance(source, str) or not source.strip():
        return None

    source = source.lstrip("\ufeff")

    def skip_string(text, start):
        quote = text[start]
        index = start + 1
        while index < len(text):
            if text[index] == "\\":
                index += 2
            elif text[index] == quote:
                return index + 1
            else:
                index += 1
        return None

    def skip_long_bracket(text, start):
        opening = re.match(r"\[(=*)\[", text[start:])
        if not opening:
            return None
        closing = "]" + opening.group(1) + "]"
        close_at = text.find(closing, start + len(opening.group(0)))
        if close_at < 0:
            return False
        return close_at + len(closing)

    def get_table_contents(text, name):
        declaration = re.search(
            rf"\blocal\s+{re.escape(name)}\s*=\s*\{{",
            text,
        )
        if not declaration:
            return None

        opening = declaration.end() - 1
        index = opening + 1
        depth = 1
        while index < len(text):
            if text.startswith("--", index):
                comment_start = index + 2
                comment_end = skip_long_bracket(text, comment_start)
                if comment_end is False:
                    return None
                if comment_end is not None:
                    index = comment_end
                else:
                    newline = text.find("\n", comment_start)
                    index = len(text) if newline < 0 else newline + 1
                continue
            if text[index] in {"'", '"'}:
                string_end = skip_string(text, index)
                if string_end is None:
                    return None
                index = string_end
                continue
            if text[index] == "[":
                string_end = skip_long_bracket(text, index)
                if string_end is False:
                    return None
                if string_end is not None:
                    index = string_end
                    continue
            if text[index] == "{":
                depth += 1
            elif text[index] == "}":
                depth -= 1
                if depth == 0:
                    return text[opening + 1:index]
            index += 1
        return None

    compact = re.sub(r"\s+", "", source).lower()
    has_header = bool(
        re.search(r"protected\s+by\s+kn4ght\s+obfuscator", source[:4096], re.I)
    )
    has_wrapper = (
        "string.char(33+(string.byte(" in compact
        and ")*94+string.byte(" in compact
        and "%2147483648" in compact
    )
    if not has_header and not has_wrapper:
        return None

    char_stage = re.search(
        r"string\s*\.\s*char\s*\(\s*33\s*\+\s*\(\s*"
        r"string\s*\.\s*byte\s*\(\s*[A-Za-z_][A-Za-z0-9_]*\s*,\s*"
        r"(?P<index>[A-Za-z_][A-Za-z0-9_]*)\s*\)\s*-\s*33\s*-\s*"
        r"(?P<offset>\d+)\s*-\s*(?P=index)\s*\*\s*(?P<step>\d+)"
        r"\s*\)\s*%\s*94\s*\)",
        source,
        re.I | re.S,
    )
    pair_stage = re.search(
        r"\b[A-Za-z_][A-Za-z0-9_]*\s*=\s*\(\s*"
        r"string\s*\.\s*byte\s*\(\s*(?P<input>[A-Za-z_][A-Za-z0-9_]*)"
        r"\s*,\s*(?P<index>[A-Za-z_][A-Za-z0-9_]*)\s*-\s*1\s*\)"
        r"\s*-\s*33\s*\)\s*\*\s*94\s*\+\s*string\s*\.\s*byte\s*"
        r"\(\s*(?P=input)\s*,\s*(?P=index)\s*\)\s*-\s*33",
        source,
        re.I | re.S,
    )
    byte_stage = re.search(
        r"string\s*\.\s*char\s*\(\s*\(\s*[A-Za-z_][A-Za-z0-9_]*"
        r"\s*-\s*(?P<offset>\d+)\s*-\s*(?P<step>\d+)\s*\*\s*\(\s*"
        r"[A-Za-z_][A-Za-z0-9_]*\s*/\s*2\s*\)\s*\)\s*%\s*256\s*\)",
        source,
        re.I | re.S,
    )
    if not char_stage or not pair_stage or not byte_stage:
        return None

    table_name = None
    for match in re.finditer(
        r"\btable\s*\.\s*concat\s*\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*\)",
        source,
    ):
        candidate = match.group(1)
        if re.search(
            rf"\blocal\s+{re.escape(candidate)}\s*=\s*\{{",
            source[:match.start()],
        ):
            table_name = candidate
            break
    if not table_name:
        return None

    key = re.search(
        r"\blocal\s+(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s*=\s*"
        r"(?P<a>\d+)\s*\*\s*(?P<b>\d+)\s*\+\s*(?P<c>\d+)",
        source,
    )
    if not key:
        return None
    key_use = re.search(
        rf"\blocal\s+[A-Za-z_][A-Za-z0-9_]*\s*=\s*"
        rf"{re.escape(key.group('name'))}\s*%\s*(\d+)\b",
        source,
    )
    if not key_use or int(key_use.group(1)) == 0:
        return None

    checksum_match = re.search(
        r"\bif\s+[A-Za-z_][A-Za-z0-9_]*\s*~=\s*(\d+)\s+then\s+"
        r"error\s*\(\s*['\"]bad['\"]\s*\)",
        source,
        re.I,
    )
    if not checksum_match:
        return None

    table_source = get_table_contents(source, table_name)
    if table_source is None:
        return None
    long_string = re.compile(r"\[(=*)\[(.*?)\]\1\]", re.S)
    strings = list(long_string.finditer(table_source))
    residue = long_string.sub("", table_source)
    if not strings or re.sub(r"[\s,]", "", residue):
        return None

    chunks = []
    for item in strings:
        value = item.group(2)
        if value.startswith("\r\n"):
            value = value[2:]
        elif value.startswith(("\r", "\n")):
            value = value[1:]
        chunks.append(value)
    encoded = "".join(chunks)
    if not encoded or len(encoded) % 2:
        return None
    if any(ord(char) > 255 for char in encoded):
        return None

    offset = int(char_stage.group("offset"))
    step = int(char_stage.group("step"))
    stage_one = bytes(
        33 + ((ord(char) - 33 - offset - index * step) % 94)
        for index, char in enumerate(encoded, 1)
    )

    pair_offset = int(byte_stage.group("offset"))
    pair_step = int(byte_stage.group("step"))
    decoded_bytes = bytearray()
    for index in range(2, len(stage_one) + 1, 2):
        packed = (stage_one[index - 2] - 33) * 94 + stage_one[index - 1] - 33
        pair_number = index // 2
        decoded_bytes.append(
            (packed - pair_offset - pair_step * pair_number) % 256
        )

    checksum = 0
    for byte in decoded_bytes:
        checksum = (checksum * 31 + byte) % 2147483648
    if checksum != int(checksum_match.group(1)):
        return None

    try:
        return bytes(decoded_bytes).decode("utf-8-sig")
    except UnicodeDecodeError:
        return None
