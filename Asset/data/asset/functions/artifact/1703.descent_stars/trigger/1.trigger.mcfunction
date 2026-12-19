#> asset:artifact/1703.descent_stars/trigger/1.trigger
#
# 指定したイベントタイミングで実行されるfunction
#
# @within tag/function asset:artifact/attack

# オフハンドにこの神器があれば~/2.check_condition.mcfunctionを実行する
    execute if data storage asset:context id{offhand:1703} run function asset:artifact/1703.descent_stars/trigger/2.check_condition
