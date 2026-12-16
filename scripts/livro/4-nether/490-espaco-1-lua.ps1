@{ t = 'Espaço 1: Lua'; g = 'Era do Nether'; era = 4; icone = 'ad_astra:tier_1_rocket'; sub = 'Energia, aço, foguete e a viagem à Lua'; m = @(
    @{ t = 'Rumo ao espaço'; id = 'Espaço > Rumo ao espaço'; marco = $true; depois = ''; sub = 'Ad Astra'; d = @(
        'O &eAd Astra&r leva você ao espaço seguindo este caminho: &benergia&r, chapas, &eaço&r, combustível, &efoguete&r e Lua. Os itens aparecem em inglês; aperte &eR&r no JEI para ver receitas.'
        ''
        'Missões com "Giselle Addon" no subtítulo são opcionais. Pegue o livro-guia &eAstrodux&r no prêmio e clique direito com ele na mão para abrir.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Gerador a carvão'; id = 'Espaço > Gerador a carvão'; marco = $true; item = 'ad_astra:coal_generator'; depois = 'Rumo ao espaço'; sub = 'Energia'; d = @(
        'As máquinas do Ad Astra gastam &benergia&r. O jeito mais simples de gerar é o &egerador a carvão&r (Coal Generator).'
        ''
        'Ponha carvão ou madeira dentro dele e encoste o gerador na máquina. Confira a barra de energia na tela dela e aperte &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: fazer o gerador a carvão.'
    ) }
    @{ t = 'Compressor'; id = 'Espaço > Compressor'; item = 'ad_astra:compressor'; depois = 'Gerador a carvão'; d = @(
        'O &ecompressor&r (Compressor) transforma lingotes e blocos em &echapas&r, usadas em quase tudo do foguete. Ligue ao gerador e aperte &eR&r no JEI para ver a receita.'
        ''
        'Depois, ponha &elingotes de ferro&r nele para fazer &echapas de ferro&r (Iron Plate), ou um bloco de ferro para 9 de uma vez. Faça 8 chapas para o próximo passo.'
        ''
        'Objetivo: fazer o compressor.'
    ) }
    @{ t = 'Alto-forno etriônico'; id = 'Espaço > Alto-forno etriônico'; item = 'ad_astra:etrionic_blast_furnace'; depois = 'Compressor'; d = @(
        'O &ealto-forno etriônico&r (Etrionic Blast Furnace) é um alto-forno com 4 espaços que gasta &benergia&r. É nele que se faz o &eaço&r.'
        ''
        'A receita pede chapas de ferro, um alto-forno e redstone. Aperte &eR&r no JEI para ver.'
        ''
        'Objetivo: fazer o alto-forno etriônico.'
    ) }
    @{ t = 'Aço'; id = 'Espaço > Aço'; item = 'ad_astra:steel_ingot'; q = 8; depois = 'Alto-forno etriônico'; d = @(
        'O alto-forno etriônico tem dois modos na tela: &eBlasting&r (derrete) e &eAlloying&r (liga dois materiais).'
        ''
        'Ligue a máquina na &benergia&r e troque para &eAlloying&r. Ponha &e1 lingote de ferro&r e &e1 carvão&r para sair 1 &elingote de aço&r.'
        ''
        'Objetivo: 8 lingotes de aço.'
    ) }
    @{ t = 'Petróleo'; id = 'Espaço > Petróleo'; item = 'ad_astra:oil_bucket'; depois = 'Aço'; d = @(
        'O &epetróleo&r jorra em &epoços de petróleo&r (oil wells) em cima do oceano. Use um balde vazio nele para coletar.'
        ''
        'Ele não se renova e cada viagem gasta bastante. Junte pelo menos 6 baldes: 3 para ir e 3 para voltar.'
        ''
        'Objetivo: encher um balde de petróleo.'
    ) }
    @{ t = 'Refinaria'; id = 'Espaço > Refinaria'; item = 'ad_astra:fuel_refinery'; depois = 'Petróleo'; d = @(
        'A &erefinaria&r (Fuel Refinery) transforma petróleo em combustível. Ligue na &benergia&r e ponha o petróleo no espaço da esquerda.'
        ''
        'Aperte &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: fazer a refinaria.'
    ) }
    @{ t = 'Combustível'; id = 'Espaço > Combustível'; opcional = $true; item = 'ad_astra:fuel_bucket'; depois = 'Refinaria'; d = @(
        'Refine o petróleo na refinaria e pegue o combustível com um &ebalde vazio&r (Fuel Bucket).'
        ''
        'Para ir e voltar da Lua, você usa 6 baldes: 3 para a ida e 3 guardados no foguete para a volta.'
        ''
        'Objetivo: encher um balde de combustível.'
    ) }
    @{ t = 'Traje espacial'; id = 'Espaço > Traje espacial'; item = 'ad_astra:space_suit'; depois = 'Aço'; d = @(
        'Fora da Terra não tem ar. O &etraje espacial&r (Space Suit) dá oxigênio e protege do frio extremo do espaço.'
        ''
        'São 4 peças: capacete (Space Helmet), traje (Space Suit), calças (Space Pants) e botas (Space Boots). Aperte &eR&r no JEI para ver cada receita.'
        ''
        'Objetivo: fazer o traje espacial.'
    ) }
    @{ t = 'Carregador de oxigênio'; id = 'Espaço > Carregador de oxigênio'; item = 'ad_astra:oxygen_loader'; depois = 'Traje espacial'; d = @(
        'O &ecarregador de oxigênio&r (Oxygen Loader) transforma &eágua&r em &boxigênio&r. Ponha água no tanque da esquerda e ligue na &benergia&r.'
        ''
        'Pegue o oxigênio com o traje, um tanque de gás (Gas Tank) ou um balde. Repita até encher.'
        ''
        'Objetivo: fazer o carregador de oxigênio.'
    ) }
    @{ t = 'Cilindro de oxigênio'; id = 'Espaço > Cilindro de oxigênio'; opcional = $true; item = 'ad_astra_giselle_addon:oxygen_can'; depois = 'Carregador de oxigênio'; sub = 'Giselle Addon'; d = @(
        'O &ecilindro de oxigênio&r (Oxygen Can) guarda oxigênio no inventário. O encantamento &eRespiração Espacial&r usa ele para você respirar nos mundos do Ad Astra.'
        ''
        'Há versões melhores, como o cilindro de netherita. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 cilindro de oxigênio.'
    ) }
    @{ t = 'Bancada da NASA'; id = 'Espaço > Bancada da NASA'; marco = $true; item = 'ad_astra:nasa_workbench'; depois = 'Aço'; sub = 'Onde nascem os foguetes'; d = @(
        'A &ebancada da NASA&r (NASA Workbench) é a mesa de fazer foguetes. Clique direito para abrir.'
        ''
        'Ela pede &echapas de aço&r, bloco de aço, mesa de trabalho, tochas de redstone e hastes de ferro. Aperte &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: fazer a bancada da NASA.'
    ) }
    @{ t = 'Plataforma de lançamento'; id = 'Espaço > Plataforma de lançamento'; item = 'ad_astra:launch_pad'; depois = 'Bancada da NASA'; d = @(
        'A &eplataforma de lançamento&r (Launch Pad) é onde o foguete decola. Ponha em um lugar aberto, com espaço livre acima.'
        ''
        'Fique com uma sobrando: você precisa levar uma para a volta da Lua.'
        ''
        'Objetivo: fazer a plataforma de lançamento.'
    ) }
    @{ t = 'Foguete nível 1'; id = 'Espaço > Foguete nível 1'; marco = $true; item = 'ad_astra:tier_1_rocket'; depois = 'Plataforma de lançamento'; sub = 'Decolar'; d = @(
        'Monte o &efoguete nível 1&r na bancada da NASA: 1 cone, 4 aletas, 2 tanques de aço, 1 motor de aço e 6 blocos de aço. Aperte &eR&r no JEI.'
        ''
        'Ponha na plataforma, abra com &eShift&r + clique direito e ponha 3 baldes de combustível na entrada e 3 no inventário. Leve plataforma e comida, entre e aperte &eEspaço&r.'
        ''
        'Objetivo: fazer o foguete nível 1.'
    ) }
    @{ t = 'Carregador de combustível'; id = 'Espaço > Carregador de combustível'; opcional = $true; item = 'ad_astra_giselle_addon:fuel_loader'; depois = 'Foguete nível 1'; sub = 'Giselle Addon'; d = @(
        'O &ecarregador de combustível&r (Fuel Loader) abastece sozinho um foguete ou Rover perto dele. Ponha ao lado da plataforma e entregue o combustível a ele.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita e o alcance.'
        ''
        'Objetivo: fazer 1 carregador de combustível.'
    ) }
    @{ t = 'Lua'; id = 'Espaço > Lua'; marco = $true; dim = 'ad_astra:moon'; depois = 'Foguete nível 1'; sub = 'Um pequeno passo'; d = @(
        'Chegue na &eLua&r. Lá não tem ar e faz muito frio: &cSem traje com oxigênio você morre.&r'
        ''
        'O &edesh&r, metal do próximo foguete, fica embaixo da terra. Para voltar: &eShift&r + clique direito no foguete, pegue tudo, monte e aperte &eEspaço&r.'
        ''
        'Objetivo: chegar na Lua.'
    ) }
    @{ t = 'Vila lunar'; id = 'Espaço > Vila lunar'; opcional = $true; estrutura = 'ad_astra:lunarian_village'; depois = 'Lua'; d = @(
        'Os &elunarianos&r têm vilas grandes e subterrâneas na Lua, no bioma Lunar Wastelands. Eles vivem sem oxigênio e trocam itens como aldeões.'
        ''
        'Se não achar, procure em outro lugar da Lua. Esta missão é opcional.'
        ''
        'Objetivo: achar uma vila lunar.'
    ) }
) }
