// obj_intro_car3 - Step Event


// =====================================================
// 1. ATIVAÇÃO PELA POSIÇÃO DO PLAYER
// =====================================================

if (!activated)
{
    var player = instance_find(obj_X, 0);

    if (player != noone)
    {
        if (player.x >= x - activation_distance)
        {
            activated = true;

            // Começa a animação do carrinho.
            image_speed = car_animation_speed;

            // Primeira fumaça imediatamente.
            smoke_timer = 0;
        }
    }
}


// =====================================================
// 2. MOVIMENTO E FUMAÇA
// =====================================================

if (activated)
{
    // Velocidade real do carrinho.
    // move_spd é positivo, mas o carro anda para a esquerda.
    var car_hsp = -move_spd;

    // Move o carrinho.
    x += car_hsp;


    // =================================================
    // RASTRO DE FUMAÇA
    // =================================================

    smoke_timer--;

    if (smoke_timer <= 0)
    {
        smoke_timer = smoke_timer_max;

        var car_dir = sign(car_hsp);

        if (car_dir == 0)
        {
            car_dir = -1;
        }


        // =============================================
        // REMOVE A FUMAÇA MAIS ANTIGA
        // =============================================

        var old_smoke = smoke_instances[smoke_slot];

        if (instance_exists(old_smoke))
        {
            with (old_smoke)
            {
                instance_destroy();
            }
        }


        // =============================================
        // POSIÇÃO DO ESCAPAMENTO
        // =============================================

        var smoke_x = x - car_dir * smoke_offset_x;
        var smoke_y = y + smoke_offset_y;

        // Pequena variação vertical.
        smoke_y += irandom_range(-1, 1);


        // =============================================
        // CRIA UMA NOVA FUMAÇA
        // =============================================

        var smoke = instance_create_layer(
            smoke_x,
            smoke_y,
            layer,
            obj_X_effect
        );

        smoke.sprite_index = spr_effect_smoke;
        smoke.image_index = 0;
        smoke.image_speed = 0.20;


        // =============================================
        // TAMANHO E DIREÇÃO
        // =============================================

        var smoke_scale = random_range(0.90, 1.05);

        smoke.image_xscale = car_dir * smoke_scale;
        smoke.image_yscale = smoke_scale;


        // =============================================
        // MOVIMENTO DA FUMAÇA
        // =============================================

        // Quase parada, para o carrinho deixar o rastro.
        smoke.hsp = -car_dir * random_range(0.03, 0.08);

        // Sobe levemente.
        smoke.vsp = random_range(-0.08, -0.02);


        // =============================================
        // DURAÇÃO
        // =============================================

        // Não destrói automaticamente no fim da animação.
        smoke.destroy_on_end = false;

        // Segurança caso o carrinho desapareça antes.
        smoke.life = smoke_life;

        smoke.fade = 0;

        // Atrás do carrinho.
        smoke.depth = depth + 10;


        // =============================================
        // GUARDA A NOVA FUMAÇA
        // =============================================

        smoke_instances[smoke_slot] = smoke;

        // Passa para a próxima posição do array.
        smoke_slot++;

        if (smoke_slot >= smoke_max)
        {
            smoke_slot = 0;
        }
    }


    // =================================================
    // 3. DESTRUIR O CARRINHO FORA DA ROOM
    // =================================================

    if (car_hsp > 0)
    {
        if (x > room_width + destroy_margin)
        {
            instance_destroy();
            exit;
        }
    }
    else if (car_hsp < 0)
    {
        if (x < -destroy_margin)
        {
            instance_destroy();
            exit;
        }
    }
}