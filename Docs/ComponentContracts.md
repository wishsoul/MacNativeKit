# Component Contracts

Every v0.3 DSL component has an `MNKComponentContract`.

A contract records:

- component name and family.
- allowed children.
- required and optional props.
- native control mapping.
- design token scope.
- allowed variants.
- forbidden customizations.
- codegen template.
- runtime preview renderer.
- diagnostics.
- fixture path.

`MNKContractValidator.validate(library:registry:)` checks that every registered component has a contract and that every contract has native mapping, codegen, runtime preview, diagnostics, and fixture coverage.

Use `bash Scripts/check-contract-integrity.sh` before claiming contract changes are complete.
