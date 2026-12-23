# Sistema de Criação de Monografias

> Especificação funcional, académica e técnica para transformar o actual site num ambiente digital de criação, edição, revisão e exportação de monografias, orientado pelas normas académicas fornecidas pelo utilizador.

## 1. Visão do produto

O projecto deve evoluir de um site de apresentação de uma monografia para uma plataforma onde cada utilizador possa criar e gerir trabalhos académicos completos, desde a definição do tema até à versão final pronta para revisão e entrega.

O sistema não deve limitar-se a apresentar modelos visuais. Cada secção, campo, referência, citação e elemento estrutural deve ser editável, persistente e recuperável. O documento deve poder ser reorganizado sem perder conteúdo e exportado com a formatação académica definida.

### Objectivos principais

- Criar e gerir uma ou várias monografias por utilizador.
- Guiar a elaboração do trabalho por etapas académicas.
- Aplicar automaticamente as regras de estrutura e formatação do guia fornecido.
- Permitir edição directa do conteúdo, com títulos, subtítulos, parágrafos, tabelas, imagens, gráficos e outros elementos.
- Gerir citações no texto e referências bibliográficas de forma consistente.
- Guardar automaticamente as alterações e manter histórico de versões.
- Validar a estrutura e assinalar elementos em falta ou inconsistências.
- Gerar uma pré-visualização fiel e exportar o trabalho para DOCX e PDF.
- Permitir que o autor mantenha controlo sobre as suas ideias, interpretações e conclusões.

## 2. Norma académica de referência

A implementação deve tomar como fonte principal o documento **“Material de IPC - Prof. Milton Capitão - Actualizado”**, especialmente a Unidade V — Estrutura do Trabalho Científico e a Unidade VI — Normas de Citações e Referências Bibliográficas. Deve também considerar o documento **“Normas APA 6.ª Edição para Trabalhos de IPC”** e o material complementar sobre citações e referências em APA 6.ª edição.

### 2.1. Regras de apresentação

| Elemento | Regra indicada no material de IPC |
|---|---|
| Papel | A4 (21 × 29,7 cm), branco |
| Margem superior | 3 cm |
| Margem esquerda | 3 cm |
| Margem inferior | 2 cm |
| Margem direita | 2 cm |
| Fonte do corpo | Times New Roman, tamanho 12 |
| Cor do texto | Preto, excepto ilustrações |
| Alinhamento do corpo | Justificado |
| Espaçamento entre linhas | 1,5 |
| Espaçamento entre parágrafos | 6 pt antes e depois |
| Recuo da primeira linha | 1,25 cm |
| Títulos | Alinhados à esquerda, numerados e hierarquizados |
| Numeração dos elementos textuais | Da Introdução à Conclusão |
| Citações directas longas | Espaçamento simples, recuo de 1 cm à esquerda e à direita; Times New Roman 11 ou Arial 10, conforme o guia |

O documento resumido de APA 6.ª edição também menciona numeração no canto superior direito. A aplicação deve disponibilizar essa configuração como regra do perfil APA do projecto e permitir validá-la contra as instruções específicas da instituição. Em caso de divergência entre documentos, a regra institucional confirmada pelo orientador deve prevalecer.

### 2.2. Estrutura do trabalho

A plataforma deve organizar o documento em três grandes partes, de acordo com o material de IPC.

#### A. Elementos pré-textuais

- Capa.
- Folha de rosto.
- Dedicatória (opcional).
- Agradecimentos (opcional).
- Epígrafe (opcional).
- Resumo.
- Palavras-chave.
- Listas de tabelas, figuras e outras ilustrações, quando aplicável.
- Lista de siglas, símbolos e abreviaturas, quando aplicável.
- Sumário (o guia assinala-o como opcional; a plataforma pode disponibilizá-lo como elemento configurável).

#### B. Elementos textuais

- Introdução.
- Desenvolvimento:
  - Fundamentação teórica;
  - Revisão da literatura;
  - Capítulos e subcapítulos definidos pelo autor;
  - Metodologia;
  - Apresentação, análise e discussão dos resultados, quando aplicável.
- Conclusão.

A organização concreta do desenvolvimento deve ser adaptável à área científica, ao tipo de pesquisa e às orientações do curso. O sistema não deve impor capítulos que não façam sentido para o desenho metodológico escolhido.

#### C. Elementos pós-textuais

- Referências bibliográficas (obrigatórias).
- Apêndices (opcionais).
- Anexos (opcionais).

### 2.3. Numeração e hierarquia

- Os elementos textuais devem ser numerados da Introdução à Conclusão.
- Os títulos devem respeitar uma hierarquia visual e numérica coerente.
- O número deve ficar separado do título por um espaço.
- A plataforma deve renumerar automaticamente capítulos e subcapítulos quando o autor altera a ordem ou a hierarquia.
- Os elementos pré-textuais e pós-textuais devem respeitar a configuração definida no perfil de formatação, sem receber numeração indevida.

## 3. Citações e referências bibliográficas

O perfil bibliográfico de referência é **APA, 6.ª edição**, conforme os materiais fornecidos. A implementação deve seguir esse perfil de forma consistente, sem misturar automaticamente regras de APA 7, ABNT, Chicago ou outros estilos.

### 3.1. Citações directas curtas

Segundo o guia, citações directas com até 40 palavras ou até três linhas devem ser integradas no parágrafo, entre aspas, acompanhadas por autor, ano e localização da fonte.

Exemplo ilustrativo:

> “Texto transcrito da fonte consultada” (Apelido, 2020, p. 25).

### 3.2. Citações directas longas

Citações com mais de 40 palavras devem ser apresentadas em bloco separado, sem aspas, com espaçamento simples e recuo de 1 cm à esquerda e à direita. O guia indica Times New Roman 11 ou Arial 10 para este tipo de citação.

A plataforma deve aplicar automaticamente o estilo de bloco e solicitar a página ou localização exacta da fonte sempre que o utilizador marcar um excerto como citação directa.

### 3.3. Citações indirectas

As paráfrases devem identificar o apelido do autor e o ano de publicação. A indicação da página pode ser registada como informação adicional para facilitar a verificação da fonte.

Exemplos:

- Forma narrativa: Apelido (2020) defende que...
- Forma parentética: ... (Apelido, 2020).

O sistema deve distinguir uma paráfrase de uma transcrição literal e nunca apresentar texto gerado como se fosse uma citação real de um autor.

### 3.4. Múltiplos autores

O gestor de referências deve suportar as regras de autoria indicadas no guia APA 6.ª edição, incluindo obras com um autor, dois autores, três a cinco autores e seis ou mais autores. A forma de apresentação no texto e na lista final deve ser produzida pelo mesmo motor bibliográfico para evitar divergências.

### 3.5. Referências bibliográficas

- Organizar a lista por ordem alfabética do apelido do primeiro autor.
- Incluir apenas fontes efectivamente citadas no trabalho.
- Garantir que cada citação bibliográfica tem uma referência correspondente.
- Garantir que cada referência listada é utilizada no texto, salvo excepção institucional explicitamente configurada.
- Suportar livros, capítulos de livros, artigos científicos, jornais, revistas, documentos institucionais, páginas web, documentos electrónicos, teses e dissertações.
- Registar DOI ou URL quando aplicável.
- Permitir registo manual e importação assistida de metadados, sempre com confirmação do utilizador.

A plataforma deve apresentar avisos quando existirem citações sem referência, referências não citadas, autores ou datas em falta, ou dados bibliográficos incompletos. Não deve inventar páginas, DOI, datas, editoras ou autores.

## 4. Fluxo de criação de uma monografia

O processo deve ser guiado, mas não rígido.

1. **Criar projecto:** título provisório, instituição, curso, autor, orientador, local e ano.
2. **Definir o tema:** assunto, delimitação temporal, espacial e temática.
3. **Formular o problema:** pergunta de investigação clara, delimitada e investigável.
4. **Definir objectivos:** objectivo geral e objectivos específicos alinhados com o problema.
5. **Justificar a pesquisa:** relevância científica, social, académica e prática.
6. **Definir hipóteses ou questões de investigação:** quando aplicável ao desenho do estudo.
7. **Identificar variáveis ou categorias de análise:** quando aplicável.
8. **Escolher a metodologia:** abordagem, tipo de pesquisa, métodos, técnicas, instrumentos, população e amostra, quando aplicável.
9. **Construir a fundamentação teórica:** conceitos, autores, correntes, divergências, convergências e lacunas.
10. **Desenvolver os capítulos:** redigir, organizar e rever cada secção.
11. **Tratar e discutir os resultados:** relacionar evidências, objectivos, hipóteses e literatura.
12. **Redigir a conclusão:** responder ao problema à luz dos resultados, apresentar implicações e sugestões de pesquisas futuras.
13. **Organizar referências e elementos finais.**
14. **Validar e exportar:** verificar estrutura, citações, referências e formatação antes da exportação.

O sistema deve permitir avançar, recuar e alterar etapas sem bloquear o acesso ao documento.

## 5. Requisitos funcionais

### 5.1. Gestão de projectos

- Criar, duplicar, arquivar e eliminar projectos, com confirmação.
- Guardar título, tema, autor, curso, instituição, orientador, ano e estado.
- Permitir que cada utilizador tenha vários projectos independentes.
- Distinguir rascunho, em desenvolvimento, em revisão e versão final.
- Permitir partilha controlada com orientadores ou colaboradores, caso essa funcionalidade seja activada.

### 5.2. Editor académico

- Editar títulos, subtítulos e parágrafos directamente no documento.
- Adicionar, remover, mover e reorganizar secções.
- Inserir tabelas, imagens, gráficos, quadros, legendas e notas.
- Criar listas numeradas e não numeradas.
- Inserir citações e referências a partir do gestor bibliográfico.
- Aplicar estilos sem permitir que formatação manual desorganize o documento inteiro.
- Disponibilizar edição confortável em computador, tablet e telemóvel.
- Preservar o conteúdo quando o utilizador muda de secção, fecha o navegador ou perde temporariamente a ligação.

### 5.3. Inserção de conteúdo

O botão de adição deve ser simples, responsivo e contextual. Ao utilizá-lo, o autor deve poder inserir, no ponto seleccionado:

- Título ou subtítulo;
- Parágrafo;
- Citação curta ou longa;
- Tabela;
- Imagem ou figura;
- Gráfico ou quadro;
- Lista;
- Nota ou legenda.

Os blocos devem poder ser editados, movidos e eliminados. A eliminação deve pedir confirmação quando houver conteúdo relevante.

### 5.4. Gestor de referências

Cada fonte deve possuir, sempre que aplicável:

- Tipo de documento;
- Autor ou autores;
- Ano e data;
- Título;
- Título da publicação;
- Edição e volume;
- Número ou fascículo;
- Páginas;
- Local e editora;
- DOI ou URL;
- Data de consulta, quando necessária.

A mesma fonte deve poder ser citada várias vezes sem ser registada repetidamente.

### 5.5. Revisão e validação

Criar um painel de verificação com, pelo menos:

- Elementos obrigatórios em falta;
- Secções vazias;
- Problemas na hierarquia dos títulos;
- Numeração inconsistente;
- Citações sem referência;
- Referências não citadas;
- Fontes com metadados incompletos;
- Citações directas sem página/localização;
- Elementos gráficos sem legenda ou identificação;
- Desvios de formatação;
- Campos por preencher na capa e folha de rosto.

Cada alerta deve indicar a localização do problema e uma acção possível. A validação é assistiva: não deve declarar que um trabalho é cientificamente correcto apenas por cumprir regras formais.

## 6. Qualidade científica e apoio à escrita

O sistema deve apoiar a produção académica sem substituir o pensamento do autor.

- Distinguir claramente texto do autor, paráfrase, citação directa, comentário e conteúdo sugerido.
- Incentivar a comparação crítica entre autores, teorias e resultados.
- Ajudar a identificar convergências, divergências, limitações e lacunas na literatura.
- Verificar a coerência entre problema, objectivos, metodologia, resultados e conclusão.
- Sugerir melhorias de clareza, coesão, precisão conceptual e linguagem científica.
- Não inventar autores, obras, citações, resultados, dados de campo ou referências.
- Não criar resultados empíricos fictícios.
- Não afirmar que foi realizada uma pesquisa, entrevista ou recolha de dados sem evidência fornecida pelo autor.
- Assinalar conteúdo que necessita de fonte ou confirmação.
- Manter a decisão final sobre argumentos, interpretações e conclusões com o autor.

Qualquer funcionalidade de IA deve apresentar sugestões como propostas editáveis e identificáveis, nunca como factos automaticamente validados.

## 7. Exportação e impressão

A exportação deve produzir documentos utilizáveis academicamente, não apenas capturas da página web.

### DOCX

- Documento A4;
- Margens configuradas segundo o perfil académico;
- Estilos reais de títulos e parágrafos;
- Numeração automática;
- Cabeçalhos e paginação;
- Sumário actualizável;
- Citações e referências formatadas;
- Imagens, tabelas e legendas preservadas;
- Quebras de página e secção coerentes.

### PDF

- Paginação estável;
- Tipografia e margens consistentes;
- Sumário e numeração;
- Tabelas e imagens sem cortes;
- Texto seleccionável e pesquisável;
- Resultado visual próximo do DOCX.

Antes de exportar, apresentar uma pré-visualização e um relatório de validação. O utilizador deve poder exportar um rascunho mesmo que existam avisos, mas o sistema deve distinguir claramente rascunho de versão validada.

## 8. Arquitectura técnica de referência

### Estado actual conhecido

O projecto existente utiliza uma página web baseada em HTML, CSS e JavaScript, com integração ao Supabase. A autenticação e os papéis editoriais já foram preparados para o site actual. Existe uma funcionalidade de edição de textos e armazenamento de conteúdos em Supabase.

A plataforma de monografias deve evoluir a partir deste projecto de forma incremental. Não se deve substituir a aplicação actual nem introduzir uma nova tecnologia sem avaliar primeiro a compatibilidade, o custo e o impacto sobre o que já funciona.

### Componentes propostos

- **Frontend:** interface web responsiva e editor de documentos.
- **Autenticação:** Supabase Auth.
- **Base de dados:** PostgreSQL através do Supabase.
- **Ficheiros:** Supabase Storage para imagens, anexos e documentos exportados.
- **Persistência:** gravação automática com indicador de estado e controlo de conflitos.
- **Exportação:** serviço ou biblioteca própria para gerar DOCX e PDF com base nos dados estruturados.
- **Validação:** motor de regras académicas configurável por perfil.
- **IA (opcional):** assistência à escrita e revisão, com protecção contra referências e dados inventados.

### Modelo de dados proposto

O modelo seguinte é uma proposta de evolução; não significa que estas tabelas já existam na base de dados.

| Entidade | Responsabilidade |
|---|---|
| profiles | Perfil e identidade do utilizador |
| monographs | Projectos de monografia e metadados |
| monograph_members | Autores, orientadores e colaboradores com permissões |
| monograph_sections | Secções, capítulos e hierarquia |
| content_blocks | Parágrafos, títulos, citações, tabelas e outros blocos |
| sources | Registo bibliográfico das fontes |
| citations | Ligações entre blocos de texto e fontes |
| document_assets | Imagens, anexos, tabelas e ficheiros |
| formatting_profiles | Regras de apresentação e normas institucionais |
| document_versions | Histórico e recuperação de versões |
| review_comments | Comentários e observações de revisão |
| export_jobs | Registo das exportações DOCX/PDF |

### Segurança e permissões

- Aplicar Row Level Security (RLS) em todas as tabelas com dados privados.
- Um utilizador só pode consultar e alterar projectos aos quais tem acesso.
- Orientadores e colaboradores devem possuir permissões explícitas e limitadas.
- Operações administrativas devem ser separadas das permissões de autoria.
- Chaves secretas nunca podem ser expostas no frontend.
- Validar uploads por tipo, tamanho e permissões.
- Registar alterações relevantes e proteger o histórico de versões.
- Não permitir que um utilizador altere documentos de outro por manipulação de identificadores.

## 9. Interface e experiência do utilizador

A interface deve ser simples, académica e discreta.

- Manter o estilo visual existente como ponto de partida.
- Priorizar a área de escrita e reduzir elementos decorativos.
- Utilizar uma navegação lateral ou painel de secções para percorrer a monografia.
- Manter uma barra contextual para inserir conteúdo e aplicar estilos.
- Mostrar o estado de gravação: a guardar, guardado ou erro.
- Disponibilizar pré-visualização do documento.
- Evitar abrir modais para tarefas simples que possam ser feitas directamente no editor.
- Garantir responsividade e acessibilidade por teclado.
- Não usar elementos visuais que distraiam da leitura e da escrita.

## 10. Etapas de implementação

### Fase 1 — Fundação do produto

- Mapear o código e a base de dados existentes.
- Preservar autenticação, permissões e conteúdos actuais.
- Criar o conceito de projecto de monografia.
- Implementar estrutura de secções e blocos editáveis.
- Garantir persistência e recuperação de dados.

### Fase 2 — Editor e estrutura académica

- Criar editor por secções.
- Implementar elementos pré-textuais, textuais e pós-textuais.
- Implementar títulos hierárquicos e numeração automática.
- Criar inserção de parágrafos, citações, tabelas e imagens.
- Implementar gravação automática e histórico.

### Fase 3 — Referências e validação

- Criar gestor bibliográfico APA 6.ª edição.
- Ligar citações às fontes.
- Gerar referências automaticamente.
- Implementar painel de conformidade académica.
- Criar validação de estrutura, citações e formatação.

### Fase 4 — Exportação

- Gerar DOCX.
- Gerar PDF.
- Implementar pré-visualização e impressão.
- Testar quebras de página, paginação, tabelas e referências.

### Fase 5 — Revisão e colaboração

- Permitir comentários e revisão.
- Implementar partilha por permissões.
- Criar comparação entre versões.
- Adicionar assistência de escrita, se aprovada.

Cada fase deve ser testada antes de avançar. Não declarar uma funcionalidade concluída apenas porque a interface foi criada.

## 11. Critérios de aceitação

Uma funcionalidade só é considerada concluída quando:

1. A operação pode ser realizada pela interface.
2. Os dados são guardados na base de dados.
3. Os dados permanecem após actualizar ou reabrir a página.
4. As permissões impedem acesso indevido.
5. Estados de erro são apresentados de forma compreensível.
6. A interface funciona em computador e telemóvel.
7. A funcionalidade foi testada com dados reais de teste.
8. A exportação, quando aplicável, preserva o conteúdo e a formatação.

### Testes essenciais

- Criar duas monografias independentes na mesma conta.
- Editar secções e confirmar persistência após recarregar.
- Reordenar capítulos e verificar a numeração.
- Inserir a mesma fonte em várias citações.
- Confirmar que a bibliografia não duplica fontes.
- Detectar citações sem referência e referências sem citação.
- Testar permissões entre dois utilizadores.
- Exportar DOCX e PDF e comparar com a pré-visualização.
- Testar perda temporária de ligação e recuperação de gravação.
- Confirmar que a versão pública do site não expõe conteúdo privado.

## 12. Princípios de desenvolvimento

- Preservar o que já funciona.
- Fazer alterações pequenas, rastreáveis e reversíveis.
- Não executar migrações destrutivas sem análise e aprovação.
- Validar primeiro em ambiente de desenvolvimento.
- Evitar custos adicionais e serviços pagos sempre que uma alternativa segura e gratuita seja suficiente.
- Manter GitHub como centro do código e histórico.
- Não expor credenciais, tokens ou chaves privadas.
- Documentar migrações, variáveis de ambiente e decisões arquitecturais.
- Distinguir claramente funcionalidades implementadas, em desenvolvimento e planeadas.
- Não afirmar que uma funcionalidade foi testada sem executar o teste correspondente.

## 13. Fontes normativas do projecto

Documentos fornecidos pelo utilizador e que devem permanecer como referência de implementação:

1. **Material de IPC - Prof. Milton Capitão - Actualizado** — Unidade V, “Estrutura do Trabalho Científico”, e Unidade VI, “Normas de Citações e Referências Bibliográficas”.
2. **Normas APA 6.ª Edição para Trabalhos de IPC**.
3. **APA_Citacoes_Referencias.md** — material complementar sobre citações e referências bibliográficas.

### Nota sobre divergências normativas

Os documentos fornecidos apresentam regras resumidas e algumas diferenças de apresentação. Por exemplo, o material de IPC define espaçamento de 1,5 e margens 3 cm superior/esquerda e 2 cm inferior/direita, enquanto o resumo de APA apresenta outras medidas. A aplicação deve manter um perfil institucional baseado no material de IPC e permitir ajustes explícitos quando a instituição ou o orientador determinar uma regra diferente. Não se deve alterar silenciosamente a norma nem misturar estilos bibliográficos.

---

## Estado deste documento

Este README é a especificação de produto e o roteiro de implementação. As funcionalidades descritas como propostas ou fases futuras não devem ser interpretadas como já implementadas. O estado real deve ser actualizado à medida que cada componente for desenvolvido e testado.
