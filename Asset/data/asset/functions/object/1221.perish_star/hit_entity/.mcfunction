#> asset:object/1221.perish_star/hit_entity/
#
# 敵に当たったとき、当たった敵の足元を中心に着弾処理を行う
#
# @within asset:object/alias/1221/hit_entity

# 星は敵の頭上で当たるので、敵の足元に移ってから着弾処理を呼ぶ
    execute positioned ~-0.5 ~-0.5 ~-0.5 at @e[type=#lib:living_without_player,tag=Enemy,tag=!Uninterferable,dx=0,limit=1] run function asset:object/call.m {method:"kill"}
