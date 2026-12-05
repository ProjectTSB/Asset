#> asset:object/1220.creative_paint_bullet/hit_entity/
#
# 継承先などから実行される処理
#
# @within asset:object/alias/1220/hit_entity

#> Private
# @private
    #declare score_holder $UserID
    #declare tag HitTarget

# UserID取得
    execute store result score $UserID Temporary run data get storage asset:context this.UserID

# 当たった敵を1体決める
    execute positioned ~-0.5 ~-0.5 ~-0.5 run tag @e[type=#lib:living_without_player,tag=Enemy,tag=!Uninterferable,dx=0,sort=nearest,limit=1] add HitTarget

# ダメージ (命中時に追加でMP回復)
    data modify storage api: Argument.Damage set from storage asset:context this.Damage
    data modify storage api: Argument.AttackType set value "Magic"
    data modify storage api: Argument.ElementType set value "Water"
    data modify storage api: Argument.AdditionalMPHeal set from storage asset:context this.AdditionalMPHeal
    execute as @a if score @s UserID = $UserID Temporary run function api:damage/modifier
    execute as @e[type=#lib:living_without_player,tag=HitTarget,distance=..4,limit=1] run function api:damage/
    function api:damage/reset

# 水耐性低下を付与
    execute as @e[type=#lib:living_without_player,tag=HitTarget,distance=..4,limit=1] run function asset:object/1220.creative_paint_bullet/hit_entity/give_effect

# 演出
    playsound entity.generic.splash neutral @a ~ ~ ~ 0.3 2 0

# リセット
    tag @e[type=#lib:living_without_player,tag=HitTarget,distance=..4] remove HitTarget
    scoreboard players reset $UserID Temporary

# 消滅
    function asset:object/call.m {method:"kill"}
