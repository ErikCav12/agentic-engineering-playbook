# Anti-Patterns — What to Catch

Real problems that show up in React + TypeScript + FastAPI codebases. Each includes a bad example and a fix.

## The God Component

**Symptom:** A React component over 200 lines that fetches data, manages state, handles events, and renders complex UI.

```tsx
// BAD: RefinePage.tsx does everything
export default function RefinePage() {
  // 50 lines of state
  // 30 lines of data fetching
  // 40 lines of event handlers
  // 80 lines of JSX
}
```

```tsx
// BETTER: Split by responsibility
export default function RefinePage() {
  const { days, actions } = useRefineState();
  return <RefineLayout days={days} actions={actions} />;
}
```

**When to flag:** Component > 150 lines, or has more than 5 useState calls.

## Prop Drilling

**Symptom:** Passing data through 3+ levels of components that don't use it.

```tsx
// BAD
<Page itinerary={it}>
  <Section itinerary={it}>
    <Card itinerary={it}>
      <Detail title={it.title} />  // Only Detail needs it
```

**Fix:** Context, composition, or restructure. But don't over-abstract — 2 levels is fine.

## Stringly Typed

**Symptom:** Using raw strings where a union type or enum would prevent bugs.

```tsx
// BAD
function handleAction(type: string) {
  if (type === 'swap-course') { ... }
  if (type === 'swp-course') { ... }  // Typo — no error
}

// GOOD
type ActionType = 'swap-course' | 'update-activity' | ...;
```

**When to flag:** Any function parameter or state that accepts `string` but only has known valid values.

## Hidden Side Effects

**Symptom:** A function named like a query that also mutates state.

```python
# BAD
def get_courses(region: str) -> list[Course]:
    courses = db.query(Course).filter_by(region=region).all()
    analytics.log("course_search", region)  # Hidden side effect
    return courses

# GOOD: Name reflects the action, or separate the side effect
def search_courses(region: str) -> list[Course]:
    courses = db.query(Course).filter_by(region=region).all()
    analytics.log("course_search", region)
    return courses
```

## Catch-All Error Handling

**Symptom:** `try/catch` that swallows everything.

```tsx
// BAD
try {
  const data = await fetchItinerary();
  setItinerary(data);
} catch {
  // User sees nothing. No error message. No retry. Just... nothing.
}

// GOOD
try {
  const data = await fetchItinerary();
  setItinerary(data);
} catch (err) {
  setError(err instanceof Error ? err.message : 'Failed to load itinerary');
}
```

## Temporal Coupling

**Symptom:** Functions that must be called in a specific order but nothing enforces it.

```tsx
// BAD: Must call init() before process() — but nothing prevents calling process() first
service.init();
service.process();

// GOOD: init returns the thing process needs
const session = service.init();
service.process(session);
```

## Premature Abstraction

**Symptom:** Creating a generic utility after seeing the pattern once.

```tsx
// BAD: Used in exactly one place
function createApiEndpoint<T, R>(config: EndpointConfig<T, R>): Endpoint<T, R> { ... }

// GOOD: Just write the specific thing
async function generateItinerary(state: WizardState): Promise<Itinerary> { ... }
```

**Rule:** Three occurrences before abstracting. Two is coincidence.

## Leaky Abstraction

**Symptom:** An abstraction that forces callers to know about its internals.

```tsx
// BAD: ChatService interface leaks SSE details
interface ChatService {
  sendMessage(msg: string, history: ChatMessage[]): Promise<ChatMessage>;
  onSSEStatus(callback: (msg: string) => void): void;  // Leaks implementation
}

// GOOD: Interface hides transport mechanism
interface ChatService {
  sendMessage(msg: string, history: ChatMessage[]): Promise<ChatMessage>;
}
```

## Boolean Blindness

**Symptom:** A function that takes multiple booleans.

```tsx
// BAD: What does (true, false, true) mean?
renderDay(day, true, false, true);

// GOOD: Options object with named fields
renderDay(day, { expanded: true, editable: false, highlighted: true });
```

## Stale Closure

**Symptom (React-specific):** A callback captures state from render N but executes during render N+5.

```tsx
// BAD: messages is stale inside the callback
const sendMessage = useCallback(async (text: string) => {
  const response = await api.send(text, messages);  // messages from closure, not current
}, [messages]);  // Re-created every time messages changes, but still stale during async

// GOOD: Use a ref for values needed in async callbacks
const messagesRef = useRef(messages);
messagesRef.current = messages;
const sendMessage = useCallback(async (text: string) => {
  const response = await api.send(text, messagesRef.current);
}, []);
```

## Magic Numbers

**Symptom:** Unexplained numeric literals.

```tsx
// BAD
setTimeout(() => setChangedDays(new Set()), 2000);

// GOOD
const HIGHLIGHT_DURATION_MS = 2000;
setTimeout(() => setChangedDays(new Set()), HIGHLIGHT_DURATION_MS);
```

## Mutable Default Arguments (Python)

**Symptom:** Using a mutable object as a default parameter value.

```python
# BAD: The same list is shared across all calls
def add_item(item, items=[]):
    items.append(item)
    return items

# GOOD: Use None sentinel
def add_item(item, items=None):
    if items is None:
        items = []
    items.append(item)
    return items
```

**When to flag:** Any function with `= []`, `= {}`, or `= set()` as a default parameter.

## Async Context Leaks (Python)

**Symptom:** Opening async clients or connections without ensuring cleanup.

```python
# BAD: Client never closed on error
async def fetch_data():
    client = httpx.AsyncClient()
    response = await client.get(url)
    return response.json()

# GOOD: Context manager ensures cleanup
async def fetch_data():
    async with httpx.AsyncClient() as client:
        response = await client.get(url)
        return response.json()
```

**When to flag:** `httpx.AsyncClient()`, `aiohttp.ClientSession()`, or DB connections created without `async with` or explicit cleanup in a `finally` block.

## N+1 Query Pattern

**Symptom:** Executing a query inside a loop instead of batching.

```python
# BAD: 1 query to get users + N queries for profiles
users = await get_users()
for user in users:
    profile = await get_profile(user.id)  # N queries

# GOOD: Batch fetch
users = await get_users()
profiles = await get_profiles([u.id for u in users])  # 1 query
```

**When to flag:** Any `await` inside a `for` loop that queries a database or external API with per-item parameters.

## Over-Mocking in Tests

**Symptom:** Tests that mock so many internals they're testing the mock setup, not the code.

```python
# BAD: Tests implementation details — breaks on any refactor
def test_save_user():
    mock_db.insert.assert_called_with("users", {"name": "Erik"})

# GOOD: Tests behaviour — survives refactors
def test_save_user():
    save_user(User(name="Erik"))
    assert get_user("Erik").name == "Erik"
```

**When to flag:** Tests with more mock setup lines than assertion lines, or tests that assert on internal method call arguments rather than observable outcomes.
