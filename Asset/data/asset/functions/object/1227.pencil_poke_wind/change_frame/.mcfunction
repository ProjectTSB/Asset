#> asset:object/1227.pencil_poke_wind/change_frame/
#
# Framesの末尾を取り出して両面に表示する
#
# @within function
#   asset:object/1227.pencil_poke_wind/init/
#   asset:object/1227.pencil_poke_wind/tick/

# 適用
    data modify storage asset:temp Args set from storage asset:context this.Frames[-1]
    function asset:object/1227.pencil_poke_wind/change_frame/.m with storage asset:temp Args
    data remove storage asset:context this.Frames[-1]
    data remove storage asset:temp Args
