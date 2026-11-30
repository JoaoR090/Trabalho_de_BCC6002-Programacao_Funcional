# Analisador Textual Haskell

### Sobre

Um analisador de textos feito em **Haskell** com suporte a frequência absoluta e relativa de palavras, oferecendo opções de ordenação (alfabética ou por frequência), normalização e filtragem de *stop words*. O projeto aplica os principais conceitos do paradigma funcional.

---

### Como Executar

#### Pré-requisitos

- GHC com bibliotecas estáticas (`ghc-static`) e Cabal instalados e disponíveis no terminal.
- Verifique a instalação com:

```bash
ghc --version
cabal --version

```

#### Passo a Passo

1. Abra um terminal na pasta raiz do projeto:
```bash
cd AnalisadorTextual

```


2. Compile o executável:
```bash
cabal update
cabal clean && cabal build

```


3. Execute o programa passando os argumentos após `--`:
```bash
cabal run analisador -- --file examples/poema.txt

```


Ou passando um texto diretamente:
```bash
cabal run analisador -- --text "um texto de exemplo"

```


*(Nota: caso `--file` e `--text` sejam informados juntos, o último argumento prevalecerá).*

---

### Parâmetros Disponíveis

| Argumento | Descrição |
| --- | --- |
| `--file <caminho>` | Define um arquivo `.txt` como fonte de entrada. |
| `--text "<texto>"` | Define uma *string* direta como fonte de entrada. |
| `--stopwords` | Remove palavras irrelevantes (*stop words*) listadas em `stopwords.txt`. |
| `--sortAlf` | Ordena a saída em ordem alfabética (por padrão, ordena por frequência decrescente). |
| `--freqRel` | Exibe a frequência relativa em porcentagem (`%`) em vez da contagem absoluta. |

---

### Exemplos de Uso

#### Exemplo 1: Contagem simples a partir de texto direto

```bash
$ cabal run analisador -- --text "As abelhas no cume habitam"
Quantidade total de palavras: 5
Quantas palavras deseja visualizar?
as, 1
abelhas, 1
no, 1
cume, 1
habitam, 1

```

#### Exemplo 2: Arquivo com filtro de *stopwords*, ordenação alfabética e frequência relativa

```bash
$ cabal run analisador -- --file examples/poema.txt --stopwords --sortAlf --freqRel
Quantidade total de palavras: 47
Quantas palavras deseja visualizar?

abelhas, 2.12%
alegria, 2.12%
alto, 2.12%
ardia, 2.12%
barro, 2.12%
bate, 2.12%
brilhar, 2.12%
caem, 2.12%
cai, 2.12%
cessa, 2.12%
cheira, 2.12%
chuva, 6.38%
cresce, 2.12%
cume, 23.40%
desce, 2.12%
entram, 2.12%
então, 2.12%
escorre, 2.12%
fina, 2.12%
formigas, 2.12%
grossa, 2.12%
mato, 2.12%
novo, 2.12%
plantei, 2.12%
pois, 2.12%
rosa, 2.12%
roseira, 2.12%
saem, 2.12%
salpicos, 2.12%
sol, 2.12%
torna, 2.12%
vem, 2.12%
vento, 2.12%
volta, 2.12%
água, 2.12%

```

---

### Conceitos de Programação Funcional Aplicados

O código foi desenvolvido aplicando os seguintes recursos funcionais exigidos:

1. **Recursão (`Main.hs` e `TextProcessor.hs`)**
* Utilizada em funções auxiliares (`go`) para percorrer listas de palavras, caracteres e argumentos de linha de comando, substituindo laços de repetição imperativos.

2. **Funções Anônimas / *Lambdas* (`Main.hs` e `TextProcessor.hs`)**
* Empregadas para verificações pontuais e mapeamentos rápidos de tuplas sem a necessidade de nomear funções auxiliares (ex: `\(palavra, _) -> palavra == x`).

3. **Funções de Ordem Superior (`TextProcessor.hs`)**
* Uso de funções nativas como `any`, `filter` e `sortOn` que recebem outras funções como parâmetro para processar coleções.

4. **Map (`Main.hs`)**
* Aplicação da transformação de tipos na conversão dos dados de contagem para exibição formatada.

5. **Filter (`TextProcessor.hs`)**
* Seleção e remoção limpa de elementos indesejados na filtragem de *stop words*.

6. **Composição de Funções (`TextProcessor.hs`)**
* Combinação de funções menores utilizando o operador de composição `.` (ex: `sortOn (Down . snd)`).

7. **List Comprehensions (`TextProcessor.hs`)**
* Construção declarativa da lista de frequências percentuais na função `frequenciaRelativa`.

8. **Imutabilidade e Funções Puras (`Main.hs` e `TextProcessor.hs`)**
* Ausência de estados mutáveis globais; as funções retornam novos valores baseados exclusivamente em seus argumentos, isolando os efeitos colaterais na camada `IO`.

9. **Avaliação Preguiçosa / *Lazy Evaluation* (`Main.hs`)**
* Avaliação de expressões sob demanda pelo motor do Haskell, otimizando o fluxo de leitura e exibição parcial de resultados.