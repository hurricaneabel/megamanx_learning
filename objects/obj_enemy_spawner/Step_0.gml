// obj_enemy_spawner - Step Event


// =====================================================
// PEGAR CÂMERA
// =====================================================

var cam_id = view_camera[0];

if (cam_id == -1)
{
    exit;
}

var cam_x = camera_get_view_x(cam_id);
var cam_y = camera_get_view_y(cam_id);
var cam_w = camera_get_view_width(cam_id);
var cam_h = camera_get_view_height(cam_id);


// =====================================================
// ÁREA DE SPAWN
// =====================================================
//
// Usa a posição original do spawner.

var inside_spawn_area =
    spawn_x > cam_x - spawn_margin &&
    spawn_x < cam_x + cam_w + spawn_margin &&
    spawn_y > cam_y - spawn_margin &&
    spawn_y < cam_y + cam_h + spawn_margin;


// =====================================================
// ÁREA DE RESET
// =====================================================
//
// Também usa a posição original do spawner.
// Serve só para liberar o respawn.

var inside_reset_area =
    spawn_x > cam_x - reset_margin &&
    spawn_x < cam_x + cam_w + reset_margin &&
    spawn_y > cam_y - reset_margin &&
    spawn_y < cam_y + cam_h + reset_margin;


// =====================================================
// SE O INIMIGO EXISTE
// =====================================================

if (spawned_enemy != noone)
{
    if (instance_exists(spawned_enemy))
    {
        // =================================================
        // CHECAR SE O INIMIGO ESTÁ LONGE DA CÂMERA
        // =================================================
        //
        // Agora usamos a posição REAL do inimigo,
        // não a posição do spawner.

        var enemy_inside_destroy_area =
            spawned_enemy.x > cam_x - enemy_destroy_margin &&
            spawned_enemy.x < cam_x + cam_w + enemy_destroy_margin &&
            spawned_enemy.y > cam_y - enemy_destroy_margin &&
            spawned_enemy.y < cam_y + cam_h + enemy_destroy_margin;


        // Se o inimigo estiver muito longe da câmera, remove ele.
        if (destroy_enemy_when_far && !enemy_inside_destroy_area)
        {
            instance_destroy(spawned_enemy);
            spawned_enemy = noone;
        }
    }
    else
    {
        // O inimigo morreu.
        spawned_enemy = noone;

        // Não libera respawn aqui.
        // Assim ele não nasce de novo na sua cara.
    }
}


// =====================================================
// LIBERAR RESPAWN
// =====================================================
//
// Se a câmera saiu da área do spawner,
// permite que ele nasça de novo quando voltar.

if (!inside_reset_area)
{
    ready_to_spawn = true;
}


// =====================================================
// CRIAR INIMIGO
// =====================================================

if (ready_to_spawn && inside_spawn_area && spawned_enemy == noone)
{
    spawned_enemy = instance_create_layer(
        spawn_x,
        spawn_y,
        layer,
        enemy_object
    );


	// =====================================================
	// DEFINIR DIREÇÃO DO INIMIGO NO SPAWN
	// =====================================================

	var final_spawn_dir = spawn_dir;


	// Se estiver ativado, o inimigo nasce andando na direção do player.
	if (face_player_on_spawn)
	{
	    var player = instance_find(obj_X, 0);

	    if (player != noone)
	    {
	        if (player.x < spawn_x)
	        {
	            final_spawn_dir = 1;
	        }
	        else if (player.x > spawn_x)
	        {
	            final_spawn_dir = -1;
	        }
	    }
	}


	// =====================================================
	// PASSAR DIREÇÃO PARA O INIMIGO
	// =====================================================

	if (variable_instance_exists(spawned_enemy, "move_dir"))
	{
	    spawned_enemy.move_dir = final_spawn_dir;
	}

	if (variable_instance_exists(spawned_enemy, "facing"))
	{
	    spawned_enemy.facing = final_spawn_dir;
	}

	// Opcional: já vira visualmente no primeiro frame.
	spawned_enemy.image_xscale = final_spawn_dir;


    // Não deixa nascer de novo enquanto o jogador continuar perto.
    ready_to_spawn = false;
}