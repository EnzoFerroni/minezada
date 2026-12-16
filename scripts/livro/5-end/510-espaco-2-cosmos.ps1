@{ t = 'Espaço 2: cosmos'; g = 'Era do End'; era = 5; icone = 'ad_astra:tier_3_rocket'; sub = 'De Marte a outro sistema solar'; m = @(
    @{ t = 'Mais longe'; id = 'Espaço: outros planetas > Mais longe'; marco = $true; depois = ''; sub = 'Cada planeta, um foguete'; d = @(
        'Cada foguete chega mais longe: o &enível 2&r vai a Marte, o &enível 3&r a Vênus e Mercúrio, o &enível 4&r a Glacio.'
        ''
        'Cada planeta dá um metal novo que faz o foguete seguinte: &edesh&r (Lua), &eostrum&r (Marte) e &ecalorite&r (Vênus). O foguete novo usa as mesmas peças, só trocando o aço pelo metal novo.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Desh'; id = 'Espaço: outros planetas > Desh'; item = 'ad_astra:desh_ingot'; q = 8; depois = 'Mais longe'; d = @(
        'O &edesh&r (Desh Ingot) vem do minério de desh da Lua, embaixo da terra. Quebre o minério e derreta em uma fornalha ou alto-forno.'
        ''
        'Com ele você faz o foguete nível 2 e novas máquinas.'
        ''
        'Objetivo: 8 lingotes de desh.'
    ) }
    @{ t = 'Painel solar'; id = 'Espaço: outros planetas > Painel solar'; opcional = $true; item = 'ad_astra:solar_panel'; depois = 'Desh'; d = @(
        'O &epainel solar&r (Solar Panel) gera energia com a luz do Sol, sem usar combustível. A quantidade gerada depende do planeta.'
        ''
        'Veja a receita apertando &eR&r no JEI. Esta missão é opcional.'
        ''
        'Objetivo: fazer um painel solar.'
    ) }
    @{ t = 'Distribuidor de oxigênio'; id = 'Espaço: outros planetas > Distribuidor de oxigênio'; opcional = $true; item = 'ad_astra:oxygen_distributor'; depois = 'Painel solar'; d = @(
        'O &edistribuidor de oxigênio&r (Oxygen Distributor) enche uma sala fechada de ar para você viver lá dentro sem traje.'
        ''
        'Coloque água no tanque e ligue na energia. A sala precisa estar &eselada&r, sem buracos. Cabo não fecha a parede: use o &eduto de cabo&r (Cable Duct).'
        ''
        'Objetivo: fazer um distribuidor de oxigênio.'
    ) }
    @{ t = 'Foguete nível 2'; id = 'Espaço: outros planetas > Foguete nível 2'; item = 'ad_astra:tier_2_rocket'; depois = 'Desh'; d = @(
        'Monte o &efoguete nível 2&r na bancada da NASA. A receita é igual à do nível 1, mas com peças de desh. Aperte &eR&r no JEI para ver.'
        ''
        'Objetivo: fazer o foguete nível 2.'
    ) }
    @{ t = 'Marte'; id = 'Espaço: outros planetas > Marte'; marco = $true; dim = 'ad_astra:mars'; depois = 'Foguete nível 2'; sub = 'O planeta vermelho'; d = @(
        'Viaje até &eMarte&r com o foguete nível 2. &cLá também não tem ar&r: leve o traje com oxigênio.'
        ''
        'Em Marte fica o &eostrum&r, o metal do nível 3. Leve combustível, plataforma e oxigênio para a volta.'
        ''
        'Objetivo: chegar em Marte.'
    ) }
    @{ t = 'Templo marciano'; id = 'Espaço: outros planetas > Templo marciano'; opcional = $true; estrutura = 'ad_astra:mars_temple'; depois = 'Marte'; d = @(
        'Em Marte, os &etemplos de Marte&r (Mars Temple) aparecem nos biomas Martian Wastelands e Martian Canyon Creek.'
        ''
        'Esta missão é opcional.'
        ''
        'Objetivo: achar um templo marciano.'
    ) }
    @{ t = 'Ostrum'; id = 'Espaço: outros planetas > Ostrum'; item = 'ad_astra:ostrum_ingot'; q = 8; depois = 'Marte'; d = @(
        'O &eostrum&r (Ostrum Ingot) é o metal de Marte. Quebre o minério de ostrum e derreta.'
        ''
        'Com ele você faz o foguete nível 3 e o traje de netherite.'
        ''
        'Objetivo: 8 lingotes de ostrum.'
    ) }
    @{ t = 'Traje de netherite'; id = 'Espaço: outros planetas > Traje de netherite'; item = 'ad_astra:netherite_space_suit'; depois = 'Ostrum'; d = @(
        'Vênus e Mercúrio queimam &cquem entrar sem o traje certo&r. O &etraje espacial de netherite&r (Netherite Space Suit) dá resistência ao fogo.'
        ''
        'Faça as 4 peças: capacete, traje, calças e botas. Cada uma leva a peça de netherite correspondente, chapas de ostrum e itens do traje comum. Aperte &eR&r no JEI. O objetivo pede o traje (peitoral).'
        ''
        'Objetivo: fazer o traje espacial de netherite.'
    ) }
    @{ t = 'Foguete nível 3'; id = 'Espaço: outros planetas > Foguete nível 3'; item = 'ad_astra:tier_3_rocket'; depois = 'Traje de netherite'; d = @(
        'Use &eostrum&r para montar o &efoguete nível 3&r na bancada da NASA, seguindo o mesmo modelo dos foguetes anteriores. Aperte &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: fazer o foguete nível 3.'
    ) }
    @{ t = 'Vênus'; id = 'Espaço: outros planetas > Vênus'; marco = $true; dim = 'ad_astra:venus'; depois = 'Foguete nível 3'; sub = 'Quente e ácido'; d = @(
        'Vênus é muito quente e tem chuva ácida. &cA chuva ácida mata&r: fique perto de abrigo. Você precisa do &etraje de netherite&r.'
        ''
        'Lá fica a &ecalorite&r, o metal do nível 4.'
        ''
        'Objetivo: chegar em Vênus.'
    ) }
    @{ t = 'Calorite'; id = 'Espaço: outros planetas > Calorite'; item = 'ad_astra:calorite_ingot'; q = 8; depois = 'Vênus'; d = @(
        'A &ecalorite&r (Calorite Ingot) é o metal de Vênus. Quebre o minério e derreta.'
        ''
        'Com ela você faz o foguete nível 4.'
        ''
        'Objetivo: 8 lingotes de calorite.'
    ) }
    @{ t = 'Traje a jato'; id = 'Espaço: outros planetas > Traje a jato'; opcional = $true; item = 'ad_astra:jet_suit'; depois = 'Calorite'; d = @(
        'O &etraje a jato&r (Jet Suit) é o de netherite com jatos. Pulo sobe e Pulo + correr dá impulso. Ele gasta energia: carregue em um energizador. Ligue e desligue o voo com a tecla &eToggle Suit Flight&r.'
        ''
        'É caro. Veja as peças com &eR&r no JEI. Esta missão é opcional.'
        ''
        'Objetivo: fazer o traje a jato.'
    ) }
    @{ t = 'Mercúrio'; id = 'Espaço: outros planetas > Mercúrio'; opcional = $true; dim = 'ad_astra:mercury'; depois = 'Foguete nível 3'; d = @(
        '&eMercúrio&r fica perto do Sol. Entre com o &etraje de netherite&r, como em Vênus, e o &efoguete nível 3&r.'
        ''
        'Esta missão é opcional.'
        ''
        'Objetivo: chegar em Mercúrio.'
    ) }
    @{ t = 'Foguete nível 4'; id = 'Espaço: outros planetas > Foguete nível 4'; marco = $true; item = 'ad_astra:tier_4_rocket'; depois = 'Calorite'; sub = 'O mais forte'; d = @(
        'Use &ecalorite&r para montar o &efoguete nível 4&r. Ele é o foguete mais forte do mod. Aperte &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: fazer o foguete nível 4.'
    ) }
    @{ t = 'Glacio'; id = 'Espaço: outros planetas > Glacio'; marco = $true; dim = 'ad_astra:glacio'; depois = 'Foguete nível 4'; sub = 'Outro sistema solar'; d = @(
        'O foguete nível 4 leva a &eGlacio&r, um planeta de outro sistema solar (Proxima Centauri).'
        ''
        'Lá tem ar, então não precisa de oxigênio, mas o frio é extremo.'
        ''
        'Objetivo: chegar em Glacio.'
    ) }
) }
