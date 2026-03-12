CREATE TABLE IF NOT EXISTS ingestion_runs (
    ingestion_run_id UUID PRIMARY KEY,
    started_at TIMESTAMP,
    ended_at TIMESTAMP,
    status VARCHAR(50),
    documents_processed INT,
    chunks_created INT,
    error_log_jsonb JSONB
);

CREATE TABLE IF NOT EXISTS documents (
    document_id UUID PRIMARY KEY,
    source_type VARCHAR(50),
    source_path TEXT,
    title TEXT,
    category TEXT,
    created_at TIMESTAMP,
    published_at TIMESTAMP,
    author TEXT,
    raw_metadata_jsonb JSONB,
    ingestion_run_id UUID,
    checksum TEXT,
    status VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS document_sections (
    section_id UUID PRIMARY KEY,
    document_id UUID,
    section_title TEXT,
    section_order INT,
    page_start INT,
    page_end INT,
    section_text TEXT,
    section_metadata_jsonb JSONB
);

CREATE TABLE IF NOT EXISTS chunks (
    chunk_id UUID PRIMARY KEY,
    document_id UUID,
    section_id UUID,
    chunk_order INT,
    chunk_text TEXT,
    token_count INT,
    embedding_model TEXT,
    vector_id TEXT,
    chunk_metadata_jsonb JSONB
);