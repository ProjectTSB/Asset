#> asset:object/1226.poke_with_a_pencil/register
#
# Objectのデータを指定
#
# @within function asset:object/alias/1226/register

# 継承(オプション)
    # data modify storage asset:object Extends append value
    # function asset:object/extends
# 他のObjectに継承されることを許可するか (boolean) (オプション)
    # data modify storage asset:object ExtendsSafe set value
# 継承されることを前提とした、抽象的なObjectであるかどうか(boolean)
    data modify storage asset:object IsAbstract set value false
# Tickするかどうか(boolean) (オプション)
    # data modify storage asset:object IsTicking set value

# ID (int)
    data modify storage asset:object ID set value 1226
# フィールド(オプション)
    # 表示する文字とフォント(末尾の要素から順に表示)
    data modify storage asset:object Field.Frames set value [{Char:"3",Font:"object/1226"},{Char:"2",Font:"object/1226"},{Char:"1",Font:"object/1226"},{Char:"0",Font:"object/1226"}]
