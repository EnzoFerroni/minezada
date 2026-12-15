@{ t = 'Espaço: outros planetas'; g = 'Dimensões'; icone = 'ad_astra:tier_3_rocket'; sub = 'Marte, Vênus, Mercúrio e Glacio'; m = @(
    @{ t = 'Mais longe'; depois = 'Espaço > Lua'; marco = $true; sub = 'Cada planeta, um foguete'; d = @(
        'Cada foguete chega mais longe: o &enível 2&r vai a Marte, o &enível 3&r a Vênus e Mercúrio, o &enível 4&r a Glacio.'
        ''
        'Cada planeta dá um metal novo que faz o foguete seguinte: &edesh&r (Lua), &eostrum&r (Marte) e &ecalorite&r (Vênus). O foguete novo usa as mesmas peças, só trocando o aço pelo metal novo.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Desh'; depois = 'Mais longe'; d = @(
        'O &edesh&r (Desh Ingot) vem do minério de desh da Lua, embaixo da terra. Quebre o minério e derreta em uma fornalha ou alto-forno.'
        ''
        'Com ele você faz o foguete nível 2 e novas máquinas.'
        ''
        'Objetivo: 8 lingotes de desh.'
    ); item = 'ad_astra:desh_ingot'; q = 8 }
    @{ t = 'Painel solar'; depois = 'Desh'; opcional = $true; d = @(
        'O &epainel solar&r (Solar Panel) gera &benergia&r com a luz do Sol, sem combustível. A quantidade depende do planeta.'
        ''
        'Veja a receita com &eR&r no JEI. Esta missão é opcional.'
        ''
        'Objetivo: fazer um painel solar.'
    ); item = 'ad_astra:solar_panel' }
    @{ t = 'Distribuidor de oxigênio'; depois = 'Painel solar'; opcional = $true; d = @(
        'O &edistribuidor de oxigênio&r (Oxygen Distributor) enche uma sala fechada de ar: dentro dela você vive sem traje.'
        ''
        'Ponha água no tanque e ligue na energia. A sala precisa ser &eselada&r, sem buracos. Cabo não fecha a parede: use o duto de cabo (Cable Duct).'
        ''
        'Objetivo: fazer um distribuidor de oxigênio.'
    ); item = 'ad_astra:oxygen_distributor' }
    @{ t = 'Foguete nível 2'; depois = 'Desh'; d = @(
        'Monte o &efoguete nível 2&r na bancada da NASA. A receita é igual à do nível 1, mas com peças de desh. Aperte &eR&r no JEI para ver.'
        ''
        'Objetivo: fazer o foguete nível 2.'
    ); item = 'ad_astra:tier_2_rocket' }
    @{ t = 'Marte'; depois = 'Foguete nível 2'; marco = $true; sub = 'O planeta vermelho'; d = @(
        'Chegue em &eMarte&r. Lá também não tem ar: leve o traje com oxigênio.'
        ''
        'Lá fica o &eostrum&r, o metal do nível 3. Leve combustível, plataforma e oxigênio para a volta.'
        ''
        'Objetivo: chegar em Marte.'
    ); dim = 'ad_astra:mars' }
    @{ t = 'Raptor marciano'; depois = 'Marte'; d = @(
        'O &eraptor marciano&r (Martian Raptor) nasce em Marte, nos biomas Martian Wastelands, Canyon Creek e Polar Caps.'
        ''
        'Olhe para um com cuidado.'
        ''
        'Objetivo: olhar para um raptor marciano.'
    ); olhaBicho = 'ad_astra:martian_raptor' }
    @{ t = 'Templo marciano'; depois = 'Marte'; opcional = $true; d = @(
        'Os &etemplos de Marte&r (Mars Temple) aparecem nos biomas Martian Wastelands e Martian Canyon Creek.'
        ''
        'Esta missão é opcional.'
        ''
        'Objetivo: achar um templo marciano.'
    ); estrutura = 'ad_astra:mars_temple' }
    @{ t = 'Ostrum'; depois = 'Marte'; d = @(
        'O &eostrum&r (Ostrum Ingot) é o metal de Marte. Quebre o minério de ostrum e derreta.'
        ''
        'Faz o foguete nível 3 e o traje de netherite.'
        ''
        'Objetivo: 8 lingotes de ostrum.'
    ); item = 'ad_astra:ostrum_ingot'; q = 8 }
    @{ t = 'Traje de netherite'; depois = 'Ostrum'; d = @(
        'Vênus e Mercúrio queimam &cquem entrar sem o traje certo&r. O &etraje espacial de netherite&r (Netherite Space Suit) dá resistência ao fogo.'
        ''
        'Faça as 4 peças: capacete, traje, calças e botas. Cada uma leva a peça de netherite correspondente, chapas de ostrum e itens do traje comum. Aperte &eR&r no JEI. O objetivo pede o traje (peitoral).'
        ''
        'Objetivo: fazer o traje espacial de netherite.'
    ); item = 'ad_astra:netherite_space_suit' }
    @{ t = 'Foguete nível 3'; depois = 'Traje de netherite'; d = @(
        'Com &eostrum&r monte o &efoguete nível 3&r na bancada da NASA, igual aos anteriores. Aperte &eR&r no JEI.'
        ''
        'Objetivo: fazer o foguete nível 3.'
    ); item = 'ad_astra:tier_3_rocket' }
    @{ t = 'Vênus'; depois = 'Foguete nível 3'; marco = $true; sub = 'Quente e ácido'; d = @(
        'Vênus é muito quente e tem chuva ácida. &cA chuva ácida mata&r: fique perto de abrigo. Precisa do traje de netherite.'
        ''
        'Lá fica a &ecalorite&r, o metal do nível 4.'
        ''
        'Objetivo: chegar em Vênus.'
    ); dim = 'ad_astra:venus' }
    @{ t = 'Creeper de enxofre'; depois = 'Vênus'; d = @(
        'O &ecreeper de enxofre&r (Sulfur Creeper) nasce em Vênus, nos biomas Venus Wastelands e Infernal Venus Barrens.'
        ''
        'Por ser um creeper, olhe de longe.'
        ''
        'Objetivo: olhar para um creeper de enxofre.'
    ); olhaBicho = 'ad_astra:sulfur_creeper' }
    @{ t = 'Calorite'; depois = 'Vênus'; d = @(
        'A &ecalorite&r (Calorite Ingot) é o metal de Vênus. Quebre o minério e derreta.'
        ''
        'Faz o foguete nível 4.'
        ''
        'Objetivo: 8 lingotes de calorite.'
    ); item = 'ad_astra:calorite_ingot'; q = 8 }
    @{ t = 'Traje a jato'; depois = 'Calorite'; opcional = $true; d = @(
        'O &etraje a jato&r (Jet Suit) é o netherite com jatos. Pulo sobe e Pulo + correr dá impulso. Ele gasta &benergia&r: carregue em um energizador. Ligue e desligue o voo com a tecla &eToggle Suit Flight&r.'
        ''
        'É caro. Veja as peças com &eR&r no JEI. Esta missão é opcional.'
        ''
        'Objetivo: fazer o traje a jato.'
    ); item = 'ad_astra:jet_suit' }
    @{ t = 'Mercúrio'; depois = 'Foguete nível 3'; opcional = $true; d = @(
        'Mercúrio fica perto do Sol. Entre com o traje de netherite, como em Vênus, e o foguete nível 3.'
        ''
        'Esta missão é opcional.'
        ''
        'Objetivo: chegar em Mercúrio.'
    ); dim = 'ad_astra:mercury' }
    @{ t = 'Foguete nível 4'; depois = 'Calorite'; marco = $true; sub = 'O mais forte'; d = @(
        'Com &ecalorite&r monte o &efoguete nível 4&r. É o mais forte do mod. Aperte &eR&r no JEI.'
        ''
        'Objetivo: fazer o foguete nível 4.'
    ); item = 'ad_astra:tier_4_rocket' }
    @{ t = 'Glacio'; depois = 'Foguete nível 4'; marco = $true; sub = 'Outro sistema solar'; d = @(
        'O foguete nível 4 leva a &eGlacio&r, um planeta de outro sistema solar (Proxima Centauri).'
        ''
        'Lá tem ar, então não precisa de oxigênio, mas o frio é extremo.'
        ''
        'Objetivo: chegar em Glacio.'
    ); dim = 'ad_astra:glacio' }
    @{ t = 'Carneiro glacial'; depois = 'Glacio'; d = @(
        'O &ecarneiro glacial&r (Glacian Ram) nasce em Glacio, nos biomas Ice Peaks e Snowy Barrens.'
        ''
        'Olhe para um.'
        ''
        'Objetivo: olhar para um carneiro glacial.'
    ); olhaBicho = 'ad_astra:glacian_ram' }
) }
