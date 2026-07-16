// Left Pressed (или откуда у тебя вызывается клик по Кате)

with (global.textbox) {
    // проверяем, идёт ли ПРЯМО СЕЙЧАС именно диалог Кати
    if (sequence == other.kate_dialogue) {
        // уже читаем Катю - клик работает как пробел
        if (!is_undefined(choices)) exit; // если открыт выбор - клик по NPC ничего не делает, только UI выбора

        if (!is_done_typing) {
            shown_text = full_text;
            char_timer = string_length(full_text);
            is_done_typing = true;
        } else {
            advance_line();
        }
    } else {
        // Катин диалог не активен - запускаем его (с прерыванием текущей истории)
        dialogue_push(other.kate_dialogue, "Катя");
    }
}