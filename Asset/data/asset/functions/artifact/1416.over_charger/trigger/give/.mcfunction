#> asset:artifact/1416.over_charger/trigger/give/
#
#
#
# @within function asset:artifact/1416.over_charger/trigger/3.main

# 演出
    particle dust 0.302 0.227 1 0.6 ~ ~-0.7 ~ 1 0.4 1 0 30 normal @a
    execute anchored eyes positioned ^ ^ ^0.5 run function asset:artifact/1416.over_charger/trigger/give/sound

# バフを付与
    data modify storage api: Argument.ID set value 398
    data modify storage api: Argument.Duration set value 400
    data modify storage api: Argument.FieldOverride.Modifier set value 0.15d
    data modify storage api: Argument.FieldOverride.SelfDamage set value 40
    function api:entity/mob/effect/give
    function api:entity/mob/effect/reset
