-- Graph + AI, Episode 2: Ontologies demo
-- Step 2 of 2. Run as your APEX schema (SQL Workshop > SQL Commands), once.
-- The app looks for a Select AI profile named EP2_AI_PROFILE.
-- Pick ONE option. Never commit a file with your real key in it.

-- Option A: OpenAI
BEGIN
  DBMS_CLOUD.CREATE_CREDENTIAL(
    credential_name => 'EP2_AI_CRED',
    username        => 'OPENAI',
    password        => '<your OpenAI API key>');
  DBMS_CLOUD_AI.CREATE_PROFILE(
    profile_name => 'EP2_AI_PROFILE',
    attributes   => '{"provider": "openai",
                      "credential_name": "EP2_AI_CRED",
                      "model": "gpt-4o"}');
END;
/

-- Option B: OCI Generative AI (after Option B in step 1)
-- BEGIN
--   DBMS_CLOUD_AI.CREATE_PROFILE(
--     profile_name => 'EP2_AI_PROFILE',
--     attributes   => '{"provider": "oci",
--                       "credential_name": "OCI$RESOURCE_PRINCIPAL",
--                       "region": "<your region, e.g. us-chicago-1>"}');
-- END;
-- /

-- Check: both should return something.
SELECT ep2_demo_pkg.counts_text FROM dual;                            -- the RDF graphs are loaded
SELECT ep2_demo_pkg.gen_sparql('C', 'Who is the client?') FROM dual;  -- the LLM answers

-- To start over: EXEC DBMS_CLOUD_AI.DROP_PROFILE('EP2_AI_PROFILE');
