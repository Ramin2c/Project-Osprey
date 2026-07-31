# AI Agentic Tools in the Project Osprey Development Environment

A short introduction to using local AI models and AI coding agents in Project Osprey.

## What are AI models?

AI models are software systems trained on large amounts of data to understand and generate text, code, images, or other content.

For software development, coding models can help explain code, write code, find bugs, and suggest improvements.

## What does it mean to run AI locally?

Running AI locally means the AI model runs on your own computer instead of sending requests to a cloud service.

This can improve privacy and allow development without an internet connection, but it requires enough computer resources.

## What is agentic AI?

Agentic AI tools can do more than just answer questions. They can inspect files, run commands, modify code, and help complete development tasks.

Examples include [**OpenCode**](https://opencode.ai/) and [**Codex**](https://openai.com/codex/), which can work with a codebase and assist with software development.

## Why use AI tools in Project Osprey?

AI tools can help learn faster, understand unfamiliar code, experiment with ideas, and solve development problems.

The goal is to use AI as a learning and development assistant and not as a replacement for understanding the code.

## A bit about Ollama and Hugging Face

There are two important players when it comes to running AI models locally:

1. [**Ollama**](https://ollama.com/) makes it easy to download and run AI models locally on your computer.

2. [**Hugging Face**](https://huggingface.co/) is a large platform where developers and researchers publish and share AI models and datasets.

## How to install and run Ollama

Install Ollama from its official website, then open a terminal and check that it works:

```bash
ollama serve
```

```bash
ollama --version
```

Download a model and run it with:

```bash
ollama run <model-name>
```

For example:

```bash
ollama run qwen2.5-coder:7b
```

The exact model can be changed as the project evolves.

## Connect Ollama to OpenCode

You can simply run the next command to start OpenCode using the default model configured in the hosted Ollama:

```bash
ollama launch opencode
```

This command will download and install the OpenCode if it is not already installed.

Once connected, OpenCode can use the local Ollama model to assist with the Project Osprey codebase.

## Which models should we use?

For coding experiments, start with a small coding-focused model that runs comfortably on your computer.

If your hardware is powerful enough, a practical starting point is **Qwen2.5-Coder**:

```bash
ollama launch opencode --model qwen2.5-coder
```

Just remember that not all AI models and agentic models, i.e. some won't perform well in OpenCode (or Codex). It that is the case with qwen2.5-coder, try something different for example:

```bash
ollama launch opencode --model gemma4-agent
```

And in that case, you also need to tell Ollama how to find this model by putting the correct definition in a .model file. Look at the [gemma4e4b.model](models/gemma4e4b.model) as an example. To use the model file:

```bash
ollama create gemma4-agent -f models/gemma4e4b.model #run this only once
ollama launch opencode --model gemma4-agent
```

All the currently installed models in your local Ollama can be listed by the following command:

```bash
ollama list
```

## How should we use AI in the project?

Start with small tasks: ask the agent to explain a file, suggest a change, or help debug an error.

Always review generated code, test it, and understand what it does before committing it to the project.

## Important: AI can make mistakes

AI models can generate incorrect code, invent information, or misunderstand the project.

Treat AI output as a suggestion that needs to be checked—not as automatically correct code.

## A simple workflow

```text
Ask the AI
    ↓
Review the suggestion
    ↓
Run and test the code
    ↓
Understand the result
    ↓
Commit only working changes
```

The current dev environment is setting the AI enviornment with Ollama and OpenCode using the gemma4e4b model, so you won't need to repeat all if these instructions every time. The OpenCode extension is also available in within the same container, so just try Ctrl+Shift+P, choose "Open opencode" from the menu and enjoy AI coding! 
