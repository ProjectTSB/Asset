#> asset:artifact/1314.topaz_broach/trigger/2.check_condition/barrier_is_max
#
# バリアが最大値か？
#
# @within function asset:artifact/1314.topaz_broach/trigger/2.check_condition

#> Private
# @private
    #declare score_holder $MaxBarrier
    #declare score_holder $CurrentBarrier

# 被ダメージを反映したトパーズの護りの残量を取得
    data modify storage api: Argument.UUID set from storage api: Return.Effect.Field.UUID
    function api:entity/player/absorption/get
    execute store result score $MaxBarrier Temporary run data get storage api: Return.Effect.Field.MaxBarrier 100
    execute store result score $CurrentBarrier Temporary run data get storage api: Return.Absorption.Amount 100.0000001

# バリアが最大値に達していれば発動を止める
    execute if score $MaxBarrier Temporary <= $CurrentBarrier Temporary run tag @s remove CanUsed

# リセット
    scoreboard players reset $MaxBarrier Temporary
    scoreboard players reset $CurrentBarrier Temporary
