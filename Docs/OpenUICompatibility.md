# OpenUI Compatibility

MacNativeKit borrows the high-level OpenUI concept of a component library, prompt generator, parser, and renderer. It does not copy OpenUI source code and does not implement the full OpenUI language.

Supported in v0.1:

- Assignment statements.
- Component calls.
- Strings, numbers, booleans, null.
- Arrays and objects.
- References and forward references.
- Required `root` entry point.

Excluded in v0.1:

- Query and Mutation.
- Reactive state.
- Built-in functions.
- Tool providers.
- MCP.
- React renderer behavior.
- HTML, CSS, and JSON UI.
