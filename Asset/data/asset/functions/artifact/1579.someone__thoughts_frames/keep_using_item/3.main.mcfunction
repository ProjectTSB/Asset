#> asset:artifact/1579.someone__thoughts_frames/keep_using_item/3.main
#
# 神器のメイン処理部
#
# @within function asset:artifact/1579.someone__thoughts_frames/keep_using_item/2.check_condition

# 基本的な使用時の処理(MP消費や使用回数の処理など)を行う
    function asset:artifact/common/use/mainhand

# ここから先は神器側の効果の処理を書く

# 演出
    execute anchored eyes positioned ^ ^ ^0.5 run playsound minecraft:item.glow_ink_sac.use player @a ~ ~ ~ 0.2 0.8
    execute if predicate lib:random_pass_per/2 run playsound minecraft:entity.allay.item_given player @a ~ ~ ~ 2 1.3
    execute if predicate lib:random_pass_per/2 run playsound minecraft:entity.allay.item_taken player @a ~ ~ ~ 1 1.1
    execute if predicate lib:random_pass_per/10 run playsound minecraft:entity.allay.item_thrown player @a ~ ~ ~ 1 1

# 弾を発射
    execute anchored eyes positioned ^ ^-0.2 ^0.8 positioned ~ ~-0.2 ~ run function asset:artifact/1579.someone__thoughts_frames/keep_using_item/summon_bullet
