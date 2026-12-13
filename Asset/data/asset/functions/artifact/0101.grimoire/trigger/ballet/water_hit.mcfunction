#> asset:artifact/0101.grimoire/trigger/ballet/water_hit
#
# 着弾処理
#
# @within function asset:artifact/0101.grimoire/trigger/ballet/water


# 引数の設定
    data modify storage api: Argument.Damage set value 80f
    data modify storage api: Argument.AttackType set value "Magic"
    data modify storage api: Argument.ElementType set value "Water"

# 補正functionを実行
    function api:damage/modifier

# 範囲ダメージ
    execute positioned ~-1 ~-1 ~-1 as @e[type=#lib:living_without_player,dx=1,dy=1,dz=1] run function api:damage/

# リセット
    function api:damage/reset

# 演出
    playsound entity.player.splash player @a ~ ~ ~
    data modify storage api: Argument.ID set value 2256
    data modify storage api: Argument.FieldOverride.Scale set value 4f
    execute positioned ~ ~ ~ if block ~ ~-0.5 ~ #lib:no_collision/ positioned ~ ~0.5 ~ run return run function api:object/summon
    execute positioned ~ ~ ~ unless block ~ ~-0.5 ~ #lib:no_collision/ run function api:object/summon
