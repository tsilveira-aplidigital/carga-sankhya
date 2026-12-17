"""Uma entrada por arquivo de carga. Para incluir uma carga nova: um SQL em transformador/sql/ e uma entrada aqui."""

# Colunas provisórias da TGFFIN até a Sankhya enviar o template oficial de títulos.
# Quando o template chegar: salve-o em templates-sankhya/financeiro/TGFFIN.csv e troque "template" abaixo.
TGFFIN_PROVISORIO = [
    "AD_IDEXTERNO", "CODEMP", "CODPARC", "ID_EXTERNO_CODPARC", "RECDESP", "NUMNOTA", "SERIENOTA",
    "DESDOBRAMENTO", "DTNEG", "DTVENC", "VLRDESDOB", "CODNAT", "CODCENCUS", "CODTIPTIT",
    "CODCTABCOINT", "NOSSONUM", "CODBARRA", "PROVISAO", "HISTORICO",
]

ENTIDADES = [
    {
        "nome": "parceiros",
        "titulo": "Parceiros (clientes e fornecedores)",
        "sql": "parceiros.sql",
        "tabela_sankhya": "TGFPAR",
        "template": "cadastros/TABELA_PARCEIROS_Importador_de_dados_Todas_colunas/parceiros.csv",
        "obrigatorias": "cadastros/TABELA_PARCEIROS_Importador_de_dados_Colunas_obrigatorias/parceiros.csv",
        "arquivo_saida": "TGFPAR_parceiros.csv",
        "origem": {
            "SA1": ["A1_COD", "A1_LOJA", "A1_CGC", "A1_PESSOA", "A1_NOME", "A1_NREDUZ", "A1_INSCR", "A1_INSCRM", "A1_END",
                    "A1_COMPLEM", "A1_BAIRRO", "A1_MUN", "A1_EST", "A1_CEP", "A1_DDD", "A1_TEL", "A1_EMAIL", "A1_MSBLQL"],
            "SA2": ["A2_COD", "A2_LOJA", "A2_CGC", "A2_TIPO", "A2_NOME", "A2_NREDUZ", "A2_INSCR", "A2_INSCRM", "A2_END",
                    "A2_COMPLEM", "A2_BAIRRO", "A2_MUN", "A2_EST", "A2_CEP", "A2_DDD", "A2_TEL", "A2_EMAIL", "A2_MSBLQL"],
        },
        "fora_da_carga": [],
        # obrigatórias do template que ficam vazias de propósito (Busca CEP preenche cidade, bairro e endereço)
        "obrigatorias_dispensadas": ["ID_EXTERNO_CODBAI", "ID_EXTERNO_CODCID", "ID_EXTERNO_CODEND", "OBSERVACOES",
                                     "CPL_CEPENTREGA", "CPL_NUMENTREGA", "CPL_ID_EXTERNO_CODBAIENTREGA",
                                     "CPL_ID_EXTERNO_CODCIDENTREGA", "CPL_ID_EXTERNO_CODENDENTREGA", "IDENTINSCESTAD", "EMAIL", "TELEFONE"],
    },
    {
        "nome": "receber",
        "titulo": "Contas a receber em aberto",
        "sql": "receber.sql",
        "tabela_sankhya": "TGFFIN",
        "template": None,
        "colunas_provisorias": TGFFIN_PROVISORIO,
        "arquivo_saida": "TGFFIN_receber.csv",
        "origem": {
            "SE1": ["E1_FILIAL", "E1_PREFIXO", "E1_NUM", "E1_PARCELA", "E1_TIPO", "E1_CLIENTE", "E1_LOJA", "E1_EMISSAO",
                    "E1_VENCREA", "E1_VALOR", "E1_SALDO", "E1_SDACRES", "E1_SDDECRE", "E1_NATUREZ", "E1_PORTADO",
                    "E1_AGEDEP", "E1_CONTA", "E1_NUMBCO", "E1_SITUACA", "E1_MOEDA", "E1_HIST", "E1_PNUMBER",
                    "E1_SNUMBER", "E1_XREVFIN"],
            "SA1": ["A1_COD", "A1_LOJA", "A1_CGC", "A1_PESSOA"],
        },
        # categorias que NÃO vão para o arquivo de carga (ficam no arquivo de apoio para decisão)
        "fora_da_carga": ["HAAS_PARCELA_FUTURA", "IMPOSTO_ABATIMENTO", "CREDITO_CLIENTE"],
        "obrigatorias_dispensadas": [],
    },
    {
        "nome": "pagar",
        "titulo": "Contas a pagar em aberto",
        "sql": "pagar.sql",
        "tabela_sankhya": "TGFFIN",
        "template": None,
        "colunas_provisorias": TGFFIN_PROVISORIO,
        "arquivo_saida": "TGFFIN_pagar.csv",
        "origem": {
            "SE2": ["E2_FILIAL", "E2_PREFIXO", "E2_NUM", "E2_PARCELA", "E2_TIPO", "E2_FORNECE", "E2_LOJA", "E2_EMISSAO",
                    "E2_VENCREA", "E2_VALOR", "E2_SALDO", "E2_NATUREZ", "E2_MOEDA", "E2_TXMOEDA", "E2_CODBAR", "E2_HIST"],
            "SA2": ["A2_COD", "A2_LOJA", "A2_CGC", "A2_TIPO"],
        },
        "fora_da_carga": ["ADIANTAMENTO_DEVOLUCAO"],
        "obrigatorias_dispensadas": [],
    },
    {
        "nome": "bancos",
        "titulo": "Saldo bancário de abertura",
        "sql": "bancos.sql",
        "tabela_sankhya": "TGFMBC",
        "template": "mov-bancarias/TABELA_MOVIMENTACOES_BANCARIAS_Importador_de_dados_Todos_campos/movimentacoes_bancarias.csv",
        "obrigatorias": "mov-bancarias/TABELA_MOVIMENTACOES_BANCARIAS_Importador_de_dados_Colunas_obrigatorias/movimentacoes_bancarias.csv",
        "arquivo_saida": "TGFMBC_saldos_bancarios.csv",
        "origem": {
            "SA6": ["A6_FILIAL", "A6_COD", "A6_AGENCIA", "A6_NUMCON", "A6_NOME", "A6_BLOCKED"],
            "SE8": ["E8_FILIAL", "E8_BANCO", "E8_AGENCIA", "E8_CONTA", "E8_DTSALAT", "E8_SALATUA"],
        },
        "fora_da_carga": [],
        "obrigatorias_dispensadas": ["NUBCO"],
    },
]

# Tabelas que os de-paras pendentes consultam (criadas vazias se a DSF não mandar)
TABELAS_DE_APOIO = {"SED": ["ED_CODIGO", "ED_DESCRIC"]}
