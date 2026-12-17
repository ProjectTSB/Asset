#> asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/throw_triangle
#
# 三角定規を前方へ投げる
#
# @within function asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/3.main

# 三角定規を召喚する (向きは水平)
    data modify storage api: Argument.ID set value 1225
    execute store result storage api: Argument.FieldOverride.UserID int 1 run scoreboard players get @s UserID
    data modify storage api: Argument.FieldOverride.Damage set value 45d
    data modify storage api: Argument.FieldOverride.AdditionalMPHeal set from storage api: PersistentArgument.AdditionalMPHeal
    execute positioned ~ ~1.2 ~ rotated ~ 0 run function api:object/summon

# 演出
    playsound entity.player.attack.sweep player @a ~ ~ ~ 0.6 0.8
