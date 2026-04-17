---
name: tdd
description: "Enforce test-driven development discipline. Write failing tests first, then minimal code to pass, then refactor. Use when the user says /tdd, 'test first', 'write tests before code', 'TDD', 'red green refactor', 'test-driven', or when implementing any feature where the user wants tests written before production code. Also triggers on 'help me test this', 'write tests for', 'cover this with tests', or 'what should I test'. Works with any test framework (pytest, Jest, Vitest, Go test, etc.)."
---

# TDD

Enforce the Red-Green-Refactor cycle. Every feature starts with a failing test.

## Cycle

```
RED ──→ GREEN ──→ REFACTOR ──→ RED ...
│         │          │
│         │          └─ Clean up without changing behaviour
│         └─ Write minimal code to pass
└─ Write one failing test that defines expected behaviour
```

### RED: Write a Failing Test

1. Identify the smallest unit of behaviour to implement
2. Write one test that asserts the expected outcome
3. Run it — confirm it fails for the right reason (not a syntax error or import failure)
4. If it fails for the wrong reason, fix the test before proceeding

### GREEN: Make It Pass

1. Write the simplest code that makes the failing test pass
2. Do not add logic the test doesn't require — no "while I'm here" changes
3. Run all tests — the new test passes and no existing tests break
4. If existing tests break, fix before proceeding

### REFACTOR: Clean Up

1. Remove duplication introduced in GREEN
2. Improve naming, extract helpers, simplify conditionals
3. Run all tests after each change — must stay green
4. Do not add new behaviour during refactor — that's a new RED

## Test Design

### What to Test

Test **behaviour through public interfaces**, not implementation details.

```
GOOD: "when user submits valid form, success message appears"
BAD:  "setState was called with {submitted: true}"

GOOD: "calculate_total returns 110 when tax_rate is 0.1"
BAD:  "calculate_total calls _apply_tax internally"
```

### Factory Pattern

Create reusable builders for test data. Never scatter raw literals across tests.

```python
# Python example
def make_user(**overrides):
    defaults = {"name": "Test User", "email": "test@example.com", "role": "member"}
    return {**defaults, **overrides}

def test_admin_access():
    user = make_user(role="admin")
    assert has_access(user, "/admin")
```

```typescript
// TypeScript example
const makeUser = (overrides: Partial<User> = {}): User => ({
  name: "Test User",
  email: "test@example.com",
  role: "member",
  ...overrides,
});

test("admin can access dashboard", () => {
  const user = makeUser({ role: "admin" });
  expect(hasAccess(user, "/admin")).toBe(true);
});
```

### Test Structure

Organise tests in describe blocks by behaviour, not by method name:

```
describe("User authentication")
  describe("valid credentials")
    it("returns a session token")
    it("sets last_login timestamp")
  describe("invalid credentials")
    it("returns 401")
    it("increments failed_attempts")
  describe("locked account")
    it("returns 403 even with valid credentials")
```

### Custom Renderers (UI)

Wrap components with required providers to reduce boilerplate:

```typescript
function renderWithProviders(ui: React.ReactElement, options = {}) {
  return render(ui, {
    wrapper: ({ children }) => (
      <ThemeProvider><AuthProvider>{children}</AuthProvider></ThemeProvider>
    ),
    ...options,
  });
}
```

## Coverage-Driven Workflow

After completing a feature via TDD:

1. Run coverage: `pytest --cov` / `vitest --coverage` / `go test -cover`
2. Identify uncovered branches — these are behaviours you haven't specified yet
3. For each uncovered branch, ask: "Is this behaviour worth specifying?"
   - If yes → new RED cycle
   - If no → it may be dead code — consider removing it
4. Target meaningful coverage, not 100% — cover business logic and edge cases, not getters/setters

## Workflow Integration

When the user asks to implement a feature with `/tdd`:

1. **Identify test file** — find or create the test file matching the target module
2. **List behaviours** — break the feature into testable behaviours (3-7 typically)
3. **Cycle through each behaviour** using RED → GREEN → REFACTOR
4. **Run full suite** after completing all behaviours
5. **Check coverage** and add edge case tests if gaps exist

When the user asks to **add tests to existing code** (not greenfield TDD):

1. Read the implementation first to understand current behaviour
2. Write tests that document what the code currently does (characterisation tests)
3. Then write tests for the desired new behaviour (these should fail)
4. Modify code to pass the new tests without breaking characterisation tests

## References

- [tests.md](references/tests.md) — good vs bad test examples, integration-style testing
- [mocking.md](references/mocking.md) — mock at system boundaries only, dependency injection
- [interface-design.md](references/interface-design.md) — designing interfaces for testability
- [deep-modules.md](references/deep-modules.md) — small interface, deep implementation (Ousterhout)
- [refactoring.md](references/refactoring.md) — refactor candidates after TDD cycle

## Anti-Patterns

- **Horizontal slicing**: writing all tests first, then all implementation. Write vertical slices instead (one test, one implementation, repeat). Each test responds to what you learned from the last cycle.
- Writing production code before a failing test exists
- Writing multiple failing tests before making any pass
- Making the test pass with hardcoded return values and stopping there
- Testing implementation details (mock call counts, internal state, private methods)
- Mocking internal collaborators — mock only at system boundaries (external APIs, databases, time)
- Skipping the refactor step — this is where design emerges
- Chasing 100% coverage instead of covering meaningful behaviour
- Enormous test factories that are harder to understand than the code they test
