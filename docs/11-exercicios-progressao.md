# 11. Como praticar

Conhecer os padrões não é suficiente — você precisa treinar
**reconhecimento**, não só implementação. Esta seção descreve formas de
praticar que treinam cada etapa do processo separadamente.

## Pratique variações do mesmo padrão

Para cada padrão do playbook, tente resolver 4-6 enunciados diferentes que
usam o **mesmo esqueleto de código**, mudando só o contexto.

!!! example "Variações do contador condicional"
    1. "Quantos alunos foram aprovados (nota ≥ 6)?"
    2. "Quantas palavras da lista têm mais de 5 letras?"
    3. "Quantos números da lista são múltiplos de 3?"
    4. "Quantos dias da semana tiveram temperatura acima de 30°C?"

Se você treinar contador condicional só com notas, pode não perceber na
hora da prova que o mesmo padrão serve pra temperatura. A transferência
**não é automática** — ela vem de treinar o mesmo padrão em contextos
diferentes de propósito.

## Treine só reconhecer, sem codar

Antes de escrever qualquer linha de Python, leia um enunciado e tente só
**nomear o padrão** (ou preencher o
[template de pseudocódigo](10-texto-ao-codigo.md#pseudocodigo-estruturado-antes-do-python)),
sem se preocupar com sintaxe ainda.

!!! example
    "Dada uma lista de temperaturas, diga em que dia ocorreu a maior
    variação em relação ao dia anterior."

    Resposta esperada: *comparação de vizinhos + acumulador de máximo
    sobre a diferença* — o nome do padrão, não a implementação.

Esse exercício isola a habilidade de **leitura e reconhecimento**, que é
justamente o que as seções 1 e 10 tentam desenvolver. É rápido de fazer e
ótimo pra revisar antes de uma prova, sem gastar tempo codando.

## Pratique com "código com lacunas"

Pegue o esqueleto do padrão já escrito em Python, mas apague só as **duas
decisões-chave** (inicialização e atualização), e tente preencher de
memória.

```python
def maior_par(lista):
    maior = ______________          # (1) inicialização
    for x in lista:
        if x % 2 == 0 and ______________:   # (2) condição de atualização
            maior = ______________          # (3) atualização
    return maior
```

Isso separa a parte conceitual do padrão (as duas perguntas universais da
[seção 1](01-fundamentos-raciocinio.md#as-duas-perguntas-universais-de-todo-acumulador))
da parte sintática. Se você errar aqui, é sinal de que o conceito ainda
não está firme — se você acerta as lacunas mas erra a sintaxe do `for`,
o problema é outro, e vale treinar separadamente.

## Combine dois ou mais padrões

Enunciados de prova raramente pedem um padrão isolado. Depois que os
padrões individuais estiverem firmes, procure (ou invente) enunciados que
combinem dois ou três, seguindo a lógica de decomposição da
[seção 1](01-fundamentos-raciocinio.md#decomponha-problemas-compostos-em-subproblemas-conhecidos).

!!! example
    "Dada uma lista de notas, calcule a média das notas acima da média
    geral."

    Decomposição: (1) acumulador para a média geral, (2) filtro sobre a
    condição "nota > média geral", (3) acumulador de média sobre o
    resultado do filtro.

Antes de codificar, nomeie cada subproblema em voz alta ou no papel — é o
mesmo hábito de "aponte o padrão", só que em cadeia.

## Construa projetos pequenos

Depois de um bloco de padrões (listas, strings, dicionários...), monte um
projeto pequeno (20-40 linhas) que force o uso natural de vários padrões
juntos — sem que o enunciado nomeie os padrões explicitamente, mais perto
de um problema real do que de um exercício de sala.

!!! example "Ideias de projeto"
    - Um sistema de notas de turma: ler notas, calcular média, listar
      aprovados, encontrar o aluno com a maior nota, contar reprovados
      (combina acumulador, filtro, máximo e contador).
    - Um contador de frequência de palavras em um texto, que também
      encontra a palavra mais repetida (combina parsing, dicionário de
      frequência e máximo com critério).
    - Um jogo simples de adivinhação com menu (combina `while` sentinela,
      menu interativo e validação de entrada).

Se você conseguir decompor o projeto em padrões conhecidos sem travar,
esse é o sinal de que o material está fazendo efeito.
