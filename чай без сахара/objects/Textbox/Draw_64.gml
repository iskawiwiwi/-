if (!Dialogues.active) exit;

draw_text(10,10,string(Dialogues.active));

draw_sprite(Textboxsprite,0,50,450);

draw_text(
80,
480,
string_copy(Dialogues.text,1,floor(chars))
);