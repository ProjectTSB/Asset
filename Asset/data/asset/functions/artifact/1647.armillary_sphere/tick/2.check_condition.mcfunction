#> asset:artifact/1647.armillary_sphere/tick/2.check_condition
#
#
#
# @within function asset:artifact/1647.armillary_sphere/tick/1.trigger

# ID指定する
    data modify storage asset:artifact TargetID set value 1647
# 神器の基本的な条件の確認を行うfunction、成功している場合CanUsedタグが付く
    data modify storage asset:artifact DisabledCheckFlag set value {CDMessage:true}
    function asset:artifact/common/check_condition/hotbar

# Effect 422-424があるならキャンセル
    function api:entity/mob/effect/get/all
    execute if data storage api: Return.EffectList[{ID:422}] run tag @s remove CanUsed
    execute if data storage api: Return.EffectList[{ID:423}] run tag @s remove CanUsed
    execute if data storage api: Return.EffectList[{ID:424}] run tag @s remove CanUsed

# CanUsedタグをチェックして3.main.mcfunctionを実行する
    execute if entity @s[tag=CanUsed] run function asset:artifact/1647.armillary_sphere/tick/3.main
