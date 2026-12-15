# language: pt
@card-6436
Funcionalidade: 6436 - Jornadas Personalizadas para várias empresas
  Como Administrador
  Quero criar uma só Jornada Personalizada e escolher as empresas, unidades, hierarquias, centros de custo e cargos em que ela vale
  Para não precisar criar uma jornada para cada empresa nem montar tudo de novo

  # Massa de dados de referência:
  #   Empresa A: U-A1 -> H-A1 (filho H-A1.1); U-A2 -> H-A2 | CC: Comercial (A), Financeiro (A) | Cargos: Analista (A), Gerente (A)
  #   Empresa B: U-B1 -> H-B1 | CC: Comercial (B), TI (B) | Cargo: Analista (B)
  #   Empresa C: U-C1 -> H-C1 | CC: Comercial (C) | Cargo: Analista (C)
  #   "Colaborador novo" = cadastrado depois da ativação da jornada.

  Contexto:
    Dado que estou logado como Administrador do Módulo Onboarding
    E a massa de dados de referência do card 6436 está cadastrada
    E a "Jornada Onboarding Padrão" está Ativa

  Regra: Abrangência com várias empresas e quem recebe (RN2, RN3, RN4, RN5)

    @CT01 @positivo @prioridade-alta @RN2 @AC3 @AC8
    Cenário: CT01 - Criar jornada com várias empresas, cada uma com seus próprios itens
      Dado que as Empresas A e B têm um Centro de Custo chamado "Comercial"
      Quando crio a Jornada Personalizada "JP-Multi" com as Empresas A e B
      E na Empresa A escolho a Unidade "U-A1" e o Centro de Custo "Comercial (A)"
      E na Empresa B escolho o Cargo "Analista (B)"
      E abro a lista de Centros de Custo
      Então cada "Comercial" aparece identificado pela sua empresa
      E nenhum item da Empresa C é oferecido
      Quando concluo o passo "Dados básicos" e reabro a jornada
      Então existe uma só jornada com "U-A1" e "Comercial (A)" na Empresa A e "Analista (B)" na Empresa B
      E o Centro de Custo "Comercial (B)" não faz parte da jornada

    @CT02 @positivo @prioridade-alta @RN2 @RN4 @AC4 @AC7 @Resposta-1
    Cenário: CT02 - Recebimento com empresas escolhidas uma a uma: campo sem item vale "Todas" na empresa
      Dado que a jornada "JP-AB" está Ativa com a Empresa A com o Centro de Custo "Comercial (A)" e a Empresa B sem Centro de Custo
      Quando cadastro um colaborador da Empresa B com o Centro de Custo "TI (B)"
      Então o colaborador recebe a "JP-AB"
      Quando cadastro um colaborador da Empresa A com o Centro de Custo "Financeiro (A)"
      Então o colaborador não recebe a "JP-AB"
      Quando cadastro um colaborador da Empresa C
      Então o colaborador não recebe a "JP-AB"

    @CT03 @positivo @prioridade-alta @RN2 @AC5 @AC8
    Cenário: CT03 - Empresa em "Todas" com itens de empresas diferentes
      Dado que não existe jornada Ativa com Empresa em "Todas" e os Centros de Custo "Comercial (A)" e "TI (B)"
      Quando crio e ativo a jornada "JP-Todas" com Empresa em "Todas" e os Centros de Custo "Comercial (A)" e "TI (B)"
      E cadastro um colaborador da Empresa A com o Centro de Custo "Comercial (A)"
      E cadastro um colaborador da Empresa B com o Centro de Custo "TI (B)"
      Então os dois colaboradores recebem a "JP-Todas"
      Quando cadastro um colaborador da Empresa A com o Centro de Custo "Financeiro (A)"
      Então o colaborador não recebe a "JP-Todas"

    @CT04 @estado @prioridade-alta @RN5 @AC9
    Cenário: CT04 - Retirar uma empresa remove os itens dela e avisa o Administrador
      Dado que estou criando uma jornada com a Empresa A e o Centro de Custo "Comercial (A)"
      E com a Empresa B, o Centro de Custo "TI (B)" e o Cargo "Analista (B)"
      Quando retiro a Empresa B da abrangência
      Então os itens "TI (B)" e "Analista (B)" são removidos automaticamente
      E o sistema avisa o Administrador listando os itens removidos
      E o Centro de Custo "Comercial (A)" é mantido

  Regra: Validação do nome e da abrangência (RN6)

    @CT05 @negativo @prioridade-alta @RN6 @RN8 @AC10 @AC11 @AC17
    Cenário: CT05 - Todos os campos em "Todas" são bloqueados na criação e na duplicação
      Dado que estou criando uma Jornada Personalizada
      Quando deixo todos os campos de abrangência em "Todas"
      E concluo o passo "Dados básicos"
      Então a jornada não avança
      E o sistema informa que todos os campos estão em "Todas" e que nesse caso vale a Jornada Padrão
      Quando duplico a Jornada Padrão com um nome novo sem alterar a abrangência
      E confirmo a duplicação
      Então a duplicação é bloqueada com o mesmo motivo

    @CT06 @negativo @prioridade-alta @RN6 @AC10 @AC14 @AC15 @AC17
    Cenário: CT06 - Abrangência igual à de uma Ativa é bloqueada, e a diferença de um item é permitida
      Dado que existe a jornada "JP-Base" Ativa com as Empresas A e B e os Centros de Custo "Comercial (A)" e "Financeiro (A)"
      Quando crio a jornada "JP-Nova" escolhendo a Empresa B antes da A
      E escolho "Financeiro (A)" antes de "Comercial (A)"
      E concluo o passo "Dados básicos"
      Então a jornada não avança
      E o sistema informa que já existe a jornada "JP-Base" com a mesma abrangência
      Quando acrescento o Cargo "Analista (B)"
      E concluo o passo "Dados básicos" de novo
      Então a jornada avança para o próximo passo

    @CT07 @negativo @prioridade-alta @RN6 @AC12 @AC13 @AC17
    Cenário: CT07 - Nome único entre as jornadas Ativas
      Dado que existe a jornada Ativa "Integração Comercial"
      E existe a jornada Inativa "Jornada TI" sem jornada Ativa com esse nome
      Quando crio uma jornada com o nome " integracao COMERCIAL " e abrangência única
      E concluo o passo "Dados básicos"
      Então a jornada não avança
      E o sistema informa que já existe uma jornada com este nome
      Quando troco o nome para "Jornada TI"
      E concluo o passo "Dados básicos" de novo
      Então a jornada avança, porque a "Jornada TI" existente está Inativa

  Regra: Duplicação e ativação (RN6, RN8)

    @CT08 @estado @prioridade-alta @RN6 @RN8 @AC11 @AC13 @AC18 @AC20
    Cenário: CT08 - Duplicar uma Inativa compara só com Ativas e a ativação valida de novo
      Dado que existe a jornada "JP-TI" Inativa com a Empresa B e o Cargo "Analista (B)"
      E não existe jornada Ativa com esse nome ou essa abrangência
      Quando escolho "Duplicar" na "JP-TI"
      Então a tela pede Nome, Prazo e Abrangência já preenchidos com os da "JP-TI"
      Quando informo o nome "JP-TI 2", mantenho a abrangência e confirmo
      Então a "JP-TI 2" é criada Inativa, como Personalizada e sem etiqueta
      Quando ativo a "JP-TI 2"
      Então a "JP-TI 2" fica Ativa
      Quando tento ativar a "JP-TI"
      Então a "JP-TI" continua Inativa
      E o sistema informa que já existe a jornada "JP-TI 2" com a mesma abrangência

    @CT09 @positivo @prioridade-alta @RN8 @AC19 @depende-7055
    Cenário: CT09 - Duplicação copia a configuração, sem colaboradores, dados deles nem a pesquisa
      Dado que a jornada "JP-Origem" Ativa tem etapas e itens com título, link, instruções e anexos
      E tem ordem, visibilidade, conteúdo, notificações e demais dados básicos preenchidos
      E tem colaboradores com progresso, itens concluídos, conclusões, pesquisas respondidas e histórico de versões
      E tem uma Pesquisa de Experiência vinculada
      Quando duplico a "JP-Origem" com o nome "JP-Cópia" e uma abrangência não usada por nenhuma jornada Ativa
      E comparo a "JP-Cópia" com a "JP-Origem"
      Então etapas, itens, anexos, ordem, visibilidade, conteúdo, notificações e demais dados básicos são iguais aos da origem
      E nome, prazo e abrangência são os informados na duplicação
      E a "JP-Cópia" não tem colaboradores, progresso, conclusões, respostas nem histórico de versões
      E a "JP-Cópia" não tem pesquisa vinculada
      E a "JP-Origem" continua com a sua pesquisa

  Regra: Prioridade entre jornadas (RN7)

    @CT10 @positivo @prioridade-alta @RN7 @AC16 @Resposta-8 @Bug-2985
    Cenário: CT10 - Vence a jornada com mais critérios, e não a de campo mais específico nem a mais recente
      Dado que a jornada "J2" foi criada e ativada com a Empresa A, a Unidade "U-A1" e o Centro de Custo "Comercial (A)" (3 critérios)
      E depois a jornada "J1" foi criada e ativada com a Empresa A e os Cargos "Analista (A)" e "Gerente (A)" (2 critérios)
      E não existe outra Jornada Personalizada aplicável
      Quando cadastro um colaborador da Empresa A, Unidade "U-A1", Centro de Custo "Comercial (A)" e Cargo "Analista (A)"
      Então o colaborador recebe a "J2"
      E não recebe a "J1"
