scoreboard players operation @s bz_rjob = #o bz_rjob
scoreboard players set @s bz_rsteps 16
execute at @s align xyz run tp @s ~0.5 ~ ~0.5
execute if score #yaw bz_rjob matches -45..44 run scoreboard players set @s bz_rdir 0
execute if score #yaw bz_rjob matches 45..134 run scoreboard players set @s bz_rdir 1
execute if score #yaw bz_rjob matches 135.. run scoreboard players set @s bz_rdir 2
execute if score #yaw bz_rjob matches ..-136 run scoreboard players set @s bz_rdir 2
execute if score #yaw bz_rjob matches -135..-46 run scoreboard players set @s bz_rdir 3
