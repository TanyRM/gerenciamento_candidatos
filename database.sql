-- Script para criação do banco de dados e tabela candidato

CREATE DATABASE IF NOT EXISTS sistema_candidatos;
USE sistema_candidatos;

CREATE TABLE candidato (
                           codigo INT PRIMARY KEY AUTO_INCREMENT,
                           nome VARCHAR(60) NOT NULL,
                           sexo CHAR(1) NOT NULL,
                           data_nasc DATE NOT NULL,
                           cargo_pretendido VARCHAR(25),
                           texto_curriculo VARCHAR(800)
);

INSERT INTO candidato (nome, sexo, data_nasc, cargo_pretendido, texto_curriculo) VALUES
                                                                                     ('João da Silva', 'M', '1990-05-15', 'Desenvolvedor Java', 'Experiência em desenvolvimento Java há 5 anos. Conhecimento em Spring Boot, JPA e MySQL.'),
                                                                                     ('Maria Santos', 'F', '1985-08-22', 'Analista de Sistemas', 'Graduada em Sistemas de Informação. Experiência em análise de requisitos e modelagem de sistemas.'),
                                                                                     ('Pedro Oliveira', 'M', '1992-12-10', 'Designer UX/UI', 'Designer com foco em experiência do usuário. Conhecimento em Figma, Adobe XD e prototipação.');