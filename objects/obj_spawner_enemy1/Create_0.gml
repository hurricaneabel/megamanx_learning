// obj_spawner_enemy1 - Create Event

event_inherited();

enemy_object = obj_enemy1;

// Direção padrão, caso não encontre o player.
spawn_dir = -1;

// Enemy1 nasce olhando/andando para o lado do player.
face_player_on_spawn = true;