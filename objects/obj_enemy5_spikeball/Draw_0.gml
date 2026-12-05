// obj_enemy5_spikeball - Draw Event


// =====================================================
// DESENHAR CABO DINÂMICO COM BORDA
// =====================================================
//
// Linha preta grossa por baixo.
// Linha branca fina por cima.
// Isso dá o efeito: preto | branco | preto.

if (!drop_mode)
{
    if (owner != noone && instance_exists(owner))
    {
        var cable_start_x = owner.x + owner.cable_offset_x;
        var cable_start_y = owner.y + owner.cable_offset_y;

        var cable_end_x = x + cable_ball_offset_x;
        var cable_end_y = y + cable_ball_offset_y;


        // BORDA PRETA
        draw_set_color(c_black);

        draw_line_width(
            round(cable_start_x),
            round(cable_start_y),
            round(cable_end_x),
            round(cable_end_y),
            4
        );


        // MEIO BRANCO
        draw_set_color(c_white);

        draw_line_width(
            round(cable_start_x),
            round(cable_start_y),
            round(cable_end_x),
            round(cable_end_y),
            2
        );

        draw_set_color(c_white);
    }
}


// =====================================================
// DESENHAR MASSA
// =====================================================

draw_self();