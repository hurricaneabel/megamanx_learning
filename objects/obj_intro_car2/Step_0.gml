// obj_intro_car - Step Event

// =====================================================
// 1. ATIVAÇÃO PELA POSIÇÃO DO PLAYER
// =====================================================

if (!activated)
{
    // Procura o obj_X existente na room.
    var player = instance_find(obj_X, 0);

    if (player != noone)
    {
        // Quando o jogador chegar perto do carrinho pelo eixo X,
        // o carrinho é ativado permanentemente.
        if (player.x >= x - activation_distance)
        {
            activated = true;

            // Começa a animação do carrinho.
            image_speed = car_animation_speed;
        }
    }
}


// =====================================================
// 2. MOVIMENTO
// =====================================================

if (activated)
{
    x += -move_spd;
}


// =====================================================
// 3. DESTRUIR FORA DA ROOM
// =====================================================

if (move_spd > 0)
{
    if (x > room_width + destroy_margin)
    {
        instance_destroy();
        exit;
    }
}
else if (move_spd < 0)
{
    if (x < -destroy_margin)
    {
        instance_destroy();
        exit;
    }
}