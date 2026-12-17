#> asset:object/1188.banishing_ring/tick/damage
#
#
#
# @within function asset:object/1188.banishing_ring/tick/

#> Private
# @private
    #declare score_holder $O1188.UserID

# 半径2ブロックに攻撃
    #攻撃情報はFieldから
    data modify storage api: Argument.Damage set from storage asset:context this.Damage
    data modify storage api: Argument.AttackType set from storage asset:context this.AttackType
    data modify storage api: Argument.ElementType set from storage asset:context this.ElementType
    #召喚したプレイヤー取得
    execute store result score $O1188.UserID Temporary run data get storage asset:context this.UserID

    execute as @a if score @s UserID = $O1188.UserID Temporary run function api:damage/modifier

    #半径2、高さ6の円柱の天使にダメージ
    data modify storage lib: Argument.BoundingCylinder.Radius set value 2
    data modify storage lib: Argument.BoundingCylinder.Height set value 6
    data modify storage lib: Argument.BoundingCylinder.Selector set value "@e[type=#lib:living_without_player,tag=Enemy.Boss,distance=..2]"
    execute positioned ~ ~-3 ~ run function lib:bounding_cylinder/

    execute as @e[type=#lib:living_without_player,tag=Enemy.Boss,tag=BoundingCylinder,distance=..8] run function api:damage/

    #リセット
    function api:damage/reset
    tag @e[type=#lib:living_without_player,tag=Enemy.Boss,tag=BoundingCylinder,distance=..8] remove BoundingCylinder

# 演出
    particle flash ~ ~ ~ 0 0 0 1 1
    particle end_rod ~ ~2 ~ 0 2 0 0.1 30
    particle witch ~ ~ ~ 0.5 0.5 0.5 0.15 60
    playsound block.amethyst_cluster.break player @a ~ ~ ~ 1 0.5
    playsound entity.evoker.prepare_summon player @a ~ ~ ~ 1 1.75

# リセット
    data modify storage asset:context this.Interval set from storage asset:context this.AttackInterval
    scoreboard players reset $O1188.UserID
