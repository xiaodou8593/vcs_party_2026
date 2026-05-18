#只在开局给一次
give @s carrot_on_a_stick[custom_data={cardtype:1},item_model="dictator",item_name={"color":"dark_purple","text":"--独裁者--"},lore=['\u00a7f获胜条件：在五天之内\u00a7l独自\u00a7f获得最多的票数','\u00a7f提示：\u00a7d[弄臣]\u00a7r\u00a7f是你最好的盟友！请防止你的意图被其他人发现','\u00a7f被以下牌克制：\u00a76[革命家]\u00a78[暗杀者]\u00a7a[神职者]']]

give @s carrot_on_a_stick[custom_data={cardtype:2},item_model="jester",item_name={"color":"light_purple","text":"--弄臣--"},lore=['\u00a7f获胜条件：\u00a75[独裁者]\u00a7f胜利','\u00a7f提示：尽可能多的把票投给你所辅佐的\u00a75[独裁者]\u00a7f吧！','\u00a7f被以下牌克制：无']]

give @s carrot_on_a_stick[custom_data={cardtype:3},item_model="revolutionist",item_name={"color":"gold","text":"--革命家--"},lore=['\u00a7f获胜条件：票数倒一的\u00a76[革命家]\u00a7f和票数倒二的\u00a76[革命家]','\u00a7f同时存在一位或以上','\u00a7f提示：请与其他\u00a76[革命家]\u00a7f通力合作夺取胜利果实！','\u00a7f\u00a7l注意\u00a7f，没有票的\u00a76[革命家]\u00a7f不算入排名！','\u00a7f被以下牌克制：\u00a78[暗杀者]\u00a7a[神职者]']]

give @s carrot_on_a_stick[custom_data={cardtype:4},item_model="noble",item_name={"color":"aqua","text":"--贵族--"},lore=['\u00a7f获胜条件：完成任意一条即可获胜:','\u00a7f(a)票数第二和拥有票数(但不是第二)的\u00a7b[贵族]','\u00a7f同时存在一位或以上','\u00a7f(b)\u00a78[暗杀者]\u00a7f胜利','\u00a7f提示：请与其他\u00a7b[贵族]\u00a7f合作胜利；\u00a7o但是当计划被打乱，','\u00a7f\u00a7o支持\u00a78[暗杀者]\u00a7f\u00a7o似乎也是一个不错的选择','\u00a7f被以下牌克制：\u00a75[独裁者]\u00a76[革命家]\u00a7a[神职者]']]

give @s carrot_on_a_stick[custom_data={cardtype:5},item_model="assassin",item_name={"color":"dark_gray","text":"--暗杀者--"},lore=['\u00a7f获胜条件：当\u00a75[独裁者]\u00a76[革命家]\u00a7a[神职者]\u00a7f任一方获胜','\u00a7f而\u00a78[暗杀者]\u00a7f票数为0时，\u00a78[暗杀者]\u00a7f取代他们获胜','\u00a7f提示：只有藏好自己的意图才能在最终时刻出其不意','\u00a7f必要时可以寻求\u00a7b[贵族]\u00a7f的援助','\u00a7f被以下牌克制：无']]

give @s carrot_on_a_stick[custom_data={cardtype:6},item_model="clergy",item_name={"color":"green","text":"--神职者--"},lore=['\u00a7f获胜条件：场上\u00a7l所有人','\u00a7f票数差小于等于一(包括0票的人)','\u00a7f提示：\u00a7l难度较高\u00a7f，','\u00a7f如果你是一个能掌控平衡的人就来试试这个吧！','\u00a7f被以下牌克制：\u00a78[暗杀者]']]

give @s carrot_on_a_stick[custom_data={cardtype:7},item_model="crowd",item_name={"color":"#8a5e06","text":"--民众--"},lore=['\u00a7f获胜条件：达成任意一条即可获胜：',{"color":"white","text":"(a)场上所有人均为","italic": false,"extra": [{"text": "[民众]","color": "#8a5e06"}]},'\u00a7f(b)没有任何其他一方达成胜利条件','\u00a7f提示：不处于权力争夺体系内，','\u00a7f只需阻止他人胜利即可','\u00a7f来闷声发大财吧！','\u00a7f被以下牌克制：无']]