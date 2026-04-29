DROP TABLE JOGADORES_POSIÇÕES,
DROP TABLE TREINDADORES_HITÓRICO_DE_TIMES_,
DROP TABLE PESSOAS_NACIONALIDADE,
DROP TABLE JOGOS_PLATAFORMA_DE_TRANSMISSÃO,
DROP TABLE ARENAS_PATROCINADORES,
DROP TABLE CONTRATOS_CLÁUSULAS,
DROP TABLE TIMES_CORES,
DROP TABLE JOGADORES,
DROP TABLE TREINDADORES,
DROP TABLE PESSOAS,
DROP TABLE JOGOS,
DROP TABLE ARENAS,
DROP TABLE CONTRATOS,
DROP TABLE TIMES,

CREATE TABLE TIMES
(
  ID_da_Franquia CHAR (8) NOT NULL,
  Nome  NOT NULL,
  Conferência NOT NULL,
  PRIMARY KEY (ID_da_Franquia)
);

CREATE TABLE CONTRATOS
(
  Número_do_Contrato CHAR (10) NOT NULL,
  Valor_total CHAR (8) NOT NULL,
  PRIMARY KEY (Número_do_Contrato)
);

CREATE TABLE ARENAS
(
  ID_da_arena VARCHAR (8) NOT NULL,
  Nome TEXT NOT NULL,
  Capacidade INT NOT NULL,
  PRIMARY KEY (ID_da_arena)
);

CREATE TABLE JOGOS
(
  ID_do_jogo VARCHAR (8) NOT NULL,
  Dia do jogo DATE NOT NULL,
  Horário HOUR NOT NULL,
  Placar_Final INT NOT NULL,
  PRIMARY KEY (ID_do_jogo)
);

CREATE TABLE PESSOAS
(
  Carteira_de_identidade VARCHAR (11) NOT NULL,
  Data_de_nascimento DATE NOT NULL,
  PRIMARY KEY (Carteira_de_identidade)
);

CREATE TABLE TREINDADORES
(
  ID_do_treinador VARCHAR(8) NOT NULL,
  Estilo_Tático TEXT NOT NULL,
  Carteira_de_identidade VARCHAR (11) NOT NULL,
  PRIMARY KEY (ID_do_treinador, Carteira_de_identidade),
  FOREIGN KEY (Carteira_de_identidade) REFERENCES PESSOAS(Carteira_de_identidade)
);

CREATE TABLE JOGADORES
(
  ID_do_jogador VARCHAR(8) NOT NULL,
  Altura INT NOT NULL,
  Peso INT NOT NULL,
  Ano_do_Draft CHAR (5) NOT NULL,
  Carteira_de_identidade VARCHAR (11) NOT NULL,
  PRIMARY KEY (ID_do_jogador, Carteira_de_identidade),
  FOREIGN KEY (Carteira_de_identidade) REFERENCES PESSOAS(Carteira_de_identidade)
);

CREATE TABLE TIMES_CORES
(
  Cores TEXT NOT NULL,
  ID_da_Franquia VARCHAR(8) NOT NULL,
  PRIMARY KEY (Cores, ID_da_Franquia),
  FOREIGN KEY (ID_da_Franquia) REFERENCES TIMES(ID_da_Franquia)
);

CREATE TABLE CONTRATOS_CLÁUSULAS
(
  Cláusulas TEXT NOT NULL,
  Número_do_Contrato CHAR (10) NOT NULL,
  PRIMARY KEY (Cláusulas, Número_do_Contrato),
  FOREIGN KEY (Número_do_Contrato) REFERENCES CONTRATOS(Número_do_Contrato)
);

CREATE TABLE ARENAS_PATROCINADORES
(
  Patrocinadores TEXT NOT NULL,
  ID_da_arena VARCHAR(8) NOT NULL NOT NULL,
  PRIMARY KEY (Patrocinadores, ID_da_arena),
  FOREIGN KEY (ID_da_arena) REFERENCES ARENAS(ID_da_arena)
);

CREATE TABLE JOGOS_PLATAFORMA_DE_TRANSMISSÃO
(
  Plataforma_de_transmissão TEXT NOT NULL,
  ID_do_jogo VARCHAR(8) NOT NULL,
  PRIMARY KEY (Plataforma_de_transmissão, ID_do_jogo),
  FOREIGN KEY (ID_do_jogo) REFERENCES JOGOS(ID_do_jogo)
);

CREATE TABLE PESSOAS_NACIONALIDADE
(
  Nacionalidade TEXT NOT NULL,
  Carteira_de_identidade VARCHAR (11) NOT NULL,
  PRIMARY KEY (Nacionalidade, Carteira_de_identidade),
  FOREIGN KEY (Carteira_de_identidade) REFERENCES PESSOAS(Carteira_de_identidade)
);

CREATE TABLE TREINDADORES_HITÓRICO_DE_TIMES_
(
  Hitórico_de_times_ TEXT NOT NULL,
  ID_do_treinador VARCHAR(8) NOT NULL,
  PRIMARY KEY (Hitórico_de_times_, ID_do_treinador),
  FOREIGN KEY (ID_do_treinador) REFERENCES TREINDADORES(ID_do_treinador)
);

CREATE TABLE JOGADORES_POSIÇÕES
(
  Posições TEXT NOT NULL,
  ID_do_jogador VARCHAR(8) NOT NULL,
  PRIMARY KEY (Posições, ID_do_jogador),
  FOREIGN KEY (ID_do_jogador) REFERENCES JOGADORES(ID_do_jogador)
);