#> asset:artifact/1703.descent_stars/trigger/2.check_condition
#
# バフ獲得の条件をチェック
#
# @within function asset:artifact/1703.descent_stars/trigger/1.trigger

#> Private
# @private
    #declare score_holder $Now

# バニラの攻撃と継続ダメージでは獲得しない
    execute unless data storage asset:context Attack{IsVanilla:false,IsDoT:false} run return fail
# 地上にいるときは獲得しない
    function api:data_get/on_ground
    execute if data storage api: {OnGround:1b} run return fail
# 同じtickのスニークで星を消費した (Effect 444 が削除予約中の) ときは獲得しない
    data modify storage api: Argument.ID set value 444
    function api:entity/mob/effect/get/from_id
    execute if data storage api: Return.Effect{Duration:-1} run return fail

# ID指定する
    data modify storage asset:artifact TargetID set value 1703
# 信仰だけを確認
    data modify storage asset:artifact DisabledCheckFlag set value {LocalCooldown:true,SpecialCooldown:true,TypeCooldown:true,SecondaryTypeCooldown:true,MPRequire:true,BelieveMessage:true}
    function asset:artifact/common/check_condition/offhand

# 前回の獲得から1秒経っていなければ獲得しない
    execute store result score $Now Temporary run data get storage global Time
    execute if score $Now Temporary < @s 1BB.NextGainTick run tag @s remove CanUsed
    scoreboard players reset $Now Temporary

# CanUsedタグをチェックして3.main.mcfunctionを実行する
    execute if entity @s[tag=CanUsed] run function asset:artifact/1703.descent_stars/trigger/3.main
    tag @s remove CanUsed
