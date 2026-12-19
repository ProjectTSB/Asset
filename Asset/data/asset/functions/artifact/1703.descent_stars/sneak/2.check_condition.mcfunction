#> asset:artifact/1703.descent_stars/sneak/2.check_condition
#
# 神器の発動条件をチェックします
#
# @within function asset:artifact/1703.descent_stars/sneak/1.trigger

# 地上では発動しない
    function api:data_get/on_ground
    execute if data storage api: {OnGround:1b} run return fail
# バフを持っていなければ発動しない
    data modify storage api: Argument.ID set value 444
    function api:entity/mob/effect/get/from_id
    execute unless data storage api: Return.Effect run return fail

# ID指定する
    data modify storage asset:artifact TargetID set value 1703
# 神器の基本的な条件の確認を行うfunction、成功している場合CanUsedタグが付く
    function asset:artifact/common/check_condition/offhand

# CanUsedタグをチェックして3.main.mcfunctionを実行する
    execute if entity @s[tag=CanUsed] run function asset:artifact/1703.descent_stars/sneak/3.main
