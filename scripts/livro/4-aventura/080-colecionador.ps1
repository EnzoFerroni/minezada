@{ t = 'Colecionador'; g = 'Aventura'; icone = 'minecraft:diamond'; sub = 'Os itens mais raros do jogo'; m = @(
    @{ t = 'Montinho de diamante'; marco = $true; sub = 'Comece a juntar'; d = @(
        'Junte &e64 diamantes&r. Eles aparecem em baixo da terra, perto da lava. Segure a tecla &eao lado do 1&r enquanto quebra um bloco para minerar o veio inteiro (FTB Ultimine).'
        ''
        'Objetivo: 64 diamantes.'
    ); item = 'minecraft:diamond'; q = 64; p = 'minecraft:diamond_block'; n = 1 }
    @{ t = 'Netherite'; depois = 'Montinho de diamante'; marco = $true; sub = 'O metal mais forte'; d = @(
        'Os &erestos antigos&r ficam no fundo do Nether (cave na altura de lava). Derreta na fornalha para ter &esucata de netherite&r. Na mesa de trabalho, junte 4 sucatas com 4 lingotes de ouro e vire &elingote de netherite&r.'
        ''
        'Aperte &eR&r no lingote para ver a receita.'
        ''
        'Objetivo: 1 lingote de netherite.'
    ); item = 'minecraft:netherite_ingot' }
    @{ t = 'Totem'; depois = 'Montinho de diamante'; d = @(
        'O &etotem da imortalidade&r salva da morte uma vez, se estiver na mão. Vem dos &eevocadores&r, que moram nas mansões dos exploradores e em invasões.'
        ''
        'Objetivo: 1 totem da imortalidade.'
    ); item = 'minecraft:totem_of_undying' }
    @{ t = 'Tridente'; depois = 'Totem'; opcional = $true; d = @(
        'Os &eafogados&r que seguram um tridente às vezes o deixam cair. Ache-os em rios e no mar, à noite.'
        ''
        'Objetivo: 1 tridente.'
    ); item = 'minecraft:trident' }
    @{ t = 'Cabeça de dragão'; depois = 'Tridente'; opcional = $true; d = @(
        'Fica na frente (proa) dos navios das cidades do End. Quebre com a picareta ou com o que tiver.'
        ''
        'Objetivo: 1 cabeça de dragão.'
    ); item = 'minecraft:dragon_head' }
    @{ t = 'Estrela do Nether'; depois = 'Montinho de diamante'; d = @(
        'O prêmio do &eWither&r: ele solta uma ao morrer. Veja o capítulo &aCaçador de chefes&r.'
        ''
        'Objetivo: 1 estrela do Nether.'
    ); item = 'minecraft:nether_star' }
    @{ t = 'Sinalizador'; depois = 'Estrela do Nether'; marco = $true; sub = 'Efeitos para todos'; d = @(
        'O &esinalizador&r é feito com uma estrela do Nether, vidro e obsidiana (aperte &eR&r no item). Em cima de uma pirâmide de blocos de ferro, ouro, esmeralda ou diamante, ele dá efeitos bons para quem está perto.'
        ''
        'Objetivo: 1 sinalizador.'
    ); item = 'minecraft:beacon' }
    @{ t = 'Catálogo de itens'; mod = @('completionists-index'); depois = 'Montinho de diamante'; sub = 'Completionist''s Index'; d = @(
        'O &ecatálogo&r mostra todos os itens do jogo e dos mods, separados por mod, com uma barra de quanto você já pegou.'
        ''
        'Abra pelo &ebotão no inventário&r ou no &emenu de pausa&r. Tem busca.'
        ''
        'Quando abrir o catálogo, clique em &aConcluir&r.'
    ) }
) }
