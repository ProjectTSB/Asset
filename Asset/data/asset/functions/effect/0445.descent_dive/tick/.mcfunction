#> asset:effect/0445.descent_dive/tick/
#
# Effectのtick処理
#
# @within function asset:effect/0445.descent_dive/_/tick

# 着地していたら何もしない
    function api:data_get/on_ground
    execute if data storage api: {OnGround:1b} run return fail

# 演出
    particle firework ~ ~1 ~ 0.4 0.4 0.4 0.05 2 normal @a

# 真下へ力を足す
    data modify storage lib: Argument.Vector set value [0d,0d,0d]
    data modify storage lib: Argument.Vector[1] set from storage asset:context this.VectorY
    function lib:motion/xyz
