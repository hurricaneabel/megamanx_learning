// obj_enemy6_gun_bullet - Step Event


// =====================================================
// 1. MOVIMENTO EM PEQUENOS PASSOS
// =====================================================

var move_steps = max(1, ceil(max(abs(hsp), abs(vsp))));
var step_x = hsp / move_steps;
var step_y = vsp / move_steps;

repeat (move_steps)
{
    // =================================================
    // COLISÃO COM O PLAYER
    // =================================================

    var player_hit = instance_place(x + step_x, y + step_y, obj_X);

    if (player_hit != noone)
    {
        if (player_hit.player_invul_timer <= 0)
        {
            player_hit.player_hp -= damage;
            player_hit.player_invul_timer = player_hit.player_invul_timer_max;
            player_hit.player_hit_flash_timer = 10;
        }

        if (instance_exists(marker))
        {
            instance_destroy(marker);
        }

        instance_destroy();
        exit;
    }


    // =================================================
    // COLISÃO COM O CHÃO
    // =================================================

    var hit_solid = place_meeting(x + step_x, y + step_y, obj_solid);
    var hit_breakable = place_meeting(x + step_x, y + step_y, obj_breakable_floor);

    if (hit_solid || hit_breakable)
    {
        // Usa exatamente a mesma posição do marcador.
        var impact = instance_create_layer(target_x, target_y, layer, obj_X_projectile_hit);

        impact.sprite_index = impact_sprite;
        impact.image_index = 0;
        impact.image_speed = 0.35;
        impact.hit_sound = noone;

        if (instance_exists(marker))
        {
            instance_destroy(marker);
        }

        instance_destroy();
        exit;
    }


    // =================================================
    // APLICAR MOVIMENTO
    // =================================================

    x += step_x;
    y += step_y;
}


// =====================================================
// 2. TEMPO DE VIDA
// =====================================================

life--;

if (life <= 0)
{
    if (instance_exists(marker))
    {
        instance_destroy(marker);
    }

    instance_destroy();
}