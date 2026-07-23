# 12. Glossário e referência rápida

## Glossário de termos

| Termo | Definição usada neste material |
|---|---|
| **Iterável** | Qualquer coleção que pode ser percorrida elemento a elemento com `for` (lista, string, dicionário, range, etc.) |
| **Mutável** | Estrutura que pode ser alterada depois de criada, no mesmo espaço de memória (listas, dicionários). Strings e tuplas **não** são mutáveis — ver [seção 3](03-padroes-strings.md#construcao-incremental-de-string-concatenacao-em-loop) |
| **Estado** | Informação que precisa sobreviver de uma iteração do loop para a próxima — ver [seção 1](01-fundamentos-raciocinio.md#estado-vs-valor-calculado-na-hora) |
| **Acumulador** | Variável de estado que vai sendo combinada com cada elemento percorrido, seguindo uma regra fixa de inicialização + atualização |
| **Sentinela** | Um valor especial usado só para sinalizar uma condição (fim de entrada, "ainda não encontrado"), sem significado no domínio do problema (ex.: `-1` para "não encontrado" quando a lista só tem positivos) |
| **Flag** | Variável booleana de estado que registra se uma condição já foi satisfeita em algum ponto do percurso |
| **Caso base** | A versão trivial de um problema recursivo, pequena o bastante para responder sem chamada recursiva — ver [seção 6](06-padroes-recursao.md#casos-base-como-identificar) |
| **Esqueleto (de um padrão)** | A estrutura de código com "buracos" (inicialização, condição, atualização) comum a todos os enunciados que ativam o mesmo padrão |
| **Gatilho linguístico** | Palavra ou expressão no enunciado que indica qual padrão se aplica — ver o [glossário completo](10-texto-ao-codigo.md#glossario-de-gatilhos-linguisticos) |

## Convenções de nomeação usadas no material

Pra facilitar a leitura, este material usa nomes de variáveis
consistentes em todos os exemplos:

- `lista` — a coleção de entrada genérica.
- `x` — o elemento atual dentro de um `for x in lista`.
- `i`, `j` — índices, usados só quando a posição importa (não o valor).
- `acumulador`, `contador`, `soma`, `maior`, `menor` — nomes descritivos
  para cada variável de estado.
- `condicao(x)` — placeholder para "a regra específica do enunciado",
  usado nos esqueletos genéricos quando a condição em si não é o foco do
  exemplo.
- Nomes de função em português com `snake_case` (`calcular_media`,
  `eh_primo`), acompanhando o restante do material.

## Índice remissivo por padrão

| Padrão | Seção |
|---|---|
| Acumulador numérico (soma/produto/média) | [2](02-padroes-listas-sequencias.md#acumulador-numerico-soma-produto-media-contagem-total) |
| Máximo/mínimo manual | [2](02-padroes-listas-sequencias.md#maximominimo-manual-com-variacoes-posicao-segundo-maior-criterio) |
| Contador condicional | [2](02-padroes-listas-sequencias.md#contador-condicional-quantos-elementos-satisfazem-x) |
| Flag de existência / universalidade | [2](02-padroes-listas-sequencias.md#flagsentinela-existencia-existe-algum) |
| Busca linear (primeiro/último) | [2](02-padroes-listas-sequencias.md#busca-linear-primeiro-elementoposicao-que-satisfaz-condicao) |
| Filtro / Mapeamento | [2](02-padroes-listas-sequencias.md#filtro-nova-lista-com-subconjunto) |
| Comparação de vizinhos / janela deslizante | [2](02-padroes-listas-sequencias.md#comparacao-de-vizinhos-sequencia-crescente-repetidos-consecutivos) |
| Particionamento | [2](02-padroes-listas-sequencias.md#particionamento-separar-em-duas-ou-mais-listas-por-criterio) |
| Remoção de duplicatas | [2](02-padroes-listas-sequencias.md#remocao-de-duplicatas-manual) |
| Listas paralelas (zip manual) | [2](02-padroes-listas-sequencias.md#padroes-com-multiplas-listas-paralelas-zip-manual) |
| Construção incremental de string | [3](03-padroes-strings.md#construcao-incremental-de-string-concatenacao-em-loop) |
| Validação de formato | [3](03-padroes-strings.md#validacao-de-formato-tudo-digito-so-letras) |
| Parsing/split manual | [3](03-padroes-strings.md#parsing-simples-split-manual-tokenizacao) |
| Palíndromo | [3](03-padroes-strings.md#palindromo-e-comparacoes-simetricas) |
| Validação de entrada / sentinela (while) | [4](04-padroes-while-controle-fluxo.md#validacao-de-entrada-loop-ate-input-valido) |
| Menu interativo | [4](04-padroes-while-controle-fluxo.md#menus-interativos-loop-com-multiplas-opcoes) |
| Simulação passo a passo | [4](04-padroes-while-controle-fluxo.md#simulacao-passo-a-passo-ex-jogo-iteracao-de-estado) |
| Quando extrair uma função | [5](05-padroes-funcoes-decomposicao.md#quando-extrair-uma-funcao) |
| Composição de funções | [5](05-padroes-funcoes-decomposicao.md#composicao-de-funcoes) |
| Caso base / confie na recursão | [6](06-padroes-recursao.md#confie-na-recursao-leap-of-faith) |
| Recursão sobre lista (cabeça+resto) | [6](06-padroes-recursao.md#recursao-sobre-lista-cabeca-resto) |
| Frequência com dicionário | [7](07-padroes-dicionarios.md#contagemfrequencia-com-dicionario) |
| Agrupamento por chave | [7](07-padroes-dicionarios.md#agrupamento-agrupar-elementos-por-chave) |
| Dicionário como cache | [7](07-padroes-dicionarios.md#dicionario-como-memoriacache-simples) |
| Percurso/acumulador 2D | [8](08-padroes-matrizes.md#percurso-linhacoluna) |
| Transposição / busca em matriz | [8](08-padroes-matrizes.md#transposicao-manual) |

## Perguntas frequentes

**"Por que não posso simplesmente inicializar o máximo com 0?"**
Porque `0` só funciona se todos os valores da lista forem positivos. Se a
lista tiver só números negativos, todo elemento é menor que `0`, e o
resultado fica errado silenciosamente — sem gerar erro, só uma resposta
incorreta. Ver [cuidado do padrão](02-padroes-listas-sequencias.md#maximominimo-manual-com-variacoes-posicao-segundo-maior-criterio).

**"Qual a diferença entre `break` e `return`?"**
`break` só sai do loop mais interno em que está — o código depois do
loop continua executando. `return` sai da **função inteira**
imediatamente. Isso importa especialmente em loops aninhados (ver
[busca em matriz](08-padroes-matrizes.md#busca-em-matriz)), onde um
único `break` não é suficiente para interromper os dois níveis.

**"Quando devo usar dicionário em vez de duas listas paralelas?"**
Quando a relação entre chave e valor é o que importa para resolver o
problema (ex.: "qual a nota do aluno X?"), um dicionário é mais direto.
Quando a ordem de posição é o que importa e ambas as listas mudam juntas
por índice, listas paralelas (seção 2) bastam.

**"Por que meu código funciona no exemplo do enunciado mas falha em outro caso?"**
Quase sempre porque o exemplo testado tinha uma característica que
escondia o bug (lista sem repetição, só valores positivos, tamanho par).
Veja a tabela de [sintomas → causa provável](09-erros-diagnosticos.md#sintomas-causa-provavel)
e releia as restrições do enunciado (seção 1).

**"Preciso decorar todos os padrões?"**
Não — o objetivo deste material é o oposto: dado um enunciado novo, você
reconhece qual padrão se aplica usando o
[glossário de gatilhos](10-texto-ao-codigo.md#glossario-de-gatilhos-linguisticos).
Decorar sem reconhecer é exatamente o problema que este playbook tenta
evitar.
