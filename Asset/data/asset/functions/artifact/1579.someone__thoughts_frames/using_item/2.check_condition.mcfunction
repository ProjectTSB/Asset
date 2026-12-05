#> asset:artifact/1579.someone__thoughts_frames/using_item/2.check_condition
#
# 神器の発動条件をチェックします
#
# @within function asset:artifact/1579.someone__thoughts_frames/using_item/1.trigger

# 神器の基本的な条件の確認を行うfunction、成功している場合CanUsedタグが付く
    function asset:artifact/common/check_condition/mainhand

# CanUsedタグをチェックして3.main.mcfunctionを実行する
    execute if entity @s[tag=CanUsed] run function asset:artifact/1579.someone__thoughts_frames/using_item/3.main

# リセット
    tag @s remove CanUsed
