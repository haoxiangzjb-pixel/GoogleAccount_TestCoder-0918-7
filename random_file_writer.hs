import System.Random
import Control.Monad
import Data.Time
import Data.Time.Format
import System.IO

-- Função para gerar um nome de arquivo aleatório baseado em timestamp e número aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Obtém o timestamp atual
    currentTime <- getCurrentTime
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    
    -- Gera um número aleatório para tornar o nome mais único
    randomNum <- randomRIO (1000, 9999) :: IO Int
    
    -- Combina timestamp e número aleatório para formar o nome do arquivo
    return $ "user_input_" ++ timeStr ++ "_" ++ show randomNum ++ ".txt"

main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D ou Ctrl+Z para finalizar):"
    
    -- Lê múltiplas linhas de entrada do usuário
    userInput <- getContents
    
    -- Gera um nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escreve a entrada do usuário no arquivo
    writeFile fileName userInput
    
    putStrLn $ "Entrada salva no arquivo: " ++ fileName