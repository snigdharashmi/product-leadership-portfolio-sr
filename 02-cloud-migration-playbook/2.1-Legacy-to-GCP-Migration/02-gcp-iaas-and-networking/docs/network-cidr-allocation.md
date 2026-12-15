# Private network plan

Use separate projects for dev, staging and prod. Allocate 10.10.0.0/20, 10.20.0.0/20 and 10.30.0.0/20 respectively. Reserve the corresponding third octet ranges 32–63 for Pods and 64–67 for Services. Verify against on-premises routes before peering. Private Google access supports Google APIs. Provide approved egress separately for external packages.
