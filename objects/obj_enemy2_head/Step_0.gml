// obj_enemy2_head - Step Event


// =====================================================
// VERIFICAR DONO
// =====================================================

if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}


// =====================================================
// FRAME ATUAL
// =====================================================

var frame = floor(owner.image_index);


if (frame >= array_length(owner.head_attach_x))
{
    frame = 0;
}


// =====================================================
// POSIÇÃO DA CABEÇA
// =====================================================

var attach_x = owner.head_attach_x[frame];

var attach_y = owner.head_attach_y[frame];


// =====================================================
// MORTE DA CABEÇA
// =====================================================

if (hp <= 0)
{
    if (instance_exists(owner))
    {
        owner.dead = true;

        owner.death_explosion_x = x;

        owner.death_explosion_y = y;
    }

    instance_destroy();

    exit;
}


// =====================================================
// ESPELHAMENTO
// =====================================================

if (owner.image_xscale == 1)
{
    x = owner.x + attach_x;
}
else
{
    x = owner.x - attach_x;
}


y = owner.y + attach_y;


// =====================================================
// DIREÇÃO
// =====================================================

image_xscale = owner.image_xscale;


// =====================================================
// DEPTH
// =====================================================

depth = owner.depth - 1;