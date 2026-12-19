#> asset:effect/0345.topaz_protection/re-given/
#
# Effectが上書きされた時の処理
#
# @within function asset:effect/0345.topaz_protection/_/re-given

# バリアを増やし、減少までの時間をリセット
    function asset:effect/0345.topaz_protection/init/
    data modify storage asset:temp Args.Fluc set from storage asset:context this.Barrier
    function asset:effect/0345.topaz_protection/barrier/update.m with storage asset:temp Args
    data remove storage asset:temp Args
