#> asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/poke/damage
#
# ダメージを与える
#
# @within function asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/3.main

# ダメージ 
    execute store result storage api: Argument.Damage double 1 run random value 20..30
    data modify storage api: Argument.AttackType set value "Physical"
    data modify storage api: Argument.ElementType set value "None"
    execute as @p[tag=this] run function api:damage/modifier
    function api:damage/
    function api:damage/reset
