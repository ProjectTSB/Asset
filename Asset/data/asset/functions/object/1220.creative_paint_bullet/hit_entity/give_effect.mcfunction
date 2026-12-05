#> asset:object/1220.creative_paint_bullet/hit_entity/give_effect
#
# 命中した敵に水耐性低下(Effect 441)を付与する
#
# @within function asset:object/1220.creative_paint_bullet/hit_entity/

# 付与
    data modify storage api: Argument.ID set value 441
    data modify storage api: Argument.Duration set from storage asset:context this.Effect.Duration
    data modify storage api: Argument.FieldOverride.Amount set from storage asset:context this.Effect.Amount
    function api:entity/mob/effect/give
    function api:entity/mob/effect/reset
