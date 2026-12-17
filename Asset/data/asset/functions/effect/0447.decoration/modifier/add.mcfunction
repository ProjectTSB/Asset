#> asset:effect/0447.decoration/modifier/add
#
# 補正を追加する
#
# @within function asset:effect/0447.decoration/given/

# 攻撃
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    data modify storage api: Argument.Amount set from storage asset:context this.Attack
    data modify storage api: Argument.Operation set value "multiply"
    function api:modifier/attack/base/add

# 被回復量
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    data modify storage api: Argument.Amount set from storage asset:context this.ReceiveHeal
    data modify storage api: Argument.Operation set value "multiply"
    function api:modifier/receive_heal/add
