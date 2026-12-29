#> asset:effect/0345.topaz_protection/tick/reduce_barrier
#
#
#
# @within function asset:effect/0345.topaz_protection/tick/

# バリアを減らす
    execute store result score $E345.Fluc Temporary run data get storage asset:context this.ReduceAmount 100
    function asset:effect/0345.topaz_protection/barrier/update

# リセット
    function asset:effect/0345.topaz_protection/init/
