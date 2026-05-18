kill 00000000-0000-0000-0000-00000000000a
execute in overworld run summon item_display -5 -46.5 1 {Tags: ["scale"], UUID: [I; 0, 0, 0, 10], item: {id: "stone", count: 1, components: {"minecraft:item_model": "gc:scale_stick"}}, Rotation: [0.0f, 0.0f], transformation: [1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.126f], interpolation_duration: 1}
kill 00000000-0000-0000-0000-00000000000b
execute in overworld at 00000000-0000-0000-0000-00000000000a run summon item_display ^ ^ ^6 {Tags: ["scale_left_plate"], UUID: [I; 0, 0, 0, 11], item: {id: "stone", count: 1, components: {"minecraft:item_model": "gc:plate"}}, Rotation: [0.0f, 0.0f], transformation: [1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, -1.9f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.6f], teleport_duration: 1}
kill 00000000-0000-0000-0000-00000000000c
execute in overworld at 00000000-0000-0000-0000-00000000000a run summon item_display ^ ^ ^-6 {Tags: ["scale_right_plate"], UUID: [I; 0, 0, 0, 12], item: {id: "stone", count: 1, components: {"minecraft:item_model": "gc:plate"}}, Rotation: [0.0f, 0.0f], transformation: [1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, -1.9f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.6f], teleport_duration: 1}
kill 00000000-0000-0000-0001-000000000000
execute in overworld at 00000000-0000-0000-0000-00000000000a run summon text_display ^ ^ ^6 {Tags: ["scale_left_text"], UUID: [I; 0, 0, 65536, 0], text: {storage: "gc:data", nbt: "text.scale_left", interpret: true}, background: 0, Rotation: [-90.0f, 0.0f], transformation: [1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, -1.2f, 0.0f, 0.0f, 1.0f, 0.5f, 0.0f, 0.0f, 0.0f, 0.25f], teleport_duration: 1}
kill 00000000-0000-0000-0001-000000000001
execute in overworld at 00000000-0000-0000-0000-00000000000a run summon text_display ^ ^ ^-6 {Tags: ["scale_right_text"], UUID: [I; 0, 0, 65536, 1], text: {storage: "gc:data", nbt: "text.scale_right", interpret: true}, background: 0, Rotation: [-90.0f, 0.0f], transformation: [1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, -1.2f, 0.0f, 0.0f, 1.0f, 0.5f, 0.0f, 0.0f, 0.0f, 0.25f], teleport_duration: 1}
scoreboard players set angle gc 0
scoreboard players set vel gc 0
