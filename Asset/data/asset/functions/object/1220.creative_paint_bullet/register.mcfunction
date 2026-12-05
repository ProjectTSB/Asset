#> asset:object/1220.creative_paint_bullet/register
#
# Objectのデータを指定
#
# @within function asset:object/alias/1220/register

# 継承(オプション)
    data modify storage asset:object Extends append value 1
    function asset:object/extends
# 他のObjectに継承されることを許可するか (boolean) (オプション)
    # data modify storage asset:object ExtendsSafe set value
# 継承されることを前提とした、抽象的なObjectであるかどうか(boolean)
    data modify storage asset:object IsAbstract set value false
# Tickするかどうか(boolean) (オプション)
    # data modify storage asset:object IsTicking set value

# ID (int)
    data modify storage asset:object ID set value 1220
# フィールド(オプション)
    # 1tickに進む回数 (MovePerStep × Speed = 1.5m/tick)
    data modify storage asset:object Field.Speed set value 3
    # 進める回数 (MovePerStep × Range = 15m)
    data modify storage asset:object Field.Range set value 30
    data modify storage asset:object Field.MovePerStep set value 0.5d
    data modify storage asset:object Field.Damage set value 1
    data modify storage asset:object Field.AdditionalMPHeal set value 0.0d
    # 弾の色 (0:赤 1:橙 2:黄 3:緑 4:水色 5:青 6:紫)
    data modify storage asset:object Field.Color set value 0
    # 命中時に付与するEffect 441の効果量と効果時間
    data modify storage asset:object Field.Effect set value {Amount:0.0d,Duration:1}
    data modify storage asset:object Field.UserID set value -1
