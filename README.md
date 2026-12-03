# BCC6002: Trabalho prático

Integrantes:
 - João Ricardo Zulato Reberti
 - Marco Antônio Fragata Carneiro
 - Leonardo dos Santos Pedro
 - Pedro Itiro Nagao

Este projeto implementa 2 projetos:
 - Analisador Textual.
 - Jogo da Vida.

Instruções mais detalhadas sobre cada projeto estão em seus diretórios:
```bash
$ cd AnalisadorTextual
$ cd JogoDaVida
```

### Conceitos de Programação Funcional Aplicados

Os dois projetos foram desenvolvidos aplicando recursos do paradigma funcional.

#### Analisador Textual

1. Recursão
   - Funções auxiliares com `go` percorrem caracteres, listas de palavras e argumentos de linha de comando.

2. Funções Anônimas / *Lambdas*
   - Usadas em verificações e transformações de tuplas, como `\(palavra, _) -> palavra == x`.

3. Funções de Ordem Superior
   - Funções como `any`, `filter`, `map` e `sortOn` recebem outras funções para processar os dados.

4. Map
   - Converte os tipos das contagens antes da apresentação dos resultados.

5. Filter
   - Remove os elementos da lista que aparecem no arquivo de *stop words*.

6. Composição de Funções
   - O operador `.` combina funções, como em `sortOn (Down . snd)`.

7. List Comprehensions
   - Constrói declarativamente os resultados da frequência relativa em `frequenciaRelativa`.

8. Imutabilidade e Funções Puras
   - Os módulos processadores recebem dados e retornam novos resultados sem modificar o estado original.

#### Jogo da Vida

1. Recursão
   - Percorre as linhas e colunas da matriz e calcula cada próxima geração recursivamente.

2. Funções Anônimas / *Lambdas*
   - Usadas em operações sobre matrizes e listas, como a filtragem de coordenadas válidas e células vizinhas.

3. Funções de Ordem Superior
   - Usa `map` para transformar linhas e células e `filter` para selecionar vizinhos e células vivos.

4. Composição de Dados
   - Funções menores são combinadas para determinar as regras de nascimento, isolamento e superpopulação.

5. Imutabilidade e Funções Puras
   - `proximaGeracao` cria uma nova matriz a partir da matriz atual, sem alterar a matriz original.

6. Avaliação Preguiçosa
   - A geração das matrizes e da apresentação dos resultados é processada sob demanda pelo interpretador Haskell.