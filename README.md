<<<<<<< HEAD
# Multi-Source Agentic RAG

A production-style Agentic RAG system that can ingest large numbers of mixed-format documents, store semantic and structured data separately, and answer questions with citations.

## Goal

Build a smart AI system that can:

- read many documents like PDFs, CSVs, and JSON files
- clean and split them into useful chunks using PySpark
- store embeddings in a Vector DB
- store metadata in PostgreSQL
- route user questions to vector search, SQL search, or both
- verify retrieved results before answering
- return answers with citations
- measure quality using Ragas
- trace agent behavior using LangSmith or Phoenix

## Planned Stack

- **PySpark** for ingestion and chunking
- **Pinecone** for vector search
- **PostgreSQL** for metadata and SQL queries
- **LangGraph** for agent workflow
- **Ragas** for evaluation
- **LangSmith / Phoenix** for observability

## Project Structure

```text
multi-source-agentic-rag/
│
├── app/
│   ├── agent/
│   ├── retrieval/
│   ├── api/
│   └── prompts/
│
├── ingestion/
│   ├── spark_jobs/
│   ├── parsers/
│   ├── chunking/
│   └── embeddings/
│
├── db/
│   ├── schemas/
│   └── migrations/
│
├── evals/
│   ├── datasets/
│   └── ragas/
│
├── tests/
├── notebooks/
├── docker/
├── requirements.txt
└── README.md
=======
# multi_source_agentic_rag
>>>>>>> 5b47add2d5d1f9967ce71e8310c8e817c1dc2c75
