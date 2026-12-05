// obj_enemy_spawner - Create Event
// Sistema simples de spawn estilo Mega Man.
// Coloque este objeto na room no lugar onde o inimigo deve nascer.

visible = false;


// =====================================================
// QUAL INIMIGO VAI NASCER
// =====================================================
//
// Por padrão, nasce o enemy1.
// Na Creation Code da room você pode trocar para obj_enemy3 etc.

enemy_object = obj_enemy1;


// =====================================================
// POSIÇÃO DE SPAWN
// =====================================================

spawn_x = x;
spawn_y = y;


// =====================================================
// DIREÇÃO INICIAL DO INIMIGO
// =====================================================
//
// -1 = esquerda
//  1 = direita

spawn_dir = -1;


// =====================================================
// CONTROLE DO INIMIGO CRIADO
// =====================================================

spawned_enemy = noone;

// Quando false, impede renascer imediatamente.
// Só volta para true quando a câmera sai da área.
ready_to_spawn = true;


// =====================================================
// ÁREAS DE ATIVAÇÃO
// =====================================================
//
// spawn_margin:
// margem pequena ao redor da câmera.
// O inimigo nasce quando o spawner entra nessa área.
//
// reset_margin:
// margem maior.
// O player precisa sair dessa área para liberar respawn.

spawn_margin = 45;
reset_margin = 60;

// Distância para apagar o inimigo ativo quando ele estiver longe da câmera.
// Isso é separado do reset_margin.
enemy_destroy_margin = 260;


// =====================================================
// CONFIGURAÇÕES
// =====================================================
//
// true = se a câmera sair da área, remove o inimigo ativo.
// Isso imita bem Mega Man: saiu da tela, inimigo some.

destroy_enemy_when_far = true;




// =====================================================
// DIREÇÃO AUTOMÁTICA NO SPAWN
// =====================================================
//
// false = usa spawn_dir fixo
// true = inimigo nasce andando na direção do player

face_player_on_spawn = false;