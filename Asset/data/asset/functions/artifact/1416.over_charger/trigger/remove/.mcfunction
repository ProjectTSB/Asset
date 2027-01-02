#> asset:artifact/1416.over_charger/trigger/remove/
#
#
#
# @within function asset:artifact/1416.over_charger/trigger/3.main

# 演出
    execute rotated ~ 0 positioned ~ ~0.5 ~ run function asset:artifact/1416.over_charger/trigger/remove/vfx
    execute anchored eyes positioned ^ ^ ^0.5 run function asset:artifact/1416.over_charger/trigger/remove/sound

# バフを付与
    data modify storage api: Argument.ID set value 398
    function api:entity/mob/effect/remove/from_id
    function api:entity/mob/effect/reset
