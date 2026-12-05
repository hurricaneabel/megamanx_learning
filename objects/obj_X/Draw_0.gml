// obj_X - Draw Event

var draw_alpha = image_alpha;

if (player_invul_timer > 0)
{
    if ((player_invul_timer div 4) mod 2 == 0)
    {
        draw_alpha = 0.45;
    }
}

draw_sprite_ext(
    sprite_index,
    image_index,
    round(x),
    round(y),
    image_xscale,
    image_yscale,
    image_angle,
    image_blend,
    draw_alpha
);