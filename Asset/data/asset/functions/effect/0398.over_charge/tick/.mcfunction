#> asset:effect/0398.over_charge/tick/
#
# Effectのtick処理
#
# @within function asset:effect/0398.over_charge/_/tick

#> Private
# @private
    #declare score_holder $E398.Duration

# 演出
    execute if predicate lib:random_pass_per/30 run particle dust 0.302 0.227 1 0.3 ~ ~1.2 ~ 0.4 0.4 0.4 0 1 normal @a

# 残りDurationが一定以下なら音を鳴らす
    execute store result score $E398.Duration Temporary run data get storage asset:context Duration
    execute if score $E398.Duration Temporary matches ..60 anchored eyes positioned ^ ^ ^0.5 run playsound minecraft:block.note_block.bit player @a ~ ~ ~ 0.55 1.5
    scoreboard players reset $E398.Duration
