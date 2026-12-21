#> asset:artifact/1647.armillary_sphere/tick/switch/
#
#
#
# @within function asset:artifact/1647.armillary_sphere/tick/3.main

#> private
    #declare score_holder $A1647.MPRatio

# 現在MP割合を取得
    function api:entity/player/get_mp_per
    execute store result score $A1647.MPRatio Temporary run data get storage api: Return.MPPer 100

# 付与されているエフェクトを取得しておく
    function api:entity/mob/effect/get/all

# 50%以上か否かでバフ切り替え処理を変更
    execute if score $A1647.MPRatio Temporary matches 50.. run function asset:artifact/1647.armillary_sphere/tick/switch/next
    execute unless score $A1647.MPRatio Temporary matches 50.. run function asset:artifact/1647.armillary_sphere/tick/switch/prev

# リセット
    scoreboard players reset $A1647.MPRatio
