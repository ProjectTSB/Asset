#> asset:object/1221.perish_star/kill/
#
# ブロックか敵に当たったときの処理
#
# @within asset:object/alias/1221/kill

# 演出
    particle end_rod ~ ~0.3 ~ 0.3 0.3 0.3 0.1 16 normal @a
    particle firework ~ ~0.3 ~ 0.2 0.2 0.2 0.12 8 normal @a
    playsound block.amethyst_block.chime neutral @a ~ ~ ~ 1 1.6
    playsound entity.firework_rocket.blast neutral @a ~ ~ ~ 0.6 1.4

# 範囲ダメージ
    function asset:object/1221.perish_star/kill/damage.m with storage asset:context this

# 消滅
    kill @s
