// obj_damage_number - Draw Event

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_alpha(txt_alpha);

// Cor do número conforme o dano.
if (damage_value >= 3)
{
    draw_set_color(c_aqua);
}
else if (damage_value >= 2)
{
    draw_set_color(c_yellow);
}
else
{
    draw_set_color(c_white);
}

// Se não tiver texto personalizado, mostra só o número.
var txt = damage_text;

if (txt == "")
{
    txt = string(damage_value);
}

draw_text_transformed(
    round(x),
    round(y),
    txt,
    txt_scale,
    txt_scale,
    0
);

// Reset para não afetar outros desenhos.
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);