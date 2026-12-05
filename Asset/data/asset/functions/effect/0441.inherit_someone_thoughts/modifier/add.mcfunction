#> asset:effect/0441.inherit_someone_thoughts/modifier/add
#
# 補正を追加する
#
# @within function asset:effect/0441.inherit_someone_thoughts/given/

# 付与元が指定した量の水耐性補正を付与
    data modify storage api: Argument.UUID set value [I;1,3,441,0]
    data modify storage api: Argument.Amount set from storage asset:context this.Amount
    data modify storage api: Argument.Operation set value "multiply"
    function api:modifier/defense/water/add
