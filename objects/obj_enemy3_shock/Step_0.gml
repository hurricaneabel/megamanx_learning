// obj_enemy3_shock - Step Event

image_xscale = dir;


// =====================================================
// COOLDOWN DE HIT NO PLAYER
// =====================================================

if (player_hit_cooldown > 0)
{
    player_hit_cooldown--;
}


// =====================================================
// COLISÃO COM O MEGA MAN
// =====================================================
//
// O shock não some quando acerta.
// Ele só dá dano e continua andando.

var player_hit = instance_place(x, y, obj_X);

if (player_hit != noone && player_hit_cooldown <= 0)
{
    player_hit_cooldown = 30;

    if (player_hit.player_invul_timer <= 0)
    {
        player_hit.player_hp -= damage;
        player_hit.player_invul_timer = player_hit.player_invul_timer_max;
        player_hit.player_hit_flash_timer = 10;

        show_debug_message("Player HP: " + string(player_hit.player_hp));
    }
}


// =====================================================
// MOVIMENTO HORIZONTAL
// =====================================================

x += dir * spd;


// =====================================================
// GRAVIDADE / FICAR NO CHÃO
// =====================================================
//
// Faz o choque continuar apoiado na plataforma.

vsp += grv;

if (vsp > max_fall_spd)
{
    vsp = max_fall_spd;
}

if (place_meeting(x, y + vsp, obj_solid))
{
    while (!place_meeting(x, y + sign(vsp), obj_solid))
    {
        y += sign(vsp);
    }

    vsp = 0;
}
else
{
    y += vsp;
}


// =====================================================
// TENTA "GRUDAR" NO CHÃO
// =====================================================
//
// Se ele estiver levemente acima do piso,
// força descer 1 pixel até encostar.

if (!place_meeting(x, y + 1, obj_solid))
{
    y += 1;
}


// =====================================================
// TEMPO DE VIDA
// =====================================================

life--;

if (life <= 0)
{
    instance_destroy();
    exit;
}


// =====================================================
// SAIU DA CÂMERA
// =====================================================

var cam_id = view_camera[0];

if (cam_id != -1)
{
    var cam_x = camera_get_view_x(cam_id);
    var cam_w = camera_get_view_width(cam_id);

    if (x < cam_x - 64 || x > cam_x + cam_w + 64)
    {
        instance_destroy();
        exit;
    }
}