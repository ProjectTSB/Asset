#> asset:artifact/1579.someone__thoughts_frames/keep_using_item/summon_bullet.m
#
# 拡散させた向きで弾を召喚する
#
# @within function asset:artifact/1579.someone__thoughts_frames/keep_using_item/summon_bullet

$execute rotated ~$(Yaw) ~$(Pitch) run function api:object/summon
