#> asset:artifact/1579.someone__thoughts_frames/keep_using_item/2.check_condition
#
# 神器の発動条件をチェックします
#
# @within function asset:artifact/1579.someone__thoughts_frames/keep_using_item/1.trigger

#> Private
# @within function asset:artifact/1579.someone__thoughts_frames/keep_using_item/*
    #declare tag 17V.FireTick

# 発射tickなら17V.FireTickタグが付く
    function asset:artifact/1579.someone__thoughts_frames/keep_using_item/fire_timing

# 発射tickなら、神器の基本的な条件の確認を行う。成功している場合CanUsedタグが付く
    execute if entity @s[tag=17V.FireTick] run function asset:artifact/common/check_condition/mainhand

# CanUsedタグをチェックして3.main.mcfunctionを実行する
    execute if entity @s[tag=17V.FireTick,tag=CanUsed] run function asset:artifact/1579.someone__thoughts_frames/keep_using_item/3.main

# リセット
    tag @s remove 17V.FireTick
    tag @s remove CanUsed
