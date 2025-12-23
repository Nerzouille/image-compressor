{-|
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-compressor-noa.smoter
-- File description:
-- Main
-}

module Main (main) where

import System.Exit (exitWith, ExitCode(ExitFailure))
import System.Environment (getArgs)
import Conf (getOpts, defaultConf, path)
import Compressor (compressor)
import Reader (fileOpener)

usage :: String
usage = "USAGE: ./imageCompressor -n N -l L -f F\n\
        \\n\
        \\tN number of colors in the final image\n\
        \\tL convergence limit\n\
        \\tF path to the file containing the colors of the pixels"

main :: IO ()
main = do
    args <- getArgs
    let pConf = getOpts defaultConf args
    case pConf of
        Just conf -> do
            mPixels <- (fileOpener $ path conf)
            case mPixels of
                Just pixels -> mapM_ print $ compressor conf pixels
                Nothing -> putStrLn "Invalid file" >> exitWith (ExitFailure 84)
        Nothing -> putStrLn usage >> exitWith (ExitFailure 84)
