{-# LANGUAGE OverloadedStrings #-}

module RandomFileFunction where

import System.Random
import Data.List (intercalate)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO

-- | Función de orden superior que aplica una función a una lista y la guarda en un archivo con nombre aleatorio
applyAndSaveRandomFile :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandomFile func xs = do
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomString 10
    let fileName = "output_" ++ randomName ++ ".txt"
    
    -- Aplicar la función a la lista
    let result = map func xs
    
    -- Convertir a texto y guardar en el archivo
    let content = T.pack $ unlines $ map show result
    TIO.writeFile fileName content
    putStrLn $ "Archivo guardado como: " ++ fileName

-- | Genera una cadena aleatoria de longitud especificada
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- getStdGen
    let (randomValues, newGen) = splitRandoms gen len
    setStdGen newGen
    return $ map randomChar randomValues
  where
    randomChar n = ['a'..'z'] !! (n `mod` 26)
    splitRandoms g 0 = ([], g)
    splitRandoms g n = 
        let (val, g') = randomR (0, 25) g
            (vals, g'') = splitRandoms g' (n-1)
        in (val:vals, g'')

-- Ejemplo de uso
exampleFunction :: Int -> Int
exampleFunction x = x * 2

-- Para probar: applyAndSaveRandomFile exampleFunction [1,2,3,4,5]