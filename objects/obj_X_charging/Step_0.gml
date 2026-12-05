// obj_X_charging - Step Event
// Versão de teste para não sumir quando estiver sem owner.

// Se tiver dono, segue o X.
if (instance_exists(owner))
{
    x = owner.x + offset_x;
    y = owner.y + offset_y;

    image_xscale = owner.image_xscale * base_scale;
    image_yscale = base_scale;
}
else
{
    // Se estiver colocado manualmente na room,
    // ele não se destrói. Fica parado para teste.
    image_xscale = base_scale;
    image_yscale = base_scale;
}


// =====================================================
// TROCA DE SPRITE CONFORME CARGA
// =====================================================

if (charge_level == 1)
{
    if (sprite_index != spr_X_charging1)
    {
        sprite_index = spr_X_charging1;
        image_index = 0;
    }

    image_speed = 0.25;
    image_alpha = 1;
}
else if (charge_level == 2)
{
    if (sprite_index != spr_X_charging2)
    {
        sprite_index = spr_X_charging2;
        image_index = 0;
    }

    image_speed = 0.35;
    image_alpha = 1;
}
else if (charge_level == 3)
{
    if (sprite_index != spr_X_charging3)
    {
        sprite_index = spr_X_charging3;
        image_index = 0;
    }

    image_speed = 0.45;
    image_alpha = 1;
}