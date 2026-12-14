# Ontologies Explained: Helping AI Get the Answer Right

The demo app from **Episode 2 of Graph + AI**, with Shreya Pandey and Ramu Murakami Gutierrez.

▶ Watch the episode: https://youtu.be/_GI5xkLxpf8

An LLM answers questions about a short Sherlock Holmes story in three setups:

| Setup | What the LLM gets |
|---|---|
| A · Just the data | The 12 facts in the story |
| B · Data + rules | The same facts, plus the rules written in plain English |
| C · Data + ontology | The same facts, plus an OWL ontology that Oracle AI Database applies with its reasoner |

For every question, the LLM writes a SPARQL query, the database runs it, and the app shows the answer, the query, and a running token count. Only setup C finds all the people on the first try, and it uses the fewest tokens.

## What you need

- An **Oracle Autonomous AI Database** (the Always Free tier works) with **Oracle APEX**
- An APEX workspace
- An **LLM** that Select AI can call, plus a Select AI Generative AI profile named `EP2_AI_PROFILE`. Step 3 creates this required profile; the app cannot generate answers until it is configured and the check query succeeds.

## Install (about 10 minutes)

1. **Give your schema access to the LLM.** In Database Actions → SQL, as ADMIN, open `setup/1_run_as_admin.sql`. Replace `MY_APEX_SCHEMA` with your workspace's schema and run it.
2. **Import the app.** In APEX, go to App Builder → Import, choose `apex/ontologies_graph_ai_app.sql` and click Next. When asked, choose **Install Supporting Objects: Yes**. This creates the tables, the two packages, the RDF network, the story data, the ontology and the OWLPRIME inferred graph.
3. **Create the required Select AI Generative AI profile.** In SQL Workshop → SQL Commands, open `setup/2_create_ai_profile.sql`. Choose one provider and configure it with your own OpenAI API key or OCI Generative AI access. Run the script to create `EP2_AI_PROFILE`, which the app uses for LLM calls. Both check queries at the end must return results before you run the app.
4. **Run the app** and sign in with your workspace user. Try "Who are all the people in this story?" in each tab.

## What's in this repo

```
apex/ontologies_graph_ai_app.sql   the APEX app, with all database objects as supporting objects
setup/1_run_as_admin.sql           grants and network access (run as ADMIN)
setup/2_create_ai_profile.sql      required EP2_AI_PROFILE for Select AI (run as your schema)
```

To remove everything, deinstall the app's supporting objects (App Builder → the app → Supporting Objects → Deinstall) or delete the app with "Deinstall supporting objects" selected.

## Troubleshooting

- **Every answer says "Sorry, the query I wrote did not run."** Run the check queries at the end of `setup/2_create_ai_profile.sql`. If `gen_sparql` fails, the AI profile, key or network access isn't set up. If `counts_text` fails, the RDF graphs weren't created: re-run the supporting objects (App Builder → the app → Supporting Objects → Install).
- **Answers differ from the video.** The LLM writes a new query every time, and different models make different mistakes. That's the point of the demo: setup C stays right because the database, not the LLM, applies the rules.

## Learn more

- [Graph Developer's Guide for RDF Graph, Oracle AI Database 26ai](https://docs.oracle.com/en/database/oracle/oracle-database/26/rdfrm/index.html)
- [Ontologies (OWL concepts)](https://docs.oracle.com/en/database/oracle/oracle-database/26/rdfrm/ontologies.html)
- [Oracle Graph samples](https://github.com/oracle-samples/oracle-graph)

Licensed under the Universal Permissive License (UPL), Version 1.0.
