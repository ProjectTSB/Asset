#> asset:artifact/1703.descent_stars/sneak/1.trigger
#
# 指定したイベントタイミングで実行されるfunction
#
# @within tag/function asset:artifact/sneak/

# オフハンドにこの神器を持ってスニークし始めたら~/2.check_condition.mcfunctionを実行する
    execute if data storage asset:context id{offhand:1703} run function asset:artifact/1703.descent_stars/sneak/2.check_condition
