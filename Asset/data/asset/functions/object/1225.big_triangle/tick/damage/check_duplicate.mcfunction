#> asset:object/1225.big_triangle/tick/damage/check_duplicate
#
# まだ当たっていない敵にだけダメージを与える
#
# @within function asset:object/1225.big_triangle/tick/damage/

# 既にヒットしていなければダメージ
    function asset:object/call.m {method:"check_duplicate"}
    execute if predicate asset:object/0002.duplicate_hit_protection_mixin/is_first_hit run function api:damage/
