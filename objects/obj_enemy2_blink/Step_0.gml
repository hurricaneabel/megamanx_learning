// obj_enemy2_blink - Step Event


// =====================================================
// VERIFICAR DONO
// =====================================================

if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}


// =====================================================
// PEGAR FRAME ATUAL DO CORPO
// =====================================================

var frame = floor(owner.image_index);


// Segurança do array

if (frame >= array_length(owner.blink_attach_x))
{
    frame = 0;
}


// =====================================================
// PEGAR PONTO DE ENCAIXE
// =====================================================

var attach_x = owner.blink_attach_x[frame];
var attach_y = owner.blink_attach_y[frame];


// =====================================================
// ESPELHAMENTO HORIZONTAL
// =====================================================

if (owner.image_xscale == 1)
{
    x = owner.x + attach_x;
}
else
{
    x = owner.x - attach_x;
}


// =====================================================
// POSIÇÃO VERTICAL
// =====================================================

y = owner.y + attach_y;


// =====================================================
// DIREÇÃO
// =====================================================

image_xscale = owner.image_xscale;


// =====================================================
// ORDEM DE DESENHO
// =====================================================

depth = owner.depth - 1;