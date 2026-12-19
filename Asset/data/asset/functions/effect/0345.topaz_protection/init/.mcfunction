#> asset:effect/0345.topaz_protection/init/
#
#
#
# @within function
#   asset:effect/0345.topaz_protection/given/
#   asset:effect/0345.topaz_protection/re-given/
#   asset:effect/0345.topaz_protection/tick/reduce_barrier

# 次のバリア減少までの時間を設定
    data modify storage asset:context this.ReduceInterval._ set from storage asset:context this.ReduceInterval.Max
