#> asset:artifact/1579.someone__thoughts_frames/keep_using_item/summon_bullet
#
# 召喚
#
# @within function asset:artifact/1579.someone__thoughts_frames/keep_using_item/3.main

# 拡散
    execute store result storage asset:temp Args.Yaw int 1 run random value -20..20
    execute store result storage asset:temp Args.Pitch int 1 run random value -10..10

# 弾の設定
    data modify storage api: Argument.ID set value 1220
    execute store result storage api: Argument.FieldOverride.Damage int 1 run random value 15..25
    execute store result storage api: Argument.FieldOverride.Color int 1 run random value 0..6
    data modify storage api: Argument.FieldOverride.AdditionalMPHeal set from storage api: PersistentArgument.AdditionalMPHeal
    execute store result storage api: Argument.FieldOverride.UserID int 1 run scoreboard players get @s UserID
# 命中時に付与する水耐性低下(Effect 441)の効果量と効果時間(tick)
    data modify storage api: Argument.FieldOverride.Effect set value {Amount:-0.15d,Duration:2}

# 召喚
    function asset:artifact/1579.someone__thoughts_frames/keep_using_item/summon_bullet.m with storage asset:temp Args

# リセット
    data remove storage asset:temp Args
