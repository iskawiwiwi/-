if (!Dialogues.active) exit;

chars = min(chars + text_speed, string_length(Dialogues.text));

if (mouse_check_button_pressed(mb_left))
{
    if (chars < string_length(Dialogues.text))
    {
        chars = string_length(Dialogues.text);
    }
    else
    {
        Dialogues.line++;

        if (Dialogues.line >= array_length(Dialogues.dialogue))
        {
            Dialogues.active = false;
            chars = 0;
        }
        else
        {
            Dialogues.text = Dialogues.dialogue[Dialogues.line];
            chars = 0;
        }
    }
}