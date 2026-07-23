# 4. Padrões com while e controle de fluxo

Diferente da seção 2 (onde o número de iterações é conhecido de
antemão), aqui a parada depende de uma condição que só aparece **durante**
a execução. Reveja o critério `for` vs. `while` na
[seção 1](01-fundamentos-raciocinio.md#quando-usar-for-vs-while-vs-recursao)
se ainda não estiver claro.

## Validação de entrada (loop até input válido)

!!! note "Gatilho linguístico"
    "peça o valor até que seja válido", "repita a leitura enquanto o dado estiver errado"

```python
valor = input("Digite um número positivo: ")
while not valor.isdigit():
    valor = input("Valor inválido. Digite um número positivo: ")
valor = int(valor)
```

- **Inicialização**: uma primeira leitura **antes** do loop — o `while`
  precisa de algo para testar já na primeira verificação.
- **Atualização**: a cada volta, você lê um novo valor — a "atualização"
  aqui é *pedir de novo*, não transformar um acumulador.
- **Cuidado**: se você esquecer a leitura inicial antes do `while`, dá
  erro de variável não definida. Se esquecer de **atualizar** `valor`
  dentro do loop, gera loop infinito — a condição nunca muda.
- **Treine**: valide múltiplas regras ao mesmo tempo (é um número **e**
  está no intervalo esperado) — combina com validação de formato da
  [seção 3](03-padroes-strings.md#validacao-de-formato-tudo-digito-so-letras).

## Sentinela de parada (loop até valor especial)

!!! note "Gatilho linguístico"
    "até digitar -1", "leia números até encontrar 0", "pare quando o usuário digitar 'sair'"

```python
soma = 0
numero = int(input("Digite um número (-1 para parar): "))
while numero != -1:
    soma = soma + numero
    numero = int(input("Digite um número (-1 para parar): "))
```

- **Inicialização**: o acumulador de trabalho (`soma`) **e** a primeira
  leitura, antes do loop.
- **Atualização**: dentro do loop, atualize o acumulador **e** leia o
  próximo valor — repare que a leitura aparece duas vezes no código
  (antes do loop e no fim do corpo), o que costuma confundir quem só viu
  `for` até agora.
- **Cuidado**: se você ler o valor só uma vez (antes do loop) e esquecer
  de repetir a leitura dentro do `while`, o mesmo valor é testado sempre
  → loop infinito.
- **Treine**: aplique a sentinela sobre uma lista já existente em vez de
  `input()` (ex.: "some os números até encontrar o primeiro negativo") —
  mesma lógica, sem depender de entrada interativa.

## Contador vs. condição lógica como critério de parada

!!! note "Gatilho linguístico"
    "repita 10 vezes" (contador) vs. "repita até a soma passar de 100" (condição lógica)

```python
# contador
i = 0
while i < 10:
    ...
    i += 1

# condição lógica
soma = 0
while soma <= 100:
    soma = soma + proximo_valor()
```

- **Inicialização**: no critério de contador, uma variável numérica
  (`i = 0`); no critério lógico, o estado que a condição realmente testa
  (`soma`, `encontrou`, etc.).
- **Atualização**: no critério de contador, **sempre** incremente o
  contador a cada volta, sem exceção; no critério lógico, atualize o que
  quer que a condição observe.
- **Cuidado**: não misture os dois sem necessidade — usar um contador
  manual quando a parada já é naturalmente uma condição lógica (ou o
  contrário) costuma indicar que você não identificou qual dos dois é o
  seu caso.
- **Treine**: pegue um `for` e reescreva como `while` com contador
  manual. Depois pegue um `while` de condição lógica que **não** dá pra
  reescrever como `for` — isso deixa claro por que a distinção da
  [seção 1](01-fundamentos-raciocinio.md#quando-usar-for-vs-while-vs-recursao)
  importa.

## Menus interativos (loop com múltiplas opções)

!!! note "Gatilho linguístico"
    "mostre um menu e repita até o usuário escolher sair"

```python
opcao = ""
while opcao != "3":
    print("1) Somar  2) Listar  3) Sair")
    opcao = input("Escolha: ")
    if opcao == "1":
        ...
    elif opcao == "2":
        ...
    elif opcao != "3":
        print("Opção inválida")
```

- **Inicialização**: uma variável de opção com um valor que
  **garantidamente não** é a opção de saída (pro `while` entrar na
  primeira vez).
- **Atualização**: a cada iteração, leia a opção de novo e execute a ação
  correspondente via `if`/`elif`; o `while` só para quando a opção de
  saída é escolhida.
- **Cuidado**: não esqueça de tratar opção inválida (o `elif` final) —
  sem isso, o menu simplesmente ignora entradas erradas sem avisar.
- **Treine**: combine com um [acumulador](02-padroes-listas-sequencias.md#acumulador-numerico-soma-produto-media-contagem-total)
  entre as chamadas do menu (ex.: um menu que acumula uma lista de
  compras entre as opções) — o estado persiste por várias iterações do
  loop principal.

## Simulação passo a passo (ex.: jogo, iteração de estado)

!!! note "Gatilho linguístico"
    "simule o jogo até alguém vencer", "a cada rodada...", "enquanto o saldo for positivo"

```python
saldo = 100
rodada = 0
while saldo > 0 and rodada < max_rodadas:
    saldo = atualizar_saldo(saldo)
    rodada += 1
```

- **Inicialização**: **todo** o estado do sistema simulado (aqui,
  `saldo` e `rodada`) antes do loop começar.
- **Atualização**: a cada iteração, o estado inteiro é recalculado com
  base no estado anterior — é o mesmo espírito do acumulador, mas
  geralmente com várias variáveis de estado ao mesmo tempo.
- **Cuidado**: não deixe a condição de parada incompleta — esquecer um
  limite de segurança (`rodada < max_rodadas`) é arriscado quando a
  condição principal (`saldo > 0`) poderia, por erro de lógica, nunca se
  tornar falsa.
- **Treine**: antes de codar, liste **todas** as variáveis de estado do
  sistema (não só uma). É o exercício mais próximo de um projeto real —
  veja mais em [como praticar](11-exercicios-progressao.md).
