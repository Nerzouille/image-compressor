{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-compressor-noa.smoter
-- File description:
-- Type
-}

module Type (
    Color(..),
    Point(..),
    Pixel(..),
    Cluster(..)
)
where

data Color = Color Int Int Int deriving (Eq)
instance Show Color where
    show (Color r g b) = "(" ++ show r ++ "," ++ show g ++ "," ++ show b ++ ")"

data Point = Point Int Int deriving (Eq)
instance Show Point where
    show (Point x y) = "(" ++ show x ++ "," ++ show y ++ ")"

data Pixel = Pixel Point Color deriving (Eq)
instance Show Pixel where
    show (Pixel point color) = show point ++ " " ++ show color

data Cluster = Cluster {
    center :: Color,
    clusterPixels :: [Pixel]
} deriving (Eq)

instance Show Cluster where
    show cluster = "--\n" ++ show (center cluster) ++ "\n-\n" ++ init (unlines (map show (clusterPixels cluster)))
