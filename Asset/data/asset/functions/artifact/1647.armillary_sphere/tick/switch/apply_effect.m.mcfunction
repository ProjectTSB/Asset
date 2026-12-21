#> asset:artifact/1647.armillary_sphere/tick/switch/apply_effect.m
#
#
#
# @within
#   function asset:artifact/1647.armillary_sphere/tick/switch/next
#   function asset:artifact/1647.armillary_sphere/tick/switch/prev

# Effectをクリアしてから賦与
    data modify storage api: Argument.ID set value 422
    function api:entity/mob/effect/remove/from_id
    function api:entity/mob/effect/reset

    data modify storage api: Argument.ID set value 423
    function api:entity/mob/effect/remove/from_id
    function api:entity/mob/effect/reset

    data modify storage api: Argument.ID set value 424
    function api:entity/mob/effect/remove/from_id
    function api:entity/mob/effect/reset

    $data modify storage api: Argument.ID set value $(ID)
    function api:entity/mob/effect/give
