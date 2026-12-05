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
move_spd = 2.4;

// Indica se o carrinho já foi ativado.
activated = false;

// Distância horizontal em que o jogador ativa o carrinho.
//
// Exemplo:
// quando o X estiver a 160 pixels do carrinho,
// ele começa a andar.
activation_distance = 320;

// Velocidade da animação depois que for ativado.
car_animation_speed = 0.75;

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
image_speed = 0.75;
// obj_intro_car3 - Create Event



// =====================================================
// FUMAÇA DO ESCAPAMENTO
// =====================================================

// Contador para emitir fumaça.
smoke_timer = 10;

// Intervalo entre uma fumaça e outra.
smoke_timer_max = 10

// Duração fixa de cada fumaça, em frames.
smoke_life = 2;

// Máximo de fumaças mantidas no rastro.
smoke_max = 4;

// Posição atual dentro do array.
// Esta era a variável que estava faltando.
smoke_slot = 0;

// Cria os cinco espaços que guardarão as fumaças.
smoke_instances = array_create(smoke_max, noone);

// Posição do escapamento.
smoke_offset_x = 40;
smoke_offset_y = -17;
