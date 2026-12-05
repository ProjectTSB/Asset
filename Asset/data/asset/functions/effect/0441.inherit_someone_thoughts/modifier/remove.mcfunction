#> asset:effect/0441.inherit_someone_thoughts/modifier/remove
#
# 補正を削除する
#
# @within function
#   asset:effect/0441.inherit_someone_thoughts/end/
#   asset:effect/0441.inherit_someone_thoughts/remove/

# 水耐性低下を削除
    data modify storage api: Argument.UUID set value [I;1,3,441,0]
    function api:modifier/defense/water/remove
