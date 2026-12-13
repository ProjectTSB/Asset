#> asset:object/1221.perish_star/register
#
# Objectのデータを指定
#
# @within function asset:object/alias/1221/register

# 継承(オプション)
    data modify storage asset:object Extends append value 1
    function asset:object/extends
# 他のモブに継承されることを許可するか (boolean) (オプション)
    # data modify storage asset:object ExtendsSafe set value
# 継承されることを前提とした、抽象的なオブジェクトであるかどうか(boolean)
    data modify storage asset:object IsAbstract set value false

# ID (int)
    data modify storage asset:object ID set value 1221
# フィールド(オプション)
    # 1tickに進むステップ数 (1ステップ0.5m、1.5m/tick)
        data modify storage asset:object Field.Speed set value 2
    # 最大ステップ数 (40m)
        data modify storage asset:object Field.Range set value 80
    # 空中で止まる時間 (tick)
        data modify storage asset:object Field.StartDelay set value 1
    # ダメージ
        data modify storage asset:object Field.Damage set value 1.0d
    # 範囲攻撃の半径 (m)
        data modify storage asset:object Field.Radius set value 1.0d
    # 所有者のUserID
        data modify storage asset:object Field.UserID set value -1
