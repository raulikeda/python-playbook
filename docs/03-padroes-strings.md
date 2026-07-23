# 3. Padrões com strings

Strings em Python são sequências, então boa parte dos padrões da
[seção 2](02-padroes-listas-sequencias.md) se aplica direto (percorrer
caractere a caractere é iterar uma sequência, do mesmo jeito). Esta seção
cobre o que é específico de texto.

## Construção incremental de string (concatenação em loop)

!!! note "Gatilho linguístico"
    "monte uma string com...", "construa a palavra/frase..."

```python
resultado = ""
for c in texto:
    resultado = resultado + transformar(c)
```

- **Inicialização**: string vazia `""` — o elemento neutro da
  concatenação.
- **Atualização**: `resultado = resultado + algo`.
- **Cuidado**: strings são **imutáveis** em Python — `resultado[i] = c`
  não funciona. Você sempre precisa reatribuir a variável inteira via
  concatenação.
- **Treine**: "remova todos os espaços" (concatena só quando `c != ' '` —
  na prática, um filtro sobre caracteres), "troque vogais por `*`"
  (mapeamento sobre caracteres).

## Contagem de caracteres/palavras

!!! note "Gatilho linguístico"
    "quantas vogais...", "quantas palavras...", "quantos dígitos..."

```python
contador = 0
for c in texto:
    if condicao(c):
        contador += 1
```

- **Inicialização**: `0`.
- **Atualização**: idêntica ao [contador
  condicional](02-padroes-listas-sequencias.md#contador-condicional-quantos-elementos-satisfazem-x)
  — só que a "lista" agora é uma string.
- **Cuidado**: para contar palavras, não tente contar espaços
  diretamente — funciona mal com espaços duplos ou no início/fim da
  string. Nesse caso, `texto.split()` já resolve; vale saber quando usar a
  função pronta em vez de reimplementar na mão.
- **Treine**: contar ocorrências de um caractere específico vs. contar
  quantos caracteres satisfazem uma condição (`c.isdigit()`,
  `c in "aeiou"`).

## Validação de formato (tudo dígito? só letras?)

!!! note "Gatilho linguístico"
    "verifique se é um número válido", "só pode conter letras", "está no formato correto"

```python
valido = True
for c in texto:
    if not condicao(c):
        valido = False
        break
```

- **Inicialização**: `True` — mesmo esqueleto do padrão de
  [universalidade](02-padroes-listas-sequencias.md#flagsentinela-universalidade-todos-satisfazem)
  aplicado a caracteres.
- **Atualização**: vira `False` no primeiro caractere que quebra a regra.
- **Cuidado**: não esqueça de pensar no que acontece com a string vazia
  (`""`) — o loop nem executa, e `valido` permanece `True`. Isso pode ou
  não ser o comportamento certo, dependendo do enunciado — confira as
  restrições (seção 1) antes de assumir.
- **Treine**: combine múltiplas regras (ex.: "senha válida = tem letra E
  tem dígito E tem 8+ caracteres") — às vezes você precisa de mais de uma
  flag ao mesmo tempo, uma para cada regra.

## Parsing simples (split manual, tokenização)

!!! note "Gatilho linguístico"
    "separe a frase em palavras", "quebre por vírgula", "extraia o primeiro/último token"

```python
palavras = []
palavra_atual = ""
for c in texto:
    if c == " ":
        palavras.append(palavra_atual)
        palavra_atual = ""
    else:
        palavra_atual = palavra_atual + c
palavras.append(palavra_atual)  # não esquecer a última palavra
```

- **Inicialização**: lista de resultado vazia **e** um "acumulador de
  string" para a palavra sendo construída.
- **Atualização**: ao encontrar o separador, feche a palavra atual e
  reinicie o acumulador; caso contrário, vá concatenando caractere a
  caractere.
- **Cuidado**: se você esquecer o `.append()` final depois do loop, a
  última palavra some — ela nunca tem um separador depois dela, então
  precisa ser tratada explicitamente.
- **Treine**: depois de implementar na mão, compare com `texto.split()` —
  o objetivo é você entender o que a função embutida faz por baixo antes
  de usá-la livremente.

## Palíndromo e comparações simétricas

!!! note "Gatilho linguístico"
    "é um palíndromo?", "se lê igual de trás para frente", "é simétrico?"

```python
eh_palindromo = True
for i in range(len(texto) // 2):
    if texto[i] != texto[len(texto) - 1 - i]:
        eh_palindromo = False
        break
```

- **Inicialização**: `True` (mesmo esqueleto de universalidade).
- **Atualização**: compare a posição `i` (a partir do início) com a
  posição espelhada `len(texto) - 1 - i` (a partir do fim) — você só
  precisa percorrer **metade** da string.
- **Cuidado**: percorrer a string inteira em vez de só a metade não
  quebra a lógica, mas é redundante — cada par acaba sendo comparado duas
  vezes. Confira também se você não errou a fórmula do índice espelhado.
- **Treine**: "a lista é simétrica?" — mesmo padrão aplicado a listas
  numéricas, não só strings. É sobre *posições em uma sequência*, não
  sobre texto especificamente.
