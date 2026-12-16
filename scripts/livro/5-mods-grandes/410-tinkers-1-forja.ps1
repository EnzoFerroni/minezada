@{ t = 'Tinkers 1: forja'; id = 'Tinkers: forja'; g = 'Outros mods grandes'; era = 2; icone = 'tconstruct:tinker_station'; sub = 'Monte ferramentas por partes e derreta metais na fundição'; m = @(
    @{ t = 'Introdução ao Tinkers'; id = 'Tinkers 1: ferramentas > O que é o Tinkers'; marco = $true; conquista = 'tconstruct:tools/materials_and_you'; depois = ''; sub = 'Comece por aqui'; d = @(
        'No &eTinkers&r você monta ferramentas e armas por partes: cabeça, cabo e amarração. Cada material usado em uma parte dá um efeito diferente.'
        ''
        'A ferramenta não quebra de vez. Quando a durabilidade acaba, ela para de funcionar até ser consertada. Aperte &eR&r no livro para ver a receita.'
        ''
        'Objetivo: fazer o livro &eMateriais e Você&r.'
    ); p = 'tconstruct:pattern'; n = 8 }
    @{ t = 'Montador de peças'; id = 'Tinkers 1: ferramentas > Montador de peças'; conquista = 'tconstruct:tools/part_builder'; depois = 'Introdução ao Tinkers'; d = @(
        'Antes de montar uma ferramenta completa, você precisa criar as partes separadas. O &eMontador de Peças&r faz esse trabalho inicial.'
        ''
        'Ele transforma um &ePadrão&r e um material, como madeira, pedra ou osso, em uma peça de ferramenta.'
        ''
        'Objetivo: fazer o &eMontador de Peças&r.'
    ) }
    @{ t = 'Primeira peça'; id = 'Tinkers 1: ferramentas > Primeira peça'; conquista = 'tconstruct:tools/make_part'; depois = 'Montador de peças'; d = @(
        'Abra o &eMontador de Peças&r, coloque um &ePadrão&r junto com o material desejado e escolha a peça na lista ao lado.'
        ''
        'Passe o mouse sobre o material para comparar os números e efeitos que cada um oferece.'
        ''
        'Objetivo: fazer uma peça de ferramenta.'
    ) }
    @{ t = 'Estação do Tinker'; id = 'Tinkers 1: ferramentas > Estação do Tinker'; conquista = 'tconstruct:tools/tinker_station'; depois = 'Primeira peça'; d = @(
        'Com as partes prontas, você precisa de uma mesa para unir tudo. A &eEstação do Tinker&r junta as peças em uma ferramenta pronta.'
        ''
        'Escolha a ferramenta que deseja montar na lista e coloque cada peça no espaço indicado.'
        ''
        'Objetivo: fazer a &eEstação do Tinker&r.'
    ) }
    @{ t = 'Primeira ferramenta'; id = 'Tinkers 1: ferramentas > Primeira ferramenta'; marco = $true; conquista = 'tconstruct:tools/tinker_tool'; depois = 'Estação do Tinker'; d = @(
        'Monte uma &ePicareta&r, uma &eEspada&r ou outra ferramenta pequena na &eEstação do Tinker&r usando as peças que você preparou.'
        ''
        'Quando precisar consertar a ferramenta, coloque ela na estação junto com o mesmo material usado na cabeça.'
        ''
        'Objetivo: fazer uma ferramenta do Tinkers.'
    ); p = 'tconstruct:repair_kit' }
    @{ t = 'Modificador'; id = 'Tinkers 1: ferramentas > Modificador'; opcional = $true; conquista = 'tconstruct:tools/modified'; depois = 'Primeira ferramenta'; d = @(
        'Modificadores dão poderes extras a uma ferramenta, como mais velocidade, mais dano ou mais alcance. Cada ferramenta tem espaços limitados de melhoria.'
        ''
        'Coloque a ferramenta e o item do modificador na &eEstação do Tinker&r. Segure &eShift&r sobre ela para ver os espaços livres.'
        ''
        'Objetivo: aplicar um modificador.'
    ) }
    @{ t = 'Equipamento de viajante'; id = 'Tinkers 1: ferramentas > Equipamento de viajante'; opcional = $true; conquista = 'tconstruct:tools/travelers_gear'; depois = 'Primeira ferramenta'; d = @(
        'Além de ferramentas e armas, você também pode criar proteção. O &eEquipamento de Viajante&r é uma armadura do Tinkers.'
        ''
        'Assim como as ferramentas, esse conjunto aceita modificadores para ganhar melhorias de acordo com o que você precisar.'
        ''
        'Objetivo: fazer o conjunto completo de viajante.'
    ) }
    @{ t = 'Fundição frágil'; id = 'Tinkers 1: ferramentas > Fundição frágil'; marco = $true; conquista = 'tconstruct:smeltery/puny_smelting'; depois = 'Primeira ferramenta'; sub = 'Metal derretido'; d = @(
        'Para fazer peças com metais, você precisa derreter os materiais antes. O livro &eFundições Frágeis&r ensina esse primeiro passo.'
        ''
        'Os blocos carbonizados usados na estrutura saem da &eArgamassa&r queimada na fornalha.'
        ''
        'Objetivo: fazer o livro &eFundições Frágeis&r.'
    ); p = 'tconstruct:grout'; n = 16 }
    @{ t = 'Derretedor'; id = 'Tinkers 1: ferramentas > Derretedor'; conquista = 'tconstruct:smeltery/melter'; depois = 'Fundição frágil'; d = @(
        'Coloque o &eFundidor Carbonizado&r em cima de um &eAquecedor Carbonizado&r com combustível, uma &eTorneira Carbonizada&r ao lado e uma &eMesa de Fundição Carbonizada&r embaixo dela.'
        ''
        'Ponha metal no fundidor e clique com o botão direito na torneira para despejar.'
        ''
        'Objetivo: montar o derretedor completo.'
    ) }
    @{ t = 'Molde de areia'; id = 'Tinkers 1: ferramentas > Molde de areia'; opcional = $true; conquista = 'tconstruct:smeltery/sand_casting'; depois = 'Derretedor'; d = @(
        'Para transformar o metal líquido despejado pela torneira em uma peça, você precisa de um molde na mesa.'
        ''
        'O &eMolde de Areia&r dá forma ao metal derretido, mas é uma opção simples que some depois de um único uso.'
        ''
        'Objetivo: fazer um &eMolde de Areia&r.'
    ) }
    @{ t = 'Molde de ouro'; id = 'Tinkers 1: ferramentas > Molde de ouro'; opcional = $true; conquista = 'tconstruct:smeltery/gold_casting'; depois = 'Molde de areia'; d = @(
        'Ao contrário do modelo de areia, o &eMolde de Ouro&r nunca gasta e pode ser reaproveitado quantas vezes quiser.'
        ''
        'Para criar o seu, coloque uma peça sobre a &eMesa de Fundição Carbonizada&r e despeje &eouro derretido&r em cima dela.'
        ''
        'Objetivo: fazer um &eMolde de Ouro&r.'
    ) }
    @{ t = 'Fundição poderosa'; id = 'Tinkers 1: ferramentas > Fundição poderosa'; marco = $true; conquista = 'tconstruct:smeltery/mighty_smelting'; depois = 'Derretedor'; sub = 'A fundição grande'; d = @(
        'Quando o derretedor simples não der conta, você pode partir para uma estrutura maior.'
        ''
        'A &eFundição&r grande derrete vários metais ao mesmo tempo e mistura ligas. O livro &eFundições Poderosas&r mostra como montar tudo.'
        ''
        'Objetivo: fazer o livro &eFundições Poderosas&r.'
    ) }
    @{ t = 'Controlador da Fundição'; id = 'Tinkers 1: ferramentas > Controlador da Fundição'; conquista = 'tconstruct:smeltery/structure'; depois = 'Fundição poderosa'; d = @(
        'O &eControlador da Fundição&r é feito despejando &ecobre derretido&r. Monte a estrutura com tijolos carbonizados, um &eDreno Carbonizado&r e um &eTanque de Combustível Carbonizado&r com lava.'
        ''
        'Siga o desenho mostrado no livro &eFundições Poderosas&r para não errar a posição dos blocos.'
        ''
        'Objetivo: montar a fundição e abrir a tela dela.'
    ) }
    @{ t = 'Bigorna do Tinker'; id = 'Tinkers 1: ferramentas > Bigorna do Tinker'; opcional = $true; conquista = 'tconstruct:smeltery/tinkers_anvil'; depois = 'Controlador da Fundição'; d = @(
        'Com a fundição grande funcionando, você libera acesso a ferramentas maiores. A &eBigorna do Tinker&r serve para montar peças grandes, como o martelo e o cutelo.'
        ''
        'Para fazer essa bancada, você vai precisar de uma liga preparada na própria fundição.'
        ''
        'Objetivo: fazer a &eBigorna do Tinker&r.'
    ) }
    @{ t = 'Nível netherita'; id = 'Tinkers 1: ferramentas > Nível netherita'; marco = $true; opcional = $true; conquista = 'tconstruct:tools/netherite_tier'; depois = 'Controlador da Fundição'; d = @(
        'Materiais mais avançados permitem que suas ferramentas quebrem blocos mais duros. Algumas peças alcançam até o nível netherita de mineração.'
        ''
        'Passe o mouse sobre o material da cabeça da ferramenta para conferir o nível que ele oferece.'
        ''
        'Objetivo: fazer uma ferramenta com nível de mineração netherita.'
    ) }
    @{ t = 'Números da cabeça'; marco = $true; depois = 'Primeira peça'; sub = 'Materiais iniciais'; d = @(
        'Passe o mouse sobre um material na bancada para ver os quatro números da cabeça: durabilidade, velocidade, nível de mineração e dano.'
        ''
        'Cada material também dá efeitos extras conforme a parte onde entra na ferramenta, como cabeça, cabo ou amarração.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'tconstruct:part_chest' }
    @{ t = 'Madeira, pedra e osso'; item = 'tconstruct:pick_head'; depois = 'Números da cabeça'; d = @(
        'Na bancada você faz cabeças de &eMadeira&r (durabilidade 60, efeito &eCultivado 1&r: rende mais material ao reparar) e &eRocha&r (130, &eLigado à Pedra 1&r: minera mais rápido ao desgastar, com menos dano).'
        ''
        '&eSílex&r (85, &eDentado 1&r) ganha dano e perde velocidade ao gastar, e &eOsso&r (100, &ePerfuração 1&r) fura parte da armadura.'
        ''
        'Objetivo: fazer 1 &eCabeça de Picareta&r.'
    ) }
    @{ t = 'Cobre e ferro'; depois = 'Madeira, pedra e osso'; d = @(
        '&eCobre&r pode ser feito na bancada e alcança nível ferro (durabilidade 210, velocidade 5.0). Seu efeito &eAnão 1&r acelera a mineração quanto mais fundo você cava.'
        ''
        '&eFerro&r precisa ser derretido para virar peça (durabilidade 250, velocidade 6.0, dano 2.0) e traz &eMagnético 1&r, que atrai itens próximos ao acertar alvos.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Cabo e amarração'; item = 'tconstruct:tool_binding'; depois = 'Madeira, pedra e osso'; d = @(
        'Alguns materiais não servem de cabeça, mas servem de amarração. &eCorda&r dá &eFibroso 1&r: a ferramenta pode ser consertada com corda.'
        ''
        '&eCouro&r dá &eCurtido 1&r, que evita o dano dobrado de certas ações. &eTrepadeira&r dá &eEnergia Solar 1&r, e a ferramenta gasta menos sob a luz do sol.'
        ''
        'Objetivo: fazer 1 &eLigamento de Ferramenta&r.'
    ) }
    @{ t = 'Kit de reparo'; opcional = $true; depois = 'Cabo e amarração'; d = @(
        'Você pode moldar um &eKit de Reparo&r com o mesmo material da cabeça no &eMontador de Peças&r ou na mesa de fundição.'
        ''
        'Junte o kit à ferramenta na grade de fabricação ou na &eEstação do Tinker&r. Ferramentas com &eMadeira&r (&eCultivado 1&r) rendem mais material ao reparar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Espaços de melhoria'; marco = $true; depois = 'Primeira ferramenta'; sub = 'Modificadores iniciais'; d = @(
        'Cada modificador consome um tipo de espaço: melhoria, habilidade ou defesa. Alguns especiais não gastam espaço algum.'
        ''
        'Segure &eShift&r sobre a ferramenta para ver quantos espaços livres ainda restam. Guarde os &eReforços de Esmeralda&r deste prêmio para proteger sua ferramenta.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'tconstruct:emerald_reinforcement'; n = 4 }
    @{ t = 'Velocidade e pressa'; depois = 'Espaços de melhoria'; d = @(
        'Para minerar mais rápido, aplique &ePressa&r usando &epó de redstone&r ou bloco de redstone (até nível 5, gasta 1 melhoria).'
        ''
        'Em armas corpo a corpo, &eGolpe Rápido&r usa ametista (até nível 5) para tornar a arma mais leve e fácil de manejar. Aperte &eR&r no item.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Afiação e combate'; depois = 'Velocidade e pressa'; d = @(
        'Para aumentar o dano corpo a corpo, aplique &eAfiação&r com &equartzo&r ou bloco de quartzo (até nível 5, gasta 1 melhoria).'
        ''
        'Há bônus específicos contra monstros: &eGolpeada&r usa fatia de melancia reluzente contra mortos-vivos, e &eRuína dos Sssss&r usa olho de aranha fermentado contra aranhas e creepers. Aperte &eR&r no item.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Reforço e durabilidade'; opcional = $true; depois = 'Espaços de melhoria'; d = @(
        '&eReforçado&r usa &eReforço de Esmeralda&r (até nível 5, 1 melhoria) para reduzir a chance de a ferramenta perder durabilidade.'
        ''
        '&eDiamante&r e &eEsmeralda&r (nível 1, 1 melhoria cada) aumentam a durabilidade; o diamante melhora atributos, e a esmeralda reforça bônus condicionais. Aperte &eR&r no item.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Sorte e utilidades'; opcional = $true; depois = 'Afiação e combate'; d = @(
        '&eSorte&r aumenta os itens obtidos ao minerar ou matar monstros. O nível 1 gasta 1 espaço de habilidade e pede cobre, flor azul e bloco de lápis-lazúli. Os níveis 2 e 3 não gastam espaço e pedem outros itens.'
        ''
        '&eMagnético&r (bússola, até nível 5) atrai itens próximos e &eExperiente&r (frasco de experiência, até nível 5) dá XP bônus. Aperte &eR&r no item.'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
