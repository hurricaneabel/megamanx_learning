// obj_camera - Step Event


// =====================================================
// 1. LOCALIZAR O PLAYER
// =====================================================

var alvo = instance_find(obj_X, 0);

if (alvo == noone)
{
    exit;
}


// =====================================================
// 2. POSIÇÕES E LIMITES
// =====================================================

var current_cam_x = camera_get_view_x(cam);
var current_cam_y = camera_get_view_y(cam);

var max_cam_x = max(0, room_width - cam_w);
var max_cam_y = max(0, room_height - cam_h);

var normal_cam_x = alvo.x - cam_w * cam_player_screen_x;
normal_cam_x = clamp(normal_cam_x, 0, max_cam_x);

var cam_x = current_cam_x;
var cam_y = current_cam_y;


// =====================================================
// 3. MOVIMENTO HORIZONTAL
// =====================================================

if (arena_lock_active)
{
    // A trava nunca pode ficar atrás da câmera atual.
    arena_lock_x = clamp(arena_lock_x, current_cam_x, max_cam_x);

    if (!arena_lock_reached)
    {
        var target_cam_x = min(normal_cam_x, arena_lock_x);

        // Durante a aproximação, a câmera não volta para trás.
        target_cam_x = max(target_cam_x, current_cam_x);

        var remaining_distance = max(0, arena_lock_x - current_cam_x);
        var brake_progress = clamp(remaining_distance / arena_brake_distance, 0, 1);

        // Curva suave de desaceleração.
        brake_progress = brake_progress * brake_progress * (3 - 2 * brake_progress);

        var follow_amount = arena_lock_min_follow + (1 - arena_lock_min_follow) * brake_progress;
        var desired_step = target_cam_x - current_cam_x;
        var maximum_step = max(arena_lock_min_spd, arena_lock_max_spd * follow_amount);
        var camera_step = min(desired_step, maximum_step);

        cam_x = current_cam_x + camera_step;

        // Finaliza a aproximação.
        if (normal_cam_x >= arena_lock_x && abs(arena_lock_x - cam_x) <= arena_lock_snap_distance)
        {
            cam_x = arena_lock_x;
            arena_lock_reached = true;
        }
    }
    else
    {
        cam_x = arena_lock_x;
    }
}
else
{
    cam_x = normal_cam_x;
    arena_lock_reached = false;
}


// =====================================================
// 4. MOVIMENTO VERTICAL COM ZONA MORTA
// =====================================================

var top_line = cam_y + cam_h * cam_y_top_zone;
var bottom_line = cam_y + cam_h * cam_y_bottom_zone;

// Desce quando o jogador cai abaixo da zona inferior.
if (alvo.y > bottom_line)
{
    cam_y = alvo.y - cam_h * cam_y_bottom_zone;
}
// Sobe apenas quando o jogador está no chão.
else if (alvo.on_ground && alvo.y < top_line)
{
    cam_y = alvo.y - cam_h * cam_y_top_zone;
}


// =====================================================
// 5. LIMITES DA ROOM
// =====================================================

cam_x = clamp(cam_x, 0, max_cam_x);
cam_y = clamp(cam_y, 0, max_cam_y);


// =====================================================
// 6. PIXEL ART
// =====================================================

cam_x = round(cam_x);
cam_y = round(cam_y);


// =====================================================
// 7. LIMITES DO PLAYER NA ARENA
// =====================================================

if (arena_lock_active)
{
    arena_player_left_limit = cam_x + arena_left_margin;
    arena_player_right_limit = cam_x + cam_w - arena_right_margin;
    arena_limits_ready = true;
}
else
{
    arena_limits_ready = false;
}


// =====================================================
// 8. APLICAR POSIÇÃO
// =====================================================

camera_set_view_pos(cam, cam_x, cam_y);

// =====================================================
// ATIVAR CAMERA LENTA
// =====================================================

if (keyboard_check_pressed(vk_backspace))
{
    slow_motion = !slow_motion;
}


if (slow_motion)
{
    game_set_speed(
        slow_motion_speed,
        gamespeed_fps
    );
}
else
{
    game_set_speed(
        game_speed_normal,
        gamespeed_fps
    );
}