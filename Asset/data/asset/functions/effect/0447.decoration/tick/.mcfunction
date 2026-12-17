#> asset:effect/0447.decoration/tick/
#
# Effectのtick時に呼び出される
#
# @within function asset:effect/0447.decoration/_/tick

# 演出
    execute if predicate lib:random_pass_per/20 run particle wax_off ~ ~0.3 ~ 0.3 0.1 0.3 4 1 normal @a
