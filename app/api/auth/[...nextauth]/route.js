import NextAuth from "next-auth";
import CredentialsProvider from "next-auth/providers/credentials";

const handler = NextAuth({
  secret: "repro-secret",
  providers: [
    CredentialsProvider({
      credentials: { username: { type: "text" }, password: { type: "password" } },
      authorize: () => null,
    }),
  ],
});

export { handler as GET, handler as POST };
