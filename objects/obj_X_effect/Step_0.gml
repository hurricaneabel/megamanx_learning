// =====================================================
// obj_X_effect - Step Event
// =====================================================

x += hsp;
y += vsp;

// Fade opcional.
if (fade > 0)
{
    image_alpha -= fade;

    if (image_alpha <= 0)
    {
        instance_destroy();
        exit;
    }
}


// Destrói quando a animação chega no final.
if (destroy_on_end)
{
    if (image_index >= image_number - 1)
    {
        instance_destroy();
    }
}