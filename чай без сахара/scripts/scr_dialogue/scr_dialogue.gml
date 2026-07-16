/// dialogue_start(sequence, speaker)
/// Запускает диалог "с нуля", сбрасывая весь стек истории
function dialogue_start(_sequence, _speaker = "") {
    with (global.textbox) {
        stack = [];
        sequence = _sequence;
        speaker = _speaker;
        visible_box = true;
        minimized = false;
        go_to_line(0);
    }
}

/// dialogue_push(sequence, speaker)
/// Прерывает текущий диалог (запоминает где были), 
/// показывает новый, а после него - вернётся обратно
function dialogue_push(_sequence, _speaker = "") {
    with (global.textbox) {
        if (!is_undefined(sequence)) {
            array_push(stack, {
                sequence: sequence,
                speaker: speaker,
                line_index: line_index
            });
        }
        sequence = _sequence;
        speaker = _speaker;
        visible_box = true;
        minimized = false;
        go_to_line(0);
    }
}

/// go_to_line(index) - вызывать только в контексте obj_textbox
function go_to_line(_index) {
    line_index = _index;

    if (line_index >= array_length(sequence)) {
        end_sequence();
        return;
    }

    var _line = sequence[line_index];
    full_text  = _line.text;
    shown_text = "";
    char_timer = 0;
    is_done_typing = false;
    choices = variable_struct_exists(_line, "choices") ? _line.choices : undefined;
    selected_choice = 0;
}

function advance_line() {
    go_to_line(line_index + 1);
}

function end_sequence() {
    if (array_length(stack) > 0) {
        var _saved = stack[array_length(stack) - 1];
        array_delete(stack, array_length(stack) - 1, 1);
        sequence = _saved.sequence;
        speaker  = _saved.speaker;
        go_to_line(_saved.line_index + 1); // продолжаем со следующей строки
    } else {
        sequence = undefined; // история закончилась вообще
        // visible_box можно не трогать - пусть коробка просто пустая/скрытая
        visible_box = false;
    }
}

/// string_fit_width(str, max_width)
/// Обрезает строку так, чтобы она влезала в max_width пикселей 
/// (с учётом текущего шрифта, который установлен через draw_set_font до вызова)
function string_fit_width(_str, _max_width) {
    if (string_width(_str) <= _max_width) return _str;

    var _lo = 1;
    var _hi = string_length(_str);

    while (_lo < _hi) {
        var _mid = ceil((_lo + _hi) / 2);
        var _sub = string_copy(_str, 1, _mid);
        if (string_width(_sub) <= _max_width) {
            _lo = _mid;
        } else {
            _hi = _mid - 1;
        }
    }
    return string_copy(_str, 1, _lo);
}