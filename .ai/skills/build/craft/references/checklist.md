# Craft Checklist

Concrete checks derived from Clean Code and The Pragmatic Programmer. Each item is a yes/no question. "No" means fix it.

## Naming (Clean Code Ch.2)

- [ ] Can you understand what a variable/function does from its name alone, without reading the implementation?
- [ ] Are there any names that require a comment to explain? (Rename instead)
- [ ] Are boolean variables/params phrased as questions? (`isLoading`, `hasPermission`, not `loading`, `permission`)
- [ ] Do function names describe what they do, not how? (`getUserProfile`, not `queryDatabaseForUser`)
- [ ] Are there any single-letter variables outside of tiny lambdas? (`i` in `.map` is fine; `d` for a DayPlan is not)
- [ ] Are abbreviations avoided? (`userContext`, not `usrCtx`)
- [ ] Do similar things have similar names? (Not `fetchUsers` + `getUserData` + `loadUserInfo` for the same pattern)

## Functions (Clean Code Ch.3)

- [ ] Is every function doing one thing? (Test: can you describe it without "and"?)
- [ ] Is it under ~20 lines? (If longer, can it be split without over-engineering?)
- [ ] Does it operate at one level of abstraction? (Not mixing HTTP parsing with business logic)
- [ ] Are there more than 3 parameters? (Consider an options object)
- [ ] Are there flag parameters (`isAdmin: boolean` that changes behaviour)? (Split into two functions)
- [ ] Does it have side effects hidden by its name? (`getUser` that also logs analytics)
- [ ] Can you understand the function signature without reading the body?

## DRY — Don't Repeat Yourself (Pragmatic Programmer Ch.2)

- [ ] Is the same knowledge expressed in exactly one place? (Not the same validation in frontend + backend + types)
- [ ] Are there any copy-pasted blocks with minor variations? (Extract the pattern)
- [ ] Is the duplication real or coincidental? (Two functions that happen to look similar but serve different purposes are NOT duplication)
- [ ] If you had to change a business rule, would you change it in one place? (If no, DRY violation)

## Error Handling (Clean Code Ch.7, Pragmatic Programmer Ch.4)

- [ ] Are errors handled where they can be meaningfully acted on? (Not caught and swallowed)
- [ ] Do error messages tell the user what to do, not what went wrong internally?
- [ ] Are happy path and error path clearly separated? (Not interleaved with if/else)
- [ ] Are thrown errors specific? (Not `throw new Error('failed')`)
- [ ] Is there a fallback for degraded operation? (Especially for API calls)
- [ ] Are empty catch blocks justified? (Almost never acceptable)

## Orthogonality & Coupling (Pragmatic Programmer Ch.2)

- [ ] Can you change one module without modifying others? (Low coupling)
- [ ] Do modules communicate through well-defined interfaces, not internal knowledge?
- [ ] Are there imports that reach deep into another module's internals? (`../../../components/chat/internal/utils`)
- [ ] Could you swap out the implementation of a service (e.g. mock → real) by changing one file?
- [ ] Are UI components free of direct API calls? (Data fetching in pages/hooks, rendering in components)

## Reversibility (Pragmatic Programmer Ch.2)

- [ ] Are critical decisions (API provider, database, auth method) isolated behind abstractions?
- [ ] Could you switch from SSE to WebSocket by changing one file?
- [ ] Are magic values in constants, not scattered through code?
- [ ] Is configuration separate from code?

## Comments (Clean Code Ch.4)

- [ ] Are there comments explaining what the code does? (Delete — the code should say that)
- [ ] Are remaining comments explaining why, not what? (Acceptable: "// sse-starlette uses \r\n separators")
- [ ] Are there commented-out code blocks? (Delete — git has history)
- [ ] Are there TODO comments without context? (Add who/when/why, or remove)

## Tests as Documentation (Pragmatic Programmer Ch.8)

- [ ] Do test names describe the behaviour, not the implementation? (`should redirect when no itinerary`, not `test navigate function`)
- [ ] Could someone understand the expected behaviour by reading test names alone?
- [ ] Are edge cases tested? (null, empty, boundary values)

## Tracer Bullets & Prototypes (Pragmatic Programmer Ch.2)

- [ ] Does the implementation trace a complete path from user action to result? (Not building layer by layer)
- [ ] For new features: is there a thin end-to-end slice working before widening?
- [ ] Are prototypes clearly marked as throwaway? (Not accidentally shipped)

## The Boy Scout Rule (Clean Code Ch.1)

- [ ] Is the code you touched cleaner than you found it?
- [ ] Did you clean up anything adjacent that was messy? (Within reason — don't refactor the world)
- [ ] Are imports still used? Are variables still referenced?
