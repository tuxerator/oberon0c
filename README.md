# A Compiler for the Oberon-0 Programming Language

The [Oberon](https://www.ethoberon.ethz.ch) programming language was proposed in 1987 by
[Niklaus Wirth](https://people.inf.ethz.ch/wirth/) as a successor to Pascal and Modula-2. Due to this lineage, Oberon is
an ALGOL-like language with strong (static and dynamic) typing discipline. The programming paradigm of Oberon can be 
classified as imperative, structured, modular, and object-oriented.

## About

This project provides the skeleton of a compiler for the Oberon-0 programming language, a subset of the full Oberon
programming language, as described in Niklaus Wirth's book
["Compiler Construction"](http://www.ethoberon.ethz.ch/WirthPubl/CBEAll.pdf) (Chapter 6, pp. 30-32). The skeleton is
written in C++ and serves as the starting point of the programming project that accompanies the M.Sc. course "Compiler
Construction" at the [University of Konstanz](https://uni.kn). The goal of this project is for students to design and
develop a parser and intermediate representation for the Oberon-0 programming language. In order to generate executable
code, they will transform their high-level intermediate representation into the low-level intermediate representation of
the [LLVM](http://llvm.org) Compiler Infrastructure.

## Compatibility

The provided C++ sourcecode can be compiled on different operating systems and with different toolchains. Currently, the
sourcecode only depends on [Boost](https://www.boost.org) and [LLVM](https://llvm.org). As of October 2025, the following configurations are tested and
known to work.

|       | macOS              | Windows (x64)    | Linux (Ubuntu) |
|-------|--------------------|------------------|----------------|
| Boost | 1.89.0             | 1.86.0           | 1.83.0         |
| LLVM  | 21.1.2             | 20.1.0           | 19.1.1         |
| CMake | 4.1.2              | 4.1.1            | 4.1.2          |
| CXX   | Apple Clang 17.0.0 | CL 19.44.35217.0 | GCC 14.2.0     |

## Prerequisites

In order to build the compiler for the Oberon-0 programming language, Boost and LLVM have to be installed. Step-by-step 
installation instructions for macOS, Linux, and Windows are given below.

### macOS

Using [Homebrew](https://brew.sh), Boost and LLVM can be installed as follows.
```
> brew install boost
> brew install llvm
```

### Linux

Using the [Advanced Package Tool (APT)](https://wiki.debian.org/Apt), Boost and LLVM can be installed as follows.
```
> sudo apt install boost
> sudo apt install llvm
```
 
## Cloning the Project

In order to clone the repository from GitLab, use the following command.
```
> git clone https://gitlab.inf.uni-konstanz.de/dbis/education/oberon0c.git
```
This will create a new directory `oberon0c` in the current directory. This new directory is referred to as the *root 
directory* of the project.  

## Building the Project


### CMake

In order to build the compiler for the Oberon-0 programming language using CMake, follow the steps below.

1. On the command line, navigate to the root directory of the project, e.g., `oberon0c`. The root directory of the 
   project is the directory that was created when you cloned the GitLab repository.
2. Run
   ```
   > cmake --preset release
   > cmake --build --preset release
   ```

Once the build successfully terminates, the executable of the compiler for the Oberon-0 programming language can be 
found in the `build/release` directory. 

## Using the compiler

To compile an Oberon-0 program follow the following steps.

1. Generate a `.ll` file using the `oberon0c` binary.
```
> oberon0c MyPrgram.Mod
```

2. Use `clang` to link the program.
```
> clang MyPrgram.ll
```

The `.ll` file is always placed in the calling folder.

You can find some example programs in `tests/integration_tests/resouces`.
