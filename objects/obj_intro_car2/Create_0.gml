// obj_intro_car - Create Event

// =====================================================
// MOVIMENTO
// =====================================================

// Velocidade horizontal do carrinho.
// Valor positivo = anda para a direita.
// Valor negativo = anda para a esquerda.
move_spd = 1.5;

// obj_intro_car - Create Event

// Velocidade do carrinho.
move_spd = 2;

// Indica se o carrinho já foi ativado.
activated = false;

// Distância horizontal em que o jogador ativa o carrinho.
//
// Exemplo:
// quando o X estiver a 160 pixels do carrinho,
// ele começa a andar.
activation_distance = 320;

// Velocidade da animação depois que for ativado.
car_animation_speed = 0.25;

// Começa com a animação parada.
image_speed = 0;

// Margem para destruir depois de sair da room.
destroy_margin = 100;

// Margem usada para destruir o carrinho
// somente depois que ele sair completamente da room.
destroy_margin = 80;


// =====================================================
// ANIMAÇÃO
// =====================================================

// Velocidade dos frames do sprite.
// Caso o sprite tenha apenas um frame,
// esse valor não causará problema.
image_speed = 0.50;