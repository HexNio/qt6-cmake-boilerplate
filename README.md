# qt6-cmake-boilerplate
> Note: this project is far from complete, expect changes and improvements in future.
C++ CMake starting project which uses, for C++ developers. it ensure almost 0 waste on setup time + LLM development friendly 

## Small Background overview
This project was inspired from the [Jason Turner CppCon25 Talk](https://www.youtube.com/watch?v=xCuRUjxT5L8).

The usage of the AI/LLM as coding agents its now matter on HOW we can squeeze the best result avoiding to waste in "concentration/tokens" and reducing "context degragation" in long sessions.

This project tries to give to the developer a minimum starting point so you with just a very small introduction to LLM on how the project is structured it could start developing autonomously.

Most of the starting projects lacks of "Forced Guardrails", because if the instructions on how behave with the codebase are only given in the System Agent prompt there is a chances it will obey or ignore them, in this way it must always
run the full pipeline which cannot be "skipped" and evaluate the errors looking a single output. This reduce the general usage if tokens. the LSP allows better code "awereness" instead of blindly grepping.

Because almost all possible warnings are active and treated as error, this will enforce LLM (and generally the developer) to write better code.

the Devcontainer its also a keypoint because it gives a flexible enough environment which we can use without affecting the host machine and ensure consistent reproducibilty removing completely the setup hell; by his nature will also put an hard limit on what Agents can see/modify in our system. (safety first) 

## Tech Stack
  - [Devcontainer](https://containers.dev/) for sandboxing and to ensure clean reproducible dev environment
  - [CMake](https://cmake.org/) w/ presets for build automation
  - [Clangd](https://clangd.llvm.org/) for LSP
  - [GTest](https://google.github.io/googletest/) for testing
  - [gcovr](https://gcovr.com/en/stable/) for coverage report
  - [TSAN](https://github.com/google/sanitizers/wiki/ThreadSanitizerCppManual) and [ASAN](https://github.com/google/sanitizers/wiki/AddressSanitizer) for sanitized builds
  - [clang-tidy](https://clang.llvm.org/extra/clang-tidy/) for automated warning fixes
  - [clang-format](https://clang.llvm.org/docs/ClangFormat.html) for automated formatting

## Prerequisites
- VSCode (thats what i use as IDE) with Devcontainer Extension installed or any IDE which supports DevContainer workflow
- Docker Engine installed and running
- [Opencode](https://opencode.ai/) for AI agent orchestration (optional)

## How to start
Open the project with your IDE and follow the instructions to open the project on devcontainer.
Once the devcontainer is ready and IDE opens the project inside the container then, you can start develop.

## One Command to rule them all
in order to build and execute the full pipeline you just need to run from project root folder:
  - `cmake -DCMAKE_BUILD_TYPE=Release -S /workspaces/qt-cmake-template -B /workspaces/qt-cmake-template/build -G Ninja`
  - `ninja -j8 -C build`
or using the UI tool like "CMake Tools" from VScode
or using cmake presets for "Release" and "Debug"

## What happens on build?
- CMake will use clang-format and try to fix all fixable warnings using clang-tidy
- CMake will build the project with almost warnings active and treated as errors
- Test build with coverage will be built in parallel and executed producing coverage report as well
- once tests are completed and passed the gconvr will generate an HTML report which can be inspected
- 2 additional builds will be generated using ThreadSanitizer and AddressSanitizer active for further testing

## Do you want to contribute?
feel free to open an issue or fork and send a PR
