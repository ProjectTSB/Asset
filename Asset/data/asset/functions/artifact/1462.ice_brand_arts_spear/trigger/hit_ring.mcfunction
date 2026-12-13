#> asset:artifact/1462.ice_brand_arts_spear/trigger/hit_ring
#
# 当たった敵の周りに外へはじける円のパーティクルを出す
# 槍の向きに垂直な面で広がる(槍の白い円と同じ向き)
#
# @within function asset:artifact/1462.ice_brand_arts_spear/trigger/3.main

# プレイヤーの向き基準で円周の各方向を向き(facing ^x ^y ^)、その向きの ^ ^ ^1000000 を delta にして飛ばす
# count 0 のとき delta × speed が速度になるので、speed は 1000000 で割った値にする
#   end_rod   : 速さ 0.8 → 0.0000008
#   snowflake : 速さ 0.5 → 0.0000005
    execute positioned ~ ~1 ~ facing ^1 ^0 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^1 ^0 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0.95106 ^0.30902 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0.95106 ^0.30902 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0.80902 ^0.58779 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0.80902 ^0.58779 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0.58779 ^0.80902 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0.58779 ^0.80902 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0.30902 ^0.95106 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0.30902 ^0.95106 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0 ^1 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0 ^1 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-0.30902 ^0.95106 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-0.30902 ^0.95106 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-0.58779 ^0.80902 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-0.58779 ^0.80902 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-0.80902 ^0.58779 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-0.80902 ^0.58779 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-0.95106 ^0.30902 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-0.95106 ^0.30902 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-1 ^0 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-1 ^0 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-0.95106 ^-0.30902 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-0.95106 ^-0.30902 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-0.80902 ^-0.58779 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-0.80902 ^-0.58779 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-0.58779 ^-0.80902 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-0.58779 ^-0.80902 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^-0.30902 ^-0.95106 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^-0.30902 ^-0.95106 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0 ^-1 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0 ^-1 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0.30902 ^-0.95106 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0.30902 ^-0.95106 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0.58779 ^-0.80902 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0.58779 ^-0.80902 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0.80902 ^-0.58779 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0.80902 ^-0.58779 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
    execute positioned ~ ~1 ~ facing ^0.95106 ^-0.30902 ^ run particle minecraft:end_rod ~ ~ ~ ^ ^ ^1000000 0.0000008 0 force
    execute positioned ~ ~1 ~ facing ^0.95106 ^-0.30902 ^ run particle minecraft:snowflake ~ ~ ~ ^ ^ ^1000000 0.0000005 0 force
