#> asset:object/1221.perish_star/kill/damage.m
#
# 所有者の補正で半径内の敵にダメージを与える
#
# @within function asset:object/1221.perish_star/kill/

#> Private
# @private
    #declare score_holder $UserID
    #declare score_holder $HasOwner

# 補正してダメージを与える
    data modify storage api: Argument.Damage set from storage asset:context this.Damage
    data modify storage api: Argument.AttackType set value "Physical"
    data modify storage api: Argument.ElementType set value "None"
    $execute as @p[distance=..128,scores={UserID=$(UserID)}] run function api:damage/modifier
    function api:damage/single_damage_session/open
    $execute as @e[type=#lib:living_without_player,tag=Enemy,tag=!Uninterferable,distance=..$(Radius)] run function api:damage/
    function api:damage/single_damage_session/close
    function api:damage/reset
