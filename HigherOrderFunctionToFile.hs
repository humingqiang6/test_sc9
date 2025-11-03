{-# LANGUAGE OverloadedStrings #-}

module HigherOrderFunctionToFile where

import System.Random (randomRIO)
import Data.List (intercalate)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyFunctionAndSave :: (Show a, Show b) => (a -> b) -> [a] -> IO String
applyFunctionAndSave func lst = do
    -- Aplicar la función a cada elemento de la lista
    let result = map func lst
    
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomFileName
    
    -- Convertir el resultado a string y guardarlo en el archivo
    let content = T.pack $ show result
    TIO.writeFile randomName content
    
    return randomName

-- Función auxiliar para generar un nombre de archivo aleatorio
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Generar un número aleatorio para usar en el nombre del archivo
    randomNumber <- randomRIO (1000 :: Int, 9999)
    return $ "output_" ++ show randomNumber ++ ".txt"

-- Ejemplo de uso
main :: IO ()
main = do
    putStrLn "Aplicando función y guardando en archivo aleatorio..."
    fileName <- applyFunctionAndSave (*2) [1, 2, 3, 4, 5]
    putStrLn $ "Resultado guardado en: " ++ fileName