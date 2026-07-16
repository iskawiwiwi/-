if (!visible_box || minimized) exit;
if (is_undefined(sequence)) exit;

// эффект печати
if (!is_done_typing) {
    char_timer += chars_per_frame;
    shown_text = string_copy(full_text, 1, char_timer);
    if (char_timer >= string_length(full_text)) is_done_typing = true;
}

// если есть выбор - пробел/энтер тут не листает текст, а выбирает
if (!is_undefined(choices)) {
    if (keyboard_check_pressed(vk_down)) selected_choice = (selected_choice + 1) mod array_length(choices);
    if (keyboard_check_pressed(vk_up))   selected_choice = (selected_choice - 1 + array_length(choices)) mod array_length(choices);

    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
        var _jump = choices[selected_choice].jump;
        choices = undefined;
        go_to_line(_jump);
    }
    exit;
}

// обычное листание
if (keyboard_check_pressed(vk_space)) {
    if (!is_done_typing) {
        // если ещё печатается - пробел долистывает строку сразу целиком
        shown_text = full_text;
        char_timer = string_length(full_text);
        is_done_typing = true;
    } else {
        advance_line();
    }
}

// клик по кнопке свернуть/развернуть
if (device_mouse_check_button_pressed(0, mb_left)) {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _gw = display_get_gui_width();
    if (_mx > _gw-48 && _mx < _gw-16 && _my > 16 && _my < 44) {
        minimized = !minimized;
    }
}