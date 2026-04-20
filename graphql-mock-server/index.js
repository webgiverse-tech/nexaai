// graphql-mock-server/index.js
// Serveur GraphQL mock pour NexaAI - développement local uniquement

import { ApolloServer } from '@apollo/server';
import { startStandaloneServer } from '@apollo/server/standalone';

// ─── Schéma GraphQL ───────────────────────────────────────────────────────────
const typeDefs = `#graphql

  type User {
    id: ID!
    name: String!
    email: String!
    createdAt: String!
  }

  type AuthPayload {
    token: String!
    user: User!
  }

  type Mutation {
    login(email: String!, password: String!): AuthPayload!
    register(name: String!, email: String!, password: String!): AuthPayload!
  }

  type Query {
    me: User
  }
`;

// ─── Base de données en mémoire ───────────────────────────────────────────────
const users = [
    {
        id: '1',
        name: 'Demo User',
        email: 'demo@nexaai.com',
        password: 'password123',
        createdAt: new Date().toISOString(),
    },
];

// ─── Générateur de token simple ───────────────────────────────────────────────
function generateToken(userId) {
    return `mock-token-${userId}-${Date.now()}`;
}

// ─── Resolvers ────────────────────────────────────────────────────────────────
const resolvers = {
    Query: {
        me: (_, __, { userId }) => {
            if (!userId) throw new Error('Non authentifié');
            return users.find((u) => u.id === userId) || null;
        },
    },

    Mutation: {
        // ── LOGIN ────────────────────────────────────────────────────────────────
        login: (_, { email, password }) => {
            const user = users.find((u) => u.email === email);

            if (!user) {
                throw new Error('Aucun compte trouvé avec cet email.');
            }

            if (user.password !== password) {
                throw new Error('Mot de passe incorrect.');
            }

            const token = generateToken(user.id);
            console.log(`✅ LOGIN  →  ${email}`);

            return {
                token,
                user: { id: user.id, name: user.name, email: user.email, createdAt: user.createdAt },
            };
        },

        // ── REGISTER ─────────────────────────────────────────────────────────────
        register: (_, { name, email, password }) => {
            const existing = users.find((u) => u.email === email);

            if (existing) {
                throw new Error('Un compte existe déjà avec cet email.');
            }

            const newUser = {
                id: String(users.length + 1),
                name,
                email,
                password,
                createdAt: new Date().toISOString(),
            };

            users.push(newUser);
            const token = generateToken(newUser.id);
            console.log(`✅ REGISTER  →  ${email}`);

            return {
                token,
                user: { id: newUser.id, name: newUser.name, email: newUser.email, createdAt: newUser.createdAt },
            };
        },
    },
};

// ─── Démarrage du serveur ─────────────────────────────────────────────────────
const server = new ApolloServer({ typeDefs, resolvers });

const { url } = await startStandaloneServer(server, {
    listen: { port: 4000 },
    context: async ({ req }) => {
        // Extraction basique du token Bearer pour la query `me`
        const auth = req.headers.authorization || '';
        const token = auth.startsWith('Bearer ') ? auth.slice(7) : null;
        // Dans un vrai projet : vérifier et décoder le JWT ici
        return { token };
    },
});

console.log(`🚀 Serveur GraphQL mock prêt sur : ${url}`);
console.log(`📋 Compte demo : demo@nexaai.com / password123`);
