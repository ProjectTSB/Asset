#> asset:object/1221.perish_star/summon/
#
# Object召喚処理の呼び出し時に実行されるfunction
#
# @within asset:object/alias/1221/summon

# 真下を向いた光る星を召喚する
    summon text_display ~ ~ ~ {Tags:["ObjectInit"],Rotation:[0f,90f],billboard:"center",alignment:"center",background:0,brightness:{sky:15,block:15},teleport_duration:1,text:'{"text":"✦","color":"#FFF4C2"}',transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.2f,1.2f,1.2f],translation:[0f,-0.15f,0f]}}
