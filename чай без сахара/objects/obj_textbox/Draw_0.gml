// Draw event obj_textbox

draw_self();

if (!visible_box || minimized) exit;
if (is_undefined(sequence)) exit;

var _left   = bbox_left;
var _top    = bbox_top;
var _w      = bbox_right - bbox_left;
var _h      = bbox_bottom - bbox_top;

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_font(TDAText);

var _padding = 6; // как в рабочей версии, а не 14
var _max_width = _w - _padding*2;
var _display_text = string_fit_width(shown_text, _max_width);

draw_text(_left + _padding, _top + _h/2, _display_text);