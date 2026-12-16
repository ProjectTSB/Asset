#> asset:effect/0447.decoration/modifier/remove
#
# 与ダメージと被回復量の補正を解除する
#
# @within function
#   asset:effect/0447.decoration/end/
#   asset:effect/0447.decoration/remove/

# 与ダメージ
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    function api:modifier/attack/base/remove

# 被回復量
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    function api:modifier/receive_heal/remove
