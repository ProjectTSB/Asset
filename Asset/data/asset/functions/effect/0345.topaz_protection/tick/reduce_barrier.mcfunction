#> asset:effect/0345.topaz_protection/tick/reduce_barrier
#
#
#
# @within function asset:effect/0345.topaz_protection/tick/

# バリアを減らす
    data modify storage asset:temp Args.Fluc set from storage asset:context this.ReduceAmount
    function asset:effect/0345.topaz_protection/barrier/update.m with storage asset:temp Args

# リセット
    function asset:effect/0345.topaz_protection/init/
    data remove storage asset:temp Args
