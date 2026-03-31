import { PrismaClient } from "@prisma/client/extension";

var prisma: PrismaClient | undefined;

declare global {
    // eslint-disable-next-line no-var
    var prisma: PrismaClient | undefined;
}

const db = globalThis.prisma ?? new PrismaClient({
    log: ['query'],
})

if (process.env.NODE_ENV !== 'production') {
    globalThis.prisma = db;
}

export default db;

