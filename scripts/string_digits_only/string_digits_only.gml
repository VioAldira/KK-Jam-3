//npc string script
function string_digits_only(_str) {
    var s = "";
    for (var i = 1; i <= string_length(_str); i++) {
        var ch = string_char_at(_str, i);
        if (ord(ch) >= ord("0") && ord(ch) <= ord("9")) {
            s += ch;
        }
    }
    return s;
}
