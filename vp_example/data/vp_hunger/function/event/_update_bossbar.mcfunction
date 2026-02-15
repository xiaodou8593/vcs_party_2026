#vp_hunger:event/_update_bossbar
# 更新bossbar样式

execute store result bossbar vp_hunger:event max run scoreboard players get event_cd int
execute store result bossbar vp_hunger:event value run scoreboard players get event_timer int

execute if data storage vp_hunger:io {event_next:"supply"} run bossbar set vp_hunger:event color pink
execute if data storage vp_hunger:io {event_next:"hunger"} run bossbar set vp_hunger:event color green
execute if data storage vp_hunger:io {event_state:"supply"} run bossbar set vp_hunger:event color pink
execute if data storage vp_hunger:io {event_state:"hunger"} run bossbar set vp_hunger:event color green

execute if data storage vp_hunger:io {event_next:"supply"} run bossbar set vp_hunger:event name {"text":"下一次事件: 物资"}
execute if data storage vp_hunger:io {event_next:"hunger"} run bossbar set vp_hunger:event name {"text":"下一次事件: 饥饿"}
execute if data storage vp_hunger:io {event_state:"supply"} run bossbar set vp_hunger:event name {"text":"事件: 物资"}
execute if data storage vp_hunger:io {event_state:"hunger"} run bossbar set vp_hunger:event name {"text":"事件: 饥饿"}