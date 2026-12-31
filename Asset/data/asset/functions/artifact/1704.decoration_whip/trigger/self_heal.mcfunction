#> asset:artifact/1704.decoration_whip/trigger/self_heal
#
#
#
# @within function asset:artifact/1704.decoration_whip/trigger/3.main

# 演出
    particle falling_dust cherry_planks ~ ~1 ~ 0.6 0.4 0.6 0 20 normal @a
    particle wax_off ~ ~0.7 ~ 0 0 0 17 40 normal @a
    playsound ogg:random.levelup player @a ~ ~ ~ 0.7 1.5

# 回復
    data modify storage api: Argument.Heal set value 40d
    function api:heal/modifier
    function api:heal/
    function api:heal/reset
