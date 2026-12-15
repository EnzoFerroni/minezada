# Tira o chapeu dos mobs carregados uma vez, ao abrir o servidor (mob novo ja nasce sem: spawn_chance 0).
# Sem repetir: varrer todos os mobs a cada 60 s travava o servidor com varios jogadores.
hats remove @e[type=!player] all
