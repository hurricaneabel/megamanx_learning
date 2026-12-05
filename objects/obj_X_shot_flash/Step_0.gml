// obj_X_shot_flash - Step Event

image_xscale = dir;

// Quando a animação terminar, o flash some.
if (image_index >= image_number - 1)
{
    instance_destroy();
}