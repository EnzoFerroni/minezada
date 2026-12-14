# Tira o chapeu dos mobs carregados (inclusive os que ja tinham). Repete a cada 60 s.
hats remove @e[type=!player] all
schedule function minezada:chapeus_mobs 60s replace
