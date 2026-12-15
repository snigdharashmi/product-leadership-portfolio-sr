# Build and repository checklist

- [ ] Inventory bundles and remove unsupported dependencies. Compile against the target SDK and resolve analyser errors.
- [ ] Separate immutable application packages from mutable content. Review filter roots and ensure deployment cannot overwrite authored pages.
- [ ] Move environment settings to OSGi configuration and secret references. Test author and publish independently.
- [ ] Validate Dispatcher filters, cache exclusions and redirects. Exercise login, personalized responses and invalidation on stage.
- [ ] Record the Cloud Manager build ID, test report, prior release and named rollback owner.
