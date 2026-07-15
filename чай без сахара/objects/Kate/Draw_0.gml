var offset = sin(current_time * 0.004) * 2;
var scale = 1 + sin(current_time * 0.003) * 0.01;

draw_sprite_ext(
    sprite_index,
    image_index,
    x,
    y + offset,
    scale,
    1,
    image_angle,
    image_blend,
    image_alpha
);