-- Graph + AI, Episode 2: Ontologies demo
-- Step 1 of 2. Run as ADMIN (Database Actions > SQL), once.
-- Replace MY_APEX_SCHEMA with the schema your APEX workspace uses
-- (App Builder > Workspace Utilities > Workspace Overview shows it).

-- Lets the app call your LLM through Select AI.
GRANT EXECUTE ON DBMS_CLOUD_AI TO MY_APEX_SCHEMA;
GRANT EXECUTE ON DBMS_CLOUD    TO MY_APEX_SCHEMA;

-- Option A: OpenAI. Allows the schema to reach the OpenAI API.
BEGIN
  DBMS_NETWORK_ACL_ADMIN.APPEND_HOST_ACE(
    host => 'api.openai.com',
    ace  => xs$ace_type(privilege_list => xs$name_list('http'),
                        principal_name => 'MY_APEX_SCHEMA',
                        principal_type => xs_acl.ptype_db));
END;
/

-- Option B: OCI Generative AI with resource principal (skip if you use OpenAI).
-- Your tenancy also needs a dynamic group and policy for the database;
-- see the Select AI documentation linked in the README.
-- EXEC DBMS_CLOUD_ADMIN.ENABLE_RESOURCE_PRINCIPAL(username => 'MY_APEX_SCHEMA');
