#> asset:effect/0427.power_of_curse/tick/
#
# Effectのtick処理
#
# @within function asset:effect/0427.power_of_curse/_/tick

#> private
# @private
    #declare score_holder $E0427.MPRatio

# MPが10%以下ならEffect428を付与
    function api:entity/player/get_mp_per
    execute store result score $E0427.MPRatio Temporary run data get storage api: Return.MPPer 1000
    execute if score $E0427.MPRatio Temporary matches ..100 run function asset:effect/0427.power_of_curse/tick/remove

# リセット
    scoreboard players reset $E0427.MPRatio
