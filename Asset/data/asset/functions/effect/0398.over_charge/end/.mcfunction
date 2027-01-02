#> asset:effect/0398.over_charge/end/
#
# Effectの効果が切れた時の処理
#
# @within function asset:effect/0398.over_charge/_/end

# 演出
    particle explosion ~ ~1.2 ~ 0.3 0.3 0.3 0 2 normal @a
    particle large_smoke ~ ~1.2 ~ 1 1 1 0.5 60 normal @a
    particle dust 0.302 0.227 1 1 ~ ~1.2 ~ 0.5 0.5 0.5 0 40 normal @a
    execute anchored eyes positioned ^ ^ ^0.5 run playsound entity.generic.explode player @a ~ ~ ~ 0.7 1.4

# 削除
    function asset:effect/0398.over_charge/modifier/remove

# 固定ダメージを与える
    data modify storage api: Argument.Damage set from storage asset:context this.SelfDamage
    data modify storage api: Argument.AttackType set value "Physical"
    data modify storage api: Argument.ElementType set value "Thunder"
    data modify storage api: Argument.FixedDamage set value true
    data modify storage api: Argument.DeathMessage append value '[{"translate": "%1$sは過充電でショートした","with":[{"selector":"@s"}]}]'
    data modify storage api: Argument.DeathMessage append value '[{"translate": "%1$sは説明書を読まなかった","with":[{"selector":"@s"}]}]'
    function api:damage/modifier
    function api:damage/
    function api:damage/reset
