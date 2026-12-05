// obj_breakable_floor - Step Event


// =====================================================
// ATUALIZA VISUAL E COLISÃO DOS ESTÁGIOS
// =====================================================

if (break_level != break_level_old)
{
    break_level_old = break_level;

    if (break_level <= 0)
    {
        visible = false;

        sprite_index = spr_breakable_floor_mask;
        mask_index = mask_full;
    }
    else if (break_level == 1)
    {
        visible = true;

        sprite_index = spr_break1;
        image_index = 0;
        image_speed = 0;

        // Colisão com buraco pequeno.
        mask_index = mask_break1;
    }
    else if (break_level == 2)
    {
        visible = true;

        sprite_index = spr_break2;
        image_index = 0;
        image_speed = 0;

        // Colisão com buraco médio.
        mask_index = mask_break2;
    }
    else if (break_level >= 3)
    {
        visible = true;

        sprite_index = spr_break3;
        image_index = 0;
        image_speed = 0;
    }
}


// =====================================================
// QUEBRA TOTAL
// =====================================================
//
// Agora NÃO apagamos mais o tileset.
// Apenas criamos o visual final quebrado e removemos
// o objeto de colisão.

if (break_level >= break_level_max)
{
    // =====================================================
    // CRIAR VISUAL FINAL DO CHÃO QUEBRADO
    // =====================================================

    var hole = instance_create_layer(x, y, layer, obj_floor_break_visual);

    hole.sprite_index = spr_break3;
    hole.image_index = 0;
    hole.image_speed = 0;


    // =====================================================
    // EFEITO / SOM DA QUEBRA
    // =====================================================

    var fx = instance_create_layer(x, y, layer, obj_X_projectile_hit);
    fx.sprite_index = break_effect_sprite;
    fx.image_index = 0;
    fx.image_speed = 0.35;
    fx.hit_sound = break_sound;


    // =====================================================
    // REMOVE SÓ A COLISÃO
    // =====================================================
    //
    // O tileset continua existindo.
    // Quem some é o obj_breakable_floor, porque ele é a colisão.

    instance_destroy();
    exit;
}	