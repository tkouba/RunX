# AGENTS.md – Development Guidelines for run.exe

## Code Style

### Type names vs aliases
- **Declarations, casts, type annotations** → C# alias: `int`, `string`, `bool`, `double`
- **Static methods, static properties, constants** → BCL class name: `Int32.TryParse`, `String.IsNullOrEmpty`, `String.Empty`, `Double.NaN`

### Null and length checks
- Prefer explicit checks: `value != null && value.Length > 0` over pattern matching `value is { Length: > 0 }`

## Git Workflow for Issue Resolution

When working on an issue, a dedicated Git branch must be created before any implementation work begins.

### Requirements

1. Create a separate branch for each issue. Prefix branch fix or feature depending on issue label `bug` or `enhancement`.
2. Use a clear and descriptive branch name, preferably including the issue identifier.
3. Commit all changes to the dedicated branch.
4. Do not commit issue-related changes directly to the main, master, or release branches.
5. After the work is completed and validated, open a Pull Request (PR) targeting the appropriate base branch.
6. The issue is considered complete only after the Pull Request has been created and all required checks or reviews have been addressed.

### Example

```text
Issue: #123 Login timeout handling
Label: Bug

Branch:
fix/123-login-timeout
```

## Philosophy

The runner must:

- behave as a transparent execution wrapper
- never alter script behavior
- only handle execution and logging

---

## Core Principles

### 1. Transparency

- Output must be identical to native shell execution
- ANSI sequences must pass through untouched

---

### 2. No Business Logic

- Do NOT interpret output
- Do NOT parse logs
- Do NOT add semantic meaning

---

### 3. Deterministic Logging

- Everything written to console must be written to log
- No hidden output
- No formatting differences

---

### 4. Shell Responsibility Separation

Shell handles:
- script execution
- argument parsing

Runner handles:
- process lifecycle
- output streaming
- logging

---

## Implementation Rules

### Process

- Use `ProcessStartInfo`
- Always redirect stdout and stderr
- Use async read to avoid deadlocks

---

### Output

- Merge stdout + stderr
- Write to console immediately
- Write to file immediately

---

### Encoding

- Default to UTF-8
- Do not transform data

---

### Exit Code

- Return child process exit code

---

### Logging

- Create log directory if needed
- Fail silently if logging cannot be initialized

---

## Shell Resolution Rules

### auto

- prefer pwsh
- fallback to powershell.exe
- cmd for .bat/.cmd

---

## Non-Goals

- scheduling
- orchestration
- UI

---

## Style Guidelines

- keep code minimal
- avoid hidden behavior
- no magic

---

## Summary

Runner = transport layer for execution + logging

Not a framework.

