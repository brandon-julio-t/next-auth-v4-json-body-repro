# next-auth v4: JSON-declared POST with an empty or malformed body returns 500

Reproduction for [nextauthjs/next-auth#13524](https://github.com/nextauthjs/next-auth/issues/13524).

A minimal Next.js App Router app with next-auth 4.24.15 and one Credentials provider. The route
exports the handler as both `GET` and `POST`, as the v4 App Router docs show.

```sh
npm install
npx next dev -p 3123
```

In another terminal:

```sh
./check.sh
```

Output on next-auth 4.24.15:

```
JSON, empty body:      500
JSON, malformed body:  500
Form, empty (control): 302
```

The dev server logs:

```
⨯ SyntaxError: Unexpected end of JSON input
    at JSON.parse (<anonymous>)
 POST /api/auth/signin?callbackUrl=%2F 500
⨯ SyntaxError: Expected property name or '}' in JSON at position 1 (line 1 column 2)
    at JSON.parse (<anonymous>)
 POST /api/auth/signin?callbackUrl=%2F 500
```

`getBody` in `packages/next-auth/src/next/utils.ts` calls `req.json()` without catching its
`SyntaxError`, so the route handler rejects and Next.js answers 500. The same empty request sent as
a form returns the normal 302 redirect.
