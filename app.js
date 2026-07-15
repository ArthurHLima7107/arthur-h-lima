import pg from 'pg';
import promptSync from 'prompt-sync';

const { Client } = pg;
const prompt = promptSync();

// Configuração do banco
const client = new Client({
    host: 'localhost',
    port: 5432,
    user: 'postgres',
    password: 'postgres',
    database: 'almoxarifado'
});

// Conecta ao banco
await client.connect();

console.log("Conectado ao banco!\n");
