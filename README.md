# Image Compressor

A functional parallel image compressor built in Haskell using the K-Means clustering algorithm.

## Description

This project implements an image compression tool that reduces the number of colors in an image. It uses the K-Means clustering algorithm to group pixels into `N` clusters, where each cluster represents a color in the compressed image. The algorithm iterates until the convergence limit `L` is reached.

## Prerequisites

- [Stack](https://docs.haskellstack.org/en/stable/README/)
- Make

## Installation

To build the project, simply run:

```bash
make
```

This will compile the project using `stack` and create an executable named `imageCompressor` in the root directory.

To clean the build artifacts:

```bash
make clean
```

or for a full cleanup:

```bash
make fclean
```

## Usage

Run the compressor with the following command:

```bash
./imageCompressor -n N -l L -f F
```

### Arguments

- `-n N`: Number of colors in the final image (must be at least 0).
- `-l L`: Convergence limit (must be at least 0.0).
- `-f F`: Path to the file containing the colors of the pixels.

### Example

```bash
./imageCompressor -n 5 -l 0.1 -f ./input_colors.txt
```

## Credits

This project was created by **[FLOWleplusbeau](https://github.com/FLOWleplusbeau)** and **[nerzouille]**.
