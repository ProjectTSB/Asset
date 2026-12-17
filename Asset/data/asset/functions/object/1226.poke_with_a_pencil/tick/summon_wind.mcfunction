#> asset:object/1226.poke_with_a_pencil/tick/summon_wind
#
# 実行位置に実行向きで風圧のObjectを召喚する
#
# @within function asset:object/1226.poke_with_a_pencil/tick/

# 風圧を召喚する
    data modify storage api: Argument.ID set value 1227
    function api:object/summon
