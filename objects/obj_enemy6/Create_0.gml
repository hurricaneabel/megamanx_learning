// obj_enemy6 - Create Event
// Reconstruído a partir da última versão consolidada do PDF.

// =====================================================
// 1. SPRITE
// =====================================================
sprite_index = spr_enemy6_body;
image_index = 0;
image_speed = 0;

// =====================================================
// 2. STATUS
// =====================================================
hp = 60;
last_hp = hp;
hit_flash_timer = 0;

can_be_pierced_on_death = false;
can_be_hit = false;
can_damage_player = false;
contact_damage = 1;

// =====================================================
// 3. ESTADO INICIAL
// =====================================================
enemy_state = "waiting";
activation_distance = 255;

// =====================================================
// 4. POSIÇÃO DEFINIDA NA ROOM
// =====================================================
// X colocado na room = posição horizontal de combate.
// Y colocado na room = altura baixa da entrada.
combat_x = x;
entry_y = y;

// =====================================================
// 5. ALTITUDE DURANTE A BATALHA
// =====================================================
rise_height = 23;
combat_y = entry_y - rise_height;
battle_base_y = entry_y;

// =====================================================
// 6. POSIÇÃO INICIAL
// =====================================================
// Começa deslocada para a direita.
entrance_offset_x = 190;
x = combat_x + entrance_offset_x;
y = entry_y;

// =====================================================
// 7. ENTRADA
// =====================================================
enter_spd_x = 1.3;

// =====================================================
// 8. SUBIDA DURANTE A BATALHA
// =====================================================
battle_rise_factor = 0.015;
battle_rise_min_spd = 0.02;
battle_rise_max_spd = 0.05;

// =====================================================
// 9. MOVIMENTO HORIZONTAL NO COMBATE
// =====================================================
move_target_x = combat_x;

// Avanço ao receber dano.
hit_advance = 2;
hit_move_spd = 0.3;

// Limites do avanço.
combat_left_limit = combat_x - 85;
combat_right_limit = combat_x;

// =====================================================
// 10. FLUTUAÇÃO
// =====================================================
hover_timer = 0;
hover_speed = 0.045;
hover_amount = 2;

// =====================================================
// 11. CONTROLE DA ARENA
// =====================================================
camera_controller = noone;
arena_locked = false;

// Posição aproximada da abelha na tela quando a câmera parar.
arena_enemy_screen_x = 0.82;

// =====================================================
// 12. METRALHADORA
// =====================================================
gun_enabled = false;

gun_timer = 0;
gun_first_shot_delay = 12;
gun_fire_interval = 5;

gun_bullet_spd = 7;
gun_damage = 1;

// Posição exata da ponta do canhão em relação ao corpo.
gun_muzzle_offset_x = -35;
gun_muzzle_offset_y = 15;

// A bala nasce alguns pixels à frente da ponta do canhão.
// Mantenha este valor positivo.
gun_spawn_forward = 3;

// 225 = diagonal para baixo e para a esquerda.
gun_shoot_angle = 225;

// Distância máxima do raycast que procura o chão.
gun_ground_search = 220;

// Correção apenas visual do sprite da bala.
gun_bullet_image_angle = 135;

// =====================================================
// 13. CRIAR A HÉLICE
// =====================================================
propeller = instance_create_layer(x, y, layer, obj_enemy6_propeller);

propeller.owner = id;
propeller.image_speed = 0;
propeller.depth = depth - 1;

// =====================================================
// ATAQUES ESPECIAIS
// =====================================================

special_attack_state = "none";

special_attack_timer = 180;

special_attack_interval = 100;

special_attack_busy = false;

// Posição do spawn em relação à abelha.
enemy2_spawn_offset_x = 7;
enemy2_spawn_offset_y = 25;