import System.Environment (getArgs)
import Control.Concurrent (threadDelay)
import System.IO (hFlush, stdout)

-- 0 é morto, 1 é vivo
criarMatriz y x = replicate y (replicate x 0)

pegarVizinhos matriz y x =
    let
        limite_linha = length matriz - 1
        limite_col = length (head matriz) - 1

        coordenadas = [ (y-1, x), -- cima
                        (y+1,x), -- baixo
                        (y-1, x-1), -- esquerda cima
                        (y+1, x-1), -- esquerda baixo
                        (y-1, x+1), -- direita cima
                        (y+1, x+1), -- direita baixo
                        (y,x-1), -- esquerda
                        (y,x+1)] -- direita

        coordenadasValidas = filter (\(linha, col) -> linha >= 0 && linha <= limite_linha && col >= 0 && col <= limite_col) coordenadas
    
    in 
        map(\(linha, col) -> (matriz !! linha) !! col) coordenadasValidas

mortePorIsolamento matriz y x =
    let
        vizinhos = pegarVizinhos matriz y x

        quantidadeVizinhosVivos = length (filter (\x -> x > 0) vizinhos)
    in 
        quantidadeVizinhosVivos < 2 -- returna true se morreu

mortePorSuperpopulacao matriz y x =
    let
        vizinhos = pegarVizinhos matriz y x
        quantidadeVizinhosVivos = length (filter (\x -> x > 0) vizinhos)
    in
        quantidadeVizinhosVivos > 3 -- retorna true se morreu

reproducao matriz y x =
    let
        vizinhos = pegarVizinhos matriz y x
        quantidadeVizinhosVivos = length (filter (\x -> x > 0) vizinhos)
    in
        quantidadeVizinhosVivos == 3 -- retorna true se é possivel a reprodução

proximoEstado estadoAtual matriz y x
    | estadoAtual == 1 = if not (mortePorIsolamento matriz y x) && not (mortePorSuperpopulacao matriz y x) then 1 else 0
    | estadoAtual == 0 = if reproducao matriz y x then 1 else 0
    | otherwise = estadoAtual

proximaGeracao matriz =
    let
        limite_linha = length matriz - 1
        limite_col = length (head matriz) - 1

        novaMatriz = map(\y -> map(\x -> 
            let
                valor = (matriz !! y) !! x
            in
                proximoEstado valor matriz y x
            ) [0 .. limite_col]) [0 .. limite_linha]
    in
        novaMatriz

gerarVetor linha =
    if null linha then
      []
    else
      if (head linha) == "0" then
        0 : gerarVetor (tail linha)
      else
        1 : gerarVetor (tail linha)

gerarMatriz texto =
    if null texto then
      []
    else
      gerarVetor (words (head texto)) : gerarMatriz (tail texto)

imprimirVetor vetor =
    if null vetor then
        putStrLn ""
    else do
      if (head vetor) == 0 then
        putStr "  "
      else
        putStr "■ "
      imprimirVetor (tail vetor)

imprimirMatriz matriz =
    if null matriz then
      return ()
    else do
      imprimirVetor (head matriz)
      imprimirMatriz (tail matriz)

imprimirGeracao matriz geracao = do
  putStr "\ESC[2J\ESC[H"
  putStrLn ("Gerações restantes: " ++ show geracao)
  imprimirMatriz matriz
  threadDelay 175000

  if geracao == 0 then
    return matriz
  else
    imprimirGeracao (proximaGeracao matriz) (geracao - 1)

executarLoop matriz geracoes = do
  matrizAtualizada <- imprimirGeracao matriz geracoes
  
  putStr "\nDigite o número de próximas gerações (ou 0 para sair): "
  hFlush stdout
  entrada <- getLine
  let novasGeracoes = read entrada :: Int

  if novasGeracoes > 0 then
    -- Avança 1 geração para não repetir a última tela parada e continua
    executarLoop (proximaGeracao matrizAtualizada) (novasGeracoes - 1)
  else
    putStrLn "Simulação encerrada."

main :: IO ()
main = do 
  grid <- readFile "grid.txt"
  args <- getArgs

  if length args < 1 then
    putStrLn "Uso: Main.hs <geracoes>"
  else do
    let geracoes = read (args !! 0) :: Int

    let matriz = gerarMatriz (lines grid)
    
    executarLoop matriz geracoes
