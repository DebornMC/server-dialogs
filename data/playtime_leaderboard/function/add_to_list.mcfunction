
data modify storage top10:playtime top10 append value {name:"",score:0}
execute store result storage top10:playtime top10[-1].score int 1 run scoreboard players get @s hc_playTime

# get name
summon item_display ~ ~ ~ {UUID:[I;-1784235150,-1232582520,-1251945774,-397676394]}
loot replace entity 95a6bb72-b688-4888-b560-d2d2e84bf096 container.0 loot playtime_leaderboard:fill_player_head
data modify storage top10:playtime top10[-1].name set from entity 95a6bb72-b688-4888-b560-d2d2e84bf096 item.components."minecraft:profile".name
kill 95a6bb72-b688-4888-b560-d2d2e84bf096

# cleanup
scoreboard players set @s hc_temp -1