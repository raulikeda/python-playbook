# 10. Do texto ao código

Esta é a seção que você vai consultar com mais frequência no dia a dia de
provas e exercícios: o dicionário que traduz frases de enunciado em
padrões. A ideia é treinar até você conseguir fazer essa tradução
mentalmente, sem precisar abrir a página.

## Glossário de gatilhos linguísticos

| Frase no enunciado | Padrão sugerido |
|---|---|
| "a soma de...", "o total de..." | [Acumulador numérico](02-padroes-listas-sequencias.md#acumulador-numerico-soma-produto-media-contagem-total) |
| "a média de..." | Acumulador numérico (soma + contagem, dividir ao final) |
| "o produto de..." | Acumulador numérico com inicialização `1` |
| "o maior...", "o menor..." | [Máximo/mínimo manual](02-padroes-listas-sequencias.md#maximominimo-manual-com-variacoes-posicao-segundo-maior-criterio) |
| "em que posição está o maior/menor..." | Máximo/mínimo + acumulador emparelhado |
| "o segundo maior..." | Máximo/mínimo com duas variáveis de estado |
| "quantos...", "quantas vezes..." | [Contador condicional](02-padroes-listas-sequencias.md#contador-condicional-quantos-elementos-satisfazem-x) |
| "existe algum...", "há pelo menos um..." | [Flag de existência](02-padroes-listas-sequencias.md#flagsentinela-existencia-existe-algum) |
| "todos os...", "nenhum..." | [Flag de universalidade](02-padroes-listas-sequencias.md#flagsentinela-universalidade-todos-satisfazem) |
| "o primeiro que...", "a posição do primeiro..." | [Busca linear](02-padroes-listas-sequencias.md#busca-linear-primeiro-elementoposicao-que-satisfaz-condicao) |
| "o último que..." | [Busca do último](02-padroes-listas-sequencias.md#busca-do-ultimo-elemento-que-satisfaz-condicao) |
| "uma lista só com...", "os elementos que..." | [Filtro](02-padroes-listas-sequencias.md#filtro-nova-lista-com-subconjunto) |
| "dobre cada...", "converta cada..." | [Mapeamento](02-padroes-listas-sequencias.md#mapeamentotransformacao-nova-lista-funcao-aplicada-a-cada-elemento) |
| "em ordem crescente", "está ordenada" | [Comparação de vizinhos](02-padroes-listas-sequencias.md#comparacao-de-vizinhos-sequencia-crescente-repetidos-consecutivos) |
| "dois elementos iguais seguidos" | Comparação de vizinhos (condição `==`) |
| "separe em... e...", "divida em..." | [Particionamento](02-padroes-listas-sequencias.md#particionamento-separar-em-duas-ou-mais-listas-por-criterio) |
| "quantas vezes cada... aparece" | [Frequência com dicionário](07-padroes-dicionarios.md#contagemfrequencia-com-dicionario) |
| "sem repetir", "só valores únicos" | [Remoção de duplicatas](02-padroes-listas-sequencias.md#remocao-de-duplicatas-manual) |
| "inverta...", "de trás para frente" | [Inversão manual](02-padroes-listas-sequencias.md#inversaoreorganizacao-manual-sem-slicing-magico) |
| "para cada nome e sua nota correspondente" | [Listas paralelas](02-padroes-listas-sequencias.md#padroes-com-multiplas-listas-paralelas-zip-manual) |
| "a soma de cada três elementos seguidos" | [Janela deslizante](02-padroes-listas-sequencias.md#padroes-de-janela-deslizante-simples) |
| "quantas vogais...", "quantos dígitos..." | [Contagem de caracteres](03-padroes-strings.md#contagem-de-caracterespalavras) |
| "verifique se é válido", "está no formato correto" | [Validação de formato](03-padroes-strings.md#validacao-de-formato-tudo-digito-so-letras) |
| "separe a frase em palavras" | [Parsing/split manual](03-padroes-strings.md#parsing-simples-split-manual-tokenizacao) |
| "é um palíndromo?", "se lê igual ao contrário" | [Palíndromo](03-padroes-strings.md#palindromo-e-comparacoes-simetricas) |
| "peça até que seja válido" | [Validação de entrada com while](04-padroes-while-controle-fluxo.md#validacao-de-entrada-loop-ate-input-valido) |
| "até digitar -1/0/'sair'" | [Sentinela de parada](04-padroes-while-controle-fluxo.md#sentinela-de-parada-loop-ate-valor-especial) |
| "mostre um menu e repita até sair" | [Menu interativo](04-padroes-while-controle-fluxo.md#menus-interativos-loop-com-multiplas-opcoes) |
| "simule até que...", "a cada rodada..." | [Simulação passo a passo](04-padroes-while-controle-fluxo.md#simulacao-passo-a-passo-ex-jogo-iteracao-de-estado) |
| "resolva para o primeiro e o resto" | [Recursão cabeça+resto](06-padroes-recursao.md#recursao-sobre-lista-cabeca-resto) |
| "agrupe por..." | [Agrupamento com dicionário](07-padroes-dicionarios.md#agrupamento-agrupar-elementos-por-chave) |
| "para cada linha da matriz..." | [Percurso linha/coluna](08-padroes-matrizes.md#percurso-linhacoluna) |
| "some todos os elementos da matriz" | [Acumulador 2D](08-padroes-matrizes.md#acumulador-2d) |
| "troque linhas por colunas" | [Transposição manual](08-padroes-matrizes.md#transposicao-manual) |
| "encontre a posição (linha, coluna) de..." | [Busca em matriz](08-padroes-matrizes.md#busca-em-matriz) |

Esta tabela **não é exaustiva por definição** — ela cresce à medida que
enunciados novos revelam frases-gatilho ainda não catalogadas. Se você
achar um enunciado que não se encaixa em nada aqui, é um bom sinal de que
vale registrar (pergunte ao professor se dá pra incluir).

## Enunciados ambíguos: aprenda a perguntar

Alguns enunciados são incompletos de propósito, pra treinar você a
identificar a ambiguidade **antes** de codar — em vez de assumir o caso
mais comum e ser surpreendido depois.

!!! example "Exemplos de ambiguidade"
    - "Ache o maior número da lista." — *E se a lista estiver vazia? E se
      houver empate no valor máximo — importa qual posição retornar?*
    - "Verifique se a palavra é válida." — *Válida segundo qual
      critério? Só letras? Sem espaços? Tamanho mínimo?*
    - "Conte quantos números pares existem." — *Zero é par? Números
      negativos pares contam?*
    - "Ordene a lista." — *Crescente ou decrescente? Em caso de empate, a
      ordem original deve ser preservada?*

Antes de escrever qualquer código, escreva a lista de perguntas que você
faria pra fechar o enunciado. Se você não consegue formular nenhuma
pergunta, é sinal de que ainda não pensou nas restrições (seção 1) — não
de que o enunciado está perfeito.

## Pseudocódigo estruturado antes do Python

Para separar "reconhecer o padrão" de "saber a sintaxe" (ver
[seção 1](01-fundamentos-raciocinio.md#traduza-o-enunciado-em-padrao)),
use este template em português, preenchido **antes** de qualquer código:

```text
PADRÃO: ____________________
INICIALIZAR: ____________________
PARA CADA elemento EM ____________________:
    SE ____________________:
        ATUALIZAR ____________________
RETORNAR ____________________
```

!!! example "Preenchido para 'quantos números pares existem'"
    ```text
    PADRÃO: contador condicional
    INICIALIZAR: contador = 0
    PARA CADA numero EM lista:
        SE numero é par:
            ATUALIZAR contador = contador + 1
    RETORNAR contador
    ```

Depois de preenchido e revisado, a tradução para Python é quase mecânica.
Se você errar depois disso, o erro é de sintaxe — não de raciocínio — e
esses dois tipos de erro se corrigem de formas bem diferentes.
