local L = locale ~= "zh" and locale ~= "zhr" and locale ~= "zht"
name = L and "Balatro Machine Reward Rewrite" or "小丑牌奖励修改"
author = "ShadniW"
version = "1.0.2"
description = L and "version: "..version.."\n"..
[[
For self use, Rewrite Balatro Machine Reward

Rewrite list:
low price animals to 2 seeds
cutgrass and twig to 2 twigs
cutstone and rope to 4 ices
cave banana       to 2 stone fruits
banana shake      to 1 tomato
2 gold nugget     to 1 dragon fruit
8 gold nugget     to 1 cave banana
gems              to 1 Icker Jar

early-quit punishment are replace to a poop and a rot

Remove record from loot table
]] or "当前版本： "..version.."\n"..
[[
自用，修改小丑牌的奖励

低分动物档位替换成 2 个种子
草和树枝档位替换成 2 个树枝
石砖和绳子档位替换成 4 个冰
洞穴香蕉档位替换成 2 个石果
香蕉奶昔档位替换成 1 个番茄
2 个金块档位替换成 1 个火龙果
8 个金块档位替换成 1 个洞穴香蕉
宝石档位替换成 1 个恶液罐

提前退出惩罚替换成 1 个腐烂物和 1 个粪肥

删除掉落的唱片
]]

api_version = 10 
client_only_mod = false
server_only_mod = true
all_clients_require_mod = false
dont_starve_compatible = false
dst_compatible = true
server_filter_tags = {"小丑牌修改"}
icon_atlas = "modicon.xml"
icon = "modicon.tex"
tags = {
    "Gameplay",
    "tweak",
    "item",
	"fun",
	"balance"
}
configuration_options = {
    {
        name = "drop_cards",
        label = L and "Drop Cards" or "是否掉落扑克牌",
        hover = L and "Drop cards / Never drop cards or records." or "掉落扑克牌 / 扑克牌和唱片都不掉",
        options = {
            {
                description = L and "Drop cards" or "掉落扑克牌",
                data = true,
            },
            {
                description = L and "Do not drop cards and records" or "扑克牌和唱片都不掉",
                data = false,
            },
        },
        default = true,
    },
}
