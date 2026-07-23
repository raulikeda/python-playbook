# 6. Padrões com recursão (se o seu curso cobrir)

Recursão costuma ser o primeiro tópico onde quem já dominava `for` e
`while` volta a travar — porque exige um tipo de raciocínio diferente:
confiar na própria função antes de conseguir "ver" a execução inteira.

## Casos base: como identificar

O caso base é a versão **trivial** do problema — pequena o bastante para
você responder sem precisar chamar a função de novo.

!!! note "Pergunta-chave"
    "Qual é a menor entrada possível para este problema, e qual é a
    resposta óbvia para ela?" (lista vazia → soma é 0; string vazia → já
    é um palíndromo; `n = 0` → fatorial é 1.)

- **Cuidado**: esquecer o caso base faz a recursão nunca parar
  (`RecursionError`), ou você escreve um caso base que nunca é alcançado
  porque a chamada recursiva não caminha na direção dele (veja as
  [armadilhas mais comuns](#armadilhas-mais-comuns) abaixo).

## Confie na recursão (leap of faith)

A técnica mental mais importante desta seção: **não tente rastrear todas
as chamadas recursivas na cabeça**. Em vez disso, assuma que a chamada
recursiva já resolve corretamente uma versão *menor* do problema, e
concentre-se só em como combinar esse resultado com o passo atual.

```python
def soma(lista):
    if lista == []:          # caso base
        return 0
    return lista[0] + soma(lista[1:])  # confie que soma(lista[1:]) já está certo
```

- **Como aplicar**: ao escrever `soma(lista[1:])`, pergunte apenas
  "supondo que isso já devolve a soma do resto da lista corretamente, o
  que eu faço com `lista[0]` para chegar na resposta completa?"
- **Cuidado**: tentar simular mentalmente a pilha de chamadas inteira
  antes de confiar no padrão funciona para casos pequenos, mas não
  escala. Trace na mão (veja
  [seção 1](01-fundamentos-raciocinio.md#trace-a-execucao-na-mao-antes-de-codar))
  só para *validar* a confiança, não para *substituí-la*.

## Recursão sobre lista (cabeça + resto)

!!! note "Gatilho linguístico"
    "resolva para o primeiro elemento e para o resto da lista"

```python
def maximo(lista):
    if len(lista) == 1:                 # caso base
        return lista[0]
    maior_do_resto = maximo(lista[1:])  # leap of faith
    if lista[0] > maior_do_resto:
        return lista[0]
    return maior_do_resto
```

- **Inicialização (caso base)**: lista com um único elemento — a
  resposta é o próprio elemento.
- **Atualização (passo recursivo)**: combine `lista[0]` (a "cabeça") com
  o resultado já resolvido de `lista[1:]` (o "resto").
- **Cuidado**: usar `len(lista) == 0` como único caso base para um
  padrão que precisa de um valor inicial (como máximo) é um erro comum —
  uma lista vazia não tem máximo, então o caso base correto aqui é lista
  de tamanho 1, não 0.
- **Treine**: reescreva o mesmo problema como recursão sobre um índice
  (`maximo(lista, i)`) em vez de fatiar a lista (`lista[1:]`) — mesma
  ideia, sem o custo de criar uma lista nova a cada chamada.

## Recursão vs. iteração: quando cada uma é mais natural

- **Recursão é mais natural** quando o problema já é definido
  recursivamente (estruturas como árvores, ou quando "resolver para N
  depende de resolver para N-1" é literalmente o enunciado — fatorial,
  Fibonacci, buscas em estruturas aninhadas).
- **Iteração é mais natural** quando o problema é sobre percorrer uma
  sequência linear acumulando um resultado (tudo da
  [seção 2](02-padroes-listas-sequencias.md)) — usar recursão aqui
  costuma ser só uma forma mais cara de escrever um `for`.
- **Cuidado**: converter todo `for` em recursão "só pra praticar
  recursão" reforça a ideia errada de que recursão é estilo, não
  estrutura. Prefira problemas onde a recursão realmente simplifica o
  raciocínio.

## Armadilhas mais comuns

| Sintoma | Causa provável |
|---|---|
| `RecursionError: maximum recursion depth exceeded` | Caso base ausente, ou existente mas nunca alcançado |
| Resultado errado, mas sem erro | Caso base cobre o caso errado (ex.: lista vazia quando deveria ser lista de tamanho 1) |
| Roda mas trava (muito lenta) | Chamada recursiva não reduz o tamanho do problema a cada passo (ex.: `f(n)` chama `f(n)` em vez de `f(n-1)`) |

**Checklist rápido**: (1) existe um caso base? (2) toda chamada recursiva
usa uma entrada **estritamente menor** que a anterior? (3) o caso base é
alcançável a partir de qualquer entrada válida (não só algumas)?
