#> asset:artifact/1703.descent_stars/dis_equip/1.trigger
#
# 装備を外した時に外した部位にのみのidが入った状態でトリガーされる
#
# @within tag/function asset:artifact/dis_equip

execute if data storage asset:context id{offhand:1703} run function asset:artifact/1703.descent_stars/dis_equip/2.main
