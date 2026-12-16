@{ t = 'Create 1: giro'; g = 'Create'; era = 2; icone = 'create:cogwheel'; sub = 'Aprenda a gerar e levar rotação para suas primeiras máquinas.'; m = @(
    @{ t = 'Introdução ao Create'; id = 'Create 1: o básico > O que é o Create'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'O &eCreate&r é um mod de máquinas movidas por &erotação&r, como um moinho de verdade. Algo gira com água, vento ou vapor, enquanto &eeixos&r e &eengrenagens&r levam esse giro.'
        ''
        'Ele entra na &eera do ferro&r. Este capítulo ensina a gerar e levar o giro para as máquinas dos próximos capítulos.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Ponder'; id = 'Create 1: o básico > Ponder'; depois = 'Introdução ao Create'; d = @(
        'Quase todo bloco e máquina do &eCreate&r tem uma animação que mostra como ele funciona, chamada &ePonder&r. Ponha o mouse em cima de um bloco do Create na lista do JEI e aperte &eW&r.'
        ''
        'Use o Ponder sempre que uma missão deixar uma dúvida. Abra um Ponder para testar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Zinco'; id = 'Create 1: o básico > Zinco'; opcional = $true; item = 'create:zinc_ingot'; q = 4; depois = 'Ponder'; d = @(
        'O &ezinco&r é o minério novo do Create. Ele aparece em cavernas, mais fundo, como blocos verde-claros. Derreta o minério bruto na fornalha.'
        ''
        'Você só vai usar zinco na era do latão, mas já vale a pena guardar.'
        ''
        'Objetivo: 4 lingotes de zinco.'
    ) }
    @{ t = 'Liga de andesito'; id = 'Create 1: o básico > Liga de andesito'; marco = $true; item = 'create:andesite_alloy'; q = 16; depois = 'Ponder'; sub = 'O material de quase tudo'; d = @(
        'A &eliga de andesito&r está na receita de quase todas as peças do começo. Aperte &eR&r no item para ver como fazer.'
        ''
        'Faça bastante desde já, pois eixos, engrenagens e revestimentos gastam muita liga.'
        ''
        'Objetivo: 16 ligas de andesito.'
    ); p = 'create:andesite_alloy'; n = 16 }
    @{ t = 'Revestimento de andesito'; id = 'Create 1: o básico > Revestimento de andesito'; item = 'create:andesite_casing'; q = 4; depois = 'Liga de andesito'; d = @(
        'O &erevestimento de andesito&r é a carcaça de várias máquinas. Ele é feito no mundo, não na bancada.'
        ''
        'Coloque um tronco no chão, descasque com um machado e clique com o botão direito segurando a &eliga de andesito&r. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: 4 revestimentos de andesito.'
    ) }
    @{ t = 'Eixos'; id = 'Create 1: o básico > Eixos'; item = 'create:shaft'; q = 8; depois = 'Liga de andesito'; d = @(
        'O &eeixo&r leva a rotação em linha reta. Encaixe um atrás do outro, sempre na mesma direção, para estender a linha.'
        ''
        'Dá para colocar um eixo encostado ao lado de uma máquina para que ela receba o giro por ele.'
        ''
        'Objetivo: 8 eixos.'
    ) }
    @{ t = 'Manivela'; id = 'Create 1: o básico > Manivela'; opcional = $true; item = 'create:hand_crank'; depois = 'Eixos'; d = @(
        'A &emanivela&r gira as máquinas com a mão quando você segura o botão direito. Ela é boa para testar uma montagem rápida.'
        ''
        'Como girar na mão cansa, usar a &emanivela&r &cgasta fome&r.'
        ''
        'Objetivo: fazer uma manivela.'
    ) }
    @{ t = 'Roda d''água'; id = 'Create 1: o básico > Roda d''água'; marco = $true; item = 'create:water_wheel'; depois = 'Eixos'; sub = 'Primeira fonte de força'; d = @(
        'Coloque a &eroda d''água&r encostada em &eágua corrente&r: a água empurra a roda e ela gira o eixo. Ela funciona sem combustível, para sempre.'
        ''
        'Mais rodas no mesmo eixo dão mais força, e a &eroda d''água grande&r gera ainda mais.'
        ''
        'Objetivo: fazer uma roda d''água.'
    ); p = 'create:cogwheel'; n = 2 }
    @{ t = 'Engrenagens'; id = 'Create 1: o básico > Engrenagens'; item = 'create:cogwheel'; q = 4; depois = 'Eixos'; d = @(
        'A &eengrenagem&r passa o giro para os lados, e duas encostadas giram em &esentidos opostos&r. Ponha uma no meio de um eixo para girar junto.'
        ''
        'A &eengrenagem grande&r faz curvas e muda a velocidade com a pequena: da grande para a pequena aumenta, e da pequena para a grande diminui.'
        ''
        'Objetivo: 4 engrenagens.'
    ) }
    @{ t = 'Caixa de engrenagens'; id = 'Create 1: o básico > Caixa de engrenagens'; item = 'create:gearbox'; depois = 'Engrenagens'; d = @(
        'A &ecaixa de engrenagens&r faz curvas de 90 graus em pouco espaço na sua rede de rotação.'
        ''
        'Ela também pode dividir um giro em até quatro saídas ao mesmo tempo.'
        ''
        'Objetivo: fazer uma caixa de engrenagens.'
    ) }
    @{ t = 'Stress'; id = 'Create 1: o básico > Stress'; marco = $true; item = 'create:stressometer'; depois = 'Roda d''água'; sub = 'Por que a máquina parou?'; d = @(
        '{image:create:textures/item/goggles.png width:32 height:32 align:center}'
        ''
        'Cada máquina gasta &eesforço&r (SU) e cada fonte aguenta um limite. Passou do limite, &ctudo para&r. Ponha mais fontes ou baixe a velocidade.'
        ''
        'O &emedidor de stress&r mostra quanto da rede está em uso. Já o &evelocímetro&r mostra o giro em RPM ao olhar com os óculos.'
        ''
        'Objetivo: fazer um medidor de stress.'
    ); p = 'create:shaft'; n = 4 }
    @{ t = 'Óculos de engenheiro'; id = 'Create 1: o básico > Óculos de engenheiro'; item = 'create:goggles'; depois = 'Roda d''água'; d = @(
        'Com os &eóculos de engenheiro&r na cabeça, olhe para uma máquina para ver a &evelocidade&r e o &eesforço&r dela.'
        ''
        'Eles pedem chapa de ouro feita na &eprensa&r, do capítulo Create 2. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer os óculos de engenheiro.'
    ) }
    @{ t = 'Chave inglesa'; id = 'Create 1: o básico > Chave inglesa'; item = 'create:wrench'; depois = 'Engrenagens'; d = @(
        'A &echave inglesa&r é a ferramenta do Create. Use &eBotão direito&r para girar um bloco e &eShift + botão direito&r para pegar uma máquina sem perder o conteúdo.'
        ''
        'Ela usa chapas de ouro feitas na &eprensa&r, do capítulo Create 2. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer a chave inglesa.'
    ) }
    @{ t = 'Correia'; id = 'Create 1: o básico > Correia'; opcional = $true; item = 'create:encased_chain_drive'; q = 2; depois = 'Stress'; d = @(
        'A &ecaixa de correia&r leva o giro para os lados sem engrenagem. Coloque duas ou mais encostadas em linha para passar a rotação.'
        ''
        'Use a &echave inglesa&r para girar uma delas em 90 graus. A versão ajustável muda a velocidade com redstone.'
        ''
        'Objetivo: 2 caixas de correia.'
    ) }
    @{ t = 'Embreagem e câmbio'; id = 'Create 1: o básico > Embreagem'; opcional = $true; item = 'create:clutch'; depois = 'Stress'; d = @(
        'A &eembreagem&r corta o giro ao receber sinal de redstone, servindo para ligar e desligar uma parte da rede.'
        ''
        'Já o &ecâmbio&r inverte o sentido do giro com redstone, útil para portas e elevadores que sobem e descem.'
        ''
        'Objetivo: fazer uma embreagem.'
    ) }
    @{ t = 'Montar a força'; depois = 'Stress'; item = 'create:large_cogwheel'; q = 2; d = @(
        'Coloque a &eroda d''água&r (&eW&r no item) em água corrente e estenda o giro com um &eeixo&r (&eW&r no item).'
        ''
        'Para dobrar a velocidade, encaixe uma &eengrenagem grande&r (&eW&r no item) na diagonal de uma &eengrenagem&r pequena, passando da grande para a pequena.'
        ''
        'Aperte &eR&r na engrenagem grande para ver a receita.'
        ''
        'Objetivo: 2 engrenagens grandes.'
    ) }
    @{ t = 'Ligar a transmissão'; depois = 'Montar a força'; d = @(
        'Use uma &ecaixa de engrenagens&r (&eW&r no item) para fazer curva de 90 graus até a bancada da oficina e conecte o &emedidor de stress&r (&eW&r no item) na linha.'
        ''
        'Confirme que a água gira a roda e todas as engrenagens giram juntas sem parar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Testar a oficina'; depois = 'Ligar a transmissão'; marco = $true; sub = 'Projeto da oficina'; item = 'create:speedometer'; q = 1; d = @(
        'Coloque o &evelocímetro&r (&eW&r no item; aperte &eR&r para ver a receita) depois da troca de engrenagens.'
        ''
        'Com os &eóculos de engenheiro&r, olhe os dois medidores para confirmar que o giro dobrou em RPM e que o esforço está abaixo do limite.'
        ''
        'Objetivo: fazer 1 velocímetro.'
    ); p = 'create:shaft'; n = 8 }
) }
