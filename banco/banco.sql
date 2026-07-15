CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  senha VARCHAR(100) NOT NULL,
  perfil VARCHAR(20) NOT NULL -- 'OPERADOR' ou 'ADMIN'
);
 
CREATE TABLE produtos (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  saldo_atual INTEGER DEFAULT 0
);
 
CREATE TABLE movimentacoes (
  id SERIAL PRIMARY KEY,
  produto_id INTEGER REFERENCES produtos(id),
  tipo VARCHAR(10) NOT NULL, -- 'ENTRADA' ou 'SAIDA'
  quantidade INTEGER NOT NULL,
  usuario_id INTEGER REFERENCES usuarios(id),
  data_hora TIMESTAMP DEFAULT NOW()
);
 
  INSERT INTO usuarios (nome, email, senha, perfil) VALUES
('Arthur Lima', 'arthur@empresa.com', '123256', 'ADMIN'),
('Maria Souza', 'maria@empresa.com', '123456', 'OPERADOR'),
('João Pereira', 'joao@empresa.com', '123456', 'OPERADOR'),
('Camila Alves', 'camila@empresa.com', '123456', 'ADMIN');