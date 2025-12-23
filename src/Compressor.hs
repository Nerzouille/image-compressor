{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-LYN-4-1-compressor-noa.smoter
-- File description:
-- Compressor
-}

module Compressor (compressor) where

import Type (
    Color(..),
    Pixel(..),
    Cluster(..),
    center,
    clusterPixels)
import Conf (Conf, nbColors, convergence)
import Data.List (minimumBy)
import Data.Function (on)

compressor :: Conf -> [Pixel] -> [Cluster]
compressor conf inputPixels = kMeans (convergence conf)
    initialClusters inputPixels
    where
        initialClusters = initializeClusters (nbColors conf) inputPixels

initializeClusters :: Int -> [Pixel] -> [Cluster]
initializeClusters k inputPixels = map (`Cluster` []) initialCenters
    where
        initialCenters = take k (map (\(Pixel _ color) -> color) inputPixels)

kMeans :: Float -> [Cluster] -> [Pixel] -> [Cluster]
kMeans l clusters inputPixels =
    let newClusters = map updateCenter $ assignPixels clusters inputPixels
    in if maximum (zipWith clusterDistance clusters newClusters) < l
       then newClusters
       else kMeans l newClusters inputPixels

assignPixels :: [Cluster] -> [Pixel] -> [Cluster]
assignPixels clusters inputPixels = map updateCluster clusters
    where
    updateCluster cluster = cluster {
        clusterPixels = filter (\p -> closestCluster p == cluster) inputPixels
    }
    closestCluster (Pixel _ color) =
        minimumBy (on compare (distance color . center)) clusters

updateCenter :: Cluster -> Cluster
updateCenter cluster = cluster { center = meanColor (clusterPixels cluster) }

meanColor :: [Pixel] -> Color
meanColor pixels = Color (avg rs) (avg gs) (avg bs)
    where
        (rs, gs, bs) = unzip3 [(r, g, b) | Pixel _ (Color r g b) <- pixels]
        avg xs = sum xs `div` length xs

distance :: Color -> Color -> Float
distance (Color r1 g1 b1) (Color r2 g2 b2) = sqrt (fromIntegral
    ((r1 - r2) * (r1 - r2) + (g1 - g2) * (g1 - g2) + (b1 - b2) * (b1 - b2)))

clusterDistance :: Cluster -> Cluster -> Float
clusterDistance c1 c2 = distance (center c1) (center c2)
