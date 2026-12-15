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

  Regra: Troca do termo "exceção" e etiqueta (RN1)

    @CT01 @positivo @prioridade-média @RN1 @AC1
    Cenário: CT01 - Menus, títulos, abas, botões, colunas e filtros usam "Personalizada"
      Dado que estou logado como Administrador
      Quando navego pelo menu, listagem, criação, edição e parametrizações das jornadas
      E procuro os termos "exceção" e "exceções"
      Então não encontro nenhuma ocorrência de "exceção" ligada a jornada
      E vejo "Parametrizações das Jornadas Personalizadas", "Jornada Personalizada" e "Criar Jornada Personalizada"

    @CT02 @positivo @prioridade-média @RN1 @AC1
    Cenário: CT02 - Mensagens de aviso e de erro e textos de ajuda usam "Personalizada"
      Dado que estou logado como Administrador
      Quando provoco os avisos e erros de jornada da RN6
      E abro os textos de ajuda das telas de jornada
      Então nenhum texto de jornada contém "exceção"

    @CT03 @positivo @prioridade-média @RN1 @AC1
    Cenário: CT03 - E-mails ligados a jornada usam "Personalizada"
      Dado que existe uma Jornada Personalizada Ativa
      Quando cadastro um colaborador novo que se encaixa nessa jornada
      E confiro os e-mails de jornada disparados
      Então nenhum e-mail de jornada contém "exceção"

    @CT04 @positivo @prioridade-média @RN1 @AC1
    Cenário: CT04 - Relatórios exportados usam "Personalizada"
      Dado que existem colaboradores na Jornada Padrão e numa Jornada Personalizada
      Quando exporto os relatórios de jornada
      Então os cabeçalhos e valores usam "Personalizada"
      E não há ocorrência de "exceção"

    @CT05 @positivo @prioridade-média @RN1 @AC1
    Cenário: CT05 - Logs de Auditoria usam "Personalizada"
      Dado que estou logado como Administrador
      Quando crio e ativo uma Jornada Personalizada
      E consulto os Logs de Auditoria
      Então os registros dessas ações usam "Personalizada" e não "exceção"

    @CT06 @positivo @prioridade-média @RN1 @AC1
    Cenário: CT06 - Painel de Acompanhamento usa "Personalizada"
      Dado que existe um colaborador numa Jornada Personalizada
      Quando abro o Painel de Acompanhamento
      E confiro colunas, filtros e rótulos
      Então nenhum rótulo de jornada contém "exceção"

    @CT07 @positivo @prioridade-média @RN1 @AC1
    Cenário: CT07 - Indicadores > Comparativo entre Jornadas usa "Personalizada"
      Dado que existem dados da Jornada Padrão e de Jornadas Personalizadas
      Quando abro Indicadores > Comparativo entre Jornadas
      Então o antigo rótulo "Exceção" aparece como "Personalizada"

    @CT08 @positivo @prioridade-baixa @RN1 @AC2
    Cenário: CT08 - Etiqueta "Padrão" só na Jornada Padrão
      Dado que existem a Jornada Padrão, uma Personalizada criada e uma Personalizada duplicada
      Quando abro a listagem de jornadas
      Então a "Jornada Onboarding Padrão" mantém o nome e a etiqueta "Padrão"
      E as Personalizadas, inclusive a duplicada, não têm etiqueta

  Regra: Cadastro da abrangência (RN2, RN3, RN5)

    @CT09 @positivo @prioridade-alta @RN2
    Cenário: CT09 - Criar Personalizada com uma empresa
      Dado que estou logado como Administrador
      Quando crio a Jornada Personalizada "JP-01" com Empresa B e Centro de Custo "TI (B)"
      E concluo o passo "Dados básicos"
      E reabro a jornada
      Então a jornada está gravada com Empresa B e Centro de Custo "TI (B)"
      E os demais campos estão em "Todas"

    @CT10 @positivo @prioridade-alta @RN2 @AC3
    Cenário: CT10 - Criar Personalizada com várias empresas, cada uma com seus itens
      Dado que estou logado como Administrador
      Quando crio a Jornada Personalizada "JP-02" com as Empresas A e B
      E na Empresa A escolho a Unidade "U-A1" e o Centro de Custo "Comercial (A)"
      E na Empresa B escolho o Cargo "Analista (B)"
      E concluo o passo "Dados básicos" e reabro a jornada
      Então existe uma só jornada com os itens agrupados pela empresa correta

    @CT11 @positivo @prioridade-alta @RN2 @AC8
    Cenário: CT11 - Itens de mesmo nome em empresas diferentes são identificáveis e distintos
      Dado que as Empresas A e B têm um Centro de Custo chamado "Comercial"
      E estou criando uma jornada com as Empresas A e B
      Quando abro a lista de Centros de Custo
      E escolho só o "Comercial" da Empresa A e salvo
      Então consigo identificar a que empresa pertence cada "Comercial"
      E apenas o "Comercial (A)" fica gravado na jornada

    @CT12 @positivo @prioridade-alta @RN2 @AC5
    Cenário: CT12 - Empresa em "Todas" com itens de empresas diferentes
      Dado que estou logado como Administrador
      Quando crio a Jornada Personalizada "JP-03" com Empresa em "Todas"
      E escolho os Centros de Custo "Comercial (A)" e "TI (B)"
      E concluo o passo "Dados básicos" e reabro a jornada
      Então a jornada está gravada
      E cada Centro de Custo continua ligado à sua própria empresa

    @CT13 @positivo @prioridade-média @RN2 @AC5 @Resposta-3
    Cenário: CT13 - Com a Empresa em "Todas", as listas trazem itens de todas as empresas
      Dado que estou criando uma jornada com Empresa em "Todas"
      Quando abro as listas de Unidade, Hierarquia, Centro de Custo e Cargo
      Então as listas trazem itens das Empresas A, B e C
      E cada item está identificado pela sua empresa

    @CT14 @negativo @prioridade-alta @RN2 @AC8
    Cenário: CT14 - Item de empresa fora da abrangência não é oferecido
      Dado que estou criando uma jornada com as Empresas A e B
      Quando abro as listas de Unidade, Hierarquia, Centro de Custo e Cargo
      Então nenhum item da Empresa C aparece para escolha

    @CT15 @positivo @prioridade-média @RN3 @AC6
    Cenário: CT15 - Cascata Empresa → Unidade → Hierarquia
      Dado que estou criando uma jornada com a Empresa A
      Quando abro a lista de Unidades
      Então são listadas só as Unidades "U-A1" e "U-A2"
      Quando escolho a Unidade "U-A1" e abro a lista de Hierarquias
      Então são listadas só as Hierarquias da Unidade "U-A1"

    @CT16 @positivo @prioridade-média @RN3 @AC6 @Resposta-13
    Cenário: CT16 - Centro de Custo e Cargo dependem só da Empresa
      Dado que estou criando uma jornada com a Empresa A e a Unidade "U-A1"
      Quando abro as listas de Centro de Custo e de Cargo
      Então são listados todos os Centros de Custo e Cargos da Empresa A
      E as listas não são filtradas por Unidade nem por Hierarquia

    @CT17 @positivo @prioridade-média @Resposta-3
    Cenário: CT17 - Unidade em "Todas" com Hierarquia específica
      Dado que estou criando uma jornada com a Empresa A
      Quando deixo a Unidade em "Todas" e escolho a Hierarquia "H-A2"
      E concluo o passo "Dados básicos"
      Então a jornada é gravada com a Hierarquia "H-A2" e a Unidade em "Todas"

    @CT18 @estado @prioridade-alta @RN5 @AC9
    Cenário: CT18 - Retirar uma empresa remove os itens dela e avisa
      Dado que estou criando uma jornada com a Empresa A e o Centro de Custo "Comercial (A)"
      E com a Empresa B, o Centro de Custo "TI (B)" e o Cargo "Analista (B)"
      Quando retiro a Empresa B da abrangência
      Então os itens "TI (B)" e "Analista (B)" são removidos automaticamente
      E o sistema avisa o Administrador listando os itens removidos
      E o Centro de Custo "Comercial (A)" é mantido

    @CT19 @estado @prioridade-média @RN5-confirmar
    Cenário: CT19 - Trocar de empresas escolhidas para "Todas" e confirmar
      Dado que estou criando uma jornada com a Empresa A e o Centro de Custo "Comercial (A)"
      Quando mudo a Empresa para "Todas"
      Então o sistema avisa que os itens já escolhidos serão limpos
      Quando confirmo o aviso
      Então os itens escolhidos são limpos

    @CT20 @estado @prioridade-média @RN5-confirmar
    Cenário: CT20 - Trocar de empresas escolhidas para "Todas" e cancelar
      Dado que estou criando uma jornada com a Empresa A e o Centro de Custo "Comercial (A)"
      Quando mudo a Empresa para "Todas"
      E cancelo o aviso de limpeza
      Então a Empresa A e o Centro de Custo "Comercial (A)" continuam escolhidos

    @CT21 @estado @prioridade-média @RN5-confirmar
    Cenário: CT21 - Trocar de "Todas" para empresas escolhidas
      Dado que estou criando uma jornada com Empresa em "Todas" e o Centro de Custo "TI (B)"
      Quando escolho a Empresa A
      Então o sistema avisa que os itens já escolhidos serão limpos
      Quando confirmo o aviso
      Então o Centro de Custo "TI (B)" é removido

  Regra: Validação na criação (RN6)

    @CT22 @negativo @prioridade-alta @RN6 @AC10 @AC17
    Cenário: CT22 - Bloqueio com todos os campos em "Todas"
      Dado que estou criando uma Jornada Personalizada
      Quando deixo todos os campos de abrangência em "Todas"
      E concluo o passo "Dados básicos"
      Então a jornada não avança
      E o sistema informa que todos os campos estão em "Todas" e que nesse caso vale a Jornada Padrão

    @CT23 @limite @prioridade-alta @RN6
    Cenário: CT23 - Limite: só um campo diferente de "Todas" (Cargo)
      Dado que não existe jornada Ativa com Empresa em "Todas" e Cargo "Gerente (A)"
      Quando crio uma jornada com Empresa em "Todas" e o Cargo "Gerente (A)"
      E concluo o passo "Dados básicos"
      Então a jornada avança para o próximo passo

    @CT24 @limite @prioridade-média @RN6
    Cenário: CT24 - Limite: só a Empresa escolhida
      Dado que não existe jornada Ativa só com a Empresa C
      Quando crio uma jornada com a Empresa C e os demais campos em "Todas"
      E concluo o passo "Dados básicos"
      Então a jornada avança para o próximo passo

    @CT25 @negativo @prioridade-alta @RN6 @AC10 @AC17
    Cenário: CT25 - Bloqueio por abrangência igual à de uma jornada Ativa
      Dado que existe a jornada "JP-Base" Ativa com Empresa A e Centro de Custo "Comercial (A)"
      Quando crio a jornada "JP-Nova" com Empresa A e Centro de Custo "Comercial (A)"
      E concluo o passo "Dados básicos"
      Então a jornada não avança
      E o sistema informa que já existe a jornada "JP-Base" com a mesma abrangência

    @CT26 @negativo @prioridade-média @RN6 @AC14
    Cenário: CT26 - Abrangência igual com os itens escolhidos em outra ordem
      Dado que existe uma jornada Ativa com as Empresas A e B e os Centros de Custo "Comercial (A)" e "Financeiro (A)"
      Quando crio outra jornada escolhendo a Empresa B antes da A
      E escolho "Financeiro (A)" antes de "Comercial (A)"
      E concluo o passo "Dados básicos"
      Então a jornada é bloqueada por abrangência igual

    @CT27 @limite @prioridade-alta @RN6 @AC15
    Cenário: CT27 - Abrangência que difere em um item é permitida
      Dado que existe a jornada "JP-Base" Ativa com Empresa A e Centro de Custo "Comercial (A)"
      Quando crio uma jornada com Empresa A e Centros de Custo "Comercial (A)" e "Financeiro (A)"
      E concluo o passo "Dados básicos"
      Então a jornada avança, mesmo cruzando com a "JP-Base"

    @CT28 @positivo @prioridade-média @AC14 @AC15
    Cenário: CT28 - Abrangência que é subconjunto de outra é permitida
      Dado que existe a jornada "JP-02" Ativa com Empresa A (Unidade "U-A1", CC "Comercial (A)") e Empresa B (Cargo "Analista (B)")
      Quando crio uma jornada só com a Empresa A, a Unidade "U-A1" e o CC "Comercial (A)"
      E concluo o passo "Dados básicos"
      Então a jornada avança, porque as empresas são diferentes

    @CT29 @limite @prioridade-alta @RN6 @AC14
    Cenário: CT29 - Empresa "Todas" × lista com todas as empresas não são iguais
      Dado que existe uma jornada Ativa com Empresa em "Todas" e Cargo "Gerente (A)"
      Quando crio uma jornada com as Empresas A, B e C e o Cargo "Gerente (A)"
      E concluo o passo "Dados básicos"
      Então a jornada avança, porque as abrangências não são iguais

    @CT30 @positivo @prioridade-alta @RN6 @AC13
    Cenário: CT30 - Abrangência igual à de uma jornada Inativa é permitida
      Dado que existe uma jornada Inativa com Empresa B e Cargo "Analista (B)"
      E não existe jornada Ativa com essa abrangência
      Quando crio uma jornada com Empresa B e Cargo "Analista (B)"
      E concluo o passo "Dados básicos"
      Então a jornada avança

    @CT31 @negativo @prioridade-alta @RN6 @AC12 @AC17
    Cenário: CT31 - Bloqueio por nome idêntico ao de uma jornada Ativa
      Dado que existe a jornada "JP-Base" Ativa
      Quando crio uma jornada com o nome "JP-Base" e abrangência válida
      E concluo o passo "Dados básicos"
      Então a jornada não avança
      E o sistema informa que já existe uma jornada com este nome

    @CT32 @negativo @prioridade-alta @RN6 @AC12
    Cenário: CT32 - Bloqueio por nome igual com outras maiúsculas e minúsculas
      Dado que existe a jornada Ativa "Integração Comercial"
      Quando crio uma jornada com o nome "integração COMERCIAL" e abrangência válida
      E concluo o passo "Dados básicos"
      Então a jornada é bloqueada por nome igual

    @CT33 @negativo @prioridade-alta @RN6 @AC12
    Cenário: CT33 - Bloqueio por nome igual sem acentos
      Dado que existe a jornada Ativa "Integração Comercial"
      Quando crio uma jornada com o nome "Integracao Comercial" e abrangência válida
      E concluo o passo "Dados básicos"
      Então a jornada é bloqueada por nome igual

    @CT34 @negativo @prioridade-média @RN6 @AC12
    Cenário: CT34 - Bloqueio por nome igual com espaços a mais
      Dado que existe a jornada Ativa "Integração Comercial"
      Quando crio uma jornada com o nome " Integração  Comercial " (espaço no início, duplo no meio e no fim)
      E concluo o passo "Dados básicos"
      Então a jornada é bloqueada por nome igual

    @CT35 @positivo @prioridade-alta @RN6 @AC13
    Cenário: CT35 - Nome igual ao de uma jornada Inativa é permitido
      Dado que existe a jornada Inativa "Jornada TI"
      E não existe jornada Ativa com esse nome
      Quando crio uma jornada com o nome "Jornada TI" e abrangência válida
      E concluo o passo "Dados básicos"
      Então a jornada avança

    @CT36 @limite @prioridade-média @RN6 @AC12
    Cenário: CT36 - Nome que difere em um caractere é permitido
      Dado que existe a jornada Ativa "Jornada TI"
      Quando crio uma jornada com o nome "Jornada TI2" e abrangência válida
      E concluo o passo "Dados básicos"
      Então a jornada avança

    @CT37 @estado @prioridade-média @RN6
    Cenário: CT37 - Corrigir a abrangência depois de um bloqueio
      Dado que a criação foi bloqueada por abrangência igual à da "JP-Base"
      Quando acrescento o Centro de Custo "Financeiro (A)"
      E concluo o passo "Dados básicos" de novo
      Então a jornada avança para o próximo passo sem resto do bloqueio anterior

  Regra: Validação na ativação (RN6)

    @CT38 @positivo @prioridade-alta @RN6 @AC11
    Cenário: CT38 - Ativar uma jornada sem conflito
      Dado que existe uma jornada Inativa criada nesta versão com nome e abrangência únicos entre as Ativas
      Quando ativo a jornada
      Então a jornada fica Ativa

    @CT39 @negativo @prioridade-alta @RN6 @AC11 @AC17
    Cenário: CT39 - Ativação bloqueada por abrangência igual
      Dado que existem as jornadas Inativas "X" e "Y" com a mesma abrangência e nomes diferentes
      E a jornada "Y" foi ativada
      Quando tento ativar a jornada "X"
      Então a jornada "X" continua Inativa
      E o sistema informa que já existe a jornada "Y" com a mesma abrangência

    @CT40 @negativo @prioridade-alta @RN6 @AC11 @AC17
    Cenário: CT40 - Ativação bloqueada por nome igual
      Dado que existe a jornada Inativa "Jornada TI" com abrangência única
      E existe outra jornada "Jornada TI" Ativa
      Quando tento ativar a jornada Inativa
      Então a jornada continua Inativa
      E o sistema informa que já existe uma jornada com este nome

  Regra: Duplicação (RN8)

    @CT41 @positivo @prioridade-média @RN8 @AC18
    Cenário: CT41 - Opção "Duplicar" em todas as jornadas
      Dado que existem a Jornada Padrão, uma Personalizada Ativa e uma Personalizada Inativa
      Quando confiro as ações disponíveis em cada jornada
      Então a opção "Duplicar" aparece nas três

    @CT42 @positivo @prioridade-média @RN8 @AC18
    Cenário: CT42 - Tela de duplicação já preenchida com os dados da original
      Dado que existe a jornada "JP-Base" com prazo definido
      Quando escolho "Duplicar" na "JP-Base"
      Então a tela pede Nome, Prazo e Abrangência
      E os três campos vêm preenchidos com os valores da "JP-Base"

    @CT43 @negativo @prioridade-média @RN8 @AC18
    Cenário: CT43 - Duplicar com o nome vazio
      Dado que a tela de duplicação está aberta
      Quando apago o Nome
      E confirmo a duplicação
      Então a duplicação não é concluída porque o Nome é obrigatório

    @CT44 @limite @prioridade-baixa @RN8 @AC18
    Cenário: CT44 - Duplicar com o prazo vazio
      Dado que a tela de duplicação está aberta
      Quando apago o Prazo
      E informo nome e abrangência válidos
      E confirmo a duplicação
      Então a jornada é duplicada, porque o Prazo não é obrigatório

    @CT45 @negativo @prioridade-alta @RN8 @AC11
    Cenário: CT45 - Duplicar uma Ativa mantendo a abrangência é bloqueado
      Dado que existe a jornada "JP-Base" Ativa
      Quando duplico a "JP-Base" com o nome "JP-Cópia" e a abrangência original
      E confirmo a duplicação
      Então a duplicação é bloqueada
      E o sistema informa que já existe a jornada "JP-Base" com a mesma abrangência

    @CT46 @negativo @prioridade-alta @RN8 @AC11 @AC12
    Cenário: CT46 - Duplicar uma Ativa mantendo o nome é bloqueado
      Dado que existe a jornada "JP-Base" Ativa
      Quando duplico a "JP-Base" mantendo o nome e trocando a abrangência
      E confirmo a duplicação
      Então a duplicação é bloqueada
      E o sistema informa que já existe uma jornada com este nome

    @CT47 @negativo @prioridade-alta @RN8 @AC11
    Cenário: CT47 - Duplicar a Padrão sem mudar a abrangência é bloqueado
      Dado que a Jornada Padrão está Ativa
      Quando duplico a Jornada Padrão com um nome novo e todos os campos em "Todas"
      E confirmo a duplicação
      Então a duplicação é bloqueada
      E o sistema informa que todos os campos estão em "Todas"

    @CT48 @positivo @prioridade-alta @RN8 @Resposta-7
    Cenário: CT48 - Duplicar uma Inativa mantendo o nome e a abrangência
      Dado que existe uma jornada Inativa sem jornada Ativa de mesmo nome ou abrangência
      Quando duplico a jornada sem alterar nada
      E confirmo a duplicação
      Então a jornada é duplicada

    @CT49 @estado @prioridade-alta @RN8 @AC20
    Cenário: CT49 - A duplicada nasce Inativa, Personalizada e sem etiqueta
      Dado que a Jornada Padrão está Ativa
      Quando duplico a Jornada Padrão com um nome novo e o Cargo "Gerente (A)"
      E confirmo a duplicação
      Então a nova jornada está Inativa
      E é uma Jornada Personalizada sem a etiqueta "Padrão"

    @CT50 @positivo @prioridade-alta @RN8 @AC19
    Cenário: CT50 - A duplicação copia toda a configuração
      Dado que a jornada de origem tem várias etapas e itens com título, link, instruções e anexos
      E tem ordem, visibilidade, conteúdo, notificações e demais dados básicos preenchidos
      Quando duplico a jornada com nome e abrangência válidos
      E comparo a nova jornada com a origem campo a campo
      Então etapas, itens, anexos, ordem, visibilidade, conteúdo, notificações e demais dados básicos são iguais aos da origem
      E nome, prazo e abrangência são os informados na duplicação

    @CT51 @positivo @prioridade-alta @RN8 @AC19
    Cenário: CT51 - A duplicação não copia colaboradores nem dados deles
      Dado que a jornada de origem tem colaboradores com progresso, itens concluídos, conclusões, pesquisas respondidas e histórico de versões
      Quando duplico a jornada
      E confiro a nova jornada e o Painel de Acompanhamento
      Então a nova jornada não tem colaboradores, progresso, conclusões, respostas nem histórico de versões

    @CT52 @integração @prioridade-alta @RN8 @AC19 @7055
    Cenário: CT52 - A duplicação não copia o vínculo com a pesquisa
      Dado que a jornada de origem tem uma Pesquisa de Experiência vinculada
      Quando duplico a jornada
      Então a nova jornada não tem pesquisa vinculada
      E a jornada de origem continua com a sua pesquisa

    @CT53 @estado @prioridade-média @RN8
    Cenário: CT53 - A duplicada é independente da original
      Dado que existe uma jornada duplicada a partir de uma original
      Quando altero um item e excluo um anexo na original
      Então a duplicada não muda
      Quando altero uma etapa na duplicada
      Então a original não muda

    @CT54 @estado @prioridade-baixa @RN8
    Cenário: CT54 - Cancelar a duplicação
      Dado que a tela de duplicação está aberta
      Quando cancelo a duplicação
      Então nenhuma jornada nova é criada

  Regra: Quem recebe a jornada – colaborador novo (RN4)

    @CT55 @positivo @prioridade-alta @RN4 @AC7
    Cenário: CT55 - Colaborador que se encaixa em todos os campos recebe a jornada
      Dado que existe uma jornada Ativa com Empresa A, Unidade "U-A1", CC "Comercial (A)" e Cargo "Analista (A)"
      E não existe outra Personalizada aplicável
      Quando cadastro um colaborador da Empresa A, Unidade "U-A1", CC "Comercial (A)" e Cargo "Analista (A)"
      Então o colaborador recebe essa jornada

    @CT56 @negativo @prioridade-alta @RN4 @AC7
    Cenário: CT56 - Colaborador que não se encaixa em um campo não recebe
      Dado que existe uma jornada Ativa com Empresa A, Unidade "U-A1", CC "Comercial (A)" e Cargo "Analista (A)"
      E não existe outra Personalizada aplicável
      Quando cadastro um colaborador da Empresa A, Unidade "U-A1", CC "Comercial (A)" e Cargo "Gerente (A)"
      Então o colaborador não recebe a Personalizada
      E recebe a Jornada Padrão (comportamento inferido)

    @CT57 @positivo @prioridade-alta @RN2 @AC4 @Resposta-1
    Cenário: CT57 - Empresa escolhida sem item no campo vale "Todas" dentro dela
      Dado que existe uma jornada Ativa com a Empresa A com CC "Comercial (A)" e a Empresa B sem Centro de Custo
      Quando cadastro um colaborador da Empresa B com CC "TI (B)"
      Então o colaborador recebe a jornada

    @CT58 @negativo @prioridade-alta @RN4 @AC4
    Cenário: CT58 - Colaborador da empresa com CC diferente do escolhido não recebe
      Dado que existe uma jornada Ativa com a Empresa A com CC "Comercial (A)" e a Empresa B sem Centro de Custo
      Quando cadastro um colaborador da Empresa A com CC "Financeiro (A)"
      Então o colaborador não recebe a jornada

    @CT59 @negativo @prioridade-alta @RN4 @AC7
    Cenário: CT59 - Colaborador de empresa fora da abrangência não recebe
      Dado que existe uma jornada Ativa com a Empresa A com CC "Comercial (A)" e a Empresa B sem Centro de Custo
      Quando cadastro um colaborador da Empresa C
      Então o colaborador não recebe a jornada

    @CT60 @positivo @prioridade-alta @RN2 @AC5
    Cenário: CT60 - Empresa em "Todas" com itens de empresas diferentes entrega às duas
      Dado que existe a jornada "JP-03" Ativa com Empresa em "Todas" e CCs "Comercial (A)" e "TI (B)"
      Quando cadastro um colaborador da Empresa A com CC "Comercial (A)"
      E cadastro um colaborador da Empresa B com CC "TI (B)"
      Então os dois colaboradores recebem a "JP-03"

    @CT61 @negativo @prioridade-alta @RN2 @AC8
    Cenário: CT61 - Item de mesmo nome em outra empresa não dá acesso
      Dado que existe uma jornada Ativa com Empresa em "Todas" e só o CC "Comercial (A)"
      Quando cadastro um colaborador da Empresa B com CC "Comercial (B)"
      Então o colaborador não recebe a jornada (comportamento inferido, ver lacuna L4)

    @CT62 @positivo @prioridade-média @RN3 @AC6
    Cenário: CT62 - A cascata não muda quem recebe
      Dado que existe uma jornada Ativa com Empresa A, Unidade "U-A1" e CC "Financeiro (A)"
      Quando cadastro um colaborador da Empresa A, Unidade "U-A1" e CC "Financeiro (A)"
      Então o colaborador recebe a jornada

    @CT63 @positivo @prioridade-média @RN4
    Cenário: CT63 - Hierarquia com nível abaixo (pendente de confirmação)
      Dado que existe uma jornada Ativa com Empresa A e Hierarquia "H-A1"
      Quando cadastro um colaborador da Empresa A na Hierarquia "H-A1.1" (nível filho)
      Então o resultado segue o comportamento atual da US-04 confirmado pelo DEV (pendente, ver lacuna L5)

  Regra: Prioridade entre jornadas – colaborador novo (RN7)

    @CT64 @positivo @prioridade-alta @RN7 @AC16
    Cenário: CT64 - Vence a jornada com mais critérios
      Dado que existe a jornada Ativa "J1" com Empresa A e CC "Comercial (A)" (2 critérios)
      E existe a jornada Ativa "J2" com Empresa A, CC "Comercial (A)" e Cargo "Analista (A)" (3 critérios)
      Quando cadastro um colaborador da Empresa A, CC "Comercial (A)" e Cargo "Analista (A)"
      Então o colaborador recebe a "J2"

    @CT65 @limite @prioridade-alta @RN7 @AC16
    Cenário: CT65 - A quantidade de itens não conta como critério
      Dado que existe a jornada Ativa "J2" com Empresa A, Unidade "U-A1" e Cargo "Analista (A)" (3 critérios)
      E depois foi criada a jornada Ativa "J1" com Empresa A e 3 Centros de Custo, incluindo "Comercial (A)" (2 critérios)
      Quando cadastro um colaborador da Empresa A, Unidade "U-A1", CC "Comercial (A)" e Cargo "Analista (A)"
      Então o colaborador recebe a "J2"

    @CT66 @limite @prioridade-alta @RN7
    Cenário: CT66 - Empresa em "Todas" não conta critério
      Dado que existe a jornada Ativa "J2" com Empresa A, Cargo "Analista (A)" e CC "Comercial (A)" (3 critérios)
      E depois foi criada a jornada Ativa "J1" com Empresa em "Todas", Cargo "Analista (A)" e CC "Comercial (A)" (2 critérios)
      Quando cadastro um colaborador da Empresa A, CC "Comercial (A)" e Cargo "Analista (A)"
      Então o colaborador recebe a "J2"

    @CT67 @positivo @prioridade-alta @RN7 @Resposta-8
    Cenário: CT67 - A contagem é feita dentro da empresa do colaborador
      Dado que existe a jornada Ativa "J1" com a Empresa A (Unidade "U-A1", CC "Comercial (A)", Cargo "Analista (A)") e a Empresa B sem itens
      E existe a jornada Ativa "J2" com Empresa B e Cargo "Analista (B)"
      Quando cadastro um colaborador da Empresa B com Cargo "Analista (B)"
      Então o colaborador recebe a "J2", porque a "J1" conta só 1 critério na Empresa B

    @CT68 @positivo @prioridade-alta @RN7 @AC16
    Cenário: CT68 - Desempate: Cargo vence Centro de Custo
      Dado que existe a jornada Ativa "J1" com Empresa em "Todas" e Cargo "Analista (A)"
      E depois foi criada a jornada Ativa "J2" com Empresa em "Todas" e CC "Comercial (A)"
      Quando cadastro um colaborador da Empresa A, CC "Comercial (A)" e Cargo "Analista (A)"
      Então o colaborador recebe a "J1"

    @CT69 @positivo @prioridade-média @RN7
    Cenário: CT69 - Desempate: Centro de Custo vence Unidade
      Dado que existe a jornada Ativa "J1" com Empresa em "Todas" e CC "Comercial (A)"
      E depois foi criada a jornada Ativa "J2" com Empresa em "Todas" e Unidade "U-A1"
      Quando cadastro um colaborador da Empresa A, Unidade "U-A1" e CC "Comercial (A)"
      Então o colaborador recebe a "J1"

    @CT70 @positivo @prioridade-média @RN7
    Cenário: CT70 - Desempate: Unidade vence Hierarquia
      Dado que existe a jornada Ativa "J1" com Empresa em "Todas" e Unidade "U-A1"
      E depois foi criada a jornada Ativa "J2" com Empresa em "Todas" e Hierarquia "H-A1"
      Quando cadastro um colaborador da Empresa A, Unidade "U-A1" e Hierarquia "H-A1"
      Então o colaborador recebe a "J1"

    @CT71 @positivo @prioridade-média @RN7
    Cenário: CT71 - Desempate: Hierarquia vence Empresa
      Dado que existe a jornada Ativa "J2" com Empresa em "Todas" e Hierarquia "H-A1"
      E depois foi criada a jornada Ativa "J1" só com a Empresa A
      Quando cadastro um colaborador da Empresa A na Hierarquia "H-A1"
      Então o colaborador recebe a "J2"

    @CT72 @positivo @prioridade-média @RN7 @AC16
    Cenário: CT72 - Empate total: vence a mais recente
      Dado que existe a jornada Ativa "J1" com Empresa em "Todas" e Cargo "Analista (A)"
      E depois foi criada a jornada Ativa "J2" com Empresa em "Todas" e Cargos "Analista (A)" e "Gerente (A)"
      Quando cadastro um colaborador da Empresa A com Cargo "Analista (A)"
      Então o colaborador recebe a "J2"

    @CT73 @positivo @prioridade-média @RN7
    Cenário: CT73 - Só concorrem as jornadas em que o colaborador se encaixa
      Dado que existe a jornada Ativa "J1" com Empresa B, Unidade "U-B1", CC "TI (B)" e Cargo "Analista (B)" (4 critérios)
      E existe a jornada Ativa "J2" só com a Empresa A (1 critério)
      Quando cadastro um colaborador da Empresa A
      Então o colaborador recebe a "J2"

    @CT74 @estado @prioridade-média @RN6 @RN7
    Cenário: CT74 - Jornada Inativa não concorre na prioridade
      Dado que existe a jornada Inativa "J1" com mais critérios que a "J2"
      E existe a jornada Ativa "J2"
      E o colaborador se encaixa nas duas
      Quando cadastro o colaborador
      Então o colaborador recebe a "J2" (comportamento inferido)

  Regra: Jornada com pesquisa (RN9) e regressão

    @CT75 @integração @prioridade-média @RN9 @AC21 @7055
    Cenário: CT75 - Inativar uma jornada com pesquisa e confirmar
      Dado que existe uma jornada Ativa com Pesquisa de Experiência vinculada
      Quando inativo a jornada
      Então o sistema avisa que a pesquisa perde a validade e pede confirmação
      Quando confirmo
      Então a jornada fica Inativa

    @CT76 @integração @prioridade-média @RN9 @AC21 @7055
    Cenário: CT76 - Inativar uma jornada com pesquisa e cancelar
      Dado que existe uma jornada Ativa com Pesquisa de Experiência vinculada
      Quando inativo a jornada
      E cancelo o aviso
      Então a jornada continua Ativa
      E a pesquisa continua valendo

    @CT77 @integração @prioridade-média @RN9 @AC21 @7055
    Cenário: CT77 - Excluir uma jornada com pesquisa pede confirmação
      Dado que existe uma jornada com Pesquisa de Experiência vinculada
      Quando escolho excluir a jornada
      Então o sistema avisa que a pesquisa perde a validade e pede confirmação

    @CT78 @integração @prioridade-média @RN9 @7055
    Cenário: CT78 - Reativar a jornada devolve a validade da pesquisa
      Dado que uma jornada com Pesquisa de Experiência vinculada foi inativada
      Quando reativo a jornada
      E confiro a pesquisa
      Então a pesquisa volta a valer

    @CT79 @regressão @prioridade-baixa @RN9
    Cenário: CT79 - Inativar uma jornada sem pesquisa não mostra aviso de pesquisa
      Dado que existe uma jornada Ativa sem pesquisa vinculada
      Quando inativo a jornada
      Então o aviso sobre pesquisa não aparece

    @CT80 @regressão @prioridade-alta @RN6 @US-ONB-04
    Cenário: CT80 - Colaborador sem Personalizada aplicável recebe a Padrão
      Dado que existem Jornadas Personalizadas Ativas só das Empresas A e B
      Quando cadastro um colaborador da Empresa C
      Então o colaborador recebe a Jornada Onboarding Padrão
