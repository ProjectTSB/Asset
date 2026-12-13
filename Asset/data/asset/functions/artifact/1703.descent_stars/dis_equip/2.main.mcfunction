#> asset:artifact/1703.descent_stars/dis_equip/2.main
#
# オフハンドからこの神器がなくなったらバフを削除する
#
# @within function asset:artifact/1703.descent_stars/dis_equip/1.trigger

# バフ削除
    data modify storage api: Argument.ID set value 444
    function api:entity/mob/effect/remove/from_id
    function api:entity/mob/effect/reset
