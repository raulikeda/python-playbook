# 1. Antes de programar: como pensar

Antes de qualquer padrão específico, você precisa de alguns hábitos
mentais que valem para *todos* eles. Sem isso, os padrões da seção 2 em
diante viram decoreba — e decoreba quebra assim que o enunciado muda uma
palavra.

## Leia o enunciado em três perguntas

Todo problema de programação pode ser destrinchado em três perguntas,
nesta ordem:

1. **Entrada** — o que eu recebo? (Uma lista? Um número? Uma string?
   Quantos parâmetros?)
2. **Saída** — o que eu devo devolver ou imprimir? (Um número? Uma lista
   nova? Um booleano? Ou só um efeito, tipo imprimir?)
3. **Restrições** — o que eu posso assumir e o que não posso? (A lista
   pode vir vazia? Pode ter números negativos? Os elementos são únicos?)

Se você não conseguir responder a pergunta de restrições, é sinal de que o
enunciado está incompleto — e vale a pena perguntar antes de codar, não
depois de errar.

!!! example "Exemplo"
    Enunciado: "Dada uma lista de notas, diga quantos alunos foram
    aprovados (nota ≥ 6)."

    - Entrada: lista de números (notas) — pode vir vazia?
    - Saída: um número inteiro (contagem)
    - Restrições: notas podem ser decimais; lista vazia → resposta é 0

## Traduza o enunciado em padrão

Cada padrão deste material tem palavras-gatilho que devem "acender uma
luz" na sua cabeça assim que você lê o enunciado. "Quantos..." quase
sempre é contador condicional. "O maior..." é máximo manual. "Existe
algum..." é flag de existência. A tabela completa está na
[seção 10](10-texto-ao-codigo.md) — comece a consultá-la toda vez que
travar, até o mapeamento virar automático.

## "Estado" vs. "valor calculado na hora"

Um erro comum no começo: não entender por que às vezes você precisa de uma
variável **fora** do loop guardando um valor, em vez de calcular tudo
dentro dele.

- **Estado** é informação que precisa *sobreviver* de uma iteração para a
  próxima (a soma acumulada até agora, o maior valor visto até agora). Vive
  fora do loop, e é atualizada dentro dele.
- **Valor calculado na hora** é algo que só existe durante uma iteração e
  não precisa ser lembrado depois (o elemento atual `x`, um resultado
  intermediário).

Pergunte-se: "essa informação precisa existir depois que o loop passar
para o próximo elemento?" Se sim, é estado — precisa ser inicializada
**antes** do loop.

## As duas perguntas universais de todo acumulador

Esta é a ideia mais importante deste material inteiro, e ela se repete em
quase todo padrão da seção 2 em diante. Todo padrão de acumulação se
resume a responder duas perguntas, **antes** de escrever qualquer `for`:

1. **Com que valor eu inicializo?** — o valor "neutro" antes de ver
   qualquer elemento (`0` para soma, `1` para produto, o primeiro elemento
   para máximo, `[]` para uma lista nova).
2. **Qual a regra de atualização a cada passo?** — o que fazer com o
   acumulador toda vez que um novo elemento aparece.

Treine responder essas duas perguntas em português, antes de escrever
código. É o passo que mais economiza tempo de debug.

## Trace a execução na mão antes de codar

Antes de digitar qualquer coisa, simule o algoritmo com papel e caneta,
numa tabela com uma coluna por variável e uma linha por iteração:

| iteração | elemento | acumulador | condição |
|----------|----------|------------|----------|
| início   | —        | 0          | —        |
| 1        | 5        | 5          | —        |
| 2        | 3        | 8          | —        |

Esse hábito serve duas funções: confirma que seu raciocínio está certo
antes de gastar energia com sintaxe, e é a **mesma técnica** que você vai
usar depois para debugar (seção 9) quando algo der errado.

## Quando usar `for` vs. `while` vs. recursão

Não é questão de gosto — é uma decisão baseada em uma pergunta objetiva:

- **`for`**: você sabe, antes de começar, sobre qual coleção (ou quantas
  vezes) vai iterar.
- **`while`**: a parada depende de uma condição que só é conhecida durante
  a execução (validação de entrada, sentinela, convergência).
- **Recursão**: o problema se decompõe naturalmente em "um passo + uma
  versão menor do mesmo problema" (ver [seção 6](06-padroes-recursao.md)).

Se você sabe o número de repetições antes de começar, é `for` — usar
`while` com um contador manual nesse caso só aumenta o risco de loop
infinito.

## Decomponha problemas compostos em subproblemas conhecidos

Problemas de prova raramente são um padrão puro — geralmente são dois ou
três padrões encadeados. Antes de tentar inventar uma solução do zero,
tente **nomear** os pedaços que você já conhece.

!!! example "Exemplo"
    "Dada uma lista de números, retorne a soma dos valores pares maiores
    que a média."

    Decomposição: (1) acumulador para calcular a média, (2) filtro para
    manter só pares > média, (3) acumulador de soma sobre o resultado do
    filtro. Três padrões que você já vai conhecer, não um problema novo.

Essa é a habilidade que separa "sei os padrões isolados" de "sei resolver
problemas de prova" — veja mais prática disso na
[seção 11](11-exercicios-progressao.md).
