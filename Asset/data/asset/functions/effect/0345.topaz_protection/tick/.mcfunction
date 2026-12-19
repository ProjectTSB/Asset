#> asset:effect/0345.topaz_protection/tick/
#
# Effectのtick処理
#
# @within function asset:effect/0345.topaz_protection/_/tick

# Ntickに1回バリアを減らす
    execute store result storage asset:context this.ReduceInterval._ int 0.9999999999 run data get storage asset:context this.ReduceInterval._
    execute if data storage asset:context this.ReduceInterval{_:0} run function asset:effect/0345.topaz_protection/tick/reduce_barrier
