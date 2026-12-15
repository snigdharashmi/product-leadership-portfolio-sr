# Legacy to GCP | migration rehearsal

This synthetic order-reporting case connects the [baseline](00-governance-and-discovery/current-state-assessment.md), [estimate](00-governance-and-discovery/hle.csv) and [cutover](03-data-migration-and-looker/oracle-goldengate/runbooks/cutover-and-fallback.md).

## Local demo

From this directory with Python 3.11+ and VERTEX_MODEL unset, run

```bash
python -m unittest discover -s 01-gemini-rag-platform/tests -v
python 01-gemini-rag-platform/rag-engine/gemini_qa_chain.py "replication lag"
```

Expect MIG-17. Try "astronomy" for abstention. Offline search uses cosine similarity over word counts. It returns extracts and may miss paraphrases. The JSON reader expects Jira issues with plain-text fields. Excel reads cached values and PDFs need a text layer. The regex mask is a demonstration only. Use synthetic files exclusively.

For the optional UI use an isolated environment and install the Gradio requirements. Run python 01-gemini-rag-platform/gradio-ui/app.py on a trusted machine. For containers use these build contexts.

```bash
docker build -f 01-gemini-rag-platform/gradio-ui/Dockerfile -t evidence .
docker run --rm -p 127.0.0.1:7860:7860 evidence
docker build -t pages 01-gemini-rag-platform/web-scraper-api
docker run --rm -p 127.0.0.1:8080:8080 pages
```

The separate API accepts GET /extract?url=https%3A%2F%2Fexample.com%2F. Review text before saving it as a .txt input. Restart search to reindex. For optional Gemini generation configure application default credentials, GOOGLE_CLOUD_PROJECT, GOOGLE_CLOUD_LOCATION and VERTEX_MODEL. This sends the question and excerpts to Vertex AI and may incur charges. Verify claims against excerpts.

## Environment review

1. Run bash scripts/bootstrap_gcp_project.sh PROJECT for a preview. The --enable flag changes APIs. Use separate projects and state backends. From each Terraform environment run terraform init, terraform validate and terraform plan -var="project=PROJECT". Review private endpoint access, non-overlapping control plane ranges, IAM and costs. The deny-all Armor policy is intentionally unattached until backend rules are defined.
2. Supply a Google provider project and unique bucket_name in schemas. Provision PostgreSQL separately. Review GoldenGate parameter examples with the DBA for your edition, aliases, ODBC driver and encrypted transport. These examples do not provision replication.
3. Run BigQuery SQL in the selected project. Populate audit from an independent full outer comparison by key at a common watermark. The mart expects one boolean per key, including missing keys. Connect Looker to that project and include the view in a model.
4. Apply IAM only after the dataset and service accounts exist. Insert secret values through an approved secret workflow. Configure the lag metric exporter, missing-data alert and notification channels. Assemble Apigee fragments into your proxy bundle with a real target and token issuer.
5. Validate diagrams with bash scripts/validate_mermaid.sh after installing Mermaid CLI. Perform a non-production rehearsal before considering deployment.
