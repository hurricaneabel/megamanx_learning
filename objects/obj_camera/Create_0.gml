// obj_camera - Create Event
// Câmera para plataforma estilo Mega Man X.


// =====================================================
// 1. VIEWPORT
// =====================================================

view_enabled = true;
view_visible[0] = true;


// =====================================================
// 2. TAMANHO DA CÂMERA
// =====================================================

cam_w = 361;
cam_h = 203;


// =====================================================
// 3. TAMANHO DA JANELA
// =====================================================

view_wport[0] = cam_w * 2;
view_hport[0] = cam_h * 2;

view_xport[0] = 0;
view_yport[0] = 0;

window_set_size(view_wport[0], view_hport[0]);

// Pixel art sem suavização.
gpu_set_texfilter(false);


// =====================================================
// 4. CRIAR A CÂMERA
// =====================================================

cam = camera_create_view(0, 0, cam_w, cam_h, 0, noone, -1, -1, -1, -1);
view_set_camera(0, cam);


// =====================================================
// 5. POSIÇÃO DO PLAYER NA TELA
// =====================================================

// Valor menor que 0.5 deixa o X mais à esquerda.
cam_player_screen_x = 0.38;


// =====================================================
// 6. ZONA MORTA VERTICAL
// =====================================================

cam_y_top_zone = 0.35;
cam_y_bottom_zone = 0.72;


// =====================================================
// 7. TRAVA DA ARENA
// =====================================================

arena_lock_active = false;
arena_lock_reached = false;
arena_limits_ready = false;

arena_lock_x = 0;
arena_lock_owner = noone;


// =====================================================
// 8. LIMITES DO PLAYER
// =====================================================

arena_player_left_limit = 0;
arena_player_right_limit = 0;

arena_left_margin = 20;
arena_right_margin = 28;


// =====================================================
// 9. SUAVIZAÇÃO DA TRAVA
// =====================================================

// Distância antes da arena em que começa a desacelerar.
arena_brake_distance = 96;

// Intensidade mínima do acompanhamento próximo da trava.
arena_lock_min_follow = 0.12;

// Distância usada para encaixar exatamente no ponto final.
arena_lock_snap_distance = 0.75;

// Velocidades da câmera durante a aproximação.
arena_lock_max_spd = 6;
arena_lock_min_spd = 0.50;


// =====================================================
// TIME SCALE (CÂMERA LENTA)
// =====================================================

game_speed_normal = game_get_speed(gamespeed_fps);

slow_motion = false;

slow_motion_speed = 10;