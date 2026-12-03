# Jogo da Vida

Implementação em Haskell do **Jogo da Vida de Conway**. O programa lê uma grade
de células de `grid.txt`, calcula as gerações seguintes e mostra a simulação no
terminal.

## Requisitos

- GHC para executar ou compilar o programa Haskell.
- Python 3 com Tkinter para usar o editor gráfico opcional.

Verifique o GHC:

```bash
ghc --version
```

## Executar

A partir da pasta `JogoDaVida`:

```bash
cd JogoDaVida
runghc Main.hs 20
```

O argumento informa o número de gerações a serem exibidas. Para compilar:

```bash
ghc Main.hs -o JogoDaVida
./JogoDaVida 20
```

Exemplo sem argumento:

```bash
$ runghc Main.hs
Uso: Main.hs <gerações>
```

## Formato da grade

O arquivo `grid.txt` deve conter linhas com valores `0` e `1` separados por
espaços:

```text
0 0 0
0 1 0
0 0 0
```

- `0`: célula morta.
- `1`: célula viva.
- As linhas devem representar uma matriz retangular.

O programa lê `grid.txt` a partir do diretório atual. Por isso, execute os
comandos dentro da pasta `JogoDaVida`.

## Editor gráfico

Para criar ou alterar uma grade com uma interface gráfica:

```bash
python3 grid_generator.py
```

No editor:

- clique com o botão esquerdo para ativar ou desativar uma célula;
- arraste com o botão esquerdo para ativar células;
- arraste com o botão direito para desativar células;
- use **Criar / Redimensionar** para alterar o tamanho da matriz;
- use **Limpar** para remover todas as células vivas;
- use **Salvar Arquivo** para gravar o resultado em `grid.txt`.

## Regras

Para cada célula, as oito células vizinhas são consideradas:

1. Uma célula viva com menos de dois vizinhos vivos morre por isolamento.
2. Uma célula viva com dois ou três vizinhos vivos permanece viva.
3. Uma célula viva com mais de três vizinhos vivos morre por superpopulação.
4. Uma célula morta com exatamente três vizinhos vivos torna-se viva.

As linhas e colunas nas bordas não possuem vizinhos externos.

## Estrutura

- `Main.hs`: simulação, leitura da grade e apresentação no terminal.
- `grid.txt`: configuração inicial da grade.
- `grid_generator.py`: editor gráfico para criar e salvar grades.
