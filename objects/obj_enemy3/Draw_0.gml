// obj_enemy3 - Draw Event
// Flash branco quando toma dano.

draw_self();

if (hit_flash_timer > 0)
{
    gpu_set_blendmode(bm_add);

    draw_sprite_ext(
        sprite_index,
        image_index,
        x,
        y,
        image_xscale,
        image_yscale,
        image_angle,
        c_white,
        0.8
    );

    gpu_set_blendmode(bm_normal);
}