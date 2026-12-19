#> asset:effect/0345.topaz_protection/_/tick
#
# Effectが発動している間毎tick実行されるfunction
#
# @within tag/function asset:effect/tick

execute if data storage asset:context {id:345} run function asset:effect/0345.topaz_protection/tick/