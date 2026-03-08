# Video Content Compliance Auditor QA Pipeline (Brand Guardian AI)

<img width="1347" height="784" alt="Project Architecture" src="https://github.com/user-attachments/assets/01c5b6fa-3043-459f-9e0c-ea4327c4eff8" />


## Overview
The **Video Content Compliance Auditor QA Pipeline** (also known as Brand Guardian AI) is an intelligent, automated system designed to audit video content against compliance regulations (like FTC guidelines and YouTube Ad formats) and generate structured compliance reports. 

### Why is this Project Important? & Business Problem Solved
Manually reviewing video content for compliance violations is slow, error-prone, and expensive. Missing a compliance issue (e.g., an absolute guarantee or a misleading claim) can result in severe brand damage, legal penalties, or platform takedowns. 

This project solves this business problem by automating the audit process using Agentic AI. It automatically ingests video content, transcripts it, retrieves relevant regulatory rules, and applies reasoning to ensure every claim made in the video complies with the predefined guidelines. It acts as an automated, highly-scalable QA pipeline for brand compliance.

## Architecture
The system follows a multi-step ETL and Reasoning pipeline, orchestrated via a **LangGraph** Directed Acyclic Graph (DAG):

1. **Ingestion**: YouTube video ingestion to Azure Storage.
2. **Indexing & Extraction**: Extracting Speech-to-Text and OCR from the video using **Azure Video Indexer**.
3. **Retrieval (Knowledge Base)**: Document chunks from compliance rulebooks (PDFs) are vectorized and searched via **Azure AI Search**.
4. **Reasoning**: **Azure OpenAI** applies the retrieved rules to the video transcript and claims, detecting specific violations and categorizing them by severity.

The orchestration graph flows as follows:
`[START] -> [Indexer Node] -> [Auditor Node] -> [END]`

## Tech Stack
- **Languages**: Python (>=3.12)
- **Frameworks & Orchestration**: FastAPI, LangChain, LangGraph, Streamlit
- **AI & Models**: OpenAI Models (via Azure OpenAI)
- **Data & Vector Stores**: Azure AI Search, PostgreSQL (psycopg2, SQLAlchemy), Redis
- **Observability**: Azure Application Insights (OpenTelemetry), LangSmith
- **Infrastructure**: Azure Cloud 

## Necessary Azure Credentials
To run this pipeline successfully, you will need to configure the following credentials in your `.env` file from your Azure environment:

**Azure Storage:**
- `AZURE_STORAGE_CONNECTION_STRING`

**Azure OpenAI:**
- `AZURE_OPENAI_API_KEY`
- `AZURE_OPENAI_ENDPOINT`
- `AZURE_OPENAI_API_VERSION`
- `AZURE_OPENAI_CHAT_DEPLOYMENT`
- `AZURE_OPENAI_EMBEDDING_DEPLOYMENT`

**Azure AI Search (Knowledge Base):**
- `AZURE_SEARCH_ENDPOINT`
- `AZURE_SEARCH_API_KEY`
- `AZURE_SEARCH_INDEX_NAME`

**Azure Video Indexer:**
- `AZURE_VI_NAME`
- `AZURE_VI_LOCATION`
- `AZURE_VI_ACCOUNT_ID`

**Azure Infrastructure & Observability:**
- `AZURE_SUBSCRIPTION_ID`
- `AZURE_RESOURCE_GROUP`
- `APPLICATIONINSIGHTS_CONNECTION_STRING`

*(LangSmith credentials are also used for tracing the LangGraph workflow.)*

## Setup & Running via Docker
A `Dockerfile` is provided for easy containerization and deployment onto Azure services such as Azure Container Instances (ACI) or Azure App Service.

1. Build the Docker Image:
   ```bash
   docker build -t brand-guardian-ai .
   ```
2. Run the Container (Ensure your `.env` file is present):
   ```bash
   docker run --env-file .env brand-guardian-ai


   ```
## .env file structure
# --- AZURE STORAGE ---
AZURE_STORAGE_CONNECTION_STRING=""

# --- AZURE OPENAI 
AZURE_OPENAI_API_KEY=""
AZURE_OPENAI_ENDPOINT=""
AZURE_OPENAI_API_VERSION=""
AZURE_OPENAI_CHAT_DEPLOYMENT=""

# Add this for clarity (optional, but good practice)
AZURE_OPENAI_EMBEDDING_DEPLOYMENT=""

# --- AZURE AI SEARCH (The Knowledge Base) ---
AZURE_SEARCH_ENDPOINT=""
AZURE_SEARCH_API_KEY=""
AZURE_SEARCH_INDEX_NAME=""

# --- AZURE VIDEO INDEXER (Identity Auth) ---
# Found in Azure Portal -> Video Indexer Resource -> Overview
AZURE_VI_NAME=""
AZURE_VI_LOCATION=""
AZURE_VI_ACCOUNT_ID=""
AZURE_SUBSCRIPTION_ID=""
AZURE_RESOURCE_GROUP=""

# --- OBSERVABILITY (Azure Monitor) ---
APPLICATIONINSIGHTS_CONNECTION_STRING=""

# --- LANGSMITH (Tracing)
LANGCHAIN_TRACING_V2=
LANGCHAIN_ENDPOINT=""
LANGCHAIN_API_KEY=""
LANGCHAIN_PROJECT=""

