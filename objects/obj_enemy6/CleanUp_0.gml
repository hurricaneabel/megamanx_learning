// obj_enemy6 - Clean Up Event
// Versão final sem a variável antiga gun_marker.

// =====================================================
// 1. LIBERAR A TRAVA DA ARENA
// =====================================================
if (instance_exists(camera_controller))
{
    if (camera_controller.arena_lock_owner == id)
    {
        camera_controller.arena_lock_active = false;
        camera_controller.arena_lock_reached = false;
        camera_controller.arena_limits_ready = false;
        camera_controller.arena_lock_owner = noone;
    }
}

// =====================================================
// 2. DESTRUIR A HÉLICE
// =====================================================
if (instance_exists(propeller))
{
    instance_destroy(propeller);
}
