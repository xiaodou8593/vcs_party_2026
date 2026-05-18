## 非玩家实体(npen)执行获取 UUID 字符串，玩家执行获取名称。
data modify storage _ raw set value {"selector":"@s"}
item replace entity 0-0-0-0-3 contents with oak_sign
item modify entity 0-0-0-0-3 contents vdc:nbtool/interpret
data modify storage _ selector set from entity 0-0-0-0-3 item.components."minecraft:custom_name".insertion