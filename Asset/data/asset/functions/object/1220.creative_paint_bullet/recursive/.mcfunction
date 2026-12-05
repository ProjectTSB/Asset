#> asset:object/1220.creative_paint_bullet/recursive/
#
# 継承先などから実行される処理
#
# @within asset:object/alias/1220/recursive

# 弾の色ごとのvfx
    execute if data storage asset:context this{Color:0} run particle dust 1 0.15 0.15 0.8 ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a
    execute if data storage asset:context this{Color:1} run particle dust 1 0.55 0.1 0.8 ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a
    execute if data storage asset:context this{Color:2} run particle dust 1 0.95 0.2 0.8 ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a
    execute if data storage asset:context this{Color:3} run particle dust 0.25 0.9 0.3 0.8 ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a
    execute if data storage asset:context this{Color:4} run particle dust 0.3 0.85 1 0.8 ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a
    execute if data storage asset:context this{Color:5} run particle dust 0.2 0.35 1 0.8 ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a
    execute if data storage asset:context this{Color:6} run particle dust 0.65 0.3 1 0.8 ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a
