#> asset:artifact/1647.armillary_sphere/use/2.check_condition
#
#
#
# @within function asset:artifact/1647.armillary_sphere/use/1.trigger

# ID指定する
    data modify storage asset:artifact TargetID set value 1647
# 神器の基本的な条件の確認を行うfunction、成功している場合CanUsedタグが付く
    function asset:artifact/common/check_condition/hotbar

# CanUsedタグをチェックして3.main.mcfunctionを実行する
    execute if entity @s[tag=CanUsed] run function asset:artifact/1647.armillary_sphere/use/3.main
