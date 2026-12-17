#> asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/3.main
#
# 神器のメイン処理部
#
# @within function asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/2.check_condition

# 基本的な使用時の処理(MP消費や使用回数の処理など)を行う
    function asset:artifact/common/use/mainhand

# 水平方向の前方へ少し踏み込む
    data modify storage lib: Argument.VectorMagnitude set value 0.3d
    execute rotated ~ 0 run function lib:motion/looking

# 突きの演出Objectを召喚する
    data modify storage api: Argument.ID set value 1226
    execute anchored eyes positioned ^ ^-0.1 ^0.6 run function api:object/summon

# 目の前から前方へ0.5mずつ7回進み、当たり判定に触れた敵にタグを付ける
    scoreboard players set $1BD.Step Temporary 7
    execute anchored eyes positioned ^ ^ ^0.5 run function asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/poke/sweep
    scoreboard players reset $1BD.Step Temporary

# タグを付けた敵へダメージ (追加当たり判定を持つ敵には1回だけ)
    function api:damage/single_damage_session/open
    execute as @e[type=#lib:living_without_player,tag=1BD.Hit,distance=..8] run function asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/poke/damage
    function api:damage/single_damage_session/close

# 30%の確率で三角定規を投げる
    execute if predicate lib:random_pass_per/30 run function asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/throw_triangle

# 演出
    playsound entity.player.attack.sweep player @a ~ ~ ~ 0.8 1.6
    playsound item.trident.throw player @a ~ ~ ~ 0.8 1.4

# リセット
    tag @e[type=#lib:living_without_player,tag=1BD.Hit,distance=..8] remove 1BD.Hit
