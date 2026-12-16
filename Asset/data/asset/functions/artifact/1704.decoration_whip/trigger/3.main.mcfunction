#> asset:artifact/1704.decoration_whip/trigger/3.main
#
# 神器のメイン処理部
#
# @within function asset:artifact/1704.decoration_whip/trigger/2.check_condition

# 基本的な使用時の処理(MP消費や使用回数の処理など)を行う
    function asset:artifact/common/use/auto

# ここから先は神器側の効果の処理を書く

# 自分以外にプレイヤーがいる場合
    execute as @p[gamemode=!spectator,tag=!this,distance=..10] at @s run return run function asset:artifact/1704.decoration_whip/trigger/buff

# いない場合、自身を回復
    function asset:artifact/1704.decoration_whip/trigger/self_heal
