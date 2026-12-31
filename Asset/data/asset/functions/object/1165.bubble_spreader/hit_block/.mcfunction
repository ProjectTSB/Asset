#> asset:object/1165.bubble_spreader/hit_block/
#
# 継承先などから実行される処理
#
# @within asset:object/alias/1165/hit_block

# 壁に当たったら反射
    function asset:object/1165.bubble_spreader/hit_block/reflect
# 反射直後は追尾を止める(壁際での振動対策)
    scoreboard players set @s General.Object.Tick 0
