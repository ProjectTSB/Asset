#> asset:object/1225.big_triangle/tick/damage/
#
# 箱に触れた敵へダメージを与える
#
# @within function asset:object/1225.big_triangle/tick/

#> Private
# @private
    #declare score_holder $UserID

# ダメージ
    data modify storage api: Argument.Damage set from storage asset:context this.Damage
    data modify storage api: Argument.AttackType set value "Physical"
    data modify storage api: Argument.ElementType set value "None"
    data modify storage api: Argument.AdditionalMPHeal set from storage asset:context this.AdditionalMPHeal
    execute store result score $UserID Temporary run data get storage asset:context this.UserID
    execute as @a[distance=..48] if score @s UserID = $UserID Temporary run function api:damage/modifier
    execute as @e[type=#lib:living_without_player,tag=Enemy,tag=!Uninterferable,dx=1,dy=1,dz=1] run function asset:object/1225.big_triangle/tick/damage/check_duplicate
    function api:damage/reset

# リセット
    scoreboard players reset $UserID Temporary
