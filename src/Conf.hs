{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-compressor-noa.smoter
-- File description:
-- Conf
-}

module Conf(
    defaultConf
    ,getOpts
    ,Conf
    ,MConf
    ,nbColors
    ,convergence
    ,path
) where

import Text.Read (readMaybe)

data MConf = MConf
  { mNbColors :: Maybe Int
  , mConvergence :: Maybe Float
  , mPath :: Maybe String
  } deriving (Show)

data Conf = Conf
  { nbColors :: Int
  , convergence :: Float
  , path :: String
  } deriving (Show)

defaultConf :: MConf
defaultConf = MConf {
    mNbColors = Nothing,
    mConvergence = Nothing,
    mPath = Nothing
}

validateColors :: Maybe Int -> Bool
validateColors (Just n) = n >= 0
validateColors Nothing = False

validateConvergence:: Maybe Float -> Bool
validateConvergence (Just l) = l >= 0.0
validateConvergence Nothing = False

validatePath :: Maybe String -> Bool
validatePath (Just _) = True
validatePath Nothing = False

validate :: MConf -> Maybe Conf
validate conf =
    if validateColors (mNbColors conf) && validatePath (mPath conf)
        && validateConvergence (mConvergence conf)
    then do
        n <- mNbColors conf
        c <- mConvergence conf
        p <- mPath conf
        return Conf { nbColors = n, convergence = c, path = p }
    else Nothing

getOpts :: MConf -> [String] -> Maybe Conf
getOpts conf [] = validate conf
getOpts conf [_] = getOpts conf []
getOpts conf (x1:x2:xs) = case x1 of
    "-n"   -> getOpts (conf {mNbColors = readMaybe x2}) xs
    "-l"   -> getOpts (conf {mConvergence = readMaybe x2}) xs
    "-f"   -> getOpts (conf {mPath = Just x2}) xs
    _      -> getOpts conf xs
