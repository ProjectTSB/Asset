#> asset:artifact/1712.sky_boots/trigger/3.main
#
# 神器のメイン処理部
#
# @within function asset:artifact/1712.sky_boots/trigger/2.check_condition

# 基本的な使用時の処理(MP消費や使用回数の処理など)を行う
    function asset:artifact/common/use/feet

# ここから先は神器側の効果の処理を書く

# 演出
    particle cloud ~ ~0.15 ~ 0.3 0.05 0.3 0.1 20 normal @a
    particle dust 0.2 0.7 1 1 ~ ~0.15 ~ 0.4 0.1 0.4 0 20 normal @a
    playsound disabled_sounds:item.armor.equip_elytra player @a ~ ~ ~ 0.7 0.8
    playsound entity.ender_dragon.flap player @a ~ ~ ~ 1 0.7
