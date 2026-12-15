# Copia do Bubblellaneous 2.1.6 (bbfh, CC-BY-SA-4.0, github.com/bbfh-dev/bubblellaneous-pack), mudada pela Minezada:
# a altura do jogador e lida aqui, e nao mais a cada tick.
execute store result score @s bbln.player.pos_y run data get entity @s Pos[1]
scoreboard players operation y bbln.tmp = @s bbln.player.pos_y
scoreboard players operation y bbln.tmp -= @e[type=item_display,tag=--bbln.this,limit=1] bbln.player.pos_y
execute unless score y bbln.tmp matches -1..1 run return 0

data modify storage bubblellaneous tmp.compare set value {}
data modify storage bubblellaneous tmp.compare set from entity @e[type=item_display,tag=--bbln.this,limit=1] item.components."minecraft:custom_data".bubblellaneous.block_properties.owner
execute store success score success bbln.tmp run data modify storage bubblellaneous tmp.compare set from entity @s UUID
execute if score success bbln.tmp matches 0 run return 0

scoreboard players set limit bbln.tmp 24
scoreboard players set has_obsticle bbln.tmp 0
execute at @s facing entity @e[type=item_display,tag=--bbln.this,limit=1] feet run function bubblellaneous:block/motion_sensor/internal/raycast
execute if score has_obsticle bbln.tmp matches 1 run return 0

execute as @e[type=item_display,tag=--bbln.this,limit=1] at @s run function bubblellaneous:block/motion_sensor/trigger
