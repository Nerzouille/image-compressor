{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-compressor-noa.smoter
-- File description:
-- Reader
-}

module Reader (fileOpener) where

import System.IO.Error
import Control.Exception
import Text.Read (readMaybe)
import Type (Color(..), Point(..), Pixel(..))

numbExtract :: String -> Maybe [Int]
numbExtract str = mapM readMaybe (words (map addSpace str))
    where
        addSpace '(' = ' '
        addSpace ')' = ' '
        addSpace ',' = ' '
        addSpace c   = c

lineParser :: String -> Maybe Pixel
lineParser ligne =
    let word = words ligne
    in case word of
        [pointStr, colorStr] ->
            case (numbExtract pointStr, numbExtract colorStr) of
                (Just [x, y], Just [r, g, b])
                    -> Just (Pixel (Point x y) (Color r g b))
                _ -> Nothing
        _ -> Nothing

fileParser :: [String] -> Maybe [Pixel]
fileParser [] = Nothing
fileParser lignes = mapM lineParser lignes

fileOpener :: String -> IO (Maybe [Pixel])
fileOpener file_name = do
    result <- tryJust handleFileError (readFile file_name)
    case result of
        Left _ -> return Nothing
        Right content -> return (fileParser (lines content))
  where
    handleFileError e
        | isDoesNotExistError e = Just ()
        | otherwise = Nothing
