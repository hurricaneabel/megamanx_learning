// =====================================================
// obj_X_effect - Create Event
// =====================================================
//
// Objeto genérico para efeitos visuais do X.
// Usamos ele para fumaça de dash, faísca, fumaça na parede etc.

image_index = 0;
image_speed = 0.35;

image_alpha = 1;

hsp = 0;
vsp = 0;

// Se quiser efeito sumindo aos poucos, coloque fade maior que 0.
fade = 0;

// Por padrão, destrói quando a animação termina.
destroy_on_end = true;

// Duração manual.
// -1 significa que ele usa a duração normal da animação.
life = -1;