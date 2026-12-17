#> asset:object/1226.poke_with_a_pencil/change_frame/
#
# Framesの末尾を取り出して全ての面に表示する
#
# @within function
#   asset:object/1226.poke_with_a_pencil/init/
#   asset:object/1226.poke_with_a_pencil/tick/

# 残りが無ければ何もしない
    execute unless data storage asset:context this.Frames[0] run return fail
# 適用
    data modify storage asset:temp Args set from storage asset:context this.Frames[-1]
    function asset:object/1226.poke_with_a_pencil/change_frame/.m with storage asset:temp Args
    data remove storage asset:context this.Frames[-1]
    data remove storage asset:temp Args
