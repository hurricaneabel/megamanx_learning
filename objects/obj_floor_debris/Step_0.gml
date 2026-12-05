// obj_floor_debris - Step Event

x += hsp;

vsp += grv;

if (vsp > max_fall_spd)
{
    vsp = max_fall_spd;
}

y += vsp;

image_angle += rot_spd;


// =====================================================
// SUMIR AOS POUCOS
// =====================================================

life--;

image_alpha = life / life_max;

if (life <= 0)
{
    instance_destroy();
}