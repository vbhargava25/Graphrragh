# GraphRAG Pipeline: Knowledge Graph-Based Retrieval

Build a GraphRAG pipeline that uses knowledge graphs for multi-hop reasoning and smarter document retrieval.

## Overview

GraphRAG goes beyond traditional vector search by building a knowledge graph from your documents. Instead of just matching keywords or semantic similarity, it understands relationships between entities, enabling multi-hop reasoning to find connections that standard RAG systems miss.

## Key Difference: Vector RAG vs GraphRAG

- **Vector RAG**: Searches by semantic similarity - good for finding specific facts
- **GraphRAG**: Builds a network of connected entities - excellent for finding relationships and hidden connections

**Example**: 
- Vector RAG: "Who is Sam Altman?" → Returns his biography
- GraphRAG: "Who is Sam Altman?" → "He started OpenAI, which got billions from Microsoft. Microsoft also owns GitHub."

## Features

- **Knowledge Graph Construction**: Extracts entities and relationships (triples) from text
- **Multi-hop Reasoning**: Traverses the graph to find distant connections
- **NetworkX Integration**: Uses NetworkX for graph operations
- **LLM-based Extraction**: Uses Mistral (via Ollama) to extract graph triples
- **Deep Context Retrieval**: Walks the graph to gather rich, interconnected context

## Technologies

- **NetworkX**: Graph construction and traversal
- **LangChain**: LLM orchestration and prompts
- **Ollama**: Local LLM (Mistral) - free and fast
- **JSON Output Parser**: Ensures clean structured output

## Installation

```bash
pip install networkx langchain langchain-ollama langchain-core
```

### Setup Ollama (for local LLM)

1. Install Ollama: https://ollama.ai
2. Pull Mistral model: `ollama pull mistral`
3. The notebook will use it automatically

**Alternative**: For production, use GPT-4o or Claude 3.5 Sonnet for better accuracy.

## How It Works

1. **Text Input**: Provide text documents
2. **Triple Extraction**: LLM extracts (Head → Relation → Tail) triples
3. **Graph Building**: NetworkX creates a directed graph from triples
4. **Multi-hop Retrieval**: Traverse graph from query entity to gather context
5. **Answer Generation**: LLM answers using the rich graph context

## Usage

1. Run all cells in the Jupyter notebook in order
2. The system will:
   - Extract knowledge graph triples from your text
   - Build a NetworkX graph
   - Enable multi-hop retrieval
   - Answer questions using graph context

## Example

**Input Text:**
```
OpenAI was founded by Sam Altman and Elon Musk.
OpenAI developed GPT-4.
GPT-4 powers ChatGPT.
Microsoft partnered with OpenAI.
Microsoft invested 10 billion dollars in OpenAI.
```

**Question:** "Which company invested in the company that built ChatGPT?"

**GraphRAG Answer:** "Microsoft invested in the company that built ChatGPT."

The system connects: ChatGPT → GPT-4 → OpenAI → Microsoft (multi-hop reasoning)

## Project Structure

```
GraphRAG_Project/
├── GraphRAG.ipynb  # Main notebook
├── README.md       # This file
└── .gitignore     # Git ignore rules
```

## Key Concepts

- **Triples**: (Head, Relation, Tail) - the basic unit of knowledge graphs
- **Multi-hop Reasoning**: Following connections across multiple nodes
- **Graph Traversal**: DFS (Depth-First Search) to explore connections
- **Directed Graph**: Relationships have direction (A → B is different from B → A)

## Advantages Over Vector RAG

- ✅ Finds hidden connections between entities
- ✅ Understands relationships, not just similarity
- ✅ Multi-hop reasoning capabilities
- ✅ Better for complex queries requiring multiple facts

## Notes

- Uses Ollama with Mistral for local, free inference
- Temperature=0 for factual extraction (no creativity)
- Graph depth can be adjusted for retrieval scope
- Can be extended to use production LLMs (GPT-4, Claude)

## License

[Your License Here]
