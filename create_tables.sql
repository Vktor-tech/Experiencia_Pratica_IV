
CREATE TABLE Plano (
  plano_id INT PRIMARY KEY,
  nome_plano VARCHAR(50),
  duracao_meses INT,
  preco DECIMAL(10,2)
);

CREATE TABLE Instrutor (
  instrutor_id INT PRIMARY KEY,
  nome VARCHAR(100),
  especialidade VARCHAR(100),
  contato VARCHAR(50)
);

CREATE TABLE Aluno (
  aluno_id INT PRIMARY KEY,
  nome VARCHAR(100),
  data_nasc DATE,
  email VARCHAR(100),
  telefone VARCHAR(20),
  altura DECIMAL(4,2),
  peso DECIMAL(5,2),
  plano_id INT,
  FOREIGN KEY (plano_id) REFERENCES Plano(plano_id)
);

CREATE TABLE Exercicio (
  exercicio_id INT PRIMARY KEY,
  nome VARCHAR(100),
  grupo_muscular VARCHAR(50),
  descricao TEXT
);

CREATE TABLE Treino (
  treino_id INT PRIMARY KEY,
  aluno_id INT,
  instrutor_id INT,
  data_inicio DATE,
  observacoes TEXT,
  FOREIGN KEY (aluno_id) REFERENCES Aluno(aluno_id),
  FOREIGN KEY (instrutor_id) REFERENCES Instrutor(instrutor_id)
);

CREATE TABLE Treino_Exercicio (
  treino_id INT,
  exercicio_id INT,
  series INT,
  repeticoes INT,
  carga INT,
  FOREIGN KEY (treino_id) REFERENCES Treino(treino_id),
  FOREIGN KEY (exercicio_id) REFERENCES Exercicio(exercicio_id)
);

CREATE TABLE Pagamento (
  pagamento_id INT PRIMARY KEY,
  aluno_id INT,
  plano_id INT,
  data_pag DATE,
  valor DECIMAL(10,2),
  status VARCHAR(20),
  FOREIGN KEY (aluno_id) REFERENCES Aluno(aluno_id),
  FOREIGN KEY (plano_id) REFERENCES Plano(plano_id)
);

CREATE TABLE Frequencia (
  freq_id INT PRIMARY KEY,
  aluno_id INT,
  data DATE,
  presente BOOLEAN,
  FOREIGN KEY (aluno_id) REFERENCES Aluno(aluno_id)
);
