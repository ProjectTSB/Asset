#> asset:artifact/1647.armillary_sphere/tick/3.main
#
#
#
# @within function asset:artifact/1647.armillary_sphere/tick/2.check_condition

# 基本的な使用時の処理(MP消費や使用回数の処理など)を行う
    function asset:artifact/common/use/hotbar

# Effect 422-424があるならバフ切り替え
    function api:entity/mob/effect/get/all
    execute if data storage api: Return.EffectList[{ID:422}] run return run function asset:artifact/1647.armillary_sphere/tick/switch/
    execute if data storage api: Return.EffectList[{ID:423}] run return run function asset:artifact/1647.armillary_sphere/tick/switch/
    execute if data storage api: Return.EffectList[{ID:424}] run return run function asset:artifact/1647.armillary_sphere/tick/switch/

# Effectがないなら(再)付与
    execute store result storage api: Argument.ID int 1 run random value 422..424
    function api:entity/mob/effect/give
    function api:entity/mob/effect/reset

# 装備中タグ
    tag @s add A1647.Equipping

# 演出
    particle sonic_boom ~ ~0.5 ~ 0 0 0 1 1
    particle witch ~ ~0.5 ~ 0.2 0.25 0.2 0 25
    playsound block.copper_trapdoor.open player @a ~ ~ ~ 1.0 0.5
    playsound block.trial_spawner.detect_player player @a ~ ~ ~ 0.8 0.7
    playsound block.amethyst_block.chime player @a ~ ~ ~ 2.0 0.7
    playsound block.amethyst_block.resonate player @a ~ ~ ~ 2.0 0.5
