// obj_enemy3_missile - Step Event

image_xscale = -dir;


// =====================================================
// FUMAÇA DO MÍSSIL
// =====================================================
//
// Se você ainda não tiver um sprite de fumaça próprio,
// pode testar usando spr_X_dash_smoke ou outro temporário.

smoke_timer--;

if (smoke_timer <= 0)
{
    smoke_timer = smoke_timer_max;

    var smoke = instance_create_layer(
        x - dir * 8,
        y,
        layer,
        obj_X_effect
    );

    // Troque esse sprite depois por uma fumaça própria do míssil.
    smoke.sprite_index = spr_X_dash_smoke;
    smoke.image_index = 0;
    smoke.image_speed = 0.25;

    smoke.image_xscale = -dir;
    smoke.image_yscale = 0.7;

    smoke.hsp = -dir * 0.25;
    smoke.vsp = 0;
    smoke.fade = 0.04;

    smoke.depth = depth + 10;
}


// =====================================================
// MOVIMENTO PIXEL POR PIXEL
// =====================================================

var move_amount = spd;

repeat (move_amount)
{
    // =====================================================
    // COLISÃO COM O MEGA MAN
    // =====================================================

	var player_hit = instance_place(x + dir, y, obj_X);

	if (player_hit != noone)
	{
	    if (player_hit.player_invul_timer <= 0)
	    {
	        player_hit.player_hp -= damage;
	        player_hit.player_invul_timer = player_hit.player_invul_timer_max;
	        player_hit.player_hit_flash_timer = 10;

	        show_debug_message("Player HP: " + string(player_hit.player_hp));
	    }


	    // =====================================================
	    // EXPLOSÃO AO ACERTAR O X
	    // =====================================================

	    var fx = instance_create_layer(x, y, layer, obj_X_projectile_hit);

	    fx.sprite_index = hit_player_sprite;
	    fx.image_index = 0;
	    fx.image_speed = 0.35;

	    instance_destroy();
	    exit;
	}


    // =====================================================
    // COLISÃO COM PAREDE / CHÃO
    // =====================================================

    if (place_meeting(x + dir, y, obj_solid))
    {
        var fx2 = instance_create_layer(x, y, layer, obj_X_projectile_hit);
        fx2.sprite_index = hit_sprite;
        fx2.image_index = 0;
        fx2.image_speed = 0.35;

        instance_destroy();
        exit;
    }


    x += dir;
}


// =====================================================
// TEMPO DE VIDA
// =====================================================

life--;

if (life <= 0)
{
    instance_destroy();
}