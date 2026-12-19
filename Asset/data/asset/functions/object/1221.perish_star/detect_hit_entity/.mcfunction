#> asset:object/1221.perish_star/detect_hit_entity/
#
# 敵への接触を判定する
#
# @within asset:object/alias/1221/detect_hit_entity

# 判定
    execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=#lib:living_without_player,tag=Enemy,tag=!Uninterferable,dx=0,limit=1] run data modify storage asset:context IsHitEntity set value true
