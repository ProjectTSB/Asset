#> asset:effect/0447.decoration/modifier/add
#
# 与ダメージと被回復量の補正を適用する
#
# @within function
#   asset:effect/0447.decoration/given/
#   asset:effect/0447.decoration/re-given/

# 与ダメージ
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    data modify storage api: Argument.Amount set from storage asset:context this.AttackAmount
    data modify storage api: Argument.Operation set value "multiply"
    function api:modifier/attack/base/add

# 被回復量
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    data modify storage api: Argument.Amount set from storage asset:context this.ReceiveHealAmount
    data modify storage api: Argument.Operation set value "multiply"
    function api:modifier/receive_heal/add
