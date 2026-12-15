# Document intake contract

Record source URI, object generation, SHA-256, access group and owner in a private manifest. Reject duplicate hashes within a group. Keep original files in restricted storage. Route scanned PDFs to an approved OCR queue and obtain manual review before indexing. The demo reads local text only from supported formats.

Split reviewed text into 100-word windows with 15 words of overlap. Return up to two matches scoring at least 0.19. Test a known issue, empty input, an unrelated query and a restricted document before release. Production requires access checks before retrieval, managed redaction, audit logs and deletion propagation. Rebuild the demo index after removal.
