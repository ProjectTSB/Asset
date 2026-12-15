#> asset:artifact/1647.armillary_sphere/use/1.trigger
#
#
#
# @within tag/function asset:artifact/click.carrot_on_a_stick

# storage asset:idの%slot%に装備している神器のIDが入っているので比較し、~/2.check_condition.mcfunctionを実行する
    execute if data storage asset:context id{mainhand:1647} run function asset:artifact/1647.armillary_sphere/use/2.check_condition
