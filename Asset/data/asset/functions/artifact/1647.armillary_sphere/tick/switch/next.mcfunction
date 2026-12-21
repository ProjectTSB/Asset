#> asset:artifact/1647.armillary_sphere/tick/switch/next
#
#
#
# @within function asset:artifact/1647.armillary_sphere/tick/switch/

# 422(火属性)の場合は423(水属性)を付与
    execute if data storage api: Return.EffectList[{ID:422}] run data modify storage api: Argument.ID set value 423

# 423(水属性)の場合は424(雷属性)を付与
    execute if data storage api: Return.EffectList[{ID:423}] run data modify storage api: Argument.ID set value 424

# 424(雷属性)の場合は422(火属性)を付与
    execute if data storage api: Return.EffectList[{ID:424}] run data modify storage api: Argument.ID set value 422

# バフ変更があった場合のみ付与
    execute if data storage api: Argument.ID run function asset:artifact/1647.armillary_sphere/tick/switch/apply_effect.m with storage api: Argument
    function api:entity/mob/effect/reset
