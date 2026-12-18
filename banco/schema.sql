-- Estrutura do banco da carga (PostgreSQL). Idempotente: pode rodar quantas vezes quiser.
CREATE SCHEMA IF NOT EXISTS bruto;    -- extrações da DSF como vieram (texto, sem espaços à direita)
CREATE SCHEMA IF NOT EXISTS depara;   -- de-paras preenchidos pelo negócio
CREATE SCHEMA IF NOT EXISTS carga;    -- visões no layout dos templates Sankhya
CREATE SCHEMA IF NOT EXISTS controle; -- histórico de cargas

CREATE TABLE IF NOT EXISTS controle.carga_arquivo (
    id             bigserial PRIMARY KEY,
    data_extracao  date        NOT NULL,
    arquivo        text        NOT NULL,
    tabela         text        NOT NULL,
    emp            char(2)     NOT NULL,
    linhas         integer     NOT NULL,
    colunas        integer     NOT NULL,
    nul_removidos  integer     NOT NULL DEFAULT 0,
    carregado_em   timestamptz NOT NULL DEFAULT now()
);
