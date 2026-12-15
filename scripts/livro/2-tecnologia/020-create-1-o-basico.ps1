@{ t = 'Create 1: o básico'; g = 'Tecnologia'; icone = 'create:cogwheel'; sub = 'Máquinas que funcionam com rotação'; m = @(
    @{ t = 'O que é o Create'; marco = $true; sub = 'Comece por aqui'; d = @(
        'O &eCreate&r é um mod de máquinas movidas por &erotação&r, como um moinho de verdade. Algo gira (água, vento, vapor), &eeixos&r e &eengrenagens&r levam o giro, e as máquinas trabalham sozinhas.'
        ''
        'Ele entra na &eera do ferro&r. Este capítulo ensina a gerar e levar o giro. Os próximos usam esse giro para fazer máquinas.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Ponder'; depois = 'O que é o Create'; d = @(
        'Quase todo bloco e máquina do Create tem uma animação que mostra como ele funciona: o &aPonder&r. Ponha o mouse em cima de um bloco do Create na lista do JEI e aperte &eW&r.'
        ''
        'Use o Ponder sempre que uma missão deixar uma dúvida. É a melhor aula do mod.'
        ''
        'Objetivo: abrir um Ponder e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Zinco'; depois = 'Ponder'; d = @(
        'O &ezinco&r é o minério novo do Create. Aparece em cavernas, mais fundo, como blocos verde-claros. Derreta o minério bruto na fornalha.'
        ''
        'Você só vai usar zinco na era do latão, mas é bom guardar já.'
        ''
        'Objetivo: 4 lingotes de zinco.'
    ); item = 'create:zinc_ingot'; q = 4 }
    @{ t = 'Liga de andesito'; depois = 'Ponder'; marco = $true; sub = 'O material de quase tudo'; d = @(
        'A &eliga de andesito&r está na receita de quase todas as peças do começo. Aperte &eR&r no item para ver como fazer.'
        ''
        'Faça bastante: eixos, engrenagens e revestimentos gastam muita.'
        ''
        'Objetivo: 16 ligas de andesito.'
    ); item = 'create:andesite_alloy'; q = 16; p = 'create:andesite_alloy'; n = 16 }
    @{ t = 'Revestimento de andesito'; depois = 'Liga de andesito'; d = @(
        'O &erevestimento de andesito&r é a carcaça de várias máquinas. Ele é feito no mundo, não na bancada.'
        ''
        'Coloque um tronco no chão, descasque com um machado e clique com o botão direito segurando a &eliga de andesito&r. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: 4 revestimentos de andesito.'
    ); item = 'create:andesite_casing'; q = 4 }
    @{ t = 'Eixos'; depois = 'Liga de andesito'; d = @(
        'O &eeixo&r leva a rotação em linha reta. Encaixe um atrás do outro, na mesma direção.'
        ''
        'Dá para colocar eixo ao lado de máquina: ela recebe o giro por ele.'
        ''
        'Objetivo: 8 eixos.'
    ); item = 'create:shaft'; q = 8 }
    @{ t = 'Engrenagens'; depois = 'Eixos'; d = @(
        'A &eengrenagem&r passa o giro para os lados. Duas encostadas giram em &esentidos opostos&r.'
        ''
        'Ponha uma no meio de um eixo: o eixo gira junto com ela.'
        ''
        'Objetivo: 4 engrenagens.'
    ); item = 'create:cogwheel'; q = 4 }
    @{ t = 'Chave inglesa'; depois = 'Engrenagens'; d = @(
        'A &echave inglesa&r é a ferramenta do Create. &eBotão direito&r gira o bloco para o outro lado.'
        ''
        '&eShift + botão direito&r em uma máquina pega ela de volta na hora, sem quebrar nem perder o que está dentro.'
        ''
        'Ela usa chapas de ouro feitas na &eprensa&r (capítulo &aCreate 2&r). Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer a chave inglesa.'
    ); item = 'create:wrench' }
    @{ t = 'Engrenagem grande'; depois = 'Engrenagens'; d = @(
        'A &eengrenagem grande&r faz curvas e muda a velocidade junto com a pequena. Da grande para a pequena &aaumenta&r a velocidade, da pequena para a grande &adiminui&r.'
        ''
        'Objetivo: 2 engrenagens grandes.'
    ); item = 'create:large_cogwheel'; q = 2 }
    @{ t = 'Caixa de engrenagens'; depois = 'Engrenagens'; d = @(
        'A &ecaixa de engrenagens&r faz curvas de 90 graus em pouco espaço e pode dividir um giro em até quatro saídas.'
        ''
        'Objetivo: fazer uma caixa de engrenagens.'
    ); item = 'create:gearbox' }
    @{ t = 'Manivela'; depois = 'Eixos'; d = @(
        'A &emanivela&r gira as máquinas com a mão: segure o botão direito. Boa para testar. Cansa: gasta fome.'
        ''
        'Objetivo: fazer uma manivela.'
    ); item = 'create:hand_crank' }
    @{ t = 'Roda d''água'; depois = 'Eixos'; marco = $true; sub = 'Primeira fonte de força'; d = @(
        'Coloque a &eroda d''água&r encostada em &eágua corrente&r: a água empurra a roda e ela gira o eixo. Ela funciona sem combustível, para sempre.'
        ''
        'Mais rodas no mesmo eixo, mais força. A &eroda d''água grande&r dá ainda mais.'
        ''
        'Objetivo: fazer uma roda d''água.'
    ); item = 'create:water_wheel'; p = 'create:cogwheel'; n = 2 }
    @{ t = 'Óculos de engenheiro'; depois = 'Roda d''água'; d = @(
        'Com os &eóculos&r na cabeça, olhe para uma máquina: aparecem a &evelocidade&r e o &eesforço&r dela.'
        ''
        'Eles pedem chapa de ouro feita na &eprensa&r (capítulo &aCreate 2&r). Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer os óculos de engenheiro.'
    ); item = 'create:goggles' }
    @{ t = 'Stress'; depois = 'Roda d''água'; marco = $true; sub = 'Por que a máquina parou?'; d = @(
        '{image:create:textures/item/goggles.png width:32 height:32 align:center}'
        'Cada máquina gasta &eesforço&r (SU) e cada fonte de giro aguenta um tanto de SU. Passou do limite, &ctudo para&r.'
        ''
        'Ponha mais fontes de giro ou baixe a velocidade. O &emedidor de stress&r mostra quanto da rede está em uso.'
        ''
        'Objetivo: fazer um medidor de stress.'
    ); item = 'create:stressometer'; p = 'create:shaft'; n = 4 }
    @{ t = 'Velocímetro'; depois = 'Stress'; d = @(
        'O &evelocímetro&r mostra a velocidade do giro em RPM. Coloque em um eixo da rede e olhe com os óculos.'
        ''
        'Objetivo: fazer um velocímetro.'
    ); item = 'create:speedometer' }
    @{ t = 'Embreagem'; depois = 'Stress'; opcional = $true; d = @(
        'A &eembreagem&r corta o giro quando recebe sinal de redstone. Serve para ligar e desligar uma parte da rede.'
        ''
        'Objetivo: fazer uma embreagem.'
    ); item = 'create:clutch' }
    @{ t = 'Câmbio'; depois = 'Embreagem'; opcional = $true; d = @(
        'O &ecâmbio&r inverte o sentido do giro quando recebe sinal de redstone. Bom para portas e elevadores que sobem e descem.'
        ''
        'Objetivo: fazer um câmbio.'
    ); item = 'create:gearshift' }
    @{ t = 'Correia'; depois = 'Stress'; opcional = $true; d = @(
        'A &ecaixa de correia&r leva o giro para os lados sem engrenagem. Coloque duas ou mais encostadas em linha para passar a rotação.'
        ''
        'Use a &echave inglesa&r para girar uma delas em 90 graus. A versão ajustável muda a velocidade com redstone.'
        ''
        'Objetivo: 2 caixas de correia.'
    ); item = 'create:encased_chain_drive'; q = 2 }
) }
