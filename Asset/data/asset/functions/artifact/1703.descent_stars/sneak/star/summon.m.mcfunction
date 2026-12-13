#> asset:artifact/1703.descent_stars/sneak/star/summon.m
#
# ずらした位置に星を召喚する
#
# @within function asset:artifact/1703.descent_stars/sneak/star/

# 星のダメージと範囲
    #調整用メモ：ダメージばらつきが大きい。ダメージ大きい代わりに発動頻度が低い
    data modify storage api: Argument.ID set value 1221
    execute store result storage api: Argument.FieldOverride.Damage double 1 run random value 10..330
    data modify storage api: Argument.FieldOverride.Radius set value 2.0d
# 空中で止まる時間
    execute store result storage api: Argument.FieldOverride.StartDelay int 1 run random value 5..30
# 所有者
    execute store result storage api: Argument.FieldOverride.UserID int 1 run scoreboard players get @s UserID
# 召喚
    $execute positioned ~$(X) ~ ~$(Z) run function api:object/summon
