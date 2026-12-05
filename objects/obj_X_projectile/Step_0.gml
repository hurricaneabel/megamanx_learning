// obj_X_projectile - Step Event
// Movimento, colisão com inimigo, colisão com parede e criação do impacto.

image_xscale = dir;


// =====================================================
// 1. MOVIMENTO PIXEL POR PIXEL
// =====================================================

var move_amount = spd;

repeat (move_amount)
{
    // =====================================================
    // 1A. COLISÃO COM INIMIGO
    // =====================================================

    var enemy_hit = instance_place(x + dir, y, obj_enemy_parent);

    if (enemy_hit != noone)
    {
        var pode_bater = true;

        if (variable_instance_exists(enemy_hit, "can_be_hit"))
        {
            pode_bater = enemy_hit.can_be_hit;
        }

        if (pode_bater)
        {
            // =====================================================
            // VIDA DO INIMIGO ANTES DO DANO
            // =====================================================
            //
            // Usamos isso para saber se o tiro matou com dano sobrando.

            var enemy_hp_before = 0;

            if (variable_instance_exists(enemy_hit, "hp"))
            {
                enemy_hp_before = enemy_hit.hp;
            }


            // =====================================================
            // APLICAR DANO
            // =====================================================

            if (variable_instance_exists(enemy_hit, "last_damage"))
            {
                enemy_hit.last_damage = damage;
            }

            enemy_hit.hp -= damage;


            // =====================================================
            // AVISAR QUE O INIMIGO FOI ATINGIDO
            // =====================================================

            if (variable_instance_exists(enemy_hit, "was_hit"))
            {
                enemy_hit.was_hit = true;
            }


            // =====================================================
            // MOSTRAR DANO ACIMA DO INIMIGO
            // =====================================================

            var dmg_num = instance_create_layer(
                enemy_hit.x,
                enemy_hit.bbox_top - 14,
                layer,
                obj_damage_number
            );

            dmg_num.damage_value = damage;

            if (is_neon_shot)
            {
                dmg_num.damage_text = "NEON " + string(damage);
                dmg_num.txt_scale = 1.15;
            }
            else
            {
                dmg_num.damage_text = string(damage);
            }


            // =====================================================
            // FLASH BRANCO
            // =====================================================

            if (variable_instance_exists(enemy_hit, "hit_flash_timer"))
            {
                enemy_hit.hit_flash_timer = 8;
            }


            // =====================================================
            // IMPACTO VISUAL DO TIRO
            // =====================================================

            var hit_enemy = instance_create_layer(x, y, layer, obj_X_projectile_hit);
            hit_enemy.sprite_index = hit_sprite;
            hit_enemy.image_index = 0;
            hit_enemy.hit_sound = hit_sound;


            // =====================================================
            // VERIFICAR SE O INIMIGO MORREU
            // =====================================================

            var enemy_died = false;

            if (variable_instance_exists(enemy_hit, "hp"))
            {
                if (enemy_hit.hp <= 0)
                {
                    enemy_died = true;
                }
            }


            // =====================================================
            // VERIFICAR SE O INIMIGO PERMITE PIERCE
            // =====================================================

            var enemy_allows_pierce = false;

            if (variable_instance_exists(enemy_hit, "can_be_pierced_on_death"))
            {
                enemy_allows_pierce = enemy_hit.can_be_pierced_on_death;
            }


            // =====================================================
            // PIERCE POR DANO SOBRANDO
            // =====================================================
            //
            // Regra nova:
            //
            // dano < vida restante  = não mata, tiro some
            // dano = vida restante  = mata, tiro some
            // dano > vida restante  = mata e atravessa
            //
            // Exemplo:
            // inimigo com 1 HP + tiro dano 1 = mata, mas não atravessa
            // inimigo com 1 HP + tiro dano 2 = mata e atravessa

            var overkill_pierce = false;

            if (enemy_died && enemy_allows_pierce)
            {
                if (damage > enemy_hp_before)
                {
                    overkill_pierce = true;
                }
            }


            // =====================================================
            // SE MORREU, NÃO DEIXA TOMAR HIT DE NOVO
            // =====================================================

            if (enemy_died)
            {
                if (variable_instance_exists(enemy_hit, "can_be_hit"))
                {
                    enemy_hit.can_be_hit = false;
                }
            }


            // =====================================================
            // DECIDIR SE O TIRO CONTINUA OU SOME
            // =====================================================

            if (overkill_pierce)
            {
                // O tiro matou com dano sobrando.
                // Avança 1 pixel para não ficar preso no mesmo inimigo.
                x += dir;
            }
            else
            {
                // Não matou, matou exato, ou inimigo não permite pierce.
                instance_destroy();
                exit;
            }
        }
    }


    // =====================================================
    // 1B. COLISÃO COM PAREDE / CHÃO
    // =====================================================

    if (place_meeting(x + dir, y, obj_solid))
    {
        var hit_wall = instance_create_layer(x, y, layer, obj_X_projectile_hit);
        hit_wall.sprite_index = hit_sprite;
        hit_wall.image_index = 0;

        // Sem som quando bate em parede/chão.
        hit_wall.hit_sound = noone;

        instance_destroy();
        exit;
    }


    // =====================================================
    // 1C. MOVE O TIRO
    // =====================================================

    x += dir;
}


// =====================================================
// 2. TEMPO DE VIDA
// =====================================================

life--;

if (life <= 0)
{
    instance_destroy();
}