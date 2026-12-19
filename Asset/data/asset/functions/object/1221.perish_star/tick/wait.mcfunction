#> asset:object/1221.perish_star/tick/wait
#
# 空中で止まっている間の処理
#
# @within function asset:object/1221.perish_star/tick/

# 待機時間を減らす
    execute store result storage asset:context this.StartDelay int 0.9999999999 run data get storage asset:context this.StartDelay 1

# きらめき
    execute if predicate lib:random_pass_per/30 run particle end_rod ~ ~ ~ 0.15 0.15 0.15 0 1 normal @a
    execute if predicate lib:random_pass_per/30 run particle dust 0.78 0.85 1 0.6 ~ ~ ~ 0.2 0.2 0.2 0 2 normal @a
