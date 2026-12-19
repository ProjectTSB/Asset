#> asset:effect/0345.topaz_protection/re-given/
#
# Effectが上書きされた時の処理
#
# @within function asset:effect/0345.topaz_protection/_/re-given

# バリアの値増やす
    data modify storage asset:temp Args.Add set from storage asset:context this.Barrier
    function asset:effect/0345.topaz_protection/barrier/update.m with storage asset:temp Args
    data remove storage asset:temp Args
