import System.IO
import System.CPUTime
import Control.Monad

-- Função para gerar um nome de arquivo aleatório baseado no tempo
generateRandomFileName :: IO String
generateRandomFileName = do
    cpuTime <- getCPUTime
    return $ "random_file_" ++ show (cpuTime `mod` 10000) ++ ".txt"

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D no final para finalizar):"
    
    -- Ler todas as linhas até EOF
    content <- getContents
    
    -- Gerar nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escrever conteúdo no arquivo
    writeFile fileName content
    
    putStrLn $ "Conteúdo salvo no arquivo: " ++ fileName