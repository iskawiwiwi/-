global.textbox = id; // чтобы обращаться к нему откуда угодно как к синглтону


sequence   = undefined;
speaker    = "";
line_index = 0;
stack      = []; // сюда складываются прерванные диалоги

full_text  = "";
shown_text = "";
char_timer = 0;
chars_per_frame = 0.5; // скорость печати, поставь 0 если не нужен эффект печатной машинки
is_done_typing = false;

choices = undefined;
selected_choice = 0;

visible_box = false;
minimized = false;

box_margin = 32;
box_height = 180;