from typing import Any, Literal, Optional, TypedDict


class AgentState(TypedDict):
    user_query: str
    route: Optional[Literal["vector", "sql", "hybrid"]]
    rewritten_query: Optional[str]
    retrieval_filters: dict[str, Any]
    retrieved_chunks: list[dict[str, Any]]
    sql_query: Optional[str]
    sql_result: Optional[list[dict[str, Any]]]
    evidence_sufficient: bool
    attempts: int
    citations: list[dict[str, Any]]
    final_answer: Optional[str]
    error: Optional[str]