#> asset:object/1161.ice_brand_arts/pick/
#
# 右クリックしたプレイヤーに神器を渡して消える
#
# @within function asset:object/1161.ice_brand_arts/tick/

# 神器を渡す
    data modify storage api: Argument.ID set from storage asset:context this.Model
    execute on target run function api:artifact/give/from_id
    execute on target at @s run playsound item.trident.hit player @a ~ ~ ~ 1 1.5
# 本体ごと消す
    execute on vehicle run kill @s
