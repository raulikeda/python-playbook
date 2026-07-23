# 5. Padrões com funções e decomposição

Diferente das seções anteriores, aqui o "padrão" não é um esqueleto de
código pronto — é um **critério de decisão** sobre como organizar um
código que já funciona. É a ponte entre "sei resolver problemas pequenos"
e "sei organizar uma solução maior sem me perder".

## Quando extrair uma função

Não é "toda vez que o código passa de N linhas". Os critérios objetivos
são:

1. **Reuso** — esse bloco de lógica é (ou vai ser) usado em mais de um
   lugar?
2. **Nome de conceito** — dá pra nomear o que o bloco faz com um verbo
   claro (`calcular_media`, `eh_primo`, `validar_senha`)? Se você só
   consegue descrever o bloco como "a parte que faz um monte de coisa",
   ele provavelmente devia ser mais de uma função.
3. **Teste isolado** — você quer poder testar essa lógica separada do
   resto do programa (sem `input()`, sem `print()`, com um `assert`
   simples)?

!!! note "Cuidado"
    Extrair funções demais, cedo demais, antes de entender o problema,
    costuma esconder a lógica em vez de clarificá-la. Regra prática:
    primeiro resolva num bloco só, depois identifique as partes nomeáveis
    e extraia.

## Funções auxiliares vs. função "principal"

Uma solução bem decomposta tem uma função "principal" curta que **lê como
um resumo do algoritmo em português**, delegando os detalhes para funções
auxiliares.

```python
def processar_turma(notas):
    aprovados = filtrar_aprovados(notas)
    media = calcular_media(notas)
    return aprovados, media
```

- A função principal não faz cálculo nenhum diretamente — ela
  **orquestra**.
- As funções auxiliares fazem uma coisa cada, e têm nomes que já dizem o
  que fazem.
- **Cuidado**: se a função principal virar um bloco enorme com toda a
  lógica misturada, é sinal de que nada foi extraído de fato, só copiado
  com um `def` na frente.
- **Treine**: leia em voz alta só os nomes das chamadas de função dentro
  da função principal, sem olhar as implementações. Se isso já explica o
  algoritmo, sua decomposição está boa.

## Parâmetros vs. variáveis globais

```python
# ruim: depende de estado global implícito
notas = []
def calcular_media():
    return sum(notas) / len(notas)

# bom: a dependência é explícita
def calcular_media(notas):
    return sum(notas) / len(notas)
```

- **Por que evitar globais**: uma função que lê uma variável global tem
  uma dependência **invisível** — para saber o que ela faz, você precisa
  ler o programa inteiro, não só a assinatura da função. Isso quebra o
  critério de "teste isolado" acima.
- **Cuidado**: usar `global` dentro de uma função para *modificar* uma
  variável externa funciona, mas transforma a função numa caixa-preta com
  efeito colateral escondido.
- **Treine**: pegue uma função sua que usa uma global e reescreva-a
  recebendo tudo por parâmetro. O teste de que deu certo é conseguir
  chamar a função duas vezes com entradas diferentes sem interferência.

## Retorno antecipado vs. acumulação até o fim

```python
# retorno antecipado: sai assim que sabe a resposta
def tem_negativo(lista):
    for x in lista:
        if x < 0:
            return True
    return False

# acumulação até o fim: precisa ver tudo antes de responder
def media(lista):
    soma = 0
    for x in lista:
        soma += x
    return soma / len(lista)
```

- **Quando usar retorno antecipado**: a resposta pode ser decidida assim
  que uma condição é satisfeita (o mesmo espírito do `break` nos padrões
  de [existência](02-padroes-listas-sequencias.md#flagsentinela-existencia-existe-algum)
  e [busca](02-padroes-listas-sequencias.md#busca-linear-primeiro-elementoposicao-que-satisfaz-condicao)).
- **Quando usar acumulação até o fim**: a resposta depende de **todos**
  os elementos (soma, média, máximo) — não existe atalho de saída
  antecipada.
- **Cuidado**: usar retorno antecipado quando a resposta ainda depende do
  resto da lista (retornar dentro do loop sem ter certeza de que já é a
  resposta final) dá resultado errado.

## Composição de funções

```python
def estatisticas_turma(notas):
    aprovados = filtrar_aprovados(notas)
    media_geral = media(notas)
    media_aprovados = media(aprovados)
    return len(aprovados), media_geral, media_aprovados
```

- A ideia central: uma função pode **chamar** outra, e o resultado de uma
  vira a entrada da próxima — o mesmo raciocínio de "decompor em
  subproblemas conhecidos" da
  [seção 1](01-fundamentos-raciocinio.md#decomponha-problemas-compostos-em-subproblemas-conhecidos),
  só que agora cada subproblema já é uma função nomeada e testável
  isoladamente.
- **Cuidado**: reimplementar a lógica de uma função que você já escreveu
  dentro de outra, em vez de **chamá-la**, geralmente é sinal de que você
  não percebeu que o subproblema já estava resolvido.
- **Treine**: dado um conjunto de 3-4 funções pequenas já prontas (soma,
  filtro, contagem), resolva um problema novo **sem escrever nenhum
  loop**, só compondo as funções existentes.
