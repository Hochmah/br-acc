MATCH (t:Tag {id: $tag_id})
MATCH (e) WHERE (e:Person OR e:Company OR e:Contract OR e:Sanction OR e:Election
       OR e:Amendment OR e:Finance OR e:Embargo OR e:Health OR e:Education
       OR e:Convenio OR e:LaborStats OR e:PublicOffice
       OR e:OffshoreEntity OR e:OffshoreOfficer OR e:GlobalPEP
       OR e:CVMProceeding OR e:Expense OR e:InternationalSanction)
  AND elementId(e) = $entity_id
MERGE (t)-[:APPLIED_TO]->(e)
RETURN t.id AS tag_id, elementId(e) AS entity_id
