#> asset:effect/0345.topaz_protection/tick/reduce_barrier
#
#
#
# @within function asset:effect/0345.topaz_protection/tick/

# バリアの値減らす
    data modify storage asset:temp Args.Add set from storage asset:context this.ReduceAmount
    function asset:effect/0345.topaz_protection/barrier/update.m with storage asset:temp Args

# リセット
    data modify storage asset:context this.ReduceInterval._ set from storage asset:context this.ReduceInterval.Max
    data remove storage asset:temp Args

say a
