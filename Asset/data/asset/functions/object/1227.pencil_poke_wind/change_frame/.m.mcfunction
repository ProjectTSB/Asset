#> asset:object/1227.pencil_poke_wind/change_frame/.m
#
# 2体のtextを書き換える
#
# @within function asset:object/1227.pencil_poke_wind/change_frame/

# 適用
# 後ろの空白は、画像の左の余白で右に寄る分を戻すためのもの (幅 = 1 + 左の透明な列数)
    $data modify entity @s text set value '[{"text":"$(Char)","font":"$(Font)"},{"text":"\\u0001","font":"space"}]'
    $execute on passengers run data modify entity @s text set value '[{"text":"$(Char)","font":"$(Font)"},{"text":"\\u0001","font":"space"}]'
