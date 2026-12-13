#> asset:artifact/0101.grimoire/trigger/ballet/water_summon
#
# 水のObjectを召喚する
#
# @within function
#   asset:artifact/0101.grimoire/trigger/ballet/water_hit
#   asset:artifact/0101.grimoire/trigger/ballet/water_summon_check_ground

# 召喚
    data modify storage api: Argument.ID set value 2256
    data modify storage api: Argument.FieldOverride.Scale set value 4f
    function api:object/summon
