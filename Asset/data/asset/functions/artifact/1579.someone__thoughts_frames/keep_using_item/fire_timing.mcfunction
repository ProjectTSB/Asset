#> asset:artifact/1579.someone__thoughts_frames/keep_using_item/fire_timing
#
# 使用時間から発射tickかを判定する
#
# @within function asset:artifact/1579.someone__thoughts_frames/keep_using_item/2.check_condition

#> Private
# @private
    #declare score_holder $UsingTime

# 使用時間を取得
    execute store result score $UsingTime Temporary run data get storage asset:context UsingItemTime.mainhand

# 発射tickならタグを付ける（さすがに二分探索は必要ないか？）
    execute if score $UsingTime Temporary matches 5 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 15 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 24 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 32 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 39 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 45 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 50 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 54 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 57 run tag @s add 17V.FireTick
    execute if score $UsingTime Temporary matches 59.. run tag @s add 17V.FireTick

# リセット
    scoreboard players reset $UsingTime Temporary
