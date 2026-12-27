scoreboard objectives add bz_ret dummy
team add bz_chinos
scoreboard objectives add bz_due dummy
scoreboard objectives add bz_stock dummy
scoreboard objectives add bz_t3 dummy
scoreboard objectives add bz_g1 dummy
scoreboard objectives add bz_g2 dummy
scoreboard objectives add bz_g3 dummy
scoreboard objectives add bz_g4 dummy
scoreboard objectives add bz_g5 dummy
scoreboard objectives add bz_tel dummy
scoreboard objectives add bz_pant dummy
scoreboard objectives add bz_est dummy
scoreboard players add #c1 bz_est 0
scoreboard players add #c2 bz_est 0
scoreboard players add #c3 bz_est 0
scoreboard players add #c4 bz_est 0
scoreboard players add #c5 bz_est 0
scoreboard objectives add bz_cd dummy
scoreboard objectives add bz_atasco dummy
scoreboard objectives add bz_fum dummy
scoreboard objectives add bz_prog dummy
scoreboard objectives add bz_fmuerte deathCount
scoreboard objectives add bz_wa trigger
scoreboard players set #2 bz_fum 2
scoreboard players set #20 bz_wa 20
bossbar add bazarchino:tiempo {"text":"TIEMPO"}
bossbar set bazarchino:tiempo max 60
bossbar set bazarchino:tiempo color red
bossbar set bazarchino:tiempo visible false
recipe give @a bazarchino:mesa
recipe give @a bazarchino:phone
scoreboard objectives add bz_p dummy
scoreboard objectives add bz_n dummy
scoreboard objectives add bz_que dummy
scoreboard objectives add bz_cant dummy
scoreboard objectives add bz_motivo dummy
scoreboard objectives add bz_vid dummy
scoreboard objectives add bz_t dummy
scoreboard objectives add bz_a dummy
scoreboard objectives add bz_muerte deathCount
schedule function bazarchino:aparecer 1200s replace
scoreboard objectives add bz_r dummy
schedule function bazarchino:gato 60s replace
scoreboard objectives add bz_tirar minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add bz_id dummy
scoreboard objectives add bz_vida dummy

scoreboard objectives add bz_pcd dummy
scoreboard objectives add bz_giro dummy
scoreboard objectives add bz_x dummy
scoreboard objectives add bz_z dummy
scoreboard objectives add bz_px dummy
scoreboard objectives add bz_pz dummy
scoreboard objectives add bz_mov dummy
scoreboard objectives add bz_fase dummy
scoreboard objectives add bz_frame dummy
scoreboard objectives add bz_cid dummy
scoreboard objectives add bz_ir dummy
scoreboard objectives add bz_dia dummy
scoreboard objectives add bz_ver dummy
scoreboard players add #ver bz_ver 1
recipe give @a bazarchino:plastico
recipe give @a bazarchino:baggie
recipe give @a bazarchino:packing_table
scoreboard objectives add bz_grow dummy
recipe give @a bazarchino:bolsa
recipe give @a bazarchino:tierra
recipe give @a bazarchino:maceta
recipe give @a bazarchino:stand
recipe give @a bazarchino:lampara

scoreboard objectives add bz_ccd dummy
scoreboard objectives add bz_deuda dummy
scoreboard objectives add bz_sped dummy
scoreboard objectives add bz_slisto dummy
scoreboard objectives add bz_stim dummy
scoreboard players set #10 bz_wa 10
recipe give @a bazarchino:stash
scoreboard objectives add bz_cdeuda dummy
scoreboard objectives add bz_cped dummy
scoreboard objectives add bz_clisto dummy
scoreboard objectives add bz_ctim dummy
recipe give @a bazarchino:cooking_table
recipe give @a bazarchino:gasolina
recipe give @a bazarchino:speedgrow
scoreboard objectives add bz_rob trigger
scoreboard objectives add bz_rjob dummy
scoreboard objectives add bz_rsteps dummy
scoreboard objectives add bz_rdir dummy
function bazarchino:cartel/load
function bazarchino:slot/load
