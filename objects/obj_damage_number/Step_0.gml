// obj_damage_number - Step Event

x += hsp;
y += vsp;

life--;

txt_alpha = life / life_max;

if (life <= 0)
{
    instance_destroy();
}