// link_persons.cypher — Post-load entity resolution for Person nodes
// Creates SAME_AS edges between Person nodes that share the same CPF
// across different data sources (TSE, Transparência, CNPJ, Senado, etc.)

// 1. CPF-based deterministic linking: merge SAME_AS between Person
//    nodes loaded by different pipelines that share the same CPF.
MATCH (p1:Person), (p2:Person)
WHERE p1.cpf = p2.cpf
  AND p1.cpf IS NOT NULL
  AND p1.cpf <> ''
  AND elementId(p1) < elementId(p2)
MERGE (p1)-[:SAME_AS]->(p2);

// 2. Link Person to Partner when both share the same CPF.
//    Partners come from CNPJ pipeline, Persons from TSE/Transparencia/etc.
MATCH (p:Person), (pt:Partner)
WHERE p.cpf = pt.cpf
  AND p.cpf IS NOT NULL
  AND p.cpf <> ''
MERGE (p)-[:SAME_AS]->(pt);
