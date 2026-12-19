#> asset:effect/0345.topaz_protection/barrier/break
#
#
#
# @within function
#   asset:effect/0345.topaz_protection/barrier/add
#   asset:effect/0345.topaz_protection/barrier/update
#   lib:score_to_health_wrapper/core/absorb_damage/call_wiped_callback.m

# このエフェクトを解除
    data modify storage api: Argument.ID set value 345
    function api:entity/mob/effect/remove/from_id
    function api:entity/mob/effect/reset
