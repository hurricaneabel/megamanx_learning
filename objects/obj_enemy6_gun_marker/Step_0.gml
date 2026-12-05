// obj_enemy6_gun_marker - Step Event


// =====================================================
// TEMPO DE VIDA
// =====================================================

life--;

if (life <= 0)
{
    instance_destroy();
}