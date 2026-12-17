#> asset:object/1227.pencil_poke_wind/summon/.m
#
# 突きの軸に垂直な両面の円 (表と裏の2体) を召喚する
#
# @within function asset:object/1227.pencil_poke_wind/summon/

# 元となるEntityを召喚する
    $summon text_display ~ ~ ~ {Tags:["ObjectInit"],Rotation:$(Rotation),alignment:"center",background:0,text_opacity:127b,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.6875f,0f],scale:[2.5f,2.5f,1f]},Passengers:[{id:"minecraft:text_display",Rotation:$(Rotation),alignment:"center",background:0,text_opacity:127b,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,1f,0f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.6875f,0f],scale:[2.5f,2.5f,1f]}}]}
