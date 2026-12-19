#> asset:effect/0345.topaz_protection/re-given/
#
# Effectが上書きされた時の処理
#
# @within function asset:effect/0345.topaz_protection/_/re-given

# バリアを増やし、減少までの時間をリセット
    function asset:effect/0345.topaz_protection/init/
    execute store result score $E345.Fluc Temporary run data get storage asset:context this.Barrier 100
    function asset:effect/0345.topaz_protection/barrier/update
