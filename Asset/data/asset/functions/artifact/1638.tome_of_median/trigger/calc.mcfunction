#> asset:artifact/1638.tome_of_median/trigger/calc
#
#
#
# @within function asset:artifact/1638.tome_of_median/trigger/3.main

#> Private
# @private
    #declare score_holder $A1638.500
    #declare score_holder $3
    #declare score_holder $-3
    #declare score_holder $10

# 50 - MPRatio
    scoreboard players set $A1638.500 Temporary 500
    scoreboard players operation $A1638.500 Temporary -= $A1638.MPRatio Temporary

# abs(50 - MPRatio) * 3
    execute if score $A1638.500 Temporary matches 1.. run scoreboard players operation $A1638.500 Temporary *= $3 Const
    execute if score $A1638.500 Temporary matches ..-1 run scoreboard players operation $A1638.500 Temporary *= $-3 Const

    scoreboard players operation $A1638.500 Temporary /= $10 Const

# 最大ダメージから引く
    execute store result score $A1638.Damage Temporary run scoreboard players operation $A1638.Damage Temporary -= $A1638.500 Temporary

# リセット
    scoreboard players reset $A1638.500
