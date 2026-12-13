#> asset:artifact/1703.descent_stars/trigger/3.main
#
# バフ獲得の処理
#
# @within function asset:artifact/1703.descent_stars/trigger/2.check_condition

# 次に獲得できる時刻 (20tick後)
    execute store result score @s 1BB.NextGainTick run data get storage global Time
    scoreboard players add @s 1BB.NextGainTick 20

# 演出
    playsound block.amethyst_block.hit player @a ~ ~ ~ 1 1.4

# バフを1層加え、効果時間を10秒に戻す
    data modify storage api: Argument.ID set value 444
    data modify storage api: Argument.Stack set value 1
    data modify storage api: Argument.Duration set value 200
    function api:entity/mob/effect/give
    function api:entity/mob/effect/reset
