// obj_breakable_floor - Create Event
// Chão quebrável por cima do tileset.


// =====================================================
// COLISÃO
// =====================================================

mask_index = spr_breakable_floor_mask;

// No começo ele não mostra nada.
// O visual normal já vem do tileset.
visible = false;


// =====================================================
// LAYER DO TILESET
// =====================================================

tile_layer_name = "CH_TS";
tile_w = 16;
tile_h = 16;


// =====================================================
// NÍVEIS DE QUEBRA
// =====================================================

break_level = 0;
break_level_old = -1;
break_level_max = 3;


// =====================================================
// SPRITES DOS ESTÁGIOS
// =====================================================

spr_break1 = spr_floor_break1;
spr_break2 = spr_floor_break2;
spr_break3 = spr_floor_break3;

// =====================================================
// MÁSCARAS DE COLISÃO
// =====================================================

mask_full   = spr_breakable_floor_mask;
mask_break1 = spr_floor_break1_mask;
mask_break2 = spr_floor_break2_mask;

mask_index = mask_full;

// =====================================================
// EFEITO / SOM
// =====================================================

break_effect_sprite = spr_explosion_damage1;
break_sound = snd_explosion1;

