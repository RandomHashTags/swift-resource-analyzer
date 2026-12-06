# Swift Resource Analyzer

<a href="https://swift.org"><img src="https://img.shields.io/badge/Swift-6.4+-F05138?style=&logo=swift" alt="Requires at least Swift 6.4"></a> <img src="https://img.shields.io/badge/Platforms-Any-gold"> <a href="https://github.com/RandomHashTags/swift-resource-analyzer/blob/main/LICENSE"><img src="https://img.shields.io/badge/License-Apache_2.0-blue" alt="Apache 2.0 License"></a>

Swift Resource Analyzer is a static Swift code analysis tool that analyzes time and space complexity with an estimated lower and upper bound in big O notation.

It is still early days, but the roadmap contains:
- analysis: estimate instructions retired (varying architecture, debug vs release, SIL)
- analysis: support properties from generics & protocols
- analysis: support recursion complexity analysis
- analysis: support macros and compilation conditions
- analysis: support a variety of notations
- analysis: support cyclomatic complexity
- analysis: hints (hidden copies, unspecialized generics, existentials, precondition optimizations, loop iteration independence, more efficient ways to do the same thing, etc)
- plugin: rewrite or add complexity documentation with estimated bounds for functions and computed properties
- project: package traits for optimal binary size (embedded mode)

## Contributing

Contributions are always welcome, just create a PR (with unit tests, if necessary).

You're personally responsible for the code you submit. The project maintainers are not obligated to accept your contributions.

**Disclosure of used tools is required if your contributions are written or assisted by any (nonexhaustive: "AI" / "Agent" / LLM).**

Failure to disclose usage could void any of your existing and future contributions.