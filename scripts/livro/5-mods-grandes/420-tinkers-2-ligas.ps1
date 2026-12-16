@{ t = 'Tinkers 2: ligas'; id = 'Netherite e forja'; g = 'Outros mods grandes'; era = 4; icone = 'tconstruct:manyullyn_ingot'; sub = 'Fundição grande, ligas e equipamentos avançados'; m = @(
    @{ t = 'Fundição fantástica'; id = 'Tinkers 2: Nether e slime > Fundição fantástica'; marco = $true; conquista = 'tconstruct:foundry/fantastic_foundry'; depois = ''; sub = 'Comece por aqui'; d = @(
        'A &eFundição do Nether&r usa &etijolos chamuscados&r e dobra o metal obtido de cada minério derretido.'
        ''
        'O livro &eFundição Fantástica&r explica como montar e usar essa estrutura no jogo.'
        ''
        'Objetivo: fazer o livro &eFundição Fantástica&r.'
    ) }
    @{ t = 'Aparelhos do Tinker'; id = 'Tinkers 2: Nether e slime > Aparelhos do Tinker'; marco = $true; conquista = 'tconstruct:world/tinkers_gadgetry'; depois = 'Fundição fantástica'; sub = 'Explorar'; d = @(
        'O livro &eAparelhos do Tinker&r mostra os itens feitos com slime disponíveis para criar.'
        ''
        'Ele também explica sobre as ilhas de slime que aparecem pelo mundo e servem de ponto de exploração.'
        ''
        'Objetivo: fazer o livro &eAparelhos do Tinker&r.'
    ) }
    @{ t = 'Ilhas de slime'; id = 'Tinkers 2: Nether e slime > Ilha de slime do céu'; conquista = 'tconstruct:world/sky_island'; depois = 'Aparelhos do Tinker'; d = @(
        'As ilhas de slime azul flutuam no céu do mundo normal, enquanto ilhas de slime verde boiam no oceano.'
        ''
        'No &cNether&r, ilhas de sangue ficam no oceano de &clava&r, e nas ilhas de fora do End há ilhas de slime roxo.'
        ''
        'Objetivo: achar uma &eilha de slime do céu&r.'
    ) }
    @{ t = 'Fundidor de liga'; id = 'Tinkers 2: Nether e slime > Fundidor de liga'; conquista = 'tconstruct:foundry/alloyer'; depois = 'Fundição fantástica'; d = @(
        'O &efundidor de liga&r permite misturar metais derretidos para criar ligas sem precisar montar a fundição grande.'
        ''
        'Para funcionar, ele usa um tanque de combustível ligado a tanques contendo os metais que serão combinados.'
        ''
        'Objetivo: montar o &efundidor de liga&r.'
    ) }
    @{ t = 'Controlador de Fundição'; id = 'Tinkers 2: Nether e slime > Controlador de Fundição'; marco = $true; conquista = 'tconstruct:foundry/structure'; depois = 'Fundição fantástica'; d = @(
        'Para criar o &eControlador de Fundição&r do Nether, despeje metal derretido sobre &eobsidiana&r.'
        ''
        'Com o controlador pronto, monte a estrutura da fundição e abra a tela dela para usar.'
        ''
        'Objetivo: montar a &efundição do Nether&r.'
    ) }
    @{ t = 'Sangue de blaze'; id = 'Tinkers 2: Nether e slime > Sangue de Blaze'; conquista = 'tconstruct:foundry/blaze'; depois = 'Controlador de Fundição'; d = @(
        'Para alimentar a fundição, você pode usar o &esangue de blaze&r como combustível no lugar da &clava&r.'
        ''
        'Ele é um combustível mais quente que a &clava&r e pode ser guardado em um tanque.'
        ''
        'Objetivo: encher um tanque com &esangue de blaze&r.'
    ) }
    @{ t = 'Manyullyn'; id = 'Tinkers 2: Nether e slime > Manyullyn'; item = 'tconstruct:manyullyn_ingot'; depois = 'Controlador de Fundição'; d = @(
        'O &eManyullyn&r é uma liga feita com &eCobalto&r e está entre os melhores materiais para fabricar ferramentas.'
        ''
        'Para descobrir quais metais misturar na fundição, aperte &eR&r sobre o lingote e confira a receita.'
        ''
        'Objetivo: ter 1 &eLingote de Manyullyn&r.'
    ) }
    @{ t = 'Traje de slime'; id = 'Tinkers 2: Nether e slime > Traje de slime'; opcional = $true; conquista = 'tconstruct:world/slimesuit'; depois = 'Ilhas de slime'; d = @(
        'Depois de explorar as ilhas de slime, você pode usar os materiais coletados lá para criar o &etraje de slime&r.'
        ''
        'Esse conjunto é feito com os recursos especiais dessas ilhas.'
        ''
        'Objetivo: fazer o &etraje de slime&r completo.'
    ) }
    @{ t = 'Armadura de placa'; id = 'Tinkers 2: Nether e slime > Armadura de placa'; conquista = 'tconstruct:foundry/plate_armor'; depois = 'Controlador de Fundição'; d = @(
        'A &earmadura de placa&r é a armadura mais forte do Tinkers e pode ser personalizada com modificadores.'
        ''
        'Prepare todas as peças para montar o conjunto inteiro.'
        ''
        'Objetivo: fazer o conjunto completo de &earmadura de placa&r.'
    ) }
    @{ t = 'Arma de um golpe'; id = 'Tinkers 2: Nether e slime > Um tiro'; opcional = $true; conquista = 'tconstruct:tools/one_shot'; depois = 'Manyullyn'; d = @(
        'Para testar o poder das suas ferramentas na prática, o desafio aqui é montar uma arma muito forte.'
        ''
        'Ela precisa derrotar um monstro comum em um único ataque, sem depender de acerto crítico.'
        ''
        'Objetivo: fazer a &earma de um golpe&r.'
    ) }
    @{ t = 'Ouro Rosé'; marco = $true; item = 'tconstruct:rose_gold_ingot'; depois = 'Fundidor de liga'; sub = 'Ligas da fundição'; d = @(
        'O &eLingote de Ouro Rosé&r nasce da mistura de &eCobre Derretido&r com &eOuro Derretido&r. Aperte &eR&r no lingote para ver a receita.'
        ''
        'Na ferramenta, ele aplica &eAprimorado 1&r, concedendo uma melhoria bônus. Use as bolas de slime do prêmio na próxima liga.'
        ''
        'Objetivo: ter 1 &eLingote de Ouro Rosé&r.'
    ); p = 'tconstruct:sky_slime_ball'; n = 4 }
    @{ t = 'Aço de Slime'; item = 'tconstruct:slimesteel_ingot'; depois = 'Ouro Rosé'; d = @(
        'O &eLingote de Aço-de-Slime&r combina &eFerro Derretido&r, &eSlime-do-Céu&r e &ePedra Carbonizada&r. Aperte &eR&r no lingote.'
        ''
        'Ele dá nível diamante (durabilidade 1040) com &eNublado 1&r e &eSlimebilidade 1&r, que gasta slimebilidade antes da durabilidade.'
        ''
        'Objetivo: ter 1 &eLingote de Aço-de-Slime&r.'
    ) }
    @{ t = 'Bronze de Ametista'; item = 'tconstruct:amethyst_bronze_ingot'; depois = 'Aço de Slime'; d = @(
        'O &eLingote de Bronze de Ametista&r mistura &eCobre Derretido&r e &eAmetista Derretida&r. Aperte &eR&r no lingote.'
        ''
        'Em ferramentas de combate e coleta dá &eDesmoronante 1&r (minera mais rápido blocos que não pedem ferramenta). Em arcos dá &eLigado ao Cristal 1&r.'
        ''
        'Objetivo: ter 1 &eLingote de Bronze de Ametista&r.'
    ) }
    @{ t = 'Ferro-Porco'; opcional = $true; item = 'tconstruct:pig_iron_ingot'; depois = 'Bronze de Ametista'; d = @(
        'O &eLingote de Ferro-Porco&r junta &eFerro Derretido&r, &eSopa de Carne&r e &eMel&r. Aperte &eR&r no lingote.'
        ''
        'Em ferramentas de nível diamante (durabilidade 580), concede &eSaboroso 1&r: cheira tão bem que você dá algumas mordidas na própria ferramenta.'
        ''
        'Objetivo: ter 1 &eLingote de Ferro-Porco&r.'
    ) }
    @{ t = 'Bronze, Peltre e Obsidiana'; opcional = $true; depois = 'Ouro Rosé'; d = @(
        '&eBronze&r mistura &eCobre Derretido&r e &eEstanho Derretido&r. Ele dá &eMantido 1&r: minera mais rápido enquanto a durabilidade está alta.'
        ''
        '&ePeltre&r mistura &eEstanho Derretido&r e &eChumbo Derretido&r e dá &eFurioso 1&r: mais dano com a vida baixa. &eObsidiana Derretida&r sai de água com &clava&r e dá &eProteção contra Explosões 1&r em armaduras.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Materiais de nível 4'; marco = $true; depois = 'Sangue de blaze'; sub = 'Nível netherita'; d = @(
        '&eNicrosil&r (estanho, esmeralda e quartzo derretidos) dá &eInsaciável 1&r: o dano sobe a cada golpe. &eMetal de Cavaleiro&r dá &eValente 1&r, contra armaduras, e &eÍgneo&r dá &eAuto-Fundição 1&r.'
        ''
        '&eOsso de Blaze&r multiplica o dano quando você está em chamas, mas só minera no nível ferro. As ligas deste ramo pedem &esangue de blaze&r, mais quente que a &clava&r. Use o cobalto do prêmio nelas.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'tconstruct:cobalt_nugget'; n = 9 }
    @{ t = 'Slime de Brasa'; item = 'tconstruct:cinderslime_ingot'; depois = 'Materiais de nível 4'; d = @(
        'O &eLingote de Slime-de-Brasa&r junta &eOuro Derretido&r, &eIcor&r e &ePedra Chamuscada&r. A &clava&r não esquenta o bastante: use &esangue de blaze&r. Aperte &eR&r no lingote.'
        ''
        'Com nível netherita (durabilidade 1221), dá &eSlimebilidade 1&r e &eSuperqueima 1&r, convertendo combustível líquido em slimebilidade.'
        ''
        'Objetivo: ter 1 &eLingote de Slime-de-Brasa&r.'
    ) }
    @{ t = 'Slime da Rainha'; item = 'tconstruct:queens_slime_ingot'; depois = 'Slime de Brasa'; d = @(
        'O &eLingote de Slime da Rainha&r mistura &eCobalto Derretido&r, &eOuro Derretido&r e &eMagma&r, com &esangue de blaze&r de combustível. Aperte &eR&r no lingote.'
        ''
        'Com durabilidade 1650 e nível netherita, traz &eSlimebilidade 1&r e &eSoberano 1&r, tomando parte da durabilidade como novos súditos de slimebilidade.'
        ''
        'Objetivo: ter 1 &eLingote de Slime da Rainha&r.'
    ) }
    @{ t = 'Slime-Cavaleiro'; opcional = $true; item = 'tconstruct:knightslime_ingot'; depois = 'Slime da Rainha'; d = @(
        'O &eLingote de Slime-Cavaleiro&r combina &eCobalto Derretido&r, &eSlime-do-Ender&r e &eObsidiana Derretida&r, com &esangue de blaze&r de combustível. Aperte &eR&r no lingote.'
        ''
        'Tem nível netherita (durabilidade 1047) e aplica &eSlimebilidade 1&r junto com &eSobrepunho 1&r, que gasta slimebilidade para acelerar mineração, ataque, tensão e projétil.'
        ''
        'Objetivo: ter 1 &eLingote de Slime-Cavaleiro&r.'
    ) }
    @{ t = 'Hepatizão'; item = 'tconstruct:hepatizon_ingot'; depois = 'Slime da Rainha'; d = @(
        'O &eLingote de Hepatizão&r mistura &eCobre Derretido&r, &eCobalto Derretido&r e &eQuartzo Derretido&r, com &esangue de blaze&r de combustível. Aperte &eR&r no lingote.'
        ''
        'Alcança nível netherita (durabilidade 975, velocidade 8.0) com &eImpulso 1&r: minerar blocos e disparar flechas aumenta a velocidade enquanto você continua.'
        ''
        'Objetivo: ter 1 &eLingote de Hepatizão&r.'
    ) }
    @{ t = 'Modificadores de habilidade'; marco = $true; depois = 'Controlador de Fundição'; sub = 'Habilidades e espaços'; d = @(
        'Modificadores de habilidade gastam espaço de habilidade, como &eSedoso&r (&ePano de Seda&r, dropa blocos inteiros) e &eAuto-Fundição&r (funde drops automaticamente).'
        ''
        'Outros exemplos: &eExpansor&r (aumenta área de efeito, usa bronze de ametista e icor) e &eInquebrável&r (evita desgaste normal, usa netherita e casco de shulker). Aperte &eR&r nos itens.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'tconstruct:silky_cloth'; n = 5 }
    @{ t = 'Decepar cabeças'; opcional = $true; depois = 'Modificadores de habilidade'; d = @(
        'O modificador &eDecapitação&r (até nível 3, gasta 1 melhoria) pode arrancar cabeças ou outras partes de alvos em ataques corpo a corpo.'
        ''
        'Ele usa &eOsso Necrótico&r, para-raios e dinamite; aperte &eR&r nos ingredientes. As cabeças obtidas servem até para liberar espaços extras de melhoria.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Ganhar mais espaços'; depois = 'Modificadores de habilidade'; d = @(
        'Estes modificadores não gastam espaço e dão 1 melhoria extra cada: &eEscrevível&r (livro e pena), &eHarmonioso&r (disco de música), &eRecapitado&r (cabeça de monstro) e &ePrevisão&r (minério de diamante, esmeralda ou cobalto).'
        ''
        '&eDourado&r troca 1 habilidade por 2 melhorias usando pedra-negra dourada, e &eDracônico&r usa cabeça de dragão para liberar um segundo espaço de habilidade. Aperte &eR&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
