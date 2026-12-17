#> asset:object/1226.poke_with_a_pencil/change_frame/.m
#
# 8体のtextを書き換える
#
# @within function asset:object/1226.poke_with_a_pencil/change_frame/

# 適用
    $data modify entity @s text set value '{"text":"$(Char)","font":"$(Font)"}'
    $execute on passengers run data modify entity @s text set value '{"text":"$(Char)","font":"$(Font)"}'
