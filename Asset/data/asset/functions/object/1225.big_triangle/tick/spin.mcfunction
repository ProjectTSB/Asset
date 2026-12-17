#> asset:object/1225.big_triangle/tick/spin
#
# 4tick周期で90度ずつ回す
#
# @within function asset:object/1225.big_triangle/tick/

#> Private
# @private
    #declare score_holder $1225.Spin

# 周期内の位置
    scoreboard players operation $1225.Spin Temporary = @s General.Object.Tick
    scoreboard players operation $1225.Spin Temporary %= $4 Const

# 1tickかけて次の角度へ補間する
    data modify entity @s start_interpolation set value 0
    data modify entity @s interpolation_duration set value 1
    execute if score $1225.Spin Temporary matches 0 run data modify entity @s transformation.left_rotation set value [0f,0f,0f,1f]
    execute if score $1225.Spin Temporary matches 1 run data modify entity @s transformation.left_rotation set value [0f,0.7071f,0f,0.7071f]
    execute if score $1225.Spin Temporary matches 2 run data modify entity @s transformation.left_rotation set value [0f,1f,0f,0f]
    execute if score $1225.Spin Temporary matches 3 run data modify entity @s transformation.left_rotation set value [0f,0.7071f,0f,-0.7071f]

# sfx
    execute if score $1225.Spin Temporary matches 3 run playsound minecraft:entity.witch.throw neutral @a ~ ~ ~ 0.6 0.8
    
# リセット
    scoreboard players reset $1225.Spin Temporary
