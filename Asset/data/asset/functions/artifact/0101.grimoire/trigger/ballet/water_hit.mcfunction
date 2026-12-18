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
# 地面に着弾した場合は、そのブロックの上に出す
    execute unless block ~ ~ ~ #lib:no_collision/ if block ~ ~1 ~ #lib:no_collision/ align y positioned ~ ~1 ~ run return run function asset:artifact/0101.grimoire/trigger/ballet/water_summon
# 空中ならその場から、壁に着弾した場合は1歩手前から下を確認して出す
    execute if block ~ ~ ~ #lib:no_collision/ run return run function asset:artifact/0101.grimoire/trigger/ballet/water_summon_check_ground
    execute positioned ^ ^ ^-0.5 run function asset:artifact/0101.grimoire/trigger/ballet/water_summon_check_ground
