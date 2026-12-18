-- GERADO por banco/gerar_templates.py a partir dos templates da Sankhya. Não editar à mão.
-- Uma tabela por template (colunas na ordem do template, todas texto) + dicionário com as regras de cada coluna.
CREATE SCHEMA IF NOT EXISTS carga;
CREATE TABLE IF NOT EXISTS carga.dicionario (tabela text, ordem int, coluna text, tipo text, tamanho text,
    descricao text, essencial boolean, valor_default text, valores_permitidos text, valores_descricao text,
    campo_ad boolean, origem_totvs text, PRIMARY KEY (tabela, coluna));
TRUNCATE carga.dicionario;

CREATE TABLE IF NOT EXISTS carga.tgfpar (
    "ad_idexterno" text,
    "ativo" text,
    "cliente" text,
    "codbai" text,
    "id_externo_codbai" text,
    "codcid" text,
    "id_externo_codcid" text,
    "codend" text,
    "id_externo_codend" text,
    "fornecedor" text,
    "nomeparc" text,
    "tippessoa" text,
    "cep" text,
    "cgc_cpf" text,
    "email" text,
    "identinscestad" text,
    "numend" text,
    "observacoes" text,
    "razaosocial" text,
    "telefone" text,
    "cpl_cepentrega" text,
    "cpl_numentrega" text,
    "cpl_id_externo_codbaientrega" text,
    "cpl_id_externo_codcidentrega" text,
    "cpl_id_externo_codendentrega" text,
    "agencia" text,
    "agronomo" text,
    "aplicleitransp" text,
    "baseparceleconect" text,
    "baseprazoeconect" text,
    "bloquear" text,
    "calcinss" text,
    "codassessor" text,
    "codbco" text,
    "codlocalpadrao" text,
    "codparc" text,
    "codreg" text,
    "codtipparc" text,
    "codusu" text,
    "codusucobr" text,
    "codvend" text,
    "ctaadiant" text,
    "descbonif" text,
    "descstiva" text,
    "dtalter" text,
    "dtcad" text,
    "ecompra" text,
    "emaildanfe" text,
    "entregaendcontato" text,
    "envipedemailtop" text,
    "evenda" text,
    "flex" text,
    "implaudolote" text,
    "integraeconect" text,
    "ipiincicms" text,
    "medico" text,
    "motorista" text,
    "operlogist" text,
    "perfileconect" text,
    "produtortemnf" text,
    "retemcofins" text,
    "retemcsl" text,
    "reteminss" text,
    "retemiss" text,
    "retempis" text,
    "retstvenda" text,
    "simples" text,
    "sitccf" text,
    "sitreceita" text,
    "sitsintegra" text,
    "statusedz" text,
    "tare" text,
    "temipi" text,
    "tipanexonfe" text,
    "tipofatur" text,
    "tipogerboleto" text,
    "transportadora" text,
    "usatabcrforn" text,
    "vendedor" text,
    "ad_nivelrev" text,
    "ad_part" text,
    "ad_tipochavepix" text,
    "ad_tipoforn" text,
    "agrupar" text,
    "aliqissretsimples" text,
    "aluno" text,
    "arredprimeiraparc" text,
    "associacaodesp" text,
    "atunuversao" text,
    "caixapostal" text,
    "calcfethab" text,
    "cei" text,
    "chavepix" text,
    "classificms" text,
    "cnae" text,
    "codage" text,
    "codant" text,
    "codcontatopadcot" text,
    "codcred" text,
    "codctabco" text,
    "codctabcoint" text,
    "codctactb" text,
    "codctactb2" text,
    "codctactb3" text,
    "codctactb4" text,
    "codemp" text,
    "codemppref" text,
    "codenqipient" text,
    "codenqipisai" text,
    "codgrupo" text,
    "codidentconsstr" text,
    "codparcgrueconomico" text,
    "codparcmatriz" text,
    "codrota" text,
    "codtab" text,
    "codtabst" text,
    "codunimed" text,
    "comoconheceu" text,
    "complemento" text,
    "considtotitenstrib" text,
    "consparcadrcst" text,
    "contacesso" text,
    "cpfprodrural" text,
    "cstipient" text,
    "cstipisai" text,
    "deduzipibcpiscf" text,
    "descfin" text,
    "desconsdescinss" text,
    "desconsidescbase" text,
    "dhcadrf" text,
    "dhcadsefaz" text,
    "diafechaeconect" text,
    "diapagtoeconect" text,
    "diasem" text,
    "diasvarpagto" text,
    "dtbaixa" text,
    "dtemisnfeforn" text,
    "dtiniativ" text,
    "dtnasc" text,
    "dtultcontato" text,
    "dtultnegoc" text,
    "dtultsit" text,
    "emailcte" text,
    "emailnfe" text,
    "emailnfse" text,
    "emailnotifentrega" text,
    "enqart227" text,
    "enviadanferedespacho" text,
    "estabtransp" text,
    "exigcontatoentcab" text,
    "exigenomeparc" text,
    "fax" text,
    "grupoautor" text,
    "grupoibscbs" text,
    "grupois" text,
    "grupopiscofins" text,
    "homepage" text,
    "idestrangeiro" text,
    "impagrupfin" text,
    "inaplicprodepe" text,
    "indaquisicao" text,
    "indcomercializacao" text,
    "indcredcte" text,
    "indcrednfe" text,
    "indnatret" text,
    "indopccp" text,
    "inscestadnauf" text,
    "inscmun" text,
    "intervanaliscred" text,
    "latitude" text,
    "limcred" text,
    "limcredmensal" text,
    "longitude" text,
    "meirj" text,
    "modelonfdes" text,
    "modelonotacompra" text,
    "motbloq" text,
    "motnaoreterissqn" text,
    "naturezaoperdes" text,
    "nomeage" text,
    "nufop" text,
    "nuversao" text,
    "orgaopub" text,
    "orgpublnfse" text,
    "parcelameconect" text,
    "parcinter" text,
    "parcsubstiss" text,
    "perccusvar" text,
    "percdescespecial" text,
    "percjuro" text,
    "percmulta" text,
    "percredinss" text,
    "potencialneg" text,
    "prazocontato" text,
    "prazopag" text,
    "prazoparceconect" text,
    "predutorgov" text,
    "professor" text,
    "provacresc" text,
    "provacresccac" text,
    "qtdmaxpedcpa" text,
    "qtdmaxtitvencidos" text,
    "ramal" text,
    "rede" text,
    "regapur" text,
    "regimeesptribiss" text,
    "registroans" text,
    "saldodisp" text,
    "saldodispcac" text,
    "selecionado" text,
    "senhaeconect" text,
    "serienfdes" text,
    "sexo" text,
    "sitcadrf" text,
    "sitcadsefaz" text,
    "sitespecialresp" text,
    "situacao" text,
    "termacord" text,
    "timainvestir" text,
    "timbairrocompra" text,
    "timcartorio" text,
    "timcartregimebensv" text,
    "timcomprador" text,
    "timcorrespbancario" text,
    "timcorretor" text,
    "timdataci" text,
    "timestadocivil" text,
    "timfaixasalarial" text,
    "timfiador" text,
    "timinquilino" text,
    "timmae" text,
    "timnacionalidad" text,
    "timorgao" text,
    "timouttels" text,
    "timpai" text,
    "timprofissao" text,
    "timproprieta" text,
    "timpropvenda" text,
    "timquercomprar" text,
    "timreferencia01" text,
    "timreferencia02" text,
    "timsenhadesc" text,
    "timsenhasite" text,
    "timtelefone01" text,
    "timtelefone02" text,
    "timtipomoradia" text,
    "tipclienteservcom" text,
    "tipgerbolcent" text,
    "tipjuro" text,
    "tiplotacao" text,
    "tipoimunidadeiss" text,
    "tiptransp" text,
    "tolerinadimp" text,
    "tpcompragov" text,
    "transppropria" text,
    "truncparcela" text,
    "unidimport" text,
    "usuario" text,
    "utilizanucadparc" text,
    "valdescgrdcar" text,
    "vendamin" text,
    "vlrliqitemnfce" text,
    "vlrliqitemnfe" text,
    "vlrminpedcpa" text,
    "cpl_codbaientrega" text,
    "cpl_codbaireceb" text,
    "cpl_codbaitrab" text,
    "cpl_codcidentrega" text,
    "cpl_codcidreceb" text,
    "cpl_codcidtrab" text,
    "cpl_codendentrega" text,
    "cpl_codendreceb" text,
    "cpl_codendtrab" text,
    "cpl_codmoedalim" text,
    "cpl_codparc" text,
    "cpl_codparctransp" text,
    "cpl_exigepedido" text,
    "cpl_gerarfrete" text,
    "cpl_isentotaxaminboleta" text,
    "cpl_limcredautom" text,
    "cpl_nacionalidade" text,
    "cpl_seqentrega" text,
    "cpl_sitcadsuframa" text,
    "cpl_sugtipnegentr" text,
    "cpl_sugtipnegsaid" text,
    "cpl_usasaidafatper" text,
    "cpl_categoriacnh" text,
    "cpl_cepreceb" text,
    "cpl_ceptrab" text,
    "cpl_codcred" text,
    "cpl_codindnif" text,
    "cpl_codmoedarenda" text,
    "cpl_codsuframa" text,
    "cpl_codtabcot" text,
    "cpl_codusu" text,
    "cpl_codvolfat" text,
    "cpl_complentrega" text,
    "cpl_complreceb" text,
    "cpl_compltrab" text,
    "cpl_conjuge" text,
    "cpl_crea" text,
    "cpl_dhcadsuframa" text,
    "cpl_diapag" text,
    "cpl_diapag2" text,
    "cpl_diapag3" text,
    "cpl_diapag4" text,
    "cpl_diapag5" text,
    "cpl_diapag6" text,
    "cpl_diasemanapag" text,
    "cpl_dtadm" text,
    "cpl_dtalter" text,
    "cpl_dtcrea" text,
    "cpl_fatmin" text,
    "cpl_grupodescparc" text,
    "cpl_identificacao" text,
    "cpl_infoisenimuni" text,
    "cpl_latitudeentrega" text,
    "cpl_localtrab" text,
    "cpl_logistica" text,
    "cpl_longitudeentrega" text,
    "cpl_mae" text,
    "cpl_multhoraextra" text,
    "cpl_naturalidade" text,
    "cpl_nrocnh" text,
    "cpl_numindnif" text,
    "cpl_numreceb" text,
    "cpl_numtrab" text,
    "cpl_pai" text,
    "cpl_placaveiculo" text,
    "cpl_ramal" text,
    "cpl_rendamensal" text,
    "cpl_semrepredagro" text,
    "cpl_seqvisita" text,
    "cpl_teltrab" text,
    "cpl_temporesid" text,
    "cpl_temsuframapiscof" text,
    "cpl_tipmoradia" text,
    "cpl_tpfontepag" text,
    "cpl_tpirrfext" text,
    "cpl_ufcrea" text,
    "cpl_vencimentocnh" text,
    "cpl_viatransp" text
);
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ativo" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cliente" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codbai" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "id_externo_codbai" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codcid" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "id_externo_codcid" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codend" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "id_externo_codend" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "fornecedor" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "nomeparc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tippessoa" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cep" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cgc_cpf" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "email" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "identinscestad" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "numend" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "observacoes" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "razaosocial" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "telefone" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_cepentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_numentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_id_externo_codbaientrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_id_externo_codcidentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_id_externo_codendentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "agencia" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "agronomo" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "aplicleitransp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "baseparceleconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "baseprazoeconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "bloquear" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "calcinss" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codassessor" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codbco" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codlocalpadrao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codparc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codreg" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codtipparc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codusu" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codusucobr" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codvend" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ctaadiant" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "descbonif" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "descstiva" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtalter" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtcad" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ecompra" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "emaildanfe" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "entregaendcontato" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "envipedemailtop" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "evenda" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "flex" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "implaudolote" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "integraeconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ipiincicms" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "medico" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "motorista" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "operlogist" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "perfileconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "produtortemnf" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "retemcofins" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "retemcsl" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "reteminss" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "retemiss" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "retempis" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "retstvenda" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "simples" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "sitccf" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "sitreceita" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "sitsintegra" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "statusedz" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tare" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "temipi" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tipanexonfe" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tipofatur" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tipogerboleto" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "transportadora" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "usatabcrforn" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "vendedor" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ad_nivelrev" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ad_part" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ad_tipochavepix" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ad_tipoforn" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "agrupar" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "aliqissretsimples" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "aluno" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "arredprimeiraparc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "associacaodesp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "atunuversao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "caixapostal" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "calcfethab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cei" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "chavepix" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "classificms" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cnae" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codage" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codant" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codcontatopadcot" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codcred" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codctabco" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codctabcoint" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codctactb" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codctactb2" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codctactb3" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codctactb4" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codemp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codemppref" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codenqipient" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codenqipisai" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codgrupo" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codidentconsstr" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codparcgrueconomico" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codparcmatriz" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codrota" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codtab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codtabst" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "codunimed" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "comoconheceu" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "complemento" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "considtotitenstrib" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "consparcadrcst" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "contacesso" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpfprodrural" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cstipient" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cstipisai" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "deduzipibcpiscf" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "descfin" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "desconsdescinss" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "desconsidescbase" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dhcadrf" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dhcadsefaz" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "diafechaeconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "diapagtoeconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "diasem" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "diasvarpagto" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtbaixa" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtemisnfeforn" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtiniativ" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtnasc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtultcontato" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtultnegoc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "dtultsit" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "emailcte" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "emailnfe" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "emailnfse" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "emailnotifentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "enqart227" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "enviadanferedespacho" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "estabtransp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "exigcontatoentcab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "exigenomeparc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "fax" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "grupoautor" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "grupoibscbs" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "grupois" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "grupopiscofins" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "homepage" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "idestrangeiro" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "impagrupfin" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "inaplicprodepe" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "indaquisicao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "indcomercializacao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "indcredcte" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "indcrednfe" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "indnatret" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "indopccp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "inscestadnauf" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "inscmun" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "intervanaliscred" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "latitude" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "limcred" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "limcredmensal" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "longitude" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "meirj" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "modelonfdes" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "modelonotacompra" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "motbloq" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "motnaoreterissqn" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "naturezaoperdes" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "nomeage" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "nufop" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "nuversao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "orgaopub" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "orgpublnfse" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "parcelameconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "parcinter" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "parcsubstiss" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "perccusvar" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "percdescespecial" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "percjuro" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "percmulta" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "percredinss" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "potencialneg" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "prazocontato" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "prazopag" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "prazoparceconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "predutorgov" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "professor" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "provacresc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "provacresccac" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "qtdmaxpedcpa" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "qtdmaxtitvencidos" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "ramal" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "rede" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "regapur" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "regimeesptribiss" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "registroans" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "saldodisp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "saldodispcac" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "selecionado" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "senhaeconect" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "serienfdes" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "sexo" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "sitcadrf" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "sitcadsefaz" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "sitespecialresp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "situacao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "termacord" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timainvestir" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timbairrocompra" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timcartorio" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timcartregimebensv" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timcomprador" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timcorrespbancario" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timcorretor" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timdataci" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timestadocivil" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timfaixasalarial" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timfiador" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timinquilino" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timmae" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timnacionalidad" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timorgao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timouttels" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timpai" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timprofissao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timproprieta" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timpropvenda" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timquercomprar" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timreferencia01" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timreferencia02" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timsenhadesc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timsenhasite" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timtelefone01" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timtelefone02" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "timtipomoradia" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tipclienteservcom" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tipgerbolcent" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tipjuro" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tiplotacao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tipoimunidadeiss" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tiptransp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tolerinadimp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "tpcompragov" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "transppropria" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "truncparcela" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "unidimport" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "usuario" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "utilizanucadparc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "valdescgrdcar" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "vendamin" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "vlrliqitemnfce" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "vlrliqitemnfe" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "vlrminpedcpa" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codbaientrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codbaireceb" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codbaitrab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codcidentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codcidreceb" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codcidtrab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codendentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codendreceb" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codendtrab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codmoedalim" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codparc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codparctransp" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_exigepedido" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_gerarfrete" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_isentotaxaminboleta" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_limcredautom" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_nacionalidade" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_seqentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_sitcadsuframa" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_sugtipnegentr" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_sugtipnegsaid" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_usasaidafatper" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_categoriacnh" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_cepreceb" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_ceptrab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codcred" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codindnif" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codmoedarenda" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codsuframa" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codtabcot" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codusu" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_codvolfat" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_complentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_complreceb" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_compltrab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_conjuge" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_crea" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_dhcadsuframa" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_diapag" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_diapag2" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_diapag3" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_diapag4" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_diapag5" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_diapag6" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_diasemanapag" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_dtadm" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_dtalter" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_dtcrea" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_fatmin" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_grupodescparc" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_identificacao" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_infoisenimuni" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_latitudeentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_localtrab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_logistica" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_longitudeentrega" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_mae" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_multhoraextra" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_naturalidade" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_nrocnh" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_numindnif" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_numreceb" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_numtrab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_pai" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_placaveiculo" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_ramal" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_rendamensal" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_semrepredagro" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_seqvisita" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_teltrab" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_temporesid" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_temsuframapiscof" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_tipmoradia" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_tpfontepag" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_tpirrfext" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_ufcrea" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_vencimentocnh" text;
ALTER TABLE carga.tgfpar ADD COLUMN IF NOT EXISTS "cpl_viatransp" text;
COMMENT ON TABLE carga.tgfpar IS 'Template Sankhya: templates-sankhya/cadastros/TABELA_PARCEIROS_Importador_de_dados_Todas_colunas/parceiros.csv';
COMMENT ON COLUMN carga.tgfpar."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256) · origem TOTVS: A1_CGC/A2_CGC (só dígitos); sem doc: alias-emp-cod+loja';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, 'A1_CGC/A2_CGC (só dígitos); sem doc: alias-emp-cod+loja');
COMMENT ON COLUMN carga.tgfpar."ativo" IS 'Ativo · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim · origem TOTVS: A1_MSBLQL/A2_MSBLQL';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 2, 'ATIVO', 'VARCHAR2', '1', 'Ativo', true, 'S', 'N;S', 'N -> Não | S -> Sim', false, 'A1_MSBLQL/A2_MSBLQL');
COMMENT ON COLUMN carga.tgfpar."cliente" IS 'Cliente · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim · origem TOTVS: existe em SA1';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 3, 'CLIENTE', 'VARCHAR2', '1', 'Cliente', true, 'S', 'N;S', 'N -> Não | S -> Sim', false, 'existe em SA1');
COMMENT ON COLUMN carga.tgfpar."codbai" IS 'Bairro · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 4, 'CODBAI', 'NUMBER', '10', 'Bairro', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."id_externo_codbai" IS 'Id do Bairro do Sistema de Origem · ESSENCIAL · VARCHAR2(256) · default 0 · origem TOTVS: Busca CEP (A1_BAIRRO)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 5, 'ID_EXTERNO_CODBAI', 'VARCHAR2', '256', 'Id do Bairro do Sistema de Origem', true, '0', NULL, NULL, false, 'Busca CEP (A1_BAIRRO)');
COMMENT ON COLUMN carga.tgfpar."codcid" IS 'Cód. Cidade · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 6, 'CODCID', 'NUMBER', '10', 'Cód. Cidade', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."id_externo_codcid" IS 'Id da Cidade do Sistema de Origem · ESSENCIAL · VARCHAR2(256) · default 0 · origem TOTVS: Busca CEP (A1_COD_MUN)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 7, 'ID_EXTERNO_CODCID', 'VARCHAR2', '256', 'Id da Cidade do Sistema de Origem', true, '0', NULL, NULL, false, 'Busca CEP (A1_COD_MUN)');
COMMENT ON COLUMN carga.tgfpar."codend" IS 'Endereço · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 8, 'CODEND', 'NUMBER', '10', 'Endereço', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."id_externo_codend" IS 'Id do Endereço do Sistema de Origem · ESSENCIAL · VARCHAR2(256) · default 0 · origem TOTVS: Busca CEP (A1_END)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 9, 'ID_EXTERNO_CODEND', 'VARCHAR2', '256', 'Id do Endereço do Sistema de Origem', true, '0', NULL, NULL, false, 'Busca CEP (A1_END)');
COMMENT ON COLUMN carga.tgfpar."fornecedor" IS 'Fornecedor · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim · origem TOTVS: existe em SA2';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 10, 'FORNECEDOR', 'VARCHAR2', '1', 'Fornecedor', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, 'existe em SA2');
COMMENT ON COLUMN carga.tgfpar."nomeparc" IS 'Nome Parceiro · ESSENCIAL · VARCHAR2(100) · origem TOTVS: A1_NREDUZ/A2_NREDUZ';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 11, 'NOMEPARC', 'VARCHAR2', '100', 'Nome Parceiro', true, NULL, NULL, NULL, false, 'A1_NREDUZ/A2_NREDUZ');
COMMENT ON COLUMN carga.tgfpar."tippessoa" IS 'Tipo de pessoa · ESSENCIAL · VARCHAR2(1) · valores: F -> Física | J -> Jurídica · origem TOTVS: A1_PESSOA/A2_TIPO';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 12, 'TIPPESSOA', 'VARCHAR2', '1', 'Tipo de pessoa', true, NULL, 'F;J', 'F -> Física | J -> Jurídica', false, 'A1_PESSOA/A2_TIPO');
COMMENT ON COLUMN carga.tgfpar."cep" IS 'CEP · ESSENCIAL · VARCHAR2(8) · origem TOTVS: A1_CEP/A2_CEP';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 13, 'CEP', 'VARCHAR2', '8', 'CEP', true, NULL, NULL, NULL, false, 'A1_CEP/A2_CEP');
COMMENT ON COLUMN carga.tgfpar."cgc_cpf" IS 'CNPJ / CPF · ESSENCIAL · VARCHAR2(14) · origem TOTVS: A1_CGC/A2_CGC';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 14, 'CGC_CPF', 'VARCHAR2', '14', 'CNPJ / CPF', true, NULL, NULL, NULL, false, 'A1_CGC/A2_CGC');
COMMENT ON COLUMN carga.tgfpar."email" IS 'Email · ESSENCIAL · VARCHAR2(80) · origem TOTVS: A1_EMAIL/A2_EMAIL';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 15, 'EMAIL', 'VARCHAR2', '80', 'Email', true, NULL, NULL, NULL, false, 'A1_EMAIL/A2_EMAIL');
COMMENT ON COLUMN carga.tgfpar."identinscestad" IS 'Insc. Estadual / Identidade · ESSENCIAL · VARCHAR2(16) · origem TOTVS: A1_INSCR/A2_INSCR';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 16, 'IDENTINSCESTAD', 'VARCHAR2', '16', 'Insc. Estadual / Identidade', true, NULL, NULL, NULL, false, 'A1_INSCR/A2_INSCR');
COMMENT ON COLUMN carga.tgfpar."numend" IS 'Número · ESSENCIAL · VARCHAR2(6) · origem TOTVS: A1_END/A2_END (após a vírgula)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 17, 'NUMEND', 'VARCHAR2', '6', 'Número', true, NULL, NULL, NULL, false, 'A1_END/A2_END (após a vírgula)');
COMMENT ON COLUMN carga.tgfpar."observacoes" IS 'Observações · ESSENCIAL · VARCHAR2(4000)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 18, 'OBSERVACOES', 'VARCHAR2', '4000', 'Observações', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."razaosocial" IS 'Razão social · ESSENCIAL · VARCHAR2(100) · origem TOTVS: A1_NOME/A2_NOME';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 19, 'RAZAOSOCIAL', 'VARCHAR2', '100', 'Razão social', true, NULL, NULL, NULL, false, 'A1_NOME/A2_NOME');
COMMENT ON COLUMN carga.tgfpar."telefone" IS 'Telefone · ESSENCIAL · VARCHAR2(13) · origem TOTVS: A1_DDD+A1_TEL';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 20, 'TELEFONE', 'VARCHAR2', '13', 'Telefone', true, NULL, NULL, NULL, false, 'A1_DDD+A1_TEL');
COMMENT ON COLUMN carga.tgfpar."cpl_cepentrega" IS 'CEP p/ entrega · ESSENCIAL · VARCHAR2(8) · origem TOTVS: A1_CEPE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 21, 'CPL_CEPENTREGA', 'VARCHAR2', '8', 'CEP p/ entrega', true, NULL, NULL, NULL, false, 'A1_CEPE');
COMMENT ON COLUMN carga.tgfpar."cpl_numentrega" IS 'Número entrega · ESSENCIAL · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 22, 'CPL_NUMENTREGA', 'VARCHAR2', '6', 'Número entrega', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_id_externo_codbaientrega" IS 'Id do Bairro para Entrega do Sistema de Origem · ESSENCIAL · origem TOTVS: A1_BAIRROE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 23, 'CPL_ID_EXTERNO_CODBAIENTREGA', NULL, NULL, 'Id do Bairro para Entrega do Sistema de Origem', true, NULL, NULL, NULL, false, 'A1_BAIRROE');
COMMENT ON COLUMN carga.tgfpar."cpl_id_externo_codcidentrega" IS 'Id da Cidade para Entrega do Sistema de Origem · ESSENCIAL';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 24, 'CPL_ID_EXTERNO_CODCIDENTREGA', NULL, NULL, 'Id da Cidade para Entrega do Sistema de Origem', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_id_externo_codendentrega" IS 'Id do Endereço para Entrega do Sistema de Origem · ESSENCIAL · origem TOTVS: A1_ENDENT';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 25, 'CPL_ID_EXTERNO_CODENDENTREGA', NULL, NULL, 'Id do Endereço para Entrega do Sistema de Origem', true, NULL, NULL, NULL, false, 'A1_ENDENT');
COMMENT ON COLUMN carga.tgfpar."agencia" IS 'Agência · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 26, 'AGENCIA', 'VARCHAR2', '1', 'Agência', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."agronomo" IS 'Agrônomo · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 27, 'AGRONOMO', 'VARCHAR2', '1', 'Agrônomo', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."aplicleitransp" IS 'Aplicar a lei da transparência · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 28, 'APLICLEITRANSP', 'CHAR', '1', 'Aplicar a lei da transparência', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."baseparceleconect" IS 'Partir de · NUMBER(5) · default 0 · valores: 0 -> Não se aplica | 1 -> Fora dia | 2 -> Próximo dia útil | 3 -> Fora Semana | 4 -> Fora Dezena | 5 -> Fora Quinzena | 6 -> Fora Mês';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 29, 'BASEPARCELECONECT', 'NUMBER', '5', 'Partir de', false, '0', '0;1;2;3;4;5;6', '0 -> Não se aplica | 1 -> Fora dia | 2 -> Próximo dia útil | 3 -> Fora Semana | 4 -> Fora Dezena | 5 -> Fora Quinzena | 6 -> Fora Mês', false, NULL);
COMMENT ON COLUMN carga.tgfpar."baseprazoeconect" IS 'Partir de · NUMBER(5) · default 0 · valores: 0 -> Não se aplica | 1 -> Fora dia | 2 -> Próximo dia útil | 3 -> Fora Semana | 4 -> Fora Dezena | 5 -> Fora Quinzena | 6 -> Fora Mês';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 30, 'BASEPRAZOECONECT', 'NUMBER', '5', 'Partir de', false, '0', '0;1;2;3;4;5;6', '0 -> Não se aplica | 1 -> Fora dia | 2 -> Próximo dia útil | 3 -> Fora Semana | 4 -> Fora Dezena | 5 -> Fora Quinzena | 6 -> Fora Mês', false, NULL);
COMMENT ON COLUMN carga.tgfpar."bloquear" IS 'Bloquear venda a prazo · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 31, 'BLOQUEAR', 'VARCHAR2', '1', 'Bloquear venda a prazo', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."calcinss" IS 'Calcula FUNRURAL/INSS · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 32, 'CALCINSS', 'VARCHAR2', '1', 'Calcula FUNRURAL/INSS', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."codassessor" IS 'Assessor do Parceiro · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 33, 'CODASSESSOR', 'NUMBER', '5', 'Assessor do Parceiro', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codbco" IS 'Banco · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 34, 'CODBCO', 'NUMBER', '5', 'Banco', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codlocalpadrao" IS 'Local padrão para produtos · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 35, 'CODLOCALPADRAO', 'NUMBER', '10', 'Local padrão para produtos', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codparc" IS 'Cód. Parceiro · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 36, 'CODPARC', 'NUMBER', '10', 'Cód. Parceiro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codreg" IS 'Região · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 37, 'CODREG', 'NUMBER', '10', 'Região', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codtipparc" IS 'Perfil Principal · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 38, 'CODTIPPARC', 'NUMBER', '10', 'Perfil Principal', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codusu" IS 'Cód. Usuário Alteração · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 39, 'CODUSU', 'NUMBER', '5', 'Cód. Usuário Alteração', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codusucobr" IS 'Cód. Usuário Cobrador · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 40, 'CODUSUCOBR', 'NUMBER', '5', 'Cód. Usuário Cobrador', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codvend" IS 'Vend. Preferencial · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 41, 'CODVEND', 'NUMBER', '5', 'Vend. Preferencial', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."ctaadiant" IS 'Conta Adiantamento · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 42, 'CTAADIANT', 'VARCHAR2', '1', 'Conta Adiantamento', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."descbonif" IS 'Desconto bonificado · VARCHAR2(1) · default L · valores: J -> Na Nota/Pedido | L -> Livre | P -> Proibido | S -> Em separado';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 43, 'DESCBONIF', 'VARCHAR2', '1', 'Desconto bonificado', false, 'L', 'J;L;P;S', 'J -> Na Nota/Pedido | L -> Livre | P -> Proibido | S -> Em separado', false, NULL);
COMMENT ON COLUMN carga.tgfpar."descstiva" IS 'Considera desconto no cálculo de ST por IVA · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 44, 'DESCSTIVA', 'VARCHAR2', '1', 'Considera desconto no cálculo de ST por IVA', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtalter" IS 'Data alteração (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 45, 'DTALTER', 'DATE', NULL, 'Data alteração (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtcad" IS 'Data cadastramento (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 46, 'DTCAD', 'DATE', NULL, 'Data cadastramento (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."ecompra" IS 'Email p/ pedido de compra · VARCHAR2(1) · default N · valores: C -> Contato | N -> Não envia | P -> Parceiro';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 47, 'ECOMPRA', 'VARCHAR2', '1', 'Email p/ pedido de compra', false, 'N', 'C;N;P', 'C -> Contato | N -> Não envia | P -> Parceiro', false, NULL);
COMMENT ON COLUMN carga.tgfpar."emaildanfe" IS 'Enviar DANFE por e-mail? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 48, 'EMAILDANFE', 'VARCHAR2', '1', 'Enviar DANFE por e-mail?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."entregaendcontato" IS 'Utiliza endereço de entrega do contato · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 49, 'ENTREGAENDCONTATO', 'CHAR', '1', 'Utiliza endereço de entrega do contato', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."envipedemailtop" IS 'Envio email de pedido / nota · CHAR(1) · default A · valores: A -> Automático | M -> Manual';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 50, 'ENVIPEDEMAILTOP', 'CHAR', '1', 'Envio email de pedido / nota', false, 'A', 'A;M', 'A -> Automático | M -> Manual', false, NULL);
COMMENT ON COLUMN carga.tgfpar."evenda" IS 'Email p/ pedido de venda · VARCHAR2(1) · default N · valores: C -> Contato | N -> Não envia | P -> Parceiro';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 51, 'EVENDA', 'VARCHAR2', '1', 'Email p/ pedido de venda', false, 'N', 'C;N;P', 'C -> Contato | N -> Não envia | P -> Parceiro', false, NULL);
COMMENT ON COLUMN carga.tgfpar."flex" IS 'Usar Créd.Flex? · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 52, 'FLEX', 'VARCHAR2', '1', 'Usar Créd.Flex?', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."implaudolote" IS 'Imprime laudo lote · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 53, 'IMPLAUDOLOTE', 'VARCHAR2', '1', 'Imprime laudo lote', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."integraeconect" IS 'Integração EConect · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 54, 'INTEGRAECONECT', 'CHAR', '1', 'Integração EConect', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."ipiincicms" IS 'IPI incide no cálculo do ICMS · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 55, 'IPIINCICMS', 'VARCHAR2', '1', 'IPI incide no cálculo do ICMS', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."medico" IS 'Médico · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 56, 'MEDICO', 'VARCHAR2', '1', 'Médico', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."motorista" IS 'Motorista · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 57, 'MOTORISTA', 'VARCHAR2', '1', 'Motorista', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."operlogist" IS 'Operador logístico · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 58, 'OPERLOGIST', 'VARCHAR2', '1', 'Operador logístico', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."perfileconect" IS 'Perfil · CHAR(1) · default B · valores: A -> Pode ultrapassar limite | B -> Somente até limite | C -> Cliente sem limite';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 59, 'PERFILECONECT', 'CHAR', '1', 'Perfil', false, 'B', 'A;B;C', 'A -> Pode ultrapassar limite | B -> Somente até limite | C -> Cliente sem limite', false, NULL);
COMMENT ON COLUMN carga.tgfpar."produtortemnf" IS 'Produtor tem NF · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 60, 'PRODUTORTEMNF', 'VARCHAR2', '1', 'Produtor tem NF', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."retemcofins" IS 'Retém COFINS · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 61, 'RETEMCOFINS', 'VARCHAR2', '1', 'Retém COFINS', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."retemcsl" IS 'Retém CSL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 62, 'RETEMCSL', 'VARCHAR2', '1', 'Retém CSL', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."reteminss" IS 'Calcula IRF · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 63, 'RETEMINSS', 'VARCHAR2', '1', 'Calcula IRF', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."retemiss" IS 'Retém ISS · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 64, 'RETEMISS', 'VARCHAR2', '1', 'Retém ISS', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."retempis" IS 'Retém PIS · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 65, 'RETEMPIS', 'VARCHAR2', '1', 'Retém PIS', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."retstvenda" IS 'Retirar ST do preço de venda do item · CHAR(1) · default N · valores: A -> Sim e considerar despesas acessórias | N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 66, 'RETSTVENDA', 'CHAR', '1', 'Retirar ST do preço de venda do item', false, 'N', 'A;N;S', 'A -> Sim e considerar despesas acessórias | N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."simples" IS 'Optante pelo Simples Nacional? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 67, 'SIMPLES', 'VARCHAR2', '1', 'Optante pelo Simples Nacional?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."sitccf" IS 'Situação no CCF · VARCHAR2(1) · default I · valores: A -> Regular | B -> Restrição | I -> Indefinida';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 68, 'SITCCF', 'VARCHAR2', '1', 'Situação no CCF', false, 'I', 'A;B;I', 'A -> Regular | B -> Restrição | I -> Indefinida', false, NULL);
COMMENT ON COLUMN carga.tgfpar."sitreceita" IS 'Situação na Receita Federal · VARCHAR2(1) · default I · valores: A -> Regular | B -> Restrição | I -> Indefinida';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 69, 'SITRECEITA', 'VARCHAR2', '1', 'Situação na Receita Federal', false, 'I', 'A;B;I', 'A -> Regular | B -> Restrição | I -> Indefinida', false, NULL);
COMMENT ON COLUMN carga.tgfpar."sitsintegra" IS 'Situação no Sintegra · VARCHAR2(1) · default I · valores: A -> Regular | B -> Restrição | I -> Indefinida';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 70, 'SITSINTEGRA', 'VARCHAR2', '1', 'Situação no Sintegra', false, 'I', 'A;B;I', 'A -> Regular | B -> Restrição | I -> Indefinida', false, NULL);
COMMENT ON COLUMN carga.tgfpar."statusedz" IS 'Status envio EDZ · VARCHAR2(1) · default P · valores: E -> Enviado | P -> Pendente | R -> Recebido';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 71, 'STATUSEDZ', 'VARCHAR2', '1', 'Status envio EDZ', false, 'P', 'E;P;R', 'E -> Enviado | P -> Pendente | R -> Recebido', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tare" IS 'Tare · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 72, 'TARE', 'VARCHAR2', '1', 'Tare', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."temipi" IS 'Tem IPI · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 73, 'TEMIPI', 'VARCHAR2', '1', 'Tem IPI', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tipanexonfe" IS 'Tipo do anexo · VARCHAR2(1) · default X · valores: X -> Arquivo normal (Extensão XML) | Z -> Arquivo compactado (Extensão ZIP)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 74, 'TIPANEXONFE', 'VARCHAR2', '1', 'Tipo do anexo', false, 'X', 'X;Z', 'X -> Arquivo normal (Extensão XML) | Z -> Arquivo compactado (Extensão ZIP)', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tipofatur" IS 'Tipo de faturamento · VARCHAR2(1) · default L · valores: L -> Livre | M -> Mensal | Q -> Quinzenal | S -> Semanal';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 75, 'TIPOFATUR', 'VARCHAR2', '1', 'Tipo de faturamento', false, 'L', 'L;M;Q;S', 'L -> Livre | M -> Mensal | Q -> Quinzenal | S -> Semanal', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tipogerboleto" IS 'Tipo geração boleto · CHAR(1) · default I · valores: E -> Enviar e-mail | I -> Imprimir | P -> Preparar';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 76, 'TIPOGERBOLETO', 'CHAR', '1', 'Tipo geração boleto', false, 'I', 'E;I;P', 'E -> Enviar e-mail | I -> Imprimir | P -> Preparar', false, NULL);
COMMENT ON COLUMN carga.tgfpar."transportadora" IS 'Transportadora · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 77, 'TRANSPORTADORA', 'VARCHAR2', '1', 'Transportadora', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."usatabcrforn" IS 'Usa Tabela p/ compra por CR? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 78, 'USATABCRFORN', 'VARCHAR2', '1', 'Usa Tabela p/ compra por CR?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."vendedor" IS 'Vendedor · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 79, 'VENDEDOR', 'VARCHAR2', '1', 'Vendedor', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."ad_nivelrev" IS '[Níveis de Revenda] · VARCHAR2(10) · valores: 1 -> Gold (10% Desconto) | 2 -> Silver (5% Desconto) | 3 -> Registered (Sem Desconto) · origem TOTVS: A DEFINIR — regra de desconto comercial (ver dicionário)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 80, 'AD_NIVELREV', 'VARCHAR2', '10', '[Níveis de Revenda]', false, NULL, '1;2;3', '1 -> Gold (10% Desconto) | 2 -> Silver (5% Desconto) | 3 -> Registered (Sem Desconto)', true, 'A DEFINIR — regra de desconto comercial (ver dicionário)');
COMMENT ON COLUMN carga.tgfpar."ad_part" IS '[Partner ACC] · VARCHAR2(100)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 81, 'AD_PART', 'VARCHAR2', '100', '[Partner ACC]', false, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tgfpar."ad_tipochavepix" IS '[Tipo Chave PIX] · VARCHAR2(10) · valores: 01 -> Telefone | 02 -> E-mail | 03 -> CPF/CNPJ | 04 -> Chave Aleatoria';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 82, 'AD_TIPOCHAVEPIX', 'VARCHAR2', '10', '[Tipo Chave PIX]', false, NULL, '01;02;03;04', '01 -> Telefone | 02 -> E-mail | 03 -> CPF/CNPJ | 04 -> Chave Aleatoria', true, NULL);
COMMENT ON COLUMN carga.tgfpar."ad_tipoforn" IS '[Tipo de fornecedor] · VARCHAR2(10) · valores: 1 -> Fornecedores -  Nacionais | 2 -> Fornecedores - Estrangeiros | 3 -> Fornecedores - Impostos';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 83, 'AD_TIPOFORN', 'VARCHAR2', '10', '[Tipo de fornecedor]', false, NULL, '1;2;3', '1 -> Fornecedores -  Nacionais | 2 -> Fornecedores - Estrangeiros | 3 -> Fornecedores - Impostos', true, NULL);
COMMENT ON COLUMN carga.tgfpar."agrupar" IS 'Agrupar Pagamentos na geração p/Banco · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 84, 'AGRUPAR', 'VARCHAR2', '1', 'Agrupar Pagamentos na geração p/Banco', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."aliqissretsimples" IS 'Alíquota ISS Ret/Simples · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 85, 'ALIQISSRETSIMPLES', 'FLOAT', '10,2', 'Alíquota ISS Ret/Simples', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."aluno" IS 'Aluno · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 86, 'ALUNO', 'VARCHAR2', '1', 'Aluno', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."arredprimeiraparc" IS 'Ajusta arredondamento na 1ª parcela · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 87, 'ARREDPRIMEIRAPARC', 'VARCHAR2', '1', 'Ajusta arredondamento na 1ª parcela', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."associacaodesp" IS 'Associação Desportiva · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 88, 'ASSOCIACAODESP', 'CHAR', '1', 'Associação Desportiva', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."atunuversao" IS 'Atualizar versão · CHAR(1)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 89, 'ATUNUVERSAO', 'CHAR', '1', 'Atualizar versão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."caixapostal" IS 'Caixa Postal · VARCHAR2(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 90, 'CAIXAPOSTAL', 'VARCHAR2', '10', 'Caixa Postal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."calcfethab" IS 'Calcular FETHAB · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 91, 'CALCFETHAB', 'CHAR', '1', 'Calcular FETHAB', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cei" IS 'Cad. Específico do INSS - CEI · VARCHAR2(12)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 92, 'CEI', 'VARCHAR2', '12', 'Cad. Específico do INSS - CEI', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."chavepix" IS 'Chave Pix · VARCHAR2(77)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 93, 'CHAVEPIX', 'VARCHAR2', '77', 'Chave Pix', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."classificms" IS 'Classificação ICMS · VARCHAR2(1) · valores: C -> Consumidor Final Não Contribuinte | I -> Isento de ICMS | P -> Produtor Rural | R -> Revendedor | T -> Usar a da TOP | X -> Consumidor Final Contribuinte';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 94, 'CLASSIFICMS', 'VARCHAR2', '1', 'Classificação ICMS', false, NULL, 'C;I;P;R;T;X', 'C -> Consumidor Final Não Contribuinte | I -> Isento de ICMS | P -> Produtor Rural | R -> Revendedor | T -> Usar a da TOP | X -> Consumidor Final Contribuinte', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cnae" IS 'CNAE principal do contribuinte · VARCHAR2(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 95, 'CNAE', 'VARCHAR2', '10', 'CNAE principal do contribuinte', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codage" IS 'Agência bancária · VARCHAR2(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 96, 'CODAGE', 'VARCHAR2', '5', 'Agência bancária', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codant" IS 'Código no SGE · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 97, 'CODANT', 'NUMBER', '10', 'Código no SGE', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codcontatopadcot" IS 'Contato padrão para cotação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 98, 'CODCONTATOPADCOT', 'NUMBER', '5', 'Contato padrão para cotação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codcred" IS 'Crédito · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 99, 'CODCRED', 'NUMBER', '10', 'Crédito', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codctabco" IS 'Conta bancária parceiro · VARCHAR2(17)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 100, 'CODCTABCO', 'VARCHAR2', '17', 'Conta bancária parceiro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codctabcoint" IS 'Conta bancária empresa · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 101, 'CODCTABCOINT', 'NUMBER', '5', 'Conta bancária empresa', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codctactb" IS 'Conta contábil 1 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 102, 'CODCTACTB', 'NUMBER', '10', 'Conta contábil 1', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codctactb2" IS 'Conta contábil 2 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 103, 'CODCTACTB2', 'NUMBER', '10', 'Conta contábil 2', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codctactb3" IS 'Conta contábil 3 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 104, 'CODCTACTB3', 'NUMBER', '10', 'Conta contábil 3', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codctactb4" IS 'Conta contábil 4 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 105, 'CODCTACTB4', 'NUMBER', '10', 'Conta contábil 4', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codemp" IS 'Empresa · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 106, 'CODEMP', 'NUMBER', '5', 'Empresa', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codemppref" IS 'Empresa Preferencial · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 107, 'CODEMPPREF', 'NUMBER', '5', 'Empresa Preferencial', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codenqipient" IS 'Código Enq. Legal IPI Entrada · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 108, 'CODENQIPIENT', 'NUMBER', '5', 'Código Enq. Legal IPI Entrada', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codenqipisai" IS 'Código Enq. Legal IPI Saída · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 109, 'CODENQIPISAI', 'NUMBER', '5', 'Código Enq. Legal IPI Saída', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codgrupo" IS 'Grupo Cobrança · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 110, 'CODGRUPO', 'NUMBER', '10', 'Grupo Cobrança', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codidentconsstr" IS 'Código de identificação do consumidor ou assinante · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 111, 'CODIDENTCONSSTR', 'VARCHAR2', '30', 'Código de identificação do consumidor ou assinante', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codparcgrueconomico" IS 'Cód. Grupo Econômico · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 112, 'CODPARCGRUECONOMICO', 'NUMBER', '10', 'Cód. Grupo Econômico', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codparcmatriz" IS 'Matriz · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 113, 'CODPARCMATRIZ', 'NUMBER', '10', 'Matriz', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codrota" IS 'Rota · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 114, 'CODROTA', 'NUMBER', '10', 'Rota', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codtab" IS 'Tabela de Preço · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 115, 'CODTAB', 'NUMBER', '5', 'Tabela de Preço', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codtabst" IS 'Tabela c/base p/S.T.na venda · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 116, 'CODTABST', 'NUMBER', '5', 'Tabela c/base p/S.T.na venda', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."codunimed" IS 'Cód. Unimed · VARCHAR2(17)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 117, 'CODUNIMED', 'VARCHAR2', '17', 'Cód. Unimed', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."comoconheceu" IS 'Como nos conheceu · VARCHAR2(100)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 118, 'COMOCONHECEU', 'VARCHAR2', '100', 'Como nos conheceu', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."complemento" IS 'Complemento · VARCHAR2(30) · origem TOTVS: A1_COMPLEM/A2_COMPLEM';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 119, 'COMPLEMENTO', 'VARCHAR2', '30', 'Complemento', false, NULL, NULL, NULL, false, 'A1_COMPLEM/A2_COMPLEM');
COMMENT ON COLUMN carga.tgfpar."considtotitenstrib" IS 'Considerar valor total dos itens mais valor total tributado para tags vTprest e vRec? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 120, 'CONSIDTOTITENSTRIB', 'CHAR', '1', 'Considerar valor total dos itens mais valor total tributado para tags vTprest e vRec?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."consparcadrcst" IS 'Considerar parceiro no registro 1210 e 1220 da ADRC-ST (PR) · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 121, 'CONSPARCADRCST', 'CHAR', '1', 'Considerar parceiro no registro 1210 e 1220 da ADRC-ST (PR)', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."contacesso" IS 'Informações adicionais · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 122, 'CONTACESSO', 'VARCHAR2', '30', 'Informações adicionais', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpfprodrural" IS 'CPF Prod. Rural · VARCHAR2(11)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 123, 'CPFPRODRURAL', 'VARCHAR2', '11', 'CPF Prod. Rural', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cstipient" IS 'Código Sit.Trib.IPI Entrada · NUMBER(5) · valores: -1 -> (-1)-Não sujeita ao IPI | 0 -> 00-Entrada c/Recuperação de Crédito | 1 -> 01-Entrada c/Alíquota zero | 2 -> 02-Entrada Isenta | 3 -> 03-Entrada Não Tributada | 4 -> 04-Entrada Imune | 49 -> 49-Outras Entradas | 5 -> 05-Entrada c/Suspensão';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 124, 'CSTIPIENT', 'NUMBER', '5', 'Código Sit.Trib.IPI Entrada', false, NULL, '-1;0;1;2;3;4;49;5', '-1 -> (-1)-Não sujeita ao IPI | 0 -> 00-Entrada c/Recuperação de Crédito | 1 -> 01-Entrada c/Alíquota zero | 2 -> 02-Entrada Isenta | 3 -> 03-Entrada Não Tributada | 4 -> 04-Entrada Imune | 49 -> 49-Outras Entradas | 5 -> 05-Entrada c/Suspensão', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cstipisai" IS 'Código Sit.Trib.IPI Saída · NUMBER(5) · valores: -1 -> (-1)-Não sujeita ao IPI | 50 -> 50-Saída Tributada | 51 -> 51-Saída c/Alíquota zero | 52 -> 52-Saída Isenta | 53 -> 53-Saída Não Tributada | 54 -> 54-Saída Imune | 55 -> 55-Saída c/Suspensão | 99 -> 99-Outras Saídas';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 125, 'CSTIPISAI', 'NUMBER', '5', 'Código Sit.Trib.IPI Saída', false, NULL, '-1;50;51;52;53;54;55;99', '-1 -> (-1)-Não sujeita ao IPI | 50 -> 50-Saída Tributada | 51 -> 51-Saída c/Alíquota zero | 52 -> 52-Saída Isenta | 53 -> 53-Saída Não Tributada | 54 -> 54-Saída Imune | 55 -> 55-Saída c/Suspensão | 99 -> 99-Outras Saídas', false, NULL);
COMMENT ON COLUMN carga.tgfpar."deduzipibcpiscf" IS 'Deduzir valor de IPI da BC do PIS e COFINS · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 126, 'DEDUZIPIBCPISCF', 'VARCHAR2', '1', 'Deduzir valor de IPI da BC do PIS e COFINS', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."descfin" IS '% Desc. Financeiro · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 127, 'DESCFIN', 'FLOAT', '10,2', '% Desc. Financeiro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."desconsdescinss" IS 'Desconsiderar desconto da nota/item na base de cálculo do INSS · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 128, 'DESCONSDESCINSS', 'VARCHAR2', '1', 'Desconsiderar desconto da nota/item na base de cálculo do INSS', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."desconsidescbase" IS 'Desconsiderar desconto da nota/item na base de cálculo dos impostos ISS e IRF · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 129, 'DESCONSIDESCBASE', 'VARCHAR2', '1', 'Desconsiderar desconto da nota/item na base de cálculo dos impostos ISS e IRF', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."dhcadrf" IS 'Data/Hora da Última Consulta ReceitaWS (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 130, 'DHCADRF', 'DATE', NULL, 'Data/Hora da Última Consulta ReceitaWS (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dhcadsefaz" IS 'Data/Hora da Última Consulta SEFAZ (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 131, 'DHCADSEFAZ', 'DATE', NULL, 'Data/Hora da Última Consulta SEFAZ (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."diafechaeconect" IS 'Dia Fechamento · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 132, 'DIAFECHAECONECT', 'NUMBER', '5', 'Dia Fechamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."diapagtoeconect" IS 'Dia Pagamento · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 133, 'DIAPAGTOECONECT', 'NUMBER', '5', 'Dia Pagamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."diasem" IS 'Dia Visita · NUMBER(5) · valores: 1 -> Domingo | 2 -> Segunda | 3 -> Terça | 4 -> Quarta | 5 -> Quinta | 6 -> Sexta | 7 -> Sábado | null -> Indefinido';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 134, 'DIASEM', 'NUMBER', '5', 'Dia Visita', false, NULL, '1;2;3;4;5;6;7;null', '1 -> Domingo | 2 -> Segunda | 3 -> Terça | 4 -> Quarta | 5 -> Quinta | 6 -> Sexta | 7 -> Sábado | null -> Indefinido', false, NULL);
COMMENT ON COLUMN carga.tgfpar."diasvarpagto" IS 'Antecipação/Atraso recebimento(em dias) · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 135, 'DIASVARPAGTO', 'NUMBER', '5', 'Antecipação/Atraso recebimento(em dias)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtbaixa" IS 'Data da baixa do contribuinte (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 136, 'DTBAIXA', 'DATE', NULL, 'Data da baixa do contribuinte (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtemisnfeforn" IS 'Data de Inicio para Emissão de NFe (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 137, 'DTEMISNFEFORN', 'DATE', NULL, 'Data de Inicio para Emissão de NFe (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtiniativ" IS 'Início da Atividade do Contribuinte (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 138, 'DTINIATIV', 'DATE', NULL, 'Início da Atividade do Contribuinte (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtnasc" IS 'Data nascimento/Fundação (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 139, 'DTNASC', 'DATE', NULL, 'Data nascimento/Fundação (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtultcontato" IS 'Dt. Último contato (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 140, 'DTULTCONTATO', 'DATE', NULL, 'Dt. Último contato (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtultnegoc" IS 'Última negociação (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 141, 'DTULTNEGOC', 'DATE', NULL, 'Última negociação (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."dtultsit" IS 'Última mod. da situação cadastral (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 142, 'DTULTSIT', 'DATE', NULL, 'Última mod. da situação cadastral (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."emailcte" IS 'E-mail específico p/ envio CT-e · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 143, 'EMAILCTE', 'VARCHAR2', '255', 'E-mail específico p/ envio CT-e', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."emailnfe" IS 'E-mail p/ envio NF-e/NFS-e/CT-e · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 144, 'EMAILNFE', 'VARCHAR2', '255', 'E-mail p/ envio NF-e/NFS-e/CT-e', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."emailnfse" IS 'E-mail específico p/ envio NFS-e · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 145, 'EMAILNFSE', 'VARCHAR2', '255', 'E-mail específico p/ envio NFS-e', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."emailnotifentrega" IS 'E-mail p/ notificação de entrega · VARCHAR2(80)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 146, 'EMAILNOTIFENTREGA', 'VARCHAR2', '80', 'E-mail p/ notificação de entrega', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."enqart227" IS 'Enquadro no Art. 227. para cálculo de IPI? · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 147, 'ENQART227', 'VARCHAR2', '1', 'Enquadro no Art. 227. para cálculo de IPI?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."enviadanferedespacho" IS 'Enviar DANFE/XML por e-mail para Redespacho (Recebedor)? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 148, 'ENVIADANFEREDESPACHO', 'CHAR', '1', 'Enviar DANFE/XML por e-mail para Redespacho (Recebedor)?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."estabtransp" IS 'Estabelecimento para conversão de CFOP · CHAR(1) · valores: C -> Comercial | G -> Geradora/Distribuidora de Energia Elétrica | I -> Industrial | N -> Não contribuinte | P -> Produtor Rural | S -> Prestador de Serviço de Comunicação | T -> Prestador de Serviço de Transporte';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 149, 'ESTABTRANSP', 'CHAR', '1', 'Estabelecimento para conversão de CFOP', false, NULL, 'C;G;I;N;P;S;T', 'C -> Comercial | G -> Geradora/Distribuidora de Energia Elétrica | I -> Industrial | N -> Não contribuinte | P -> Produtor Rural | S -> Prestador de Serviço de Comunicação | T -> Prestador de Serviço de Transporte', false, NULL);
COMMENT ON COLUMN carga.tgfpar."exigcontatoentcab" IS 'Exigir Contato de Entrega no cabeçalho · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 150, 'EXIGCONTATOENTCAB', 'CHAR', '1', 'Exigir Contato de Entrega no cabeçalho', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."exigenomeparc" IS 'Usar razão social no Boleto Rápido · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 151, 'EXIGENOMEPARC', 'VARCHAR2', '1', 'Usar razão social no Boleto Rápido', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."fax" IS 'Celular/Fax · VARCHAR2(13)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 152, 'FAX', 'VARCHAR2', '13', 'Celular/Fax', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."grupoautor" IS 'Grupo de autorização · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 153, 'GRUPOAUTOR', 'VARCHAR2', '30', 'Grupo de autorização', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."grupoibscbs" IS 'Grupo IBS/CBS · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 154, 'GRUPOIBSCBS', 'NUMBER', '10', 'Grupo IBS/CBS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."grupois" IS 'Grupo IS · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 155, 'GRUPOIS', 'NUMBER', '10', 'Grupo IS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."grupopiscofins" IS 'Grupo PIS/COFINS · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 156, 'GRUPOPISCOFINS', 'NUMBER', '10', 'Grupo PIS/COFINS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."homepage" IS 'HomePage · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 157, 'HOMEPAGE', 'VARCHAR2', '255', 'HomePage', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."idestrangeiro" IS 'Identificação de Estrangeiro · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 158, 'IDESTRANGEIRO', 'VARCHAR2', '20', 'Identificação de Estrangeiro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."impagrupfin" IS 'Impedir agrupamento de boletos · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 159, 'IMPAGRUPFIN', 'CHAR', '1', 'Impedir agrupamento de boletos', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."inaplicprodepe" IS 'Parceiro elegível à inaplicabilidade do PRODEPE? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 160, 'INAPLICPRODEPE', 'CHAR', '1', 'Parceiro elegível à inaplicabilidade do PRODEPE?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."indaquisicao" IS 'Indicador de Aquisição · VARCHAR2(5) · valores: 1 -> 1-Aquisição da produção de produtor rural pessoa física ou segurado especial em geral | 2 -> 2-Aquisição da produção de produtor rural PF ou segurado especial em geral por Entidade do PAA | 3 -> 3-Aquisição da produção de produtor rural pessoa jurídica por Entidade do PAA | 4 -> 4-Aquisição de produção de produtor rural pessoa física ou segurado especial em geral | 5 -> 5-Aquisição de produção de produtor rural pessoa física ou segurado especial por entidade do PAA | 6 -> 6-Aquisição de produção de produtor rural pessoa jurídica por entidade do PAA - Produção isenta | 7 -> 7-Aquisição de produção de produtor rural pessoa física ou segurado especial para fins de exportação';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 161, 'INDAQUISICAO', 'VARCHAR2', '5', 'Indicador de Aquisição', false, NULL, '1;2;3;4;5;6;7', '1 -> 1-Aquisição da produção de produtor rural pessoa física ou segurado especial em geral | 2 -> 2-Aquisição da produção de produtor rural PF ou segurado especial em geral por Entidade do PAA | 3 -> 3-Aquisição da produção de produtor rural pessoa jurídica por Entidade do PAA | 4 -> 4-Aquisição de produção de produtor rural pessoa física ou segurado especial em geral | 5 -> 5-Aquisição de produção de produtor rural pessoa física ou segurado especial por entidade do PAA | 6 -> 6-Aquisição de produção de produtor rural pessoa jurídica por entidade do PAA - Produção isenta | 7 -> 7-Aquisição de produção de produtor rural pessoa física ou segurado especial para fins de exportação', false, NULL);
COMMENT ON COLUMN carga.tgfpar."indcomercializacao" IS 'Indicador de Comercialização · VARCHAR2(5) · valores: 1 -> Com. da Produção por Prod. Rural PJ ou Agroindústria, exceto para PAA | 2E -> Com. da Produção efetuada por Prod. Rural PF à Consumidor Final ou Prod. Rural PF | 3E -> Com. da Produção por Prod. Rural PF/Seg. Especial – Vendas a PJ (exceto PAA) ou a PF | 7 -> Com. da Produção com Isenção de Contrib. Prev., de acordo com a Lei n° 13.606/2018 | 8 -> Com. da Produção para Entidade do Programa de Aquisição de Alimentos - PAA | 8E -> Com. da Produção de PF/Seg. Especial a Entidade no PAA | 9 -> Comercialização direta da Produção no Mercado Externo | 9E -> Comercialização da Produção no Mercado Externo';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 162, 'INDCOMERCIALIZACAO', 'VARCHAR2', '5', 'Indicador de Comercialização', false, NULL, '1;2E;3E;7;8;8E;9;9E', '1 -> Com. da Produção por Prod. Rural PJ ou Agroindústria, exceto para PAA | 2E -> Com. da Produção efetuada por Prod. Rural PF à Consumidor Final ou Prod. Rural PF | 3E -> Com. da Produção por Prod. Rural PF/Seg. Especial – Vendas a PJ (exceto PAA) ou a PF | 7 -> Com. da Produção com Isenção de Contrib. Prev., de acordo com a Lei n° 13.606/2018 | 8 -> Com. da Produção para Entidade do Programa de Aquisição de Alimentos - PAA | 8E -> Com. da Produção de PF/Seg. Especial a Entidade no PAA | 9 -> Comercialização direta da Produção no Mercado Externo | 9E -> Comercialização da Produção no Mercado Externo', false, NULL);
COMMENT ON COLUMN carga.tgfpar."indcredcte" IS 'Contribuinte credenciado a emitir CTe · NUMBER(5) · valores: 0 -> Não credenciado para emissão da CT-e | 1 -> Credenciado | 2 -> Credenciado com obrigatoriedade para todas operações | 3 -> Credenciado com obrigatoriedade parcial | 4 -> A SEFAZ não fornece a informação';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 163, 'INDCREDCTE', 'NUMBER', '5', 'Contribuinte credenciado a emitir CTe', false, NULL, '0;1;2;3;4', '0 -> Não credenciado para emissão da CT-e | 1 -> Credenciado | 2 -> Credenciado com obrigatoriedade para todas operações | 3 -> Credenciado com obrigatoriedade parcial | 4 -> A SEFAZ não fornece a informação', false, NULL);
COMMENT ON COLUMN carga.tgfpar."indcrednfe" IS 'Contribuinte credenciado a emitir NF-e · NUMBER(5) · valores: 0 -> Não credenciado para emissão da NF-e | 1 -> Credenciado | 2 -> Credenciado com obrigatoriedade para todas operações | 3 -> Credenciado com obrigatoriedade parcial | 4 -> A SEFAZ não fornece a informação';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 164, 'INDCREDNFE', 'NUMBER', '5', 'Contribuinte credenciado a emitir NF-e', false, NULL, '0;1;2;3;4', '0 -> Não credenciado para emissão da NF-e | 1 -> Credenciado | 2 -> Credenciado com obrigatoriedade para todas operações | 3 -> Credenciado com obrigatoriedade parcial | 4 -> A SEFAZ não fornece a informação', false, NULL);
COMMENT ON COLUMN carga.tgfpar."indnatret" IS 'Natureza da Retenção na Fonte · VARCHAR2(2) · valores: 01 -> 01 - Retenção por Órgãos, Autarquias e Fundações Federais | 02 -> 02 - Retenção por outras Entidades Adm.Pública Federal | 03 -> 03 - Retenção por Pessoas Jurídicas de Direito Privado | 04 -> 04 - Recolhimento por Sociedade Cooperativa | 05 -> 05 - Retenção por Fabricante de Máquinas e Veículos | 99 -> 99 - Outras Retenções';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 165, 'INDNATRET', 'VARCHAR2', '2', 'Natureza da Retenção na Fonte', false, NULL, '01;02;03;04;05;99', '01 -> 01 - Retenção por Órgãos, Autarquias e Fundações Federais | 02 -> 02 - Retenção por outras Entidades Adm.Pública Federal | 03 -> 03 - Retenção por Pessoas Jurídicas de Direito Privado | 04 -> 04 - Recolhimento por Sociedade Cooperativa | 05 -> 05 - Retenção por Fabricante de Máquinas e Veículos | 99 -> 99 - Outras Retenções', false, NULL);
COMMENT ON COLUMN carga.tgfpar."indopccp" IS 'Tributação Contr.Previdenciária (Prod.Rural) · NUMBER(5) · valores: 0 -> Não se aplica | 1 -> Sobre a comercialização da produção | 2 -> Sobre a folha de pagamento';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 166, 'INDOPCCP', 'NUMBER', '5', 'Tributação Contr.Previdenciária (Prod.Rural)', false, NULL, '0;1;2', '0 -> Não se aplica | 1 -> Sobre a comercialização da produção | 2 -> Sobre a folha de pagamento', false, NULL);
COMMENT ON COLUMN carga.tgfpar."inscestadnauf" IS 'Insc. Estadual na UF · VARCHAR2(16)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 167, 'INSCESTADNAUF', 'VARCHAR2', '16', 'Insc. Estadual na UF', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."inscmun" IS 'Cad.Mun.Contribuintes · VARCHAR2(16) · origem TOTVS: A1_INSCRM/A2_INSCRM';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 168, 'INSCMUN', 'VARCHAR2', '16', 'Cad.Mun.Contribuintes', false, NULL, NULL, NULL, false, 'A1_INSCRM/A2_INSCRM');
COMMENT ON COLUMN carga.tgfpar."intervanaliscred" IS 'Intervalo p/ análise de crédito · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 169, 'INTERVANALISCRED', 'NUMBER', '10', 'Intervalo p/ análise de crédito', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."latitude" IS 'Latitude · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 170, 'LATITUDE', 'VARCHAR2', '255', 'Latitude', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."limcred" IS 'Limite de crédito · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 171, 'LIMCRED', 'FLOAT', '10,2', 'Limite de crédito', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."limcredmensal" IS 'Limite crédito mensal · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 172, 'LIMCREDMENSAL', 'FLOAT', '10,2', 'Limite crédito mensal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."longitude" IS 'Longitude · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 173, 'LONGITUDE', 'VARCHAR2', '255', 'Longitude', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."meirj" IS 'Micro empresário individual · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 174, 'MEIRJ', 'VARCHAR2', '1', 'Micro empresário individual', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."modelonfdes" IS 'Modelo da nota fiscal · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 175, 'MODELONFDES', 'VARCHAR2', '2', 'Modelo da nota fiscal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."modelonotacompra" IS 'Modelo para Importação de XML Compra · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 176, 'MODELONOTACOMPRA', 'NUMBER', '10', 'Modelo para Importação de XML Compra', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."motbloq" IS 'Motivo de Bloqueio · VARCHAR2(4000)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 177, 'MOTBLOQ', 'VARCHAR2', '4000', 'Motivo de Bloqueio', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."motnaoreterissqn" IS 'Motivo de não Retenção ISSQN · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 178, 'MOTNAORETERISSQN', 'VARCHAR2', '2', 'Motivo de não Retenção ISSQN', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."naturezaoperdes" IS 'Tipo de Negócio · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 179, 'NATUREZAOPERDES', 'VARCHAR2', '2', 'Tipo de Negócio', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."nomeage" IS 'Nome da agência · VARCHAR2(19)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 180, 'NOMEAGE', 'VARCHAR2', '19', 'Nome da agência', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."nufop" IS 'Finalidade da Operação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 181, 'NUFOP', 'NUMBER', '5', 'Finalidade da Operação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."nuversao" IS 'Versão · NUMBER(19)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 182, 'NUVERSAO', 'NUMBER', '19', 'Versão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."orgaopub" IS 'Órgão Público · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 183, 'ORGAOPUB', 'CHAR', '1', 'Órgão Público', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."orgpublnfse" IS 'Orgão público (NFS-e) · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 184, 'ORGPUBLNFSE', 'VARCHAR2', '1', 'Orgão público (NFS-e)', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."parcelameconect" IS 'Parcelamentos · VARCHAR2(32)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 185, 'PARCELAMECONECT', 'VARCHAR2', '32', 'Parcelamentos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."parcinter" IS 'Parceiro com Interdependência · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 186, 'PARCINTER', 'VARCHAR2', '1', 'Parceiro com Interdependência', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."parcsubstiss" IS 'Substituto Tributário - ISS · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 187, 'PARCSUBSTISS', 'CHAR', '1', 'Substituto Tributário - ISS', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."perccusvar" IS '% de Custo Variável · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 188, 'PERCCUSVAR', 'FLOAT', '10,2', '% de Custo Variável', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."percdescespecial" IS '% Desc. Especial · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 189, 'PERCDESCESPECIAL', 'FLOAT', '10,2', '% Desc. Especial', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."percjuro" IS '% de juro (diário) · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 190, 'PERCJURO', 'FLOAT', '10,2', '% de juro (diário)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."percmulta" IS '% de multa · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 191, 'PERCMULTA', 'FLOAT', '10,2', '% de multa', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."percredinss" IS '% a ser subtraído da Alíquota do FUNRURAL/INSS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 192, 'PERCREDINSS', 'FLOAT', '10,2', '% a ser subtraído da Alíquota do FUNRURAL/INSS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."potencialneg" IS 'Potencial de compra · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 193, 'POTENCIALNEG', 'FLOAT', '10,2', 'Potencial de compra', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."prazocontato" IS 'Prazo p/ contato · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 194, 'PRAZOCONTATO', 'NUMBER', '5', 'Prazo p/ contato', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."prazopag" IS 'Prazo médio pagamento · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 195, 'PRAZOPAG', 'NUMBER', '5', 'Prazo médio pagamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."prazoparceconect" IS 'Prazos · VARCHAR2(32)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 196, 'PRAZOPARCECONECT', 'VARCHAR2', '32', 'Prazos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."predutorgov" IS '% Redução Alíquota (Gov.) · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 197, 'PREDUTORGOV', 'FLOAT', '10,2', '% Redução Alíquota (Gov.)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."professor" IS 'Professor · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 198, 'PROFESSOR', 'VARCHAR2', '1', 'Professor', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."provacresc" IS 'Provisão acréscimo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 199, 'PROVACRESC', 'FLOAT', '10,2', 'Provisão acréscimo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."provacresccac" IS 'Provisão do carrinho · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 200, 'PROVACRESCCAC', 'FLOAT', '10,2', 'Provisão do carrinho', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."qtdmaxpedcpa" IS 'Qtd máx itens por pedido · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 201, 'QTDMAXPEDCPA', 'NUMBER', '10', 'Qtd máx itens por pedido', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."qtdmaxtitvencidos" IS 'Qtd. máx. de títulos vencidos · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 202, 'QTDMAXTITVENCIDOS', 'NUMBER', '5', 'Qtd. máx. de títulos vencidos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."ramal" IS 'Ramal · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 203, 'RAMAL', 'NUMBER', '5', 'Ramal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."rede" IS 'Nome da Rede na operação com TEF · VARCHAR2(15)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 204, 'REDE', 'VARCHAR2', '15', 'Nome da Rede na operação com TEF', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."regapur" IS 'Regime de apuração · VARCHAR2(50)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 205, 'REGAPUR', 'VARCHAR2', '50', 'Regime de apuração', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."regimeesptribiss" IS 'Regime esp. tributação ISS (NFS-e) · VARCHAR2(1) · valores: 0 -> 0 - Nenhum | 1 -> 1 - Ato Cooperado (Cooperativa) | 2 -> 2 - Estimativa | 3 -> 3 - Microempresa Municipal | 4 -> 4 - Notário ou Registrador | 5 -> 5 - Profissional Autônomo | 6 -> 6 - Sociedade de Profissionais | 9 -> 9 - Outros';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 206, 'REGIMEESPTRIBISS', 'VARCHAR2', '1', 'Regime esp. tributação ISS (NFS-e)', false, NULL, '0;1;2;3;4;5;6;9', '0 -> 0 - Nenhum | 1 -> 1 - Ato Cooperado (Cooperativa) | 2 -> 2 - Estimativa | 3 -> 3 - Microempresa Municipal | 4 -> 4 - Notário ou Registrador | 5 -> 5 - Profissional Autônomo | 6 -> 6 - Sociedade de Profissionais | 9 -> 9 - Outros', false, NULL);
COMMENT ON COLUMN carga.tgfpar."registroans" IS 'Registro ANS · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 207, 'REGISTROANS', 'VARCHAR2', '6', 'Registro ANS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."saldodisp" IS 'Saldo Disponível · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 208, 'SALDODISP', 'FLOAT', '10,2', 'Saldo Disponível', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."saldodispcac" IS 'Saldo disponivel do carrinho · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 209, 'SALDODISPCAC', 'FLOAT', '10,2', 'Saldo disponivel do carrinho', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."selecionado" IS 'Seleção · VARCHAR2(1) · valores: G -> G | P -> P | R -> R';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 210, 'SELECIONADO', 'VARCHAR2', '1', 'Seleção', false, NULL, 'G;P;R', 'G -> G | P -> P | R -> R', false, NULL);
COMMENT ON COLUMN carga.tgfpar."senhaeconect" IS 'Senha · VARCHAR2(32)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 211, 'SENHAECONECT', 'VARCHAR2', '32', 'Senha', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."serienfdes" IS 'Série da Nota Fiscal · VARCHAR2(4)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 212, 'SERIENFDES', 'VARCHAR2', '4', 'Série da Nota Fiscal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."sexo" IS 'Sexo · VARCHAR2(1) · valores: F -> Feminino | M -> Masculino';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 213, 'SEXO', 'VARCHAR2', '1', 'Sexo', false, NULL, 'F;M', 'F -> Feminino | M -> Masculino', false, NULL);
COMMENT ON COLUMN carga.tgfpar."sitcadrf" IS 'Situação Cadastral ReceitaWS · NUMBER(5) · valores: 0 -> Não Habilitado | 1 -> Habilitado';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 214, 'SITCADRF', 'NUMBER', '5', 'Situação Cadastral ReceitaWS', false, NULL, '0;1', '0 -> Não Habilitado | 1 -> Habilitado', false, NULL);
COMMENT ON COLUMN carga.tgfpar."sitcadsefaz" IS 'Situação Cadastral SEFAZ · NUMBER(5) · valores: 0 -> Não Habilitado | 1 -> Habilitado';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 215, 'SITCADSEFAZ', 'NUMBER', '5', 'Situação Cadastral SEFAZ', false, NULL, '0;1', '0 -> Não Habilitado | 1 -> Habilitado', false, NULL);
COMMENT ON COLUMN carga.tgfpar."sitespecialresp" IS 'Situação Especial de Responsabilidade · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 216, 'SITESPECIALRESP', 'VARCHAR2', '2', 'Situação Especial de Responsabilidade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."situacao" IS 'Situação · VARCHAR2(1) · default B · valores: B -> Bom | E -> Excelente | O -> Ótimo | P -> Péssimo | R -> Regular';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 217, 'SITUACAO', 'VARCHAR2', '1', 'Situação', false, 'B', 'B;E;O;P;R', 'B -> Bom | E -> Excelente | O -> Ótimo | P -> Péssimo | R -> Regular', false, NULL);
COMMENT ON COLUMN carga.tgfpar."termacord" IS 'Tem Termo de Acordo p/ CT-e? · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 218, 'TERMACORD', 'CHAR', '1', 'Tem Termo de Acordo p/ CT-e?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timainvestir" IS 'Investimento · NUMBER(12,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 219, 'TIMAINVESTIR', 'NUMBER', '12,2', 'Investimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timbairrocompra" IS 'Bairro da Compra · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 220, 'TIMBAIRROCOMPRA', 'NUMBER', '10', 'Bairro da Compra', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timcartorio" IS 'Cartório · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 221, 'TIMCARTORIO', 'NUMBER', '10', 'Cartório', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timcartregimebensv" IS 'Regime de Casamento · VARCHAR2(3) · valores: CPB -> Comunhão parcial de bens | CUB -> Comunhão universal de bens | OU -> Outros | PFA -> Participação final nos aquestos | STB -> Separação total de bens';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 222, 'TIMCARTREGIMEBENSV', 'VARCHAR2', '3', 'Regime de Casamento', false, NULL, 'CPB;CUB;OU;PFA;STB', 'CPB -> Comunhão parcial de bens | CUB -> Comunhão universal de bens | OU -> Outros | PFA -> Participação final nos aquestos | STB -> Separação total de bens', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timcomprador" IS 'Comprador · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 223, 'TIMCOMPRADOR', 'CHAR', '1', 'Comprador', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timcorrespbancario" IS 'Corr. Bancário · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 224, 'TIMCORRESPBANCARIO', 'CHAR', '1', 'Corr. Bancário', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timcorretor" IS 'Corretor · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 225, 'TIMCORRETOR', 'CHAR', '1', 'Corretor', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timdataci" IS 'Dt. Cart. Identidade (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 226, 'TIMDATACI', 'DATE', NULL, 'Dt. Cart. Identidade (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timestadocivil" IS 'Estado Civil · CHAR(2) · default NI · valores: CA -> Casado(a) | DE -> Desquitado(a) | DI -> Divorciado(a) | NI -> Não Informado | OU -> Outros(as) | SJ -> Sep. Judicialmente | SO -> Solteiro(a) | UE -> União Estável | VI -> Viuvo(a)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 227, 'TIMESTADOCIVIL', 'CHAR', '2', 'Estado Civil', false, 'NI', 'CA;DE;DI;NI;OU;SJ;SO;UE;VI', 'CA -> Casado(a) | DE -> Desquitado(a) | DI -> Divorciado(a) | NI -> Não Informado | OU -> Outros(as) | SJ -> Sep. Judicialmente | SO -> Solteiro(a) | UE -> União Estável | VI -> Viuvo(a)', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timfaixasalarial" IS 'Faixa Salarial · VARCHAR2(10) · default NI · valores: AC20 -> Acima de 20 Salários Mínimos | AT01 -> Até 01 Salário Mínimo | AT02A03 -> De 02 a 03 Salários Mínimos | AT05A10 -> De 05 a 10 Salários Mínimos | AT10A20 -> De 10 a 20 Salários Mínimos | NI -> Não informado';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 228, 'TIMFAIXASALARIAL', 'VARCHAR2', '10', 'Faixa Salarial', false, 'NI', 'AC20;AT01;AT02A03;AT05A10;AT10A20;NI', 'AC20 -> Acima de 20 Salários Mínimos | AT01 -> Até 01 Salário Mínimo | AT02A03 -> De 02 a 03 Salários Mínimos | AT05A10 -> De 05 a 10 Salários Mínimos | AT10A20 -> De 10 a 20 Salários Mínimos | NI -> Não informado', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timfiador" IS 'Fiador · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 229, 'TIMFIADOR', 'CHAR', '1', 'Fiador', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timinquilino" IS 'Inquilino · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 230, 'TIMINQUILINO', 'CHAR', '1', 'Inquilino', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timmae" IS 'Mãe · VARCHAR2(50)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 231, 'TIMMAE', 'VARCHAR2', '50', 'Mãe', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timnacionalidad" IS 'Nacionalidade · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 232, 'TIMNACIONALIDAD', 'NUMBER', '10', 'Nacionalidade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timorgao" IS 'Orgão · VARCHAR2(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 233, 'TIMORGAO', 'VARCHAR2', '10', 'Orgão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timouttels" IS 'Outras Informações de Contato · VARCHAR2(400)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 234, 'TIMOUTTELS', 'VARCHAR2', '400', 'Outras Informações de Contato', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timpai" IS 'Pai · VARCHAR2(50)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 235, 'TIMPAI', 'VARCHAR2', '50', 'Pai', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timprofissao" IS 'Prof. / Ramo Atividade · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 236, 'TIMPROFISSAO', 'NUMBER', '10', 'Prof. / Ramo Atividade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timproprieta" IS 'Proprietário · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 237, 'TIMPROPRIETA', 'CHAR', '1', 'Proprietário', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timpropvenda" IS 'Prop. Venda · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 238, 'TIMPROPVENDA', 'CHAR', '1', 'Prop. Venda', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timquercomprar" IS 'Quer Comprar · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 239, 'TIMQUERCOMPRAR', 'CHAR', '1', 'Quer Comprar', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."timreferencia01" IS 'Referência 01 · VARCHAR2(40)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 240, 'TIMREFERENCIA01', 'VARCHAR2', '40', 'Referência 01', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timreferencia02" IS 'Referência 02 · VARCHAR2(40)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 241, 'TIMREFERENCIA02', 'VARCHAR2', '40', 'Referência 02', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timsenhadesc" IS 'Conf. Senha · VARCHAR2(8) · default --';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 242, 'TIMSENHADESC', 'VARCHAR2', '8', 'Conf. Senha', false, '--', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timsenhasite" IS 'Senha do Site · VARCHAR2(8) · default --';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 243, 'TIMSENHASITE', 'VARCHAR2', '8', 'Senha do Site', false, '--', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timtelefone01" IS 'Telefone 01 · VARCHAR2(40)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 244, 'TIMTELEFONE01', 'VARCHAR2', '40', 'Telefone 01', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timtelefone02" IS 'Telefone 02 · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 245, 'TIMTELEFONE02', 'VARCHAR2', '30', 'Telefone 02', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."timtipomoradia" IS 'Tipo de Moradia · CHAR(2) · valores: AL -> Alugada | FI -> Financiada | NI -> Não Informada | OU -> Outros | PR -> Própria | SR -> Sem Resposta';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 246, 'TIMTIPOMORADIA', 'CHAR', '2', 'Tipo de Moradia', false, NULL, 'AL;FI;NI;OU;PR;SR', 'AL -> Alugada | FI -> Financiada | NI -> Não Informada | OU -> Outros | PR -> Própria | SR -> Sem Resposta', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tipclienteservcom" IS 'Tipo Cliente de Serviços de Comunicação · NUMBER(5) · valores: 1 -> 01 - Comercial | 2 -> 02 - Industrial | 3 -> 03 - Residencial/Pessoa Física | 4 -> 04 - Produtor Rural | 5 -> 05 - Órgão da administração..., nos termos do Convênio ICMS 107/95 | 6 -> 06 - Prestador de serviço de telecomunicação..., nos termos do Convênio ICMS 17/13 | 7 -> 07 - Missões Diplomáticas, Repartições Consulares..., nos termos do Convênio ICMS 158/94 | 8 -> 08 - Igrejas e Templos de qualquer natureza | 99 -> 99 - Outros não especificados anteriormente';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 247, 'TIPCLIENTESERVCOM', 'NUMBER', '5', 'Tipo Cliente de Serviços de Comunicação', false, NULL, '1;2;3;4;5;6;7;8;99', '1 -> 01 - Comercial | 2 -> 02 - Industrial | 3 -> 03 - Residencial/Pessoa Física | 4 -> 04 - Produtor Rural | 5 -> 05 - Órgão da administração..., nos termos do Convênio ICMS 107/95 | 6 -> 06 - Prestador de serviço de telecomunicação..., nos termos do Convênio ICMS 17/13 | 7 -> 07 - Missões Diplomáticas, Repartições Consulares..., nos termos do Convênio ICMS 158/94 | 8 -> 08 - Igrejas e Templos de qualquer natureza | 99 -> 99 - Outros não especificados anteriormente', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tipgerbolcent" IS 'Geração de boleto nas centrais · CHAR(1) · valores: A -> Imprimir e Enviar e-mail | E -> Enviar e-mail | I -> Imprimir';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 248, 'TIPGERBOLCENT', 'CHAR', '1', 'Geração de boleto nas centrais', false, NULL, 'A;E;I', 'A -> Imprimir e Enviar e-mail | E -> Enviar e-mail | I -> Imprimir', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tipjuro" IS 'Tipo de juro · CHAR(1) · valores: C -> Composto | S -> Simples';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 249, 'TIPJURO', 'CHAR', '1', 'Tipo de juro', false, NULL, 'C;S', 'C -> Composto | S -> Simples', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tiplotacao" IS 'Tipo de Lotação · NUMBER(5) · valores: 2 -> Obra de Construção Civil - Empreitada Parcial ou Subempreitada | 3 -> PF Tomadora de Serviços prestados mediante cessão de MOB, exceto contratante de cooperativa | 4 -> PJ Tomadora de Serv prest mediante cessão de MOB, exceto contratante de cooperativa, lei 8.212/1991 | 5 -> PJ Tomadora Serv prest por cooperados intermédio cooperativa de trab, exceto ent beneficente/isenta | 6 -> Entidade beneficente/isenta Tom de Serv prest por cooperados por intermédio de cooperativa de trab | 7 -> PF tomadora de Serv prest por Cooperados por intermédio de Cooperativa de Trabalho | 8 -> Operador Portuário tomador de serviços de trabalhadores avulsos | 9 -> Contratante de trabalhadores avulsos não portuários por intermédio de Sindicato';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 250, 'TIPLOTACAO', 'NUMBER', '5', 'Tipo de Lotação', false, NULL, '2;3;4;5;6;7;8;9', '2 -> Obra de Construção Civil - Empreitada Parcial ou Subempreitada | 3 -> PF Tomadora de Serviços prestados mediante cessão de MOB, exceto contratante de cooperativa | 4 -> PJ Tomadora de Serv prest mediante cessão de MOB, exceto contratante de cooperativa, lei 8.212/1991 | 5 -> PJ Tomadora Serv prest por cooperados intermédio cooperativa de trab, exceto ent beneficente/isenta | 6 -> Entidade beneficente/isenta Tom de Serv prest por cooperados por intermédio de cooperativa de trab | 7 -> PF tomadora de Serv prest por Cooperados por intermédio de Cooperativa de Trabalho | 8 -> Operador Portuário tomador de serviços de trabalhadores avulsos | 9 -> Contratante de trabalhadores avulsos não portuários por intermédio de Sindicato', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tipoimunidadeiss" IS 'Tipo de Imunidade ISS · NUMBER(1) · valores: 0 -> 0 - Imunidade (tipo não informado na nota de origem) | 1 -> 1 - Patrimônio, renda ou serviços entre entes (Art. 150, VI, a) | 2 -> 2 - Templos de qualquer culto (Art. 150, VI, b) | 3 -> 3 - Partidos políticos, sindicatos e inst. sem fins lucrativos (Art. 150, VI, c) | 4 -> 4 - Livros, jornais, periódicos e papel destinado à impressão (Art. 150, VI, d) | 5 -> 5 - Fonogramas e videofonogramas musicais brasileiros (Art. 150, VI, e)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 251, 'TIPOIMUNIDADEISS', 'NUMBER', '1', 'Tipo de Imunidade ISS', false, NULL, '0;1;2;3;4;5', '0 -> 0 - Imunidade (tipo não informado na nota de origem) | 1 -> 1 - Patrimônio, renda ou serviços entre entes (Art. 150, VI, a) | 2 -> 2 - Templos de qualquer culto (Art. 150, VI, b) | 3 -> 3 - Partidos políticos, sindicatos e inst. sem fins lucrativos (Art. 150, VI, c) | 4 -> 4 - Livros, jornais, periódicos e papel destinado à impressão (Art. 150, VI, d) | 5 -> 5 - Fonogramas e videofonogramas musicais brasileiros (Art. 150, VI, e)', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tiptransp" IS 'Tipo de Transportador · VARCHAR2(1) · valores: 1 -> ETC | 2 -> TAC | 3 -> CTC';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 252, 'TIPTRANSP', 'VARCHAR2', '1', 'Tipo de Transportador', false, NULL, '1;2;3', '1 -> ETC | 2 -> TAC | 3 -> CTC', false, NULL);
COMMENT ON COLUMN carga.tgfpar."tolerinadimp" IS 'Tolerância p/ inadimplência · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 253, 'TOLERINADIMP', 'NUMBER', '5', 'Tolerância p/ inadimplência', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."tpcompragov" IS 'Tipo de Ente Governamental · VARCHAR2(5) · valores: 1 -> União | 2 -> Estado | 3 -> DF | 4 -> Município | 5 -> Consórcio Público | 6 -> Comitê Gestor do IBS';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 254, 'TPCOMPRAGOV', 'VARCHAR2', '5', 'Tipo de Ente Governamental', false, NULL, '1;2;3;4;5;6', '1 -> União | 2 -> Estado | 3 -> DF | 4 -> Município | 5 -> Consórcio Público | 6 -> Comitê Gestor do IBS', false, NULL);
COMMENT ON COLUMN carga.tgfpar."transppropria" IS 'Transportadora própria · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 255, 'TRANSPPROPRIA', 'CHAR', '1', 'Transportadora própria', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."truncparcela" IS 'Truncar valores no parcelamento · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 256, 'TRUNCPARCELA', 'CHAR', '1', 'Truncar valores no parcelamento', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."unidimport" IS 'Unidade para considerar na importação · NUMBER(5) · valores: 1 -> Unidade Comercial | 2 -> Unidade Tributável';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 257, 'UNIDIMPORT', 'NUMBER', '5', 'Unidade para considerar na importação', false, NULL, '1;2', '1 -> Unidade Comercial | 2 -> Unidade Tributável', false, NULL);
COMMENT ON COLUMN carga.tgfpar."usuario" IS 'Usuário · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 258, 'USUARIO', 'VARCHAR2', '1', 'Usuário', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."utilizanucadparc" IS 'Utilizar código de identificação do consumidor ou assinante? · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 259, 'UTILIZANUCADPARC', 'VARCHAR2', '1', 'Utilizar código de identificação do consumidor ou assinante?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."valdescgrdcar" IS 'Validar Desc. Grande Carga? · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 260, 'VALDESCGRDCAR', 'VARCHAR2', '1', 'Validar Desc. Grande Carga?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."vendamin" IS 'Venda Mínima · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 261, 'VENDAMIN', 'FLOAT', '10,2', 'Venda Mínima', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."vlrliqitemnfce" IS 'Considera valor líquido do item na NFC-e (geração do XML e imp.Danfe) · VARCHAR2(1) · valores: E -> Conforme empresa | N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 262, 'VLRLIQITEMNFCE', 'VARCHAR2', '1', 'Considera valor líquido do item na NFC-e (geração do XML e imp.Danfe)', false, NULL, 'E;N;S', 'E -> Conforme empresa | N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."vlrliqitemnfe" IS 'Considera valor líquido do item na NF-e (geração do XML e imp.Danfe) · VARCHAR2(1) · valores: E -> Conforme empresa | N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 263, 'VLRLIQITEMNFE', 'VARCHAR2', '1', 'Considera valor líquido do item na NF-e (geração do XML e imp.Danfe)', false, NULL, 'E;N;S', 'E -> Conforme empresa | N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."vlrminpedcpa" IS 'Vlr mín por pedido · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 264, 'VLRMINPEDCPA', 'FLOAT', '10,2', 'Vlr mín por pedido', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codbaientrega" IS 'Bairro p/ entrega · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 265, 'CPL_CODBAIENTREGA', 'NUMBER', '10', 'Bairro p/ entrega', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codbaireceb" IS 'Bairro p/ recebimento · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 266, 'CPL_CODBAIRECEB', 'NUMBER', '10', 'Bairro p/ recebimento', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codbaitrab" IS 'Bairro do trabalho · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 267, 'CPL_CODBAITRAB', 'NUMBER', '10', 'Bairro do trabalho', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codcidentrega" IS 'Cód. Cidade Entrega · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 268, 'CPL_CODCIDENTREGA', 'NUMBER', '10', 'Cód. Cidade Entrega', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codcidreceb" IS 'Cód. Cidade Recebimento · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 269, 'CPL_CODCIDRECEB', 'NUMBER', '10', 'Cód. Cidade Recebimento', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codcidtrab" IS 'Cód. Cidade Trabalho · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 270, 'CPL_CODCIDTRAB', 'NUMBER', '10', 'Cód. Cidade Trabalho', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codendentrega" IS 'Endereço p/ entrega · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 271, 'CPL_CODENDENTREGA', 'NUMBER', '10', 'Endereço p/ entrega', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codendreceb" IS 'Endereço p/ recebimento · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 272, 'CPL_CODENDRECEB', 'NUMBER', '10', 'Endereço p/ recebimento', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codendtrab" IS 'Endereço do trabalho · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 273, 'CPL_CODENDTRAB', 'NUMBER', '10', 'Endereço do trabalho', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codmoedalim" IS 'Moeda para limite · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 274, 'CPL_CODMOEDALIM', 'NUMBER', '5', 'Moeda para limite', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codparc" IS 'Cód. Parceiro · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 275, 'CPL_CODPARC', 'NUMBER', '10', 'Cód. Parceiro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codparctransp" IS 'Cód. Parceiro Transportadora preferencial · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 276, 'CPL_CODPARCTRANSP', 'NUMBER', '10', 'Cód. Parceiro Transportadora preferencial', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_exigepedido" IS 'Exige pedido na OS · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 277, 'CPL_EXIGEPEDIDO', 'VARCHAR2', '1', 'Exige pedido na OS', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_gerarfrete" IS 'Gerar Conhec.Transp. · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 278, 'CPL_GERARFRETE', 'VARCHAR2', '1', 'Gerar Conhec.Transp.', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_isentotaxaminboleta" IS 'Isento taxa boleto · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 279, 'CPL_ISENTOTAXAMINBOLETA', 'VARCHAR2', '1', 'Isento taxa boleto', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_limcredautom" IS 'Efetiva Lim.Créd.Calc.automaticamente? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 280, 'CPL_LIMCREDAUTOM', 'VARCHAR2', '1', 'Efetiva Lim.Créd.Calc.automaticamente?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_nacionalidade" IS 'Nacionalidade do parceiro · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 281, 'CPL_NACIONALIDADE', 'NUMBER', '5', 'Nacionalidade do parceiro', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_seqentrega" IS 'Sequência de entrega · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 282, 'CPL_SEQENTREGA', 'NUMBER', '5', 'Sequência de entrega', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_sitcadsuframa" IS 'Situação Cadastral SUFRAMA · CHAR(1) · default 0 · valores: 0 -> Não Validado | 1 -> Bloqueada | 2 -> Habilitada | 3 -> Não encontrada';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 283, 'CPL_SITCADSUFRAMA', 'CHAR', '1', 'Situação Cadastral SUFRAMA', false, '0', '0;1;2;3', '0 -> Não Validado | 1 -> Bloqueada | 2 -> Habilitada | 3 -> Não encontrada', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_sugtipnegentr" IS 'Sugestão Entrada/Cotação · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 284, 'CPL_SUGTIPNEGENTR', 'NUMBER', '5', 'Sugestão Entrada/Cotação', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_sugtipnegsaid" IS 'Sugestão Saída · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 285, 'CPL_SUGTIPNEGSAID', 'NUMBER', '5', 'Sugestão Saída', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_usasaidafatper" IS 'Usa no Fat. por Período? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 286, 'CPL_USASAIDAFATPER', 'VARCHAR2', '1', 'Usa no Fat. por Período?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_categoriacnh" IS 'Categoria da CNH · VARCHAR2(4)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 287, 'CPL_CATEGORIACNH', 'VARCHAR2', '4', 'Categoria da CNH', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_cepreceb" IS 'CEP p/ recebimento · VARCHAR2(8)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 288, 'CPL_CEPRECEB', 'VARCHAR2', '8', 'CEP p/ recebimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_ceptrab" IS 'CEP do trabalho · VARCHAR2(8)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 289, 'CPL_CEPTRAB', 'VARCHAR2', '8', 'CEP do trabalho', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codcred" IS 'Fórm.p/Cálculo Lim.Crédito · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 290, 'CPL_CODCRED', 'NUMBER', '10', 'Fórm.p/Cálculo Lim.Crédito', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codindnif" IS 'Indicativo do NIF · NUMBER(5) · valores: 1 -> 1 - Beneficiário com NIF | 2 -> 2 - Beneficiário dispensado do NIF | 3 -> 3 - País não exige NIF';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 291, 'CPL_CODINDNIF', 'NUMBER', '5', 'Indicativo do NIF', false, NULL, '1;2;3', '1 -> 1 - Beneficiário com NIF | 2 -> 2 - Beneficiário dispensado do NIF | 3 -> 3 - País não exige NIF', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codmoedarenda" IS 'Moeda p/ renda · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 292, 'CPL_CODMOEDARENDA', 'NUMBER', '5', 'Moeda p/ renda', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codsuframa" IS 'Código SUFRAMA · VARCHAR2(11)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 293, 'CPL_CODSUFRAMA', 'VARCHAR2', '11', 'Código SUFRAMA', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codtabcot" IS 'Tabela p/ usar módulo cotação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 294, 'CPL_CODTABCOT', 'NUMBER', '5', 'Tabela p/ usar módulo cotação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codusu" IS 'Cód. Usuário · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 295, 'CPL_CODUSU', 'NUMBER', '5', 'Cód. Usuário', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_codvolfat" IS 'CODVOLFAT · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 296, 'CPL_CODVOLFAT', 'VARCHAR2', '6', 'CODVOLFAT', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_complentrega" IS 'Complemento entrega · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 297, 'CPL_COMPLENTREGA', 'VARCHAR2', '30', 'Complemento entrega', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_complreceb" IS 'Complemento recebimento · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 298, 'CPL_COMPLRECEB', 'VARCHAR2', '30', 'Complemento recebimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_compltrab" IS 'Complemento trabalho · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 299, 'CPL_COMPLTRAB', 'VARCHAR2', '30', 'Complemento trabalho', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_conjuge" IS 'Cônjuge · VARCHAR2(36)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 300, 'CPL_CONJUGE', 'VARCHAR2', '36', 'Cônjuge', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_crea" IS 'Número CREA · VARCHAR2(12)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 301, 'CPL_CREA', 'VARCHAR2', '12', 'Número CREA', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_dhcadsuframa" IS 'Data/Hora da Última Consulta SUFRAMA (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 302, 'CPL_DHCADSUFRAMA', 'DATE', NULL, 'Data/Hora da Última Consulta SUFRAMA (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_diapag" IS 'Dia para pagamento · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 303, 'CPL_DIAPAG', 'NUMBER', '5', 'Dia para pagamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_diapag2" IS 'Dia 2 · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 304, 'CPL_DIAPAG2', 'NUMBER', '5', 'Dia 2', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_diapag3" IS 'Dia 3 · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 305, 'CPL_DIAPAG3', 'NUMBER', '5', 'Dia 3', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_diapag4" IS 'Dia 4 · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 306, 'CPL_DIAPAG4', 'NUMBER', '5', 'Dia 4', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_diapag5" IS 'Dia 5 · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 307, 'CPL_DIAPAG5', 'NUMBER', '5', 'Dia 5', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_diapag6" IS 'Dia 6 · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 308, 'CPL_DIAPAG6', 'NUMBER', '5', 'Dia 6', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_diasemanapag" IS 'Dia da semana para pagamento · NUMBER(5) · valores: 1 -> Indefinido | 2 -> Segunda-feira | 3 -> Terça-feira | 4 -> Quarta-feira | 5 -> Quinta-feira | 6 -> Sexta-feira';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 309, 'CPL_DIASEMANAPAG', 'NUMBER', '5', 'Dia da semana para pagamento', false, NULL, '1;2;3;4;5;6', '1 -> Indefinido | 2 -> Segunda-feira | 3 -> Terça-feira | 4 -> Quarta-feira | 5 -> Quinta-feira | 6 -> Sexta-feira', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_dtadm" IS 'Data de admissão (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 310, 'CPL_DTADM', 'DATE', NULL, 'Data de admissão (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_dtalter" IS 'Data de Alteração (Exemplo: 31/12/2021 23:59:59) · DATE · default SYSDATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 311, 'CPL_DTALTER', 'DATE', NULL, 'Data de Alteração (Exemplo: 31/12/2021 23:59:59)', false, 'SYSDATE', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_dtcrea" IS 'Data de Registro CREA (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 312, 'CPL_DTCREA', 'DATE', NULL, 'Data de Registro CREA (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_fatmin" IS 'Faturamento Mínimo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 313, 'CPL_FATMIN', 'FLOAT', '10,2', 'Faturamento Mínimo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_grupodescparc" IS 'Grupo Desconto Parceiro · VARCHAR2(15)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 314, 'CPL_GRUPODESCPARC', 'VARCHAR2', '15', 'Grupo Desconto Parceiro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_identificacao" IS 'Identificação do Parceiro · VARCHAR2(15)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 315, 'CPL_IDENTIFICACAO', 'VARCHAR2', '15', 'Identificação do Parceiro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_infoisenimuni" IS 'Informações sobre isenção e imunidade · NUMBER(1) · valores: 1 -> 1 - Entidade não isenta/não imune - Tributação normal | 2 -> 2 - Instituição de educação e assistência social sem fins lucrativos art 12 Lei 9532 de 10 dez 1997 | 3 -> 3 - Instituição filantrópica, recreativa, cultural, científico e assoc. civis, art 15 Lei 9.532/1997';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 316, 'CPL_INFOISENIMUNI', 'NUMBER', '1', 'Informações sobre isenção e imunidade', false, NULL, '1;2;3', '1 -> 1 - Entidade não isenta/não imune - Tributação normal | 2 -> 2 - Instituição de educação e assistência social sem fins lucrativos art 12 Lei 9532 de 10 dez 1997 | 3 -> 3 - Instituição filantrópica, recreativa, cultural, científico e assoc. civis, art 15 Lei 9.532/1997', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_latitudeentrega" IS 'Latitude p/ entrega · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 317, 'CPL_LATITUDEENTREGA', 'VARCHAR2', '255', 'Latitude p/ entrega', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_localtrab" IS 'Local de trabalho · VARCHAR2(36)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 318, 'CPL_LOCALTRAB', 'VARCHAR2', '36', 'Local de trabalho', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_logistica" IS 'Logística · VARCHAR2(250)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 319, 'CPL_LOGISTICA', 'VARCHAR2', '250', 'Logística', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_longitudeentrega" IS 'Longitude p/ entrega · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 320, 'CPL_LONGITUDEENTREGA', 'VARCHAR2', '255', 'Longitude p/ entrega', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_mae" IS 'Mãe · VARCHAR2(36)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 321, 'CPL_MAE', 'VARCHAR2', '36', 'Mãe', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_multhoraextra" IS 'Mult. por Hora Extra · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 322, 'CPL_MULTHORAEXTRA', 'FLOAT', '10,2', 'Mult. por Hora Extra', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_naturalidade" IS 'Naturalidade · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 323, 'CPL_NATURALIDADE', 'NUMBER', '5', 'Naturalidade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_nrocnh" IS 'Número da CNH · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 324, 'CPL_NROCNH', 'VARCHAR2', '20', 'Número da CNH', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_numindnif" IS 'Nro. do NIF – Número de Identificação Fiscal · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 325, 'CPL_NUMINDNIF', 'VARCHAR2', '30', 'Nro. do NIF – Número de Identificação Fiscal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_numreceb" IS 'Número recebimento · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 326, 'CPL_NUMRECEB', 'VARCHAR2', '6', 'Número recebimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_numtrab" IS 'Número trabalho · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 327, 'CPL_NUMTRAB', 'VARCHAR2', '6', 'Número trabalho', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_pai" IS 'Pai · VARCHAR2(36)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 328, 'CPL_PAI', 'VARCHAR2', '36', 'Pai', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_placaveiculo" IS 'Placa do veículo · VARCHAR2(8)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 329, 'CPL_PLACAVEICULO', 'VARCHAR2', '8', 'Placa do veículo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_ramal" IS 'Ramal · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 330, 'CPL_RAMAL', 'NUMBER', '5', 'Ramal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_rendamensal" IS 'Renda mensal · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 331, 'CPL_RENDAMENSAL', 'FLOAT', '10,2', 'Renda mensal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_semrepredagro" IS 'Desconsidera desoneração p/uso agropecuário (NF-e terceiros) · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 332, 'CPL_SEMREPREDAGRO', 'VARCHAR2', '1', 'Desconsidera desoneração p/uso agropecuário (NF-e terceiros)', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_seqvisita" IS 'Sequência de visita · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 333, 'CPL_SEQVISITA', 'NUMBER', '10', 'Sequência de visita', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_teltrab" IS 'Telefone do trabalho · VARCHAR2(13)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 334, 'CPL_TELTRAB', 'VARCHAR2', '13', 'Telefone do trabalho', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_temporesid" IS 'Data ocupação residência (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 335, 'CPL_TEMPORESID', 'DATE', NULL, 'Data ocupação residência (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_temsuframapiscof" IS 'Possui Suframa para PIS/COFINS · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 336, 'CPL_TEMSUFRAMAPISCOF', 'CHAR', '1', 'Possui Suframa para PIS/COFINS', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_tipmoradia" IS 'Tipo imóvel/moradia · VARCHAR2(1) · valores: A -> Alugado | F -> Financiado | O -> Outros com despesa | P -> Próprio | S -> Outros sem despesa';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 337, 'CPL_TIPMORADIA', 'VARCHAR2', '1', 'Tipo imóvel/moradia', false, NULL, 'A;F;O;P;S', 'A -> Alugado | F -> Financiado | O -> Outros com despesa | P -> Próprio | S -> Outros sem despesa', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_tpfontepag" IS 'Tipo Relação fonte pagadora · NUMBER(5) · valores: 500 -> 500 - Matriz da beneficiária no exterior | 510 -> 510 - Filial, sucursal ou agência de beneficiária no exterior | 520 -> 520 - Controlada ou Coligada da beneficiária no exterior, Lei no 6.404, de 15 de dezembro de 1976 | 530 -> 530 - Controladora ou Coligada da beneficiária no exterior, Lei no 6.404, de 1976 | 540 -> 540 - Sob controle societário/admin. comum ou ao menos 10% capital de cada, pertencer a mesma PF/PJ | 550 -> 550 - Particip. soc. capital de 3ªPJ, soma como controladoras ou coligadas da Lei no 6.404, de 1976 | 560 -> 560 - Contrato exclusividade agente, distrib ou concessionário nas op. bens, serviços e direitos | 570 -> 570 - Acordo de atuação conjunta | 900 -> 900 - Não há relação entre a fonte pagadora e a beneficiária no exterior';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 338, 'CPL_TPFONTEPAG', 'NUMBER', '5', 'Tipo Relação fonte pagadora', false, NULL, '500;510;520;530;540;550;560;570;900', '500 -> 500 - Matriz da beneficiária no exterior | 510 -> 510 - Filial, sucursal ou agência de beneficiária no exterior | 520 -> 520 - Controlada ou Coligada da beneficiária no exterior, Lei no 6.404, de 15 de dezembro de 1976 | 530 -> 530 - Controladora ou Coligada da beneficiária no exterior, Lei no 6.404, de 1976 | 540 -> 540 - Sob controle societário/admin. comum ou ao menos 10% capital de cada, pertencer a mesma PF/PJ | 550 -> 550 - Particip. soc. capital de 3ªPJ, soma como controladoras ou coligadas da Lei no 6.404, de 1976 | 560 -> 560 - Contrato exclusividade agente, distrib ou concessionário nas op. bens, serviços e direitos | 570 -> 570 - Acordo de atuação conjunta | 900 -> 900 - Não há relação entre a fonte pagadora e a beneficiária no exterior', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_tpirrfext" IS 'Tributação IRRF - Exterior REINF · NUMBER(5) · valores: 40 -> 40 - Não retenção do IRRF - isenção estabelecida em convênio | 41 -> 41 - Não retenção do IRRF - isenção prevista em lei interna | 42 -> 42 - Não retenção do IRRF - alíquota zero prevista em lei interna | 43 -> 43 - Não retenção do IRRF - pagamento antecipado do imposto | 44 -> 44 - Não retenção do IRRF - medida Judicial | 50 -> 50 - Não retenção do IRRF - outras hipóteses';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 339, 'CPL_TPIRRFEXT', 'NUMBER', '5', 'Tributação IRRF - Exterior REINF', false, NULL, '40;41;42;43;44;50', '40 -> 40 - Não retenção do IRRF - isenção estabelecida em convênio | 41 -> 41 - Não retenção do IRRF - isenção prevista em lei interna | 42 -> 42 - Não retenção do IRRF - alíquota zero prevista em lei interna | 43 -> 43 - Não retenção do IRRF - pagamento antecipado do imposto | 44 -> 44 - Não retenção do IRRF - medida Judicial | 50 -> 50 - Não retenção do IRRF - outras hipóteses', false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_ufcrea" IS 'UF CREA expedidor · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 340, 'CPL_UFCREA', 'VARCHAR2', '2', 'UF CREA expedidor', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_vencimentocnh" IS 'Vencimento da CNH (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 341, 'CPL_VENCIMENTOCNH', 'DATE', NULL, 'Vencimento da CNH (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpar."cpl_viatransp" IS 'Via de transporte · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPAR', 342, 'CPL_VIATRANSP', 'VARCHAR2', '2', 'Via de transporte', false, NULL, NULL, NULL, false, NULL);

CREATE TABLE IF NOT EXISTS carga.tgfpro (
    "ad_idexterno" text,
    "codgrupoprod" text,
    "id_externo_codgrupoprod" text,
    "codvol" text,
    "descrprod" text,
    "temipicompra" text,
    "temipivenda" text,
    "unidade" text,
    "usacodbarrasqtd" text,
    "usoprod" text,
    "marca" text,
    "ncm" text,
    "referencia" text,
    "refforn" text,
    "ad_grupoicmsprod" text,
    "agrupcompminimo" text,
    "alertaestmin" text,
    "aplicasazo" text,
    "apresdetalhe" text,
    "apresform" text,
    "ap1rctego" text,
    "armazelote" text,
    "arredagrup" text,
    "ativo" text,
    "balanca" text,
    "calcdifal" text,
    "calculogiro" text,
    "cat1799spres" text,
    "codbarbalanca" text,
    "codbarcomp" text,
    "codcencus" text,
    "codexncm" text,
    "codmoeda" text,
    "codnat" text,
    "codprod" text,
    "codproj" text,
    "codusu" text,
    "confcegapeso" text,
    "confere" text,
    "controlado" text,
    "desviomax" text,
    "dimensoes" text,
    "dtalter" text,
    "dtvaldif" text,
    "enqreintegra" text,
    "estmaxqtd" text,
    "estsegqtd" text,
    "fixoagenda" text,
    "flex" text,
    "geraplaprod" text,
    "grupocofins" text,
    "grupocssl" text,
    "grupopis" text,
    "hrdobrada" text,
    "icmsgerencia" text,
    "idencorrelato" text,
    "idencosme" text,
    "impetiqconf" text,
    "implaudolote" text,
    "impordemcorte" text,
    "infpureza" text,
    "integraeconect" text,
    "listalpm" text,
    "local" text,
    "lotecompminimo" text,
    "mvaajustado" text,
    "oneroso" text,
    "padrao" text,
    "perccmtest" text,
    "perccmtfed" text,
    "perccmtimp" text,
    "perccmtmun" text,
    "perccmtnac" text,
    "percinss" text,
    "permcompprod" text,
    "pesobruto" text,
    "pesoliq" text,
    "prodfalta" text,
    "produtonfe" text,
    "promocao" text,
    "qtdnflaudosint" text,
    "rastrestoque" text,
    "recupavaria" text,
    "redbaseinss" text,
    "refmercmed" text,
    "regrawms" text,
    "remeter" text,
    "solcompra" text,
    "statusmed" text,
    "temciap" text,
    "temcomissao" text,
    "temcredpiscofinsdepr" text,
    "temicms" text,
    "teminss" text,
    "temirf" text,
    "temiss" text,
    "temmedicao" text,
    "temrastrolote" text,
    "termolabil" text,
    "tipcontest" text,
    "tipcontestwms" text,
    "tipgtinnfe" text,
    "tipocontagem" text,
    "tipokit" text,
    "usaimpagrupmin" text,
    "usalocal" text,
    "usaseriesepwms" text,
    "usastatuslote" text,
    "utilizawms" text,
    "utilsmartcard" text,
    "valcapm3" text,
    "valcbglobal" text,
    "acrescmax" text,
    "ad_categ" text,
    "ad_cientifico" text,
    "ad_origdeploy" text,
    "ad_pilar" text,
    "ad_referencia_completa" text,
    "ad_sigla" text,
    "ad_solicompra" text,
    "ad_solucao" text,
    "ad_tecnologia" text,
    "ad_tipgrupo" text,
    "ad_tpsku" text,
    "agrupmin" text,
    "aliqfecop" text,
    "aliqfethab" text,
    "aliqgeral" text,
    "aliqicmsintefd" text,
    "aliqimp" text,
    "aliqinternacat42" text,
    "aliqnac" text,
    "altura" text,
    "aplicacao" text,
    "apuraprodepe" text,
    "arredpreco" text,
    "atunuversao" text,
    "bloqvendafrac" text,
    "calcfunttelpro" text,
    "calcfustpro" text,
    "calrupturaestoque" text,
    "camadas" text,
    "caracteristicas" text,
    "carencia" text,
    "cientifico" text,
    "classeagt" text,
    "classetox" text,
    "classifcessaoobra" text,
    "classubtrib" text,
    "cnae" text,
    "cnpjfabricante" text,
    "codagregacao" text,
    "codanp" text,
    "codanvisa" text,
    "codareasep" text,
    "codativreintegra" text,
    "codautcodif" text,
    "codbardifgtin" text,
    "codbartribdifgtin" text,
    "codbenefnauf" text,
    "codcat" text,
    "codclastribnac" text,
    "codcomp" text,
    "codconfkit" text,
    "codcos" text,
    "codcpr" text,
    "codcprb" text,
    "codctactb" text,
    "codctactbefd" text,
    "codctactb2" text,
    "codctactb3" text,
    "codctactb4" text,
    "codenqipient" text,
    "codenqipisai" text,
    "codespecst" text,
    "codfab" text,
    "codfci" text,
    "codfiltro" text,
    "codfiltrocta" text,
    "codfiltroreq" text,
    "codformaponta" text,
    "codformprec" text,
    "codgar" text,
    "codgenero" text,
    "codgprod" text,
    "codicmsfast" text,
    "codidcnae" text,
    "codigonfcom" text,
    "codindoperprod" text,
    "codipi" text,
    "codlocalpadrao" text,
    "codlst" text,
    "codmarca" text,
    "codnatrend" text,
    "codnbs" text,
    "codpais" text,
    "codparcconsig" text,
    "codparcforn" text,
    "codpat" text,
    "codprodagrupapt" text,
    "codprodagrupaptenc" text,
    "codprodroi" text,
    "codprodsubkit" text,
    "codprodsubst" text,
    "codregmapa" text,
    "codrfa" text,
    "codservtelecom" text,
    "codtab" text,
    "codter" text,
    "codtribmuniss" text,
    "codvolcompra" text,
    "codvolfethab" text,
    "codvolkanban" text,
    "codvolpesovar" text,
    "codvolplan" text,
    "codvolres" text,
    "codvtp" text,
    "comercializacaoagri" text,
    "comger" text,
    "compldesc" text,
    "componobrig" text,
    "comvend" text,
    "concentracao" text,
    "conestorigprod" text,
    "consprodcat42" text,
    "controlmedic" text,
    "convervol" text,
    "corfontconspreco" text,
    "corfundoconspreco" text,
    "credpiscofinsaquipar" text,
    "cstipient" text,
    "cstipisai" text,
    "cultura" text,
    "deccusto" text,
    "decqtd" text,
    "decvlr" text,
    "descmax" text,
    "descmaxflex" text,
    "descproddrcst" text,
    "descranp" text,
    "descrprodnfe" text,
    "descvenconsul" text,
    "desdesccalcpis" text,
    "desviomaxtolconfsep" text,
    "desviomintolconfsep" text,
    "diasexpedicao" text,
    "dosagem" text,
    "dosagempor" text,
    "dtalteremq" text,
    "dtalteresq" text,
    "dtsubst" text,
    "endimagem" text,
    "endmodrotulo" text,
    "epocaaplic" text,
    "espessura" text,
    "estmax" text,
    "estmaxdias" text,
    "estmin" text,
    "estsegdias" text,
    "excluirconf" text,
    "exigebenefic" text,
    "exigelastrocamadas" text,
    "fabricante" text,
    "fattotal" text,
    "formulacao" text,
    "fragmentalote" text,
    "gerimpnretreinfaq" text,
    "grupodescprod" text,
    "grupoibscbs" text,
    "grupoicms" text,
    "grupoicms2" text,
    "grupois" text,
    "grupoquimico" text,
    "grupotransg" text,
    "homepage" text,
    "idenotc" text,
    "idenportaria" text,
    "identimob" text,
    "idgrade" text,
    "impetiqsepwms" text,
    "incpesobruto" text,
    "incpesoliquido" text,
    "indescala" text,
    "indespprodepe" text,
    "indtiprefbcicmsst" text,
    "integrafox" text,
    "intervalo" text,
    "largura" text,
    "lastro" text,
    "leadtime" text,
    "liscontest" text,
    "localizacao" text,
    "lotecompras" text,
    "manejoint" text,
    "marglucro" text,
    "maxmulteconect" text,
    "medaux" text,
    "modetiqsepwms" text,
    "modoaplic" text,
    "motisencaoanvisa" text,
    "motivoincexc" text,
    "multipvenda" text,
    "mvaoriginaladrcst" text,
    "mvaoriginaldrcst" text,
    "mvapadrao" text,
    "m3" text,
    "natefdcontm410m810" text,
    "naturezaoperdes" text,
    "nometab" text,
    "notifconf" text,
    "nprocsuframa" text,
    "nroprocesso" text,
    "numitemrea" text,
    "nurfe" text,
    "nuversao" text,
    "obraconstcivil" text,
    "obsetiqueta" text,
    "obtstantmedent" text,
    "opeexpfethab" text,
    "opeintestfethab" text,
    "opeintfethab" text,
    "ordemmedida" text,
    "origprod" text,
    "participaadrcst" text,
    "percaumentcusto" text,
    "percentseppul" text,
    "percindmistura" text,
    "percinssespecial" text,
    "percirf" text,
    "percmistglp" text,
    "percmistgni" text,
    "percmistgnn" text,
    "percquebratec" text,
    "percredbaseicmsefet" text,
    "perctolpesomaior" text,
    "perctolpesomaiorsep" text,
    "perctolpesomenor" text,
    "perctolpesomenorsep" text,
    "prazoval" text,
    "princativo" text,
    "prodaliadrcst" text,
    "prodinterno" text,
    "prodsujfecop" text,
    "qtdagrupamentomtz" text,
    "qtdemb" text,
    "qtdidentif" text,
    "receituario" text,
    "redbaseirf" text,
    "registrarpeso" text,
    "rendimento" text,
    "rendimentoha" text,
    "selecionado" text,
    "seqsca" text,
    "seqspr" text,
    "seqste" text,
    "serfaturcon" text,
    "servdespntrib" text,
    "servprestter" text,
    "shelflife" text,
    "shelflifemin" text,
    "statusincexc" text,
    "statusncm" text,
    "tamanhomediopeca" text,
    "tamlote" text,
    "tamserie" text,
    "temcredpiscofinsaqui" text,
    "tempmaxima" text,
    "tempminima" text,
    "temposerv" text,
    "tiplancnota" text,
    "tipoidentif" text,
    "tipoinssespecial" text,
    "tipoitemsped" text,
    "tiposn" text,
    "tipsernfe" text,
    "tipsubst" text,
    "tiputilcom" text,
    "titcontest" text,
    "topfaturcon" text,
    "tpcredpresibszfm" text,
    "tpirrfext" text,
    "unidminarmaz" text,
    "usacontpesovar" text,
    "usalotedtfab" text,
    "usalotedtval" text,
    "usaseriefab" text,
    "utilimob" text,
    "utilizaendflut" text,
    "vencompindiv" text,
    "visivelappos" text,
    "vlrcomerc" text,
    "vlrparcimpext" text,
    "vlrpartidaglp" text,
    "voldosagem" text,
    "voldosagempor" text,
    "wmsprodrastsermed" text
);
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codgrupoprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "id_externo_codgrupoprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codvol" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "descrprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temipicompra" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temipivenda" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "unidade" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usacodbarrasqtd" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usoprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "marca" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ncm" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "referencia" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "refforn" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_grupoicmsprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "agrupcompminimo" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "alertaestmin" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aplicasazo" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "apresdetalhe" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "apresform" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ap1rctego" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "armazelote" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "arredagrup" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ativo" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "balanca" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "calcdifal" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "calculogiro" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "cat1799spres" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codbarbalanca" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codbarcomp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codcencus" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codexncm" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codmoeda" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codnat" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codproj" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codusu" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "confcegapeso" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "confere" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "controlado" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "desviomax" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "dimensoes" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "dtalter" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "dtvaldif" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "enqreintegra" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "estmaxqtd" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "estsegqtd" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "fixoagenda" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "flex" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "geraplaprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupocofins" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupocssl" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupopis" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "hrdobrada" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "icmsgerencia" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "idencorrelato" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "idencosme" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "impetiqconf" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "implaudolote" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "impordemcorte" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "infpureza" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "integraeconect" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "listalpm" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "local" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "lotecompminimo" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "mvaajustado" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "oneroso" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "padrao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perccmtest" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perccmtfed" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perccmtimp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perccmtmun" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perccmtnac" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percinss" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "permcompprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "pesobruto" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "pesoliq" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "prodfalta" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "produtonfe" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "promocao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "qtdnflaudosint" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "rastrestoque" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "recupavaria" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "redbaseinss" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "refmercmed" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "regrawms" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "remeter" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "solcompra" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "statusmed" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temciap" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temcomissao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temcredpiscofinsdepr" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temicms" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "teminss" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temirf" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temiss" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temmedicao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temrastrolote" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "termolabil" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipcontest" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipcontestwms" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipgtinnfe" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipocontagem" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipokit" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usaimpagrupmin" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usalocal" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usaseriesepwms" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usastatuslote" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "utilizawms" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "utilsmartcard" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "valcapm3" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "valcbglobal" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "acrescmax" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_categ" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_cientifico" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_origdeploy" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_pilar" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_referencia_completa" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_sigla" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_solicompra" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_solucao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_tecnologia" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_tipgrupo" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ad_tpsku" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "agrupmin" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aliqfecop" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aliqfethab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aliqgeral" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aliqicmsintefd" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aliqimp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aliqinternacat42" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aliqnac" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "altura" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "aplicacao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "apuraprodepe" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "arredpreco" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "atunuversao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "bloqvendafrac" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "calcfunttelpro" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "calcfustpro" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "calrupturaestoque" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "camadas" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "caracteristicas" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "carencia" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "cientifico" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "classeagt" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "classetox" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "classifcessaoobra" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "classubtrib" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "cnae" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "cnpjfabricante" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codagregacao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codanp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codanvisa" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codareasep" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codativreintegra" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codautcodif" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codbardifgtin" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codbartribdifgtin" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codbenefnauf" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codcat" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codclastribnac" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codcomp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codconfkit" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codcos" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codcpr" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codcprb" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codctactb" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codctactbefd" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codctactb2" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codctactb3" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codctactb4" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codenqipient" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codenqipisai" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codespecst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codfab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codfci" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codfiltro" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codfiltrocta" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codfiltroreq" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codformaponta" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codformprec" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codgar" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codgenero" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codgprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codicmsfast" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codidcnae" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codigonfcom" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codindoperprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codipi" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codlocalpadrao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codlst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codmarca" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codnatrend" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codnbs" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codpais" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codparcconsig" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codparcforn" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codpat" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codprodagrupapt" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codprodagrupaptenc" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codprodroi" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codprodsubkit" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codprodsubst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codregmapa" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codrfa" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codservtelecom" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codtab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codter" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codtribmuniss" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codvolcompra" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codvolfethab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codvolkanban" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codvolpesovar" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codvolplan" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codvolres" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "codvtp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "comercializacaoagri" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "comger" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "compldesc" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "componobrig" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "comvend" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "concentracao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "conestorigprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "consprodcat42" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "controlmedic" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "convervol" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "corfontconspreco" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "corfundoconspreco" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "credpiscofinsaquipar" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "cstipient" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "cstipisai" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "cultura" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "deccusto" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "decqtd" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "decvlr" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "descmax" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "descmaxflex" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "descproddrcst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "descranp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "descrprodnfe" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "descvenconsul" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "desdesccalcpis" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "desviomaxtolconfsep" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "desviomintolconfsep" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "diasexpedicao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "dosagem" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "dosagempor" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "dtalteremq" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "dtalteresq" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "dtsubst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "endimagem" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "endmodrotulo" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "epocaaplic" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "espessura" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "estmax" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "estmaxdias" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "estmin" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "estsegdias" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "excluirconf" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "exigebenefic" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "exigelastrocamadas" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "fabricante" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "fattotal" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "formulacao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "fragmentalote" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "gerimpnretreinfaq" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupodescprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupoibscbs" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupoicms" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupoicms2" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupois" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupoquimico" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "grupotransg" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "homepage" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "idenotc" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "idenportaria" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "identimob" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "idgrade" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "impetiqsepwms" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "incpesobruto" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "incpesoliquido" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "indescala" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "indespprodepe" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "indtiprefbcicmsst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "integrafox" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "intervalo" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "largura" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "lastro" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "leadtime" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "liscontest" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "localizacao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "lotecompras" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "manejoint" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "marglucro" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "maxmulteconect" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "medaux" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "modetiqsepwms" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "modoaplic" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "motisencaoanvisa" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "motivoincexc" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "multipvenda" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "mvaoriginaladrcst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "mvaoriginaldrcst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "mvapadrao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "m3" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "natefdcontm410m810" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "naturezaoperdes" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "nometab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "notifconf" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "nprocsuframa" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "nroprocesso" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "numitemrea" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "nurfe" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "nuversao" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "obraconstcivil" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "obsetiqueta" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "obtstantmedent" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "opeexpfethab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "opeintestfethab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "opeintfethab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "ordemmedida" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "origprod" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "participaadrcst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percaumentcusto" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percentseppul" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percindmistura" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percinssespecial" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percirf" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percmistglp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percmistgni" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percmistgnn" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percquebratec" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "percredbaseicmsefet" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perctolpesomaior" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perctolpesomaiorsep" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perctolpesomenor" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "perctolpesomenorsep" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "prazoval" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "princativo" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "prodaliadrcst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "prodinterno" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "prodsujfecop" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "qtdagrupamentomtz" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "qtdemb" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "qtdidentif" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "receituario" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "redbaseirf" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "registrarpeso" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "rendimento" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "rendimentoha" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "selecionado" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "seqsca" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "seqspr" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "seqste" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "serfaturcon" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "servdespntrib" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "servprestter" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "shelflife" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "shelflifemin" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "statusincexc" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "statusncm" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tamanhomediopeca" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tamlote" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tamserie" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temcredpiscofinsaqui" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tempmaxima" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tempminima" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "temposerv" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tiplancnota" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipoidentif" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipoinssespecial" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipoitemsped" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tiposn" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipsernfe" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tipsubst" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tiputilcom" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "titcontest" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "topfaturcon" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tpcredpresibszfm" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "tpirrfext" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "unidminarmaz" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usacontpesovar" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usalotedtfab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usalotedtval" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "usaseriefab" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "utilimob" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "utilizaendflut" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "vencompindiv" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "visivelappos" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "vlrcomerc" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "vlrparcimpext" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "vlrpartidaglp" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "voldosagem" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "voldosagempor" text;
ALTER TABLE carga.tgfpro ADD COLUMN IF NOT EXISTS "wmsprodrastsermed" text;
COMMENT ON TABLE carga.tgfpro IS 'Template Sankhya: templates-sankhya/cadastros/TABELA_PRODUTOS_Importador_de_dados_Todas_colunas/produtos.csv';
COMMENT ON COLUMN carga.tgfpro."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256) · origem TOTVS: B1_COD (forma com/sem -S pelo merge)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, 'B1_COD (forma com/sem -S pelo merge)');
COMMENT ON COLUMN carga.tgfpro."codgrupoprod" IS 'Grupo · NUMBER(10) · origem TOTVS: de-para B1_GRUPO/fabricante';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 2, 'CODGRUPOPROD', 'NUMBER', '10', 'Grupo', false, NULL, NULL, NULL, false, 'de-para B1_GRUPO/fabricante');
COMMENT ON COLUMN carga.tgfpro."id_externo_codgrupoprod" IS 'Id do Grupo do Sistema de Origem · ESSENCIAL · VARCHAR2(256) · origem TOTVS: trocar por CODGRUPOPROD';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 3, 'ID_EXTERNO_CODGRUPOPROD', 'VARCHAR2', '256', 'Id do Grupo do Sistema de Origem', true, NULL, NULL, NULL, false, 'trocar por CODGRUPOPROD');
COMMENT ON COLUMN carga.tgfpro."codvol" IS 'Unidade padrão · ESSENCIAL · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 4, 'CODVOL', 'VARCHAR2', '6', 'Unidade padrão', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."descrprod" IS 'Descrição · ESSENCIAL · VARCHAR2(100) · origem TOTVS: B1_DESC';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 5, 'DESCRPROD', 'VARCHAR2', '100', 'Descrição', true, NULL, NULL, NULL, false, 'B1_DESC');
COMMENT ON COLUMN carga.tgfpro."temipicompra" IS 'Tem IPI na compra? · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 6, 'TEMIPICOMPRA', 'VARCHAR2', '1', 'Tem IPI na compra?', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temipivenda" IS 'Tem IPI na venda? · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 7, 'TEMIPIVENDA', 'VARCHAR2', '1', 'Tem IPI na venda?', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."unidade" IS 'Unid. de Medida · ESSENCIAL · VARCHAR2(2) · default MM · valores: CM -> CM | M -> M | MM -> MM';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 8, 'UNIDADE', 'VARCHAR2', '2', 'Unid. de Medida', true, 'MM', 'CM;M;MM', 'CM -> CM | M -> M | MM -> MM', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usacodbarrasqtd" IS 'Cód.Barras com quantidade · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 9, 'USACODBARRASQTD', 'VARCHAR2', '1', 'Cód.Barras com quantidade', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usoprod" IS 'Usado como · ESSENCIAL · VARCHAR2(1) · default V · valores: 1 -> Subproduto | 2 -> Prod.Intermediário | 4 -> Demonstração | B -> Brinde | C -> Consumo | D -> Revenda (por fórmula) | E -> Embalagem | F -> Brinde (NF) | I -> Imobilizado | M -> Matéria prima | O -> Outros insumos | P -> Em Processo | R -> Revenda | T -> Terceiros | V -> Venda (fabricação própria) · origem TOTVS: B1_TIPO (SV→S, demais→R)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 10, 'USOPROD', 'VARCHAR2', '1', 'Usado como', true, 'V', '1;2;4;B;C;D;E;F;I;M;O;P;R;T;V', '1 -> Subproduto | 2 -> Prod.Intermediário | 4 -> Demonstração | B -> Brinde | C -> Consumo | D -> Revenda (por fórmula) | E -> Embalagem | F -> Brinde (NF) | I -> Imobilizado | M -> Matéria prima | O -> Outros insumos | P -> Em Processo | R -> Revenda | T -> Terceiros | V -> Venda (fabricação própria)', false, 'B1_TIPO (SV→S, demais→R)');
COMMENT ON COLUMN carga.tgfpro."marca" IS 'Marca · ESSENCIAL · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 11, 'MARCA', 'VARCHAR2', '20', 'Marca', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."ncm" IS 'NCM · ESSENCIAL · VARCHAR2(10) · origem TOTVS: B1_POSIPI';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 12, 'NCM', 'VARCHAR2', '10', 'NCM', true, NULL, NULL, NULL, false, 'B1_POSIPI');
COMMENT ON COLUMN carga.tgfpro."referencia" IS 'Referência · ESSENCIAL · VARCHAR2(15) · origem TOTVS: SKU (base unificada), 15 car.';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 13, 'REFERENCIA', 'VARCHAR2', '15', 'Referência', true, NULL, NULL, NULL, false, 'SKU (base unificada), 15 car.');
COMMENT ON COLUMN carga.tgfpro."refforn" IS 'Referência do Fornecedor · ESSENCIAL · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 14, 'REFFORN', 'VARCHAR2', '30', 'Referência do Fornecedor', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."ad_grupoicmsprod" IS 'Grupo ICMS do Produto · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 15, 'AD_GRUPOICMSPROD', 'NUMBER', '10', 'Grupo ICMS do Produto', false, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tgfpro."agrupcompminimo" IS 'Agrupamento Mínimo · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 16, 'AGRUPCOMPMINIMO', 'FLOAT', '10,2', 'Agrupamento Mínimo', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."alertaestmin" IS 'Alerta estoque mínimo · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 17, 'ALERTAESTMIN', 'VARCHAR2', '1', 'Alerta estoque mínimo', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."aplicasazo" IS 'Aplica Sazonalidade · CHAR(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 18, 'APLICASAZO', 'CHAR', '1', 'Aplica Sazonalidade', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."apresdetalhe" IS 'Apresenta tela de detalhes · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 19, 'APRESDETALHE', 'VARCHAR2', '1', 'Apresenta tela de detalhes', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."apresform" IS 'Apresenta em fórmulas de composição · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 20, 'APRESFORM', 'VARCHAR2', '1', 'Apresenta em fórmulas de composição', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."ap1rctego" IS 'Produto constante no apêndice I do RCTE/GO? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 21, 'AP1RCTEGO', 'VARCHAR2', '1', 'Produto constante no apêndice I do RCTE/GO?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."armazelote" IS 'Armazena por Lote · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 22, 'ARMAZELOTE', 'CHAR', '1', 'Armazena por Lote', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."arredagrup" IS 'Arredondamento para Agrupamento · FLOAT(10,2) · default 0.5';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 23, 'ARREDAGRUP', 'FLOAT', '10,2', 'Arredondamento para Agrupamento', false, '0.5', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."ativo" IS 'Ativo · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 24, 'ATIVO', 'VARCHAR2', '1', 'Ativo', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."balanca" IS 'Utiliza balança · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 25, 'BALANCA', 'VARCHAR2', '1', 'Utiliza balança', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."calcdifal" IS 'Calcular DIFAL ? · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 26, 'CALCDIFAL', 'CHAR', '1', 'Calcular DIFAL ?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."calculogiro" IS 'Calcular giro pelo agendador · VARCHAR2(1) · default E · valores: E -> Não | G -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 27, 'CALCULOGIRO', 'VARCHAR2', '1', 'Calcular giro pelo agendador', false, 'E', 'E;G', 'E -> Não | G -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."cat1799spres" IS 'Ressarcimento de ST (CAT-17/99)? · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 28, 'CAT1799SPRES', 'CHAR', '1', 'Ressarcimento de ST (CAT-17/99)?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."codbarbalanca" IS 'Cód.Barras Balança por Unidade · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 29, 'CODBARBALANCA', 'CHAR', '1', 'Cód.Barras Balança por Unidade', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."codbarcomp" IS 'Conferência por Codigo de Barras Composto · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 30, 'CODBARCOMP', 'VARCHAR2', '1', 'Conferência por Codigo de Barras Composto', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."codcencus" IS 'Centro Resultado · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 31, 'CODCENCUS', 'NUMBER', '10', 'Centro Resultado', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codexncm" IS 'Cód. Exceção NCM · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 32, 'CODEXNCM', 'NUMBER', '5', 'Cód. Exceção NCM', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codmoeda" IS 'Moeda p/ preço · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 33, 'CODMOEDA', 'NUMBER', '5', 'Moeda p/ preço', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codnat" IS 'Natureza · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 34, 'CODNAT', 'NUMBER', '10', 'Natureza', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codprod" IS 'Código · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 35, 'CODPROD', 'NUMBER', '10', 'Código', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codproj" IS 'Projeto · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 36, 'CODPROJ', 'NUMBER', '10', 'Projeto', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codusu" IS 'Cód. Usuário · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 37, 'CODUSU', 'NUMBER', '5', 'Cód. Usuário', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."confcegapeso" IS 'Conferência cega por peso · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 38, 'CONFCEGAPESO', 'VARCHAR2', '1', 'Conferência cega por peso', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."confere" IS 'Confere por Cód. Barra · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 39, 'CONFERE', 'VARCHAR2', '1', 'Confere por Cód. Barra', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."controlado" IS 'Controlado · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 40, 'CONTROLADO', 'VARCHAR2', '1', 'Controlado', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."desviomax" IS '% Desvio Máximo · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 41, 'DESVIOMAX', 'FLOAT', '10,2', '% Desvio Máximo', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."dimensoes" IS 'Informar dimensões · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 42, 'DIMENSOES', 'VARCHAR2', '1', 'Informar dimensões', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."dtalter" IS 'Data de Alteração (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 43, 'DTALTER', 'DATE', NULL, 'Data de Alteração (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."dtvaldif" IS 'Dt.Val. diferentes na armazenagem · CHAR(1) · default X · valores: M -> Apenas datas dentro do mesmo mês | N -> Nunca aceitar datas diferentes | Q -> Apenas datas dentro da mesma quinzena | S -> Apenas datas dentro da mesma semana | X -> Aceitar datas diferentes';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 44, 'DTVALDIF', 'CHAR', '1', 'Dt.Val. diferentes na armazenagem', false, 'X', 'M;N;Q;S;X', 'M -> Apenas datas dentro do mesmo mês | N -> Nunca aceitar datas diferentes | Q -> Apenas datas dentro da mesma quinzena | S -> Apenas datas dentro da mesma semana | X -> Aceitar datas diferentes', false, NULL);
COMMENT ON COLUMN carga.tgfpro."enqreintegra" IS 'Enquadrado no Reintegra/Prev.? · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 45, 'ENQREINTEGRA', 'CHAR', '1', 'Enquadrado no Reintegra/Prev.?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."estmaxqtd" IS 'Estoque Máximo · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 46, 'ESTMAXQTD', 'FLOAT', '10,2', 'Estoque Máximo', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."estsegqtd" IS 'Estoque de Segurança · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 47, 'ESTSEGQTD', 'FLOAT', '10,2', 'Estoque de Segurança', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."fixoagenda" IS 'Fixar na agenda · CHAR(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 48, 'FIXOAGENDA', 'CHAR', '1', 'Fixar na agenda', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."flex" IS 'FLEX · VARCHAR2(1) · default S';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 49, 'FLEX', 'VARCHAR2', '1', 'FLEX', false, 'S', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."geraplaprod" IS 'Plan. Produção pelo Est. Mínimo · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 50, 'GERAPLAPROD', 'VARCHAR2', '1', 'Plan. Produção pelo Est. Mínimo', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupocofins" IS 'Grupo COFINS · VARCHAR2(30) · default TODOS';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 51, 'GRUPOCOFINS', 'VARCHAR2', '30', 'Grupo COFINS', false, 'TODOS', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupocssl" IS 'Grupo CSLL · VARCHAR2(30) · default TODOS';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 52, 'GRUPOCSSL', 'VARCHAR2', '30', 'Grupo CSLL', false, 'TODOS', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupopis" IS 'Grupo PIS · VARCHAR2(30) · default TODOS';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 53, 'GRUPOPIS', 'VARCHAR2', '30', 'Grupo PIS', false, 'TODOS', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."hrdobrada" IS 'Hora Dobrada · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 54, 'HRDOBRADA', 'VARCHAR2', '1', 'Hora Dobrada', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."icmsgerencia" IS 'Considerar débito ICMS nas consultas gerenciais? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 55, 'ICMSGERENCIA', 'VARCHAR2', '1', 'Considerar débito ICMS nas consultas gerenciais?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."idencorrelato" IS 'Identificação de Correlato · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 56, 'IDENCORRELATO', 'VARCHAR2', '1', 'Identificação de Correlato', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."idencosme" IS 'Identificação de Cosmecêutico · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 57, 'IDENCOSME', 'VARCHAR2', '1', 'Identificação de Cosmecêutico', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."impetiqconf" IS 'Imprime etiqueta de volumes na conferência · CHAR(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 58, 'IMPETIQCONF', 'CHAR', '1', 'Imprime etiqueta de volumes na conferência', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."implaudolote" IS 'Imprime laudo por lote · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 59, 'IMPLAUDOLOTE', 'VARCHAR2', '1', 'Imprime laudo por lote', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."impordemcorte" IS 'Imprime ordem de corte · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 60, 'IMPORDEMCORTE', 'VARCHAR2', '1', 'Imprime ordem de corte', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."infpureza" IS 'Informa % Pureza e % Germinação · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 61, 'INFPUREZA', 'VARCHAR2', '1', 'Informa % Pureza e % Germinação', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."integraeconect" IS 'Integrar com EConect · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 62, 'INTEGRAECONECT', 'CHAR', '1', 'Integrar com EConect', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."listalpm" IS 'Lista de Procedimentos Médicos · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 63, 'LISTALPM', 'VARCHAR2', '1', 'Lista de Procedimentos Médicos', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."local" IS 'Local · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 64, 'LOCAL', 'VARCHAR2', '1', 'Local', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."lotecompminimo" IS 'Compra Mínima · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 65, 'LOTECOMPMINIMO', 'FLOAT', '10,2', 'Compra Mínima', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."mvaajustado" IS '% MVA Ajustado · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 66, 'MVAAJUSTADO', 'FLOAT', '10,2', '% MVA Ajustado', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."oneroso" IS 'Oneroso · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 67, 'ONEROSO', 'VARCHAR2', '1', 'Oneroso', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."padrao" IS 'Produto padrão · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 68, 'PADRAO', 'VARCHAR2', '1', 'Produto padrão', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."perccmtest" IS '% Carga Média Trib. Estadual · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 69, 'PERCCMTEST', 'FLOAT', '10,2', '% Carga Média Trib. Estadual', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."perccmtfed" IS '% Carga Média Trib. Federal · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 70, 'PERCCMTFED', 'FLOAT', '10,2', '% Carga Média Trib. Federal', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."perccmtimp" IS '% Carga Média Trib. Importação · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 71, 'PERCCMTIMP', 'FLOAT', '10,2', '% Carga Média Trib. Importação', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."perccmtmun" IS '% Carga Média Trib. Municipal · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 72, 'PERCCMTMUN', 'FLOAT', '10,2', '% Carga Média Trib. Municipal', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."perccmtnac" IS '% Carga Média Trib. Nacional · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 73, 'PERCCMTNAC', 'FLOAT', '10,2', '% Carga Média Trib. Nacional', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percinss" IS '% INSS · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 74, 'PERCINSS', 'FLOAT', '10,2', '% INSS', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."permcompprod" IS 'Permite comprar este produto? · CHAR(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 75, 'PERMCOMPPROD', 'CHAR', '1', 'Permite comprar este produto?', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."pesobruto" IS 'Peso bruto · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 76, 'PESOBRUTO', 'FLOAT', '10,2', 'Peso bruto', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."pesoliq" IS 'Peso líquido · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 77, 'PESOLIQ', 'FLOAT', '10,2', 'Peso líquido', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."prodfalta" IS 'Produto em Falta · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 78, 'PRODFALTA', 'VARCHAR2', '1', 'Produto em Falta', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."produtonfe" IS 'Cód. Produto p/ NF-e/NFC-e/CF-e · NUMBER(5) · default 0 · valores: 0 -> Código do Produto | 1 -> Referência';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 79, 'PRODUTONFE', 'NUMBER', '5', 'Cód. Produto p/ NF-e/NFC-e/CF-e', false, '0', '0;1', '0 -> Código do Produto | 1 -> Referência', false, NULL);
COMMENT ON COLUMN carga.tgfpro."promocao" IS 'Promoção · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 80, 'PROMOCAO', 'VARCHAR2', '1', 'Promoção', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."qtdnflaudosint" IS 'Qtd. Notas entre laudos internos · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 81, 'QTDNFLAUDOSINT', 'NUMBER', '10', 'Qtd. Notas entre laudos internos', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."rastrestoque" IS 'Rastreamento de Estoques · CHAR(1) · default N · valores: C -> Rastrear com Controle | L -> Rastrear com Controle e Local | N -> Sem rastreamento | O -> Rastrear com Local | S -> Rastrear';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 82, 'RASTRESTOQUE', 'CHAR', '1', 'Rastreamento de Estoques', false, 'N', 'C;L;N;O;S', 'C -> Rastrear com Controle | L -> Rastrear com Controle e Local | N -> Sem rastreamento | O -> Rastrear com Local | S -> Rastrear', false, NULL);
COMMENT ON COLUMN carga.tgfpro."recupavaria" IS 'Recuperação de Avaria? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 83, 'RECUPAVARIA', 'VARCHAR2', '1', 'Recuperação de Avaria?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."redbaseinss" IS '% Red. Base INSS · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 84, 'REDBASEINSS', 'FLOAT', '10,2', '% Red. Base INSS', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."refmercmed" IS 'Referência no Mercado de Medicamento · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 85, 'REFMERCMED', 'VARCHAR2', '1', 'Referência no Mercado de Medicamento', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."regrawms" IS 'Regras de WMS · VARCHAR2(1) · default O · valores: F -> FIFO | O -> Ordem';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 86, 'REGRAWMS', 'VARCHAR2', '1', 'Regras de WMS', false, 'O', 'F;O', 'F -> FIFO | O -> Ordem', false, NULL);
COMMENT ON COLUMN carga.tgfpro."remeter" IS 'Remeter? · VARCHAR2(1) · default N · valores: D -> Dependente | N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 87, 'REMETER', 'VARCHAR2', '1', 'Remeter?', false, 'N', 'D;N;S', 'D -> Dependente | N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."solcompra" IS 'Solicita compra? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 88, 'SOLCOMPRA', 'VARCHAR2', '1', 'Solicita compra?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."statusmed" IS 'Status do produto · NUMBER(10) · default 0 · valores: 0 -> Não classificado | 1 -> Retirado do Mercado | 2 -> Descontinuado | 3 -> Não Faz Mais Parte do Mix';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 89, 'STATUSMED', 'NUMBER', '10', 'Status do produto', false, '0', '0;1;2;3', '0 -> Não classificado | 1 -> Retirado do Mercado | 2 -> Descontinuado | 3 -> Não Faz Mais Parte do Mix', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temciap" IS 'Atualizar CIAP? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 90, 'TEMCIAP', 'VARCHAR2', '1', 'Atualizar CIAP?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temcomissao" IS 'Calcular comissão · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 91, 'TEMCOMISSAO', 'VARCHAR2', '1', 'Calcular comissão', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temcredpiscofinsdepr" IS 'Tem Créd. PIS/COFINS sobre Deprec. mensal? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 92, 'TEMCREDPISCOFINSDEPR', 'VARCHAR2', '1', 'Tem Créd. PIS/COFINS sobre Deprec. mensal?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temicms" IS 'Calcular ICMS? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 93, 'TEMICMS', 'VARCHAR2', '1', 'Calcular ICMS?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."teminss" IS 'Tem INSS? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 94, 'TEMINSS', 'VARCHAR2', '1', 'Tem INSS?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temirf" IS 'Tem IRF · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 95, 'TEMIRF', 'VARCHAR2', '1', 'Tem IRF', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temiss" IS 'Tem ISS · VARCHAR2(1) · default N · valores: I -> Isento | N -> Não tributado | S -> Tributado';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 96, 'TEMISS', 'VARCHAR2', '1', 'Tem ISS', false, 'N', 'I;N;S', 'I -> Isento | N -> Não tributado | S -> Tributado', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temmedicao" IS 'Realiza controle por medição · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 97, 'TEMMEDICAO', 'VARCHAR2', '1', 'Realiza controle por medição', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."temrastrolote" IS 'Tem Rastro do Lote · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 98, 'TEMRASTROLOTE', 'CHAR', '1', 'Tem Rastro do Lote', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."termolabil" IS 'Termolábil · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 99, 'TERMOLABIL', 'VARCHAR2', '1', 'Termolábil', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipcontest" IS 'Tipo de controle de estoque · VARCHAR2(1) · default N · valores: E -> Série | G -> Grade | I -> Livre | L -> Número do lote | N -> Sem controle adicional | P -> Parceiro | S -> Lista | V -> Data da validade';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 100, 'TIPCONTEST', 'VARCHAR2', '1', 'Tipo de controle de estoque', false, 'N', 'E;G;I;L;N;P;S;V', 'E -> Série | G -> Grade | I -> Livre | L -> Número do lote | N -> Sem controle adicional | P -> Parceiro | S -> Lista | V -> Data da validade', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipcontestwms" IS 'Usa controle adicional no WMS ? · VARCHAR2(1) · default N';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 101, 'TIPCONTESTWMS', 'VARCHAR2', '1', 'Usa controle adicional no WMS ?', false, 'N', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipgtinnfe" IS 'EAN/GTIN Produto p/ NF-e · NUMBER(5) · default 2 · valores: 0 -> Não Informar | 1 -> Código do Produto | 2 -> Referência | 3 -> Código de Barras Estoque | 4 -> Cód.Barras da Unid.Alternativa ou a Referência';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 102, 'TIPGTINNFE', 'NUMBER', '5', 'EAN/GTIN Produto p/ NF-e', false, '2', '0;1;2;3;4', '0 -> Não Informar | 1 -> Código do Produto | 2 -> Referência | 3 -> Código de Barras Estoque | 4 -> Cód.Barras da Unid.Alternativa ou a Referência', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipocontagem" IS 'Tipo de Contagem · CHAR(1) · default D · valores: C -> Contagem cumulativa | D -> Considerar configuração | P -> Contagem única por produto | Q -> Contagem cumulativa com qtd';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 103, 'TIPOCONTAGEM', 'CHAR', '1', 'Tipo de Contagem', false, 'D', 'C;D;P;Q', 'C -> Contagem cumulativa | D -> Considerar configuração | P -> Contagem única por produto | Q -> Contagem cumulativa com qtd', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipokit" IS 'Tipo de Kit · VARCHAR2(1) · valores: D -> Composição Padrão | P -> Composição Personalizada';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 104, 'TIPOKIT', 'VARCHAR2', '1', 'Tipo de Kit', false, NULL, 'D;P', 'D -> Composição Padrão | P -> Composição Personalizada', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usaimpagrupmin" IS 'Imprimir Etiqueta de Volume por Agrupamento Mínimo · CHAR(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 105, 'USAIMPAGRUPMIN', 'CHAR', '1', 'Imprimir Etiqueta de Volume por Agrupamento Mínimo', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usalocal" IS 'Usa local · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 106, 'USALOCAL', 'VARCHAR2', '1', 'Usa local', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usaseriesepwms" IS 'Coletar Série na Conferência de Expedição do WMS? · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 107, 'USASERIESEPWMS', 'CHAR', '1', 'Coletar Série na Conferência de Expedição do WMS?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usastatuslote" IS 'Usa Status de Lote · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 108, 'USASTATUSLOTE', 'VARCHAR2', '1', 'Usa Status de Lote', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."utilizawms" IS 'Controlado pelo WMS · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 109, 'UTILIZAWMS', 'VARCHAR2', '1', 'Controlado pelo WMS', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."utilsmartcard" IS 'Utiliza SmartCard? · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 110, 'UTILSMARTCARD', 'VARCHAR2', '1', 'Utiliza SmartCard?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."valcapm3" IS 'Validar capac.produção diária em M3 · VARCHAR2(1) · default N';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 111, 'VALCAPM3', 'VARCHAR2', '1', 'Validar capac.produção diária em M3', false, 'N', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."valcbglobal" IS 'Valida Cód. Barra de Nro Série Global · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 112, 'VALCBGLOBAL', 'CHAR', '1', 'Valida Cód. Barra de Nro Série Global', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."acrescmax" IS '% Acréscimo Máximo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 113, 'ACRESCMAX', 'FLOAT', '10,2', '% Acréscimo Máximo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."ad_categ" IS '[Category type] · VARCHAR2(10) · valores: 1 -> Category S | 10 -> Category H | 2 -> Category P | 3 -> Category N | 4 -> Category V | 5 -> Category A | 6 -> Category C | 7 -> Category E | 8 -> Category M | 9 -> Category F';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 114, 'AD_CATEG', 'VARCHAR2', '10', '[Category type]', false, NULL, '1;10;2;3;4;5;6;7;8;9', '1 -> Category S | 10 -> Category H | 2 -> Category P | 3 -> Category N | 4 -> Category V | 5 -> Category A | 6 -> Category C | 7 -> Category E | 8 -> Category M | 9 -> Category F', true, NULL);
COMMENT ON COLUMN carga.tgfpro."ad_cientifico" IS '[Cientifico completo] · VARCHAR2(400) · origem TOTVS: B5_CEME completo';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 115, 'AD_CIENTIFICO', 'VARCHAR2', '400', '[Cientifico completo]', false, NULL, NULL, NULL, true, 'B5_CEME completo');
COMMENT ON COLUMN carga.tgfpro."ad_origdeploy" IS 'Origem do dado via Deploy Agent · VARCHAR2(100)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 116, 'AD_ORIGDEPLOY', 'VARCHAR2', '100', 'Origem do dado via Deploy Agent', false, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tgfpro."ad_pilar" IS '[Pilar] · VARCHAR2(10) · valores: 1 -> GRC | 2 -> Inativo | 3 -> Observabilidade | 4 -> Segurança · origem TOTVS: base de produtos (planilha)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 117, 'AD_PILAR', 'VARCHAR2', '10', '[Pilar]', false, NULL, '1;2;3;4', '1 -> GRC | 2 -> Inativo | 3 -> Observabilidade | 4 -> Segurança', true, 'base de produtos (planilha)');
COMMENT ON COLUMN carga.tgfpro."ad_referencia_completa" IS '[Referência Completa] · VARCHAR2(100) · origem TOTVS: SKU (base unificada)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 118, 'AD_REFERENCIA_COMPLETA', 'VARCHAR2', '100', '[Referência Completa]', false, NULL, NULL, NULL, true, 'SKU (base unificada)');
COMMENT ON COLUMN carga.tgfpro."ad_sigla" IS '[Sigla] · VARCHAR2(10) · valores: 1 -> XDR | 10 -> Audit | 11 -> LGPD / GDPR | 12 -> IAM / SSO | 13 -> Vulnerability Management | 14 -> VPAM | 15 -> PAM | 16 -> Remote Support | 17 -> Brand Protection | 18 -> API Security | 19 -> OT Visibility | 2 -> Inativo | 20 -> Packet Analysis | 21 -> Market Monitoring | 22 -> Secure Wi-Fi | 23 -> NDR | 24 -> NGFW / UTM | 25 -> Créditos e Licenciamento | 26 -> Email Security | 27 -> Patch Management | 28 -> Network Observability | 29 -> BAS / Pentest | 3 -> Controls | 30 -> Backup | 31 -> Backup M365 | 32 -> Bot Management | 33 -> CASB | 34 -> CDR | 35 -> CWPP | 36 -> Container Security | 37 -> DAM | 38 -> DDoS | 39 -> DLP | 4 -> IR | 40 -> DMARC | 41 -> DNS Security | 42 -> DRP | 43 -> DSF | 44 -> DSP | 45 -> DSPM | 46 -> Data Classification | 47 -> EPP / EDR | 48 -> General Purpose HSM | 49 -> IAM | 5 -> BCM | 50 -> IPS | 51 -> MDR | 52 -> MFA | 53 -> Microssegmentação | 54 -> NGFW | 55 -> NPB / TAP | 56 -> NSPM | 57 -> Network Encryptor | 58 -> OT Detection | 59 -> Payment HSM | 6 -> IRM / ERM | 60 -> Phishing | 61 -> RMM | 62 -> SASE / SSE | 63 -> SIEM | 64 -> SWG | 65 -> Serviços Profissionais | 66 -> Threat Intelligence | 67 -> UEM / MDM | 68 -> VPN | 69 -> WAF / DAM | 7 -> Policy Management | 70 -> WAF / WAAP | 71 -> ZTNA | 8 -> Compliance | 9 -> TPRM · origem TOTVS: base de produtos (planilha)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 119, 'AD_SIGLA', 'VARCHAR2', '10', '[Sigla]', false, NULL, '1;10;11;12;13;14;15;16;17;18;19;2;20;21;22;23;24;25;26;27;28;29;3;30;31;32;33;34;35;36;37;38;39;4;40;41;42;43;44;45;46;47;48;49;5;50;51;52;53;54;55;56;57;58;59;6;60;61;62;63;64;65;66;67;68;69;7;70;71;8;9', '1 -> XDR | 10 -> Audit | 11 -> LGPD / GDPR | 12 -> IAM / SSO | 13 -> Vulnerability Management | 14 -> VPAM | 15 -> PAM | 16 -> Remote Support | 17 -> Brand Protection | 18 -> API Security | 19 -> OT Visibility | 2 -> Inativo | 20 -> Packet Analysis | 21 -> Market Monitoring | 22 -> Secure Wi-Fi | 23 -> NDR | 24 -> NGFW / UTM | 25 -> Créditos e Licenciamento | 26 -> Email Security | 27 -> Patch Management | 28 -> Network Observability | 29 -> BAS / Pentest | 3 -> Controls | 30 -> Backup | 31 -> Backup M365 | 32 -> Bot Management | 33 -> CASB | 34 -> CDR | 35 -> CWPP | 36 -> Container Security | 37 -> DAM | 38 -> DDoS | 39 -> DLP | 4 -> IR | 40 -> DMARC | 41 -> DNS Security | 42 -> DRP | 43 -> DSF | 44 -> DSP | 45 -> DSPM | 46 -> Data Classification | 47 -> EPP / EDR | 48 -> General Purpose HSM | 49 -> IAM | 5 -> BCM | 50 -> IPS | 51 -> MDR | 52 -> MFA | 53 -> Microssegmentação | 54 -> NGFW | 55 -> NPB / TAP | 56 -> NSPM | 57 -> Network Encryptor | 58 -> OT Detection | 59 -> Payment HSM | 6 -> IRM / ERM | 60 -> Phishing | 61 -> RMM | 62 -> SASE / SSE | 63 -> SIEM | 64 -> SWG | 65 -> Serviços Profissionais | 66 -> Threat Intelligence | 67 -> UEM / MDM | 68 -> VPN | 69 -> WAF / DAM | 7 -> Policy Management | 70 -> WAF / WAAP | 71 -> ZTNA | 8 -> Compliance | 9 -> TPRM', true, 'base de produtos (planilha)');
COMMENT ON COLUMN carga.tgfpro."ad_solicompra" IS 'Solicita Compra? · VARCHAR2(10) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 120, 'AD_SOLICOMPRA', 'VARCHAR2', '10', 'Solicita Compra?', false, NULL, 'N;S', 'N -> Não | S -> Sim', true, NULL);
COMMENT ON COLUMN carga.tgfpro."ad_solucao" IS '[Solução] · VARCHAR2(10) · valores: 1 -> Acesso Privilegiado de Terceiros | 10 -> Gestão de Acesso Privilegiado | 11 -> Gestão de Compliance Regulatório | 12 -> Gestão de Frameworks e Controles | 13 -> Gestão de Identidade e SSO | 14 -> Gestão de Patches | 15 -> Gestão de Políticas | 16 -> Gestão de Risco de Terceiros | 17 -> Gestão de Risco Integrado | 18 -> Gestão de Vulnerabilidades | 19 -> Inativo | 2 -> Acesso Remoto e Suporte | 20 -> Monitoramento de Mercado Financeiro | 21 -> Observabilidade de Rede | 22 -> Privacidade e Proteção de Dados Pessoais | 23 -> Proteção de E-mail | 24 -> Proteção de Marca e Takedown | 25 -> Resposta a Incidentes | 26 -> Segurança de API | 27 -> Segurança de Rede Sem Fio | 28 -> Visibilidade de Ativos OT e ICS | 29 -> Acesso de Confiança Zero | 3 -> Análise de Tráfego e Pacotes | 30 -> Anti-phishing | 31 -> Autenticação Multifator | 32 -> Autenticação de Domínio de E-mail | 33 -> Backup e Recuperação Corporativa | 34 -> Backup e Recuperação de M365 | 35 -> Classificação de Dados | 36 -> Criptografia de Rede | 37 -> Criptografia e Gestão de Chaves | 38 -> Detecção de Ameaças em OT | 39 -> Detecção e Resposta Gerenciada | 4 -> Auditoria Interna | 40 -> Detecção e Resposta em Nuvem | 41 -> Firewall de Aplicação Web | 42 -> Gateway Web Seguro | 43 -> Gestão Unificada de Dispositivos | 44 -> Gestão de Bots | 45 -> Gestão de Eventos e Informações de Segurança | 46 -> Gestão de Política de Firewall | 47 -> Inteligência de Ameaças | 48 -> Monitoramento e Gestão Remota | 49 -> Network Packet Broker e TAP | 5 -> Continuidade de Negócios | 50 -> Pentest Automatizado e Simulação de Ataque | 51 -> Postura de Segurança de Dados | 52 -> Prevenção de Vazamento de Dados | 53 -> Proteção contra DDoS | 54 -> Proteção contra Risco Digital | 55 -> Proteção de Cargas de Trabalho | 56 -> Proteção e Detecção de Endpoint | 57 -> Secure Access Service Edge | 58 -> Segmentação e Microssegmentação | 59 -> Segurança de Acesso à Nuvem | 6 -> Créditos e Licenciamento de Programas MSSP | 60 -> Segurança de Banco de Dados | 61 -> Segurança de Contêiner e Kubernetes | 62 -> Segurança de DNS | 63 -> Serviços Profissionais e Suporte Técnico | 64 -> VPN Corporativa | 7 -> Detecção e Resposta de Rede | 8 -> Detecção e Resposta Estendida | 9 -> Firewall de Próxima Geração · origem TOTVS: base de produtos (planilha)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 121, 'AD_SOLUCAO', 'VARCHAR2', '10', '[Solução]', false, NULL, '1;10;11;12;13;14;15;16;17;18;19;2;20;21;22;23;24;25;26;27;28;29;3;30;31;32;33;34;35;36;37;38;39;4;40;41;42;43;44;45;46;47;48;49;5;50;51;52;53;54;55;56;57;58;59;6;60;61;62;63;64;7;8;9', '1 -> Acesso Privilegiado de Terceiros | 10 -> Gestão de Acesso Privilegiado | 11 -> Gestão de Compliance Regulatório | 12 -> Gestão de Frameworks e Controles | 13 -> Gestão de Identidade e SSO | 14 -> Gestão de Patches | 15 -> Gestão de Políticas | 16 -> Gestão de Risco de Terceiros | 17 -> Gestão de Risco Integrado | 18 -> Gestão de Vulnerabilidades | 19 -> Inativo | 2 -> Acesso Remoto e Suporte | 20 -> Monitoramento de Mercado Financeiro | 21 -> Observabilidade de Rede | 22 -> Privacidade e Proteção de Dados Pessoais | 23 -> Proteção de E-mail | 24 -> Proteção de Marca e Takedown | 25 -> Resposta a Incidentes | 26 -> Segurança de API | 27 -> Segurança de Rede Sem Fio | 28 -> Visibilidade de Ativos OT e ICS | 29 -> Acesso de Confiança Zero | 3 -> Análise de Tráfego e Pacotes | 30 -> Anti-phishing | 31 -> Autenticação Multifator | 32 -> Autenticação de Domínio de E-mail | 33 -> Backup e Recuperação Corporativa | 34 -> Backup e Recuperação de M365 | 35 -> Classificação de Dados | 36 -> Criptografia de Rede | 37 -> Criptografia e Gestão de Chaves | 38 -> Detecção de Ameaças em OT | 39 -> Detecção e Resposta Gerenciada | 4 -> Auditoria Interna | 40 -> Detecção e Resposta em Nuvem | 41 -> Firewall de Aplicação Web | 42 -> Gateway Web Seguro | 43 -> Gestão Unificada de Dispositivos | 44 -> Gestão de Bots | 45 -> Gestão de Eventos e Informações de Segurança | 46 -> Gestão de Política de Firewall | 47 -> Inteligência de Ameaças | 48 -> Monitoramento e Gestão Remota | 49 -> Network Packet Broker e TAP | 5 -> Continuidade de Negócios | 50 -> Pentest Automatizado e Simulação de Ataque | 51 -> Postura de Segurança de Dados | 52 -> Prevenção de Vazamento de Dados | 53 -> Proteção contra DDoS | 54 -> Proteção contra Risco Digital | 55 -> Proteção de Cargas de Trabalho | 56 -> Proteção e Detecção de Endpoint | 57 -> Secure Access Service Edge | 58 -> Segmentação e Microssegmentação | 59 -> Segurança de Acesso à Nuvem | 6 -> Créditos e Licenciamento de Programas MSSP | 60 -> Segurança de Banco de Dados | 61 -> Segurança de Contêiner e Kubernetes | 62 -> Segurança de DNS | 63 -> Serviços Profissionais e Suporte Técnico | 64 -> VPN Corporativa | 7 -> Detecção e Resposta de Rede | 8 -> Detecção e Resposta Estendida | 9 -> Firewall de Próxima Geração', true, 'base de produtos (planilha)');
COMMENT ON COLUMN carga.tgfpro."ad_tecnologia" IS '[Tecnologia] · VARCHAR2(10) · valores: 1 -> Compliance e Auditoria | 10 -> Resiliência e Continuidade | 11 -> Risco Digital e Marca | 12 -> Segurança de Aplicação e API | 13 -> Segurança de E-mail | 14 -> Segurança de Endpoint | 15 -> Segurança de Rede | 16 -> Segurança OT e IoT | 17 -> Acesso Seguro e Borda | 18 -> Segurança de Dados | 19 -> Segurança em Nuvem | 2 -> Detecção e Resposta | 20 -> Teste e Performance de Rede | 3 -> Gestão de Exposição | 4 -> Gestão de Risco | 5 -> Gestão e Suporte de TI | 6 -> Identidade e Acesso | 7 -> Inativo | 8 -> Observabilidade | 9 -> Privacidade · origem TOTVS: base de produtos (planilha)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 122, 'AD_TECNOLOGIA', 'VARCHAR2', '10', '[Tecnologia]', false, NULL, '1;10;11;12;13;14;15;16;17;18;19;2;20;3;4;5;6;7;8;9', '1 -> Compliance e Auditoria | 10 -> Resiliência e Continuidade | 11 -> Risco Digital e Marca | 12 -> Segurança de Aplicação e API | 13 -> Segurança de E-mail | 14 -> Segurança de Endpoint | 15 -> Segurança de Rede | 16 -> Segurança OT e IoT | 17 -> Acesso Seguro e Borda | 18 -> Segurança de Dados | 19 -> Segurança em Nuvem | 2 -> Detecção e Resposta | 20 -> Teste e Performance de Rede | 3 -> Gestão de Exposição | 4 -> Gestão de Risco | 5 -> Gestão e Suporte de TI | 6 -> Identidade e Acesso | 7 -> Inativo | 8 -> Observabilidade | 9 -> Privacidade', true, 'base de produtos (planilha)');
COMMENT ON COLUMN carga.tgfpro."ad_tipgrupo" IS '[Tipo do Grupo] · VARCHAR2(10) · valores: 1 -> HARDWARE | 10 -> CONSULTORIA | 11 -> FRETE E OUTROS | 2 -> HAAS - LOCACAO | 3 -> LICENCA | 4 -> SUBSCRICAO SAAS | 5 -> SUPORTE | 6 -> PROFESSIONAL SERVICES | 7 -> SERVICO GERENCIADO | 8 -> TREINAMENTO | 9 -> BANCO DE HORAS | 99 -> INATIVOS · origem TOTVS: base de produtos (planilha)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 123, 'AD_TIPGRUPO', 'VARCHAR2', '10', '[Tipo do Grupo]', false, NULL, '1;10;11;2;3;4;5;6;7;8;9;99', '1 -> HARDWARE | 10 -> CONSULTORIA | 11 -> FRETE E OUTROS | 2 -> HAAS - LOCACAO | 3 -> LICENCA | 4 -> SUBSCRICAO SAAS | 5 -> SUPORTE | 6 -> PROFESSIONAL SERVICES | 7 -> SERVICO GERENCIADO | 8 -> TREINAMENTO | 9 -> BANCO DE HORAS | 99 -> INATIVOS', true, 'base de produtos (planilha)');
COMMENT ON COLUMN carga.tgfpro."ad_tpsku" IS '[Tipo do SKU] · VARCHAR2(10) · valores: 1 -> Banco de Horas | 10 -> Subscrição (SaaS) | 11 -> Suporte | 12 -> Treinamento | 13 -> Frete / Outros | 2 -> Consultoria | 3 -> Frete/Outros | 4 -> HaaS (Locação) | 5 -> Hardware | 6 -> Inativar | 7 -> Licença | 8 -> Professional Services | 9 -> Serviço Gerenciado · origem TOTVS: base de produtos (planilha)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 124, 'AD_TPSKU', 'VARCHAR2', '10', '[Tipo do SKU]', false, NULL, '1;10;11;12;13;2;3;4;5;6;7;8;9', '1 -> Banco de Horas | 10 -> Subscrição (SaaS) | 11 -> Suporte | 12 -> Treinamento | 13 -> Frete / Outros | 2 -> Consultoria | 3 -> Frete/Outros | 4 -> HaaS (Locação) | 5 -> Hardware | 6 -> Inativar | 7 -> Licença | 8 -> Professional Services | 9 -> Serviço Gerenciado', true, 'base de produtos (planilha)');
COMMENT ON COLUMN carga.tgfpro."agrupmin" IS 'Agrupamento mínimo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 125, 'AGRUPMIN', 'FLOAT', '10,2', 'Agrupamento mínimo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."aliqfecop" IS 'Alíquota FECOP · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 126, 'ALIQFECOP', 'FLOAT', '10,2', 'Alíquota FECOP', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."aliqfethab" IS 'Alíquota FETHAB · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 127, 'ALIQFETHAB', 'FLOAT', '10,2', 'Alíquota FETHAB', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."aliqgeral" IS 'Alíquota Geral · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 128, 'ALIQGERAL', 'FLOAT', '10,2', 'Alíquota Geral', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."aliqicmsintefd" IS 'Alíquota Interna de ICMS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 129, 'ALIQICMSINTEFD', 'FLOAT', '10,2', 'Alíquota Interna de ICMS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."aliqimp" IS 'ALIQIMP · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 130, 'ALIQIMP', 'FLOAT', '10,2', 'ALIQIMP', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."aliqinternacat42" IS 'Alíquota interna para CAT42 · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 131, 'ALIQINTERNACAT42', 'FLOAT', '10,2', 'Alíquota interna para CAT42', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."aliqnac" IS 'ALIQNAC · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 132, 'ALIQNAC', 'FLOAT', '10,2', 'ALIQNAC', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."altura" IS 'Altura · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 133, 'ALTURA', 'FLOAT', '10,2', 'Altura', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."aplicacao" IS 'Aplicações · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 134, 'APLICACAO', 'NUMBER', '10', 'Aplicações', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."apuraprodepe" IS 'Cód. Apur. Inc. PRODEPE/FUNCRESCE · VARCHAR2(2) · valores: 01 -> Sem incentivo | 02 -> Com incentivo';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 135, 'APURAPRODEPE', 'VARCHAR2', '2', 'Cód. Apur. Inc. PRODEPE/FUNCRESCE', false, NULL, '01;02', '01 -> Sem incentivo | 02 -> Com incentivo', false, NULL);
COMMENT ON COLUMN carga.tgfpro."arredpreco" IS 'Múltiplo p/ Preço · NUMBER(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 136, 'ARREDPRECO', 'NUMBER', '10,2', 'Múltiplo p/ Preço', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."atunuversao" IS 'Atualizar versão · CHAR(1)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 137, 'ATUNUVERSAO', 'CHAR', '1', 'Atualizar versão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."bloqvendafrac" IS 'Bloquear venda fracionada? · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 138, 'BLOQVENDAFRAC', 'VARCHAR2', '1', 'Bloquear venda fracionada?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."calcfunttelpro" IS 'Calcular FUNTTEL? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 139, 'CALCFUNTTELPRO', 'CHAR', '1', 'Calcular FUNTTEL?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."calcfustpro" IS 'Calcular FUST? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 140, 'CALCFUSTPRO', 'CHAR', '1', 'Calcular FUST?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."calrupturaestoque" IS 'Calcula Ruptura de Estoque? · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 141, 'CALRUPTURAESTOQUE', 'CHAR', '1', 'Calcula Ruptura de Estoque?', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."camadas" IS 'Camadas · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 142, 'CAMADAS', 'NUMBER', '10', 'Camadas', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."caracteristicas" IS 'Características · VARCHAR2(4000)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 143, 'CARACTERISTICAS', 'VARCHAR2', '4000', 'Características', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."carencia" IS 'Carência (dias) · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 144, 'CARENCIA', 'NUMBER', '10', 'Carência (dias)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."cientifico" IS 'Nome científico · VARCHAR2(80) · origem TOTVS: B5_CEME (80 car.)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 145, 'CIENTIFICO', 'VARCHAR2', '80', 'Nome científico', false, NULL, NULL, NULL, false, 'B5_CEME (80 car.)');
COMMENT ON COLUMN carga.tgfpro."classeagt" IS 'Classe do agrotóxico · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 146, 'CLASSEAGT', 'NUMBER', '10', 'Classe do agrotóxico', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."classetox" IS 'Classe tóxica · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 147, 'CLASSETOX', 'NUMBER', '10', 'Classe tóxica', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."classifcessaoobra" IS 'Classificação Cessão M.d.Obra · NUMBER(10) · valores: 100000001 -> Limpeza, conservação ou zeladoria | 100000002 -> Vigilância ou segurança | 100000003 -> Construção civil | 100000004 -> Serviços de natureza rural | 100000005 -> Digitação | 100000006 -> Preparação de dados para processamento | 100000007 -> Acabamento | 100000008 -> Embalagem | 100000009 -> Acondicionamento | 100000010 -> Cobrança | 100000011 -> Coleta ou reciclagem de lixo ou de resíduos | 100000012 -> Copa | 100000013 -> Hotelaria | 100000014 -> Corte ou ligação de serviços públicos | 100000015 -> Distribuição | 100000016 -> Treinamento e ensino | 100000017 -> Entrega de contas e de documentos | 100000018 -> Ligação de medidores | 100000019 -> Leitura de medidores | 100000020 -> Manutenção de instalações, de máquinas ou de equipamentos | 100000021 -> Montagem | 100000022 -> Operação de máquinas, de equipamentos e de veículos | 100000023 -> Operação de pedágio ou de terminal de transporte | 100000024 -> Operação de transporte de passageiros | 100000025 -> Portaria, recepção ou ascensorista | 100000026 -> Recepção, triagem ou movimentação de materiais | 100000027 -> Promoção de vendas ou de eventos | 100000028 -> Secretaria e expediente | 100000029 -> Saúde | 100000030 -> Telefonia ou telemarketing | 100000031 -> Trabalho temporário na forma da Lei nº 6.019, de janeiro de 1974';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 148, 'CLASSIFCESSAOOBRA', 'NUMBER', '10', 'Classificação Cessão M.d.Obra', false, NULL, '100000001;100000002;100000003;100000004;100000005;100000006;100000007;100000008;100000009;100000010;100000011;100000012;100000013;100000014;100000015;100000016;100000017;100000018;100000019;100000020;100000021;100000022;100000023;100000024;100000025;100000026;100000027;100000028;100000029;100000030;100000031', '100000001 -> Limpeza, conservação ou zeladoria | 100000002 -> Vigilância ou segurança | 100000003 -> Construção civil | 100000004 -> Serviços de natureza rural | 100000005 -> Digitação | 100000006 -> Preparação de dados para processamento | 100000007 -> Acabamento | 100000008 -> Embalagem | 100000009 -> Acondicionamento | 100000010 -> Cobrança | 100000011 -> Coleta ou reciclagem de lixo ou de resíduos | 100000012 -> Copa | 100000013 -> Hotelaria | 100000014 -> Corte ou ligação de serviços públicos | 100000015 -> Distribuição | 100000016 -> Treinamento e ensino | 100000017 -> Entrega de contas e de documentos | 100000018 -> Ligação de medidores | 100000019 -> Leitura de medidores | 100000020 -> Manutenção de instalações, de máquinas ou de equipamentos | 100000021 -> Montagem | 100000022 -> Operação de máquinas, de equipamentos e de veículos | 100000023 -> Operação de pedágio ou de terminal de transporte | 100000024 -> Operação de transporte de passageiros | 100000025 -> Portaria, recepção ou ascensorista | 100000026 -> Recepção, triagem ou movimentação de materiais | 100000027 -> Promoção de vendas ou de eventos | 100000028 -> Secretaria e expediente | 100000029 -> Saúde | 100000030 -> Telefonia ou telemarketing | 100000031 -> Trabalho temporário na forma da Lei nº 6.019, de janeiro de 1974', false, NULL);
COMMENT ON COLUMN carga.tgfpro."classubtrib" IS 'Classificação Substituição Tributária · NUMBER(5) · valores: 1 -> Açucar de cana | 10 -> Tintas e vernizes e outras mercadorias | 11 -> Veículos automotores | 12 -> Outros | 13 -> Lâmina de Barbear, Aparelho de Barbear Descart.e Isqueiro | 14 -> Peças, componentes e acessórios de produtos autopropulsados | 15 -> Materiais de construção, acabamento, bricolagem ou adorno | 16 -> Ferramentas | 17 -> Material de Limpeza | 18 -> Material Elétrico | 19 -> Máquinas e aparelhos mecânicos, elétricos, eletromecânicos e automáticos | 2 -> Carne bovina, bufalina e suína | 20 -> Máquinas e Ferramentas | 3 -> Cerveja/chope/refr., água mineral/pot. envasada e gelo | 4 -> Cigarros e outros produtos derivados do fumo | 5 -> Cimento | 6 -> Derivados de petróleo, lubrificantes e outros produtos | 7 -> Medicamentos e outros produtos | 8 -> Pneumáticos, câmaras de ar e protetores de borracha | 9 -> Sorvetes';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 149, 'CLASSUBTRIB', 'NUMBER', '5', 'Classificação Substituição Tributária', false, NULL, '1;10;11;12;13;14;15;16;17;18;19;2;20;3;4;5;6;7;8;9', '1 -> Açucar de cana | 10 -> Tintas e vernizes e outras mercadorias | 11 -> Veículos automotores | 12 -> Outros | 13 -> Lâmina de Barbear, Aparelho de Barbear Descart.e Isqueiro | 14 -> Peças, componentes e acessórios de produtos autopropulsados | 15 -> Materiais de construção, acabamento, bricolagem ou adorno | 16 -> Ferramentas | 17 -> Material de Limpeza | 18 -> Material Elétrico | 19 -> Máquinas e aparelhos mecânicos, elétricos, eletromecânicos e automáticos | 2 -> Carne bovina, bufalina e suína | 20 -> Máquinas e Ferramentas | 3 -> Cerveja/chope/refr., água mineral/pot. envasada e gelo | 4 -> Cigarros e outros produtos derivados do fumo | 5 -> Cimento | 6 -> Derivados de petróleo, lubrificantes e outros produtos | 7 -> Medicamentos e outros produtos | 8 -> Pneumáticos, câmaras de ar e protetores de borracha | 9 -> Sorvetes', false, NULL);
COMMENT ON COLUMN carga.tgfpro."cnae" IS 'CNAE · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 150, 'CNAE', 'NUMBER', '10', 'CNAE', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."cnpjfabricante" IS 'CNPJ do Fabricante da Mercadoria · VARCHAR2(14)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 151, 'CNPJFABRICANTE', 'VARCHAR2', '14', 'CNPJ do Fabricante da Mercadoria', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codagregacao" IS 'Cód. de Agregação · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 152, 'CODAGREGACAO', 'VARCHAR2', '20', 'Cód. de Agregação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codanp" IS 'Código ANP · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 153, 'CODANP', 'NUMBER', '10', 'Código ANP', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codanvisa" IS 'Cód. ANVISA · VARCHAR2(13)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 154, 'CODANVISA', 'VARCHAR2', '13', 'Cód. ANVISA', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codareasep" IS 'Cód.Área Separação · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 155, 'CODAREASEP', 'NUMBER', '10', 'Cód.Área Separação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codativreintegra" IS 'Código Atividade Reintegra · VARCHAR2(8)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 156, 'CODATIVREINTEGRA', 'VARCHAR2', '8', 'Código Atividade Reintegra', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codautcodif" IS 'Autorização CODIF · VARCHAR2(21)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 157, 'CODAUTCODIF', 'VARCHAR2', '21', 'Autorização CODIF', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codbardifgtin" IS 'Código de Barras diferente do padrão GTIN · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 158, 'CODBARDIFGTIN', 'VARCHAR2', '30', 'Código de Barras diferente do padrão GTIN', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codbartribdifgtin" IS 'Código de Barras da Un. Trib. diferente do padrão GTIN · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 159, 'CODBARTRIBDIFGTIN', 'VARCHAR2', '30', 'Código de Barras da Un. Trib. diferente do padrão GTIN', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codbenefnauf" IS 'Cód. de Benefício Fiscal na UF · VARCHAR2(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 160, 'CODBENEFNAUF', 'VARCHAR2', '10', 'Cód. de Benefício Fiscal na UF', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codcat" IS 'Categoria · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 161, 'CODCAT', 'NUMBER', '10', 'Categoria', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codclastribnac" IS 'Código Classificação Tributária Nacional · VARCHAR2(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 162, 'CODCLASTRIBNAC', 'VARCHAR2', '10', 'Código Classificação Tributária Nacional', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codcomp" IS 'Componente do Serviço · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 163, 'CODCOMP', 'NUMBER', '10', 'Componente do Serviço', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codconfkit" IS 'Código Configuração Kit · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 164, 'CODCONFKIT', 'NUMBER', '10', 'Código Configuração Kit', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codcos" IS 'Status OS · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 165, 'CODCOS', 'NUMBER', '5', 'Status OS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codcpr" IS 'Classificação · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 166, 'CODCPR', 'NUMBER', '10', 'Classificação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codcprb" IS 'Cód. Atividade CPRB (Reintegra/Prev.) · VARCHAR2(8)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 167, 'CODCPRB', 'VARCHAR2', '8', 'Cód. Atividade CPRB (Reintegra/Prev.)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codctactb" IS 'Conta contábil 1 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 168, 'CODCTACTB', 'NUMBER', '10', 'Conta contábil 1', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codctactbefd" IS 'Conta Contábil para EFD · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 169, 'CODCTACTBEFD', 'NUMBER', '10', 'Conta Contábil para EFD', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codctactb2" IS 'Conta contábil 2 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 170, 'CODCTACTB2', 'NUMBER', '10', 'Conta contábil 2', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codctactb3" IS 'Conta contábil 3 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 171, 'CODCTACTB3', 'NUMBER', '10', 'Conta contábil 3', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codctactb4" IS 'Conta contábil 4 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 172, 'CODCTACTB4', 'NUMBER', '10', 'Conta contábil 4', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codenqipient" IS 'Código Enq. Legal IPI Entrada · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 173, 'CODENQIPIENT', 'NUMBER', '5', 'Código Enq. Legal IPI Entrada', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codenqipisai" IS 'Código Enq. Legal IPI Saída · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 174, 'CODENQIPISAI', 'NUMBER', '5', 'Código Enq. Legal IPI Saída', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codespecst" IS 'CEST - Código Especificador ST · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 175, 'CODESPECST', 'NUMBER', '10', 'CEST - Código Especificador ST', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codfab" IS 'Cód. Fabricante · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 176, 'CODFAB', 'NUMBER', '10', 'Cód. Fabricante', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codfci" IS 'Código da FCI · VARCHAR2(36)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 177, 'CODFCI', 'VARCHAR2', '36', 'Código da FCI', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codfiltro" IS 'Filtro p/ Cálc.Custo baseado no Financeiro · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 178, 'CODFILTRO', 'NUMBER', '5', 'Filtro p/ Cálc.Custo baseado no Financeiro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codfiltrocta" IS 'Filtro p/ Cálc.Custo baseado em Lanç. Contábeis · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 179, 'CODFILTROCTA', 'NUMBER', '5', 'Filtro p/ Cálc.Custo baseado em Lanç. Contábeis', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codfiltroreq" IS 'Filtro p/ Cálc.Custo baseado na Requisição · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 180, 'CODFILTROREQ', 'NUMBER', '5', 'Filtro p/ Cálc.Custo baseado na Requisição', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codformaponta" IS 'Fórmula Apontamento · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 181, 'CODFORMAPONTA', 'NUMBER', '5', 'Fórmula Apontamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codformprec" IS 'Fórmula de precificação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 182, 'CODFORMPREC', 'NUMBER', '5', 'Fórmula de precificação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codgar" IS 'Extensão de garantia · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 183, 'CODGAR', 'NUMBER', '10', 'Extensão de garantia', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codgenero" IS 'Gênero · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 184, 'CODGENERO', 'NUMBER', '10', 'Gênero', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codgprod" IS 'Grupo Produção · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 185, 'CODGPROD', 'NUMBER', '10', 'Grupo Produção', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codicmsfast" IS 'Alíquota ICMS do Fast Service · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 186, 'CODICMSFAST', 'FLOAT', '10,2', 'Alíquota ICMS do Fast Service', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codidcnae" IS 'Código ID CNAE · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 187, 'CODIDCNAE', 'NUMBER', '10', 'Código ID CNAE', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codigonfcom" IS 'Cód. Item NFCom · VARCHAR2(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 188, 'CODIGONFCOM', 'VARCHAR2', '10', 'Cód. Item NFCom', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codindoperprod" IS 'Código Indicador de Operação de Fornecimento (indoper) · VARCHAR2(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 189, 'CODINDOPERPROD', 'VARCHAR2', '10', 'Código Indicador de Operação de Fornecimento (indoper)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codipi" IS 'IPI · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 190, 'CODIPI', 'NUMBER', '5', 'IPI', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codlocalpadrao" IS 'Local Padrão · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 191, 'CODLOCALPADRAO', 'NUMBER', '10', 'Local Padrão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codlst" IS 'Tipo de Serviço · NUMBER(10) · origem TOTVS: B1_CODISS';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 192, 'CODLST', 'NUMBER', '10', 'Tipo de Serviço', false, NULL, NULL, NULL, false, 'B1_CODISS');
COMMENT ON COLUMN carga.tgfpro."codmarca" IS 'Marca · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 193, 'CODMARCA', 'NUMBER', '10', 'Marca', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codnatrend" IS 'Código Natureza Rendimento · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 194, 'CODNATREND', 'NUMBER', '10', 'Código Natureza Rendimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codnbs" IS 'Código NBS · VARCHAR2(9) · origem TOTVS: B5_NBS';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 195, 'CODNBS', 'VARCHAR2', '9', 'Código NBS', false, NULL, NULL, NULL, false, 'B5_NBS');
COMMENT ON COLUMN carga.tgfpro."codpais" IS 'País de origem · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 196, 'CODPAIS', 'NUMBER', '5', 'País de origem', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codparcconsig" IS 'Parceiro Consignante · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 197, 'CODPARCCONSIG', 'NUMBER', '10', 'Parceiro Consignante', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codparcforn" IS 'Parceiro Fornecedor preferencial · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 198, 'CODPARCFORN', 'NUMBER', '10', 'Parceiro Fornecedor preferencial', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codpat" IS 'Princ. Ativo Medicamento · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 199, 'CODPAT', 'NUMBER', '10', 'Princ. Ativo Medicamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codprodagrupapt" IS 'Produto/Serviço p/ agrupar apontamento · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 200, 'CODPRODAGRUPAPT', 'NUMBER', '10', 'Produto/Serviço p/ agrupar apontamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codprodagrupaptenc" IS 'Produto/Serviço p/ agrupar apontamento de encarregado · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 201, 'CODPRODAGRUPAPTENC', 'NUMBER', '10', 'Produto/Serviço p/ agrupar apontamento de encarregado', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codprodroi" IS 'Número do Item (Portaria 384/01) · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 202, 'CODPRODROI', 'VARCHAR2', '2', 'Número do Item (Portaria 384/01)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codprodsubkit" IS 'Código do Produto Substituto do Kit · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 203, 'CODPRODSUBKIT', 'NUMBER', '10', 'Código do Produto Substituto do Kit', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codprodsubst" IS 'Código do Produto Substituto · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 204, 'CODPRODSUBST', 'NUMBER', '10', 'Código do Produto Substituto', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codregmapa" IS 'Registro no M.A.P.A · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 205, 'CODREGMAPA', 'VARCHAR2', '20', 'Registro no M.A.P.A', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codrfa" IS 'Regra armazenagem · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 206, 'CODRFA', 'NUMBER', '10', 'Regra armazenagem', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codservtelecom" IS 'Cód. Serviço de Telecomunicação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 207, 'CODSERVTELECOM', 'NUMBER', '5', 'Cód. Serviço de Telecomunicação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codtab" IS 'Tabela c/ base p/ substituição na venda · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 208, 'CODTAB', 'NUMBER', '5', 'Tabela c/ base p/ substituição na venda', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codter" IS 'Classe Terapêutica · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 209, 'CODTER', 'NUMBER', '10', 'Classe Terapêutica', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codtribmuniss" IS 'Cód. Trib. Município NFS-e · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 210, 'CODTRIBMUNISS', 'VARCHAR2', '20', 'Cód. Trib. Município NFS-e', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codvolcompra" IS 'Unid. Compra · VARCHAR2(6) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 211, 'CODVOLCOMPRA', 'VARCHAR2', '6', 'Unid. Compra', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codvolfethab" IS 'Unidade Padrão p/ FETHAB · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 212, 'CODVOLFETHAB', 'VARCHAR2', '6', 'Unidade Padrão p/ FETHAB', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codvolkanban" IS 'Unidade de movimentação padrão · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 213, 'CODVOLKANBAN', 'VARCHAR2', '6', 'Unidade de movimentação padrão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codvolpesovar" IS 'Unidade de separação para produtos com peso variável · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 214, 'CODVOLPESOVAR', 'VARCHAR2', '6', 'Unidade de separação para produtos com peso variável', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codvolplan" IS 'Unid. Planejamento · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 215, 'CODVOLPLAN', 'VARCHAR2', '6', 'Unid. Planejamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codvolres" IS 'Unidade para Resumo de Entrega · VARCHAR2(6)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 216, 'CODVOLRES', 'VARCHAR2', '6', 'Unidade para Resumo de Entrega', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."codvtp" IS 'Meio de transporte · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 217, 'CODVTP', 'NUMBER', '10', 'Meio de transporte', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."comercializacaoagri" IS 'Comercialização Agrícola? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 218, 'COMERCIALIZACAOAGRI', 'CHAR', '1', 'Comercialização Agrícola?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."comger" IS '% Comissão gerente · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 219, 'COMGER', 'FLOAT', '10,2', '% Comissão gerente', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."compldesc" IS 'Complemento · VARCHAR2(100)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 220, 'COMPLDESC', 'VARCHAR2', '100', 'Complemento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."componobrig" IS 'Validação de componentes · VARCHAR2(1) · valores: I -> Qtd.Iguais | N -> Opcional | S -> Obrigatório';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 221, 'COMPONOBRIG', 'VARCHAR2', '1', 'Validação de componentes', false, NULL, 'I;N;S', 'I -> Qtd.Iguais | N -> Opcional | S -> Obrigatório', false, NULL);
COMMENT ON COLUMN carga.tgfpro."comvend" IS '% Comissão vendedor · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 222, 'COMVEND', 'FLOAT', '10,2', '% Comissão vendedor', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."concentracao" IS 'Concentração · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 223, 'CONCENTRACAO', 'VARCHAR2', '30', 'Concentração', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."conestorigprod" IS 'Controla estoque por origem de produto · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 224, 'CONESTORIGPROD', 'CHAR', '1', 'Controla estoque por origem de produto', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."consprodcat42" IS 'Considerar produto na geração da Cat 42? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 225, 'CONSPRODCAT42', 'CHAR', '1', 'Considerar produto na geração da Cat 42?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."controlmedic" IS 'Realiza controle por medição · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 226, 'CONTROLMEDIC', 'CHAR', '1', 'Realiza controle por medição', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."convervol" IS 'Conversão de Volume · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 227, 'CONVERVOL', 'FLOAT', '10,2', 'Conversão de Volume', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."corfontconspreco" IS 'Cor da Fonte · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 228, 'CORFONTCONSPRECO', 'NUMBER', '10', 'Cor da Fonte', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."corfundoconspreco" IS 'Cor do Fundo · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 229, 'CORFUNDOCONSPRECO', 'NUMBER', '10', 'Cor do Fundo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."credpiscofinsaquipar" IS 'Parcelas Créd. PIS/COFINS sobre Aquisição · NUMBER(2) · valores: 12 -> 12 Parcelas | 48 -> 48 Parcelas';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 230, 'CREDPISCOFINSAQUIPAR', 'NUMBER', '2', 'Parcelas Créd. PIS/COFINS sobre Aquisição', false, NULL, '12;48', '12 -> 12 Parcelas | 48 -> 48 Parcelas', false, NULL);
COMMENT ON COLUMN carga.tgfpro."cstipient" IS 'Código Sit.Trib.IPI Entrada · NUMBER(5) · valores: -1 -> (-1)-Não sujeita ao IPI | 0 -> 00-Entrada c/Recuperação de Crédito | 1 -> 01-Entrada c/Alíquota zero | 2 -> 02-Entrada Isenta | 3 -> 03-Entrada Não Tributada | 4 -> 04-Entrada Imune | 49 -> 49-Outras Entradas | 5 -> 05-Entrada c/Suspensão';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 231, 'CSTIPIENT', 'NUMBER', '5', 'Código Sit.Trib.IPI Entrada', false, NULL, '-1;0;1;2;3;4;49;5', '-1 -> (-1)-Não sujeita ao IPI | 0 -> 00-Entrada c/Recuperação de Crédito | 1 -> 01-Entrada c/Alíquota zero | 2 -> 02-Entrada Isenta | 3 -> 03-Entrada Não Tributada | 4 -> 04-Entrada Imune | 49 -> 49-Outras Entradas | 5 -> 05-Entrada c/Suspensão', false, NULL);
COMMENT ON COLUMN carga.tgfpro."cstipisai" IS 'Código Sit.Trib.IPI Saída · NUMBER(5) · valores: -1 -> (-1)-Não sujeita ao IPI | 50 -> 50-Saída Tributada | 51 -> 51-Saída c/Alíquota zero | 52 -> 52-Saída Isenta | 53 -> 53-Saída Não Tributada | 54 -> 54-Saída Imune | 55 -> 55-Saída c/Suspensão | 99 -> 99-Outras Saídas';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 232, 'CSTIPISAI', 'NUMBER', '5', 'Código Sit.Trib.IPI Saída', false, NULL, '-1;50;51;52;53;54;55;99', '-1 -> (-1)-Não sujeita ao IPI | 50 -> 50-Saída Tributada | 51 -> 51-Saída c/Alíquota zero | 52 -> 52-Saída Isenta | 53 -> 53-Saída Não Tributada | 54 -> 54-Saída Imune | 55 -> 55-Saída c/Suspensão | 99 -> 99-Outras Saídas', false, NULL);
COMMENT ON COLUMN carga.tgfpro."cultura" IS 'Nome da cultura · VARCHAR2(80)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 233, 'CULTURA', 'VARCHAR2', '80', 'Nome da cultura', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."deccusto" IS 'Decimais para o custo · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 234, 'DECCUSTO', 'NUMBER', '5', 'Decimais para o custo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."decqtd" IS 'Decimais para quantidade · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 235, 'DECQTD', 'NUMBER', '5', 'Decimais para quantidade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."decvlr" IS 'Decimais para o valor · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 236, 'DECVLR', 'NUMBER', '5', 'Decimais para o valor', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."descmax" IS '% Desconto Máximo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 237, 'DESCMAX', 'FLOAT', '10,2', '% Desconto Máximo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."descmaxflex" IS '% Desconto Máximo Flex · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 238, 'DESCMAXFLEX', 'FLOAT', '10,2', '% Desconto Máximo Flex', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."descproddrcst" IS 'Desconsiderar produto na geração da DRCST? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 239, 'DESCPRODDRCST', 'CHAR', '1', 'Desconsiderar produto na geração da DRCST?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."descranp" IS 'Descrição ANP · VARCHAR2(95)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 240, 'DESCRANP', 'VARCHAR2', '95', 'Descrição ANP', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."descrprodnfe" IS 'Descrição para NFE · VARCHAR2(50)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 241, 'DESCRPRODNFE', 'VARCHAR2', '50', 'Descrição para NFE', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."descvenconsul" IS 'Desconsiderar nos result. venda consultiva · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 242, 'DESCVENCONSUL', 'CHAR', '1', 'Desconsiderar nos result. venda consultiva', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."desdesccalcpis" IS 'Desconsiderar desconto no cálculo de PIS/COFINS? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 243, 'DESDESCCALCPIS', 'CHAR', '1', 'Desconsiderar desconto no cálculo de PIS/COFINS?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."desviomaxtolconfsep" IS 'Desvio máximo tolerado na conferência da separação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 244, 'DESVIOMAXTOLCONFSEP', 'NUMBER', '5', 'Desvio máximo tolerado na conferência da separação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."desviomintolconfsep" IS 'Desvio mínimo tolerado na conferência da separação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 245, 'DESVIOMINTOLCONFSEP', 'NUMBER', '5', 'Desvio mínimo tolerado na conferência da separação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."diasexpedicao" IS 'Dias para Expedição · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 246, 'DIASEXPEDICAO', 'NUMBER', '10', 'Dias para Expedição', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."dosagem" IS 'Dosagem indicada · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 247, 'DOSAGEM', 'FLOAT', '10,2', 'Dosagem indicada', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."dosagempor" IS 'Qtd.Hectares/dosagem · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 248, 'DOSAGEMPOR', 'FLOAT', '10,2', 'Qtd.Hectares/dosagem', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."dtalteremq" IS 'Data de Alteração (Estoque Máximo) (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 249, 'DTALTEREMQ', 'DATE', NULL, 'Data de Alteração (Estoque Máximo) (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."dtalteresq" IS 'Data de Alteração (Estoque de Segurança) (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 250, 'DTALTERESQ', 'DATE', NULL, 'Data de Alteração (Estoque de Segurança) (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."dtsubst" IS 'Data da Substituição do Produto (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 251, 'DTSUBST', 'DATE', NULL, 'Data da Substituição do Produto (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."endimagem" IS 'Endereço da Imagem · VARCHAR2(200)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 252, 'ENDIMAGEM', 'VARCHAR2', '200', 'Endereço da Imagem', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."endmodrotulo" IS 'Endereço do Modelo do Rótulo · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 253, 'ENDMODROTULO', 'VARCHAR2', '255', 'Endereço do Modelo do Rótulo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."epocaaplic" IS 'Época de aplicação · VARCHAR2(120)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 254, 'EPOCAAPLIC', 'VARCHAR2', '120', 'Época de aplicação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."espessura" IS 'Espessura/Profundidade · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 255, 'ESPESSURA', 'FLOAT', '10,2', 'Espessura/Profundidade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."estmax" IS 'Estoque Máximo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 256, 'ESTMAX', 'FLOAT', '10,2', 'Estoque Máximo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."estmaxdias" IS 'Estoque Máximo (dias úteis) · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 257, 'ESTMAXDIAS', 'NUMBER', '5', 'Estoque Máximo (dias úteis)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."estmin" IS 'Estoque Mínimo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 258, 'ESTMIN', 'FLOAT', '10,2', 'Estoque Mínimo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."estsegdias" IS 'Estoque de Segurança (dias úteis) · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 259, 'ESTSEGDIAS', 'NUMBER', '5', 'Estoque de Segurança (dias úteis)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."excluirconf" IS 'Excluir do processo de conferência · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 260, 'EXCLUIRCONF', 'CHAR', '1', 'Excluir do processo de conferência', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."exigebenefic" IS 'Exige beneficiamento · VARCHAR2(1) · default N';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 261, 'EXIGEBENEFIC', 'VARCHAR2', '1', 'Exige beneficiamento', false, 'N', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."exigelastrocamadas" IS 'Exige Lastro e Camadas · CHAR(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 262, 'EXIGELASTROCAMADAS', 'CHAR', '1', 'Exige Lastro e Camadas', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."fabricante" IS 'Fabricante · VARCHAR2(80) · origem TOTVS: B1_FABRIC';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 263, 'FABRICANTE', 'VARCHAR2', '80', 'Fabricante', false, NULL, NULL, NULL, false, 'B1_FABRIC');
COMMENT ON COLUMN carga.tgfpro."fattotal" IS 'Faturar Total · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 264, 'FATTOTAL', 'VARCHAR2', '1', 'Faturar Total', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."formulacao" IS 'Formulação · VARCHAR2(180)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 265, 'FORMULACAO', 'VARCHAR2', '180', 'Formulação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."fragmentalote" IS 'Fragmenta lote no envio para separação · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 266, 'FRAGMENTALOTE', 'VARCHAR2', '1', 'Fragmenta lote no envio para separação', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."gerimpnretreinfaq" IS 'Gera Imposto não-retido evento 2055 da EFD-Reinf? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 267, 'GERIMPNRETREINFAQ', 'CHAR', '1', 'Gera Imposto não-retido evento 2055 da EFD-Reinf?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupodescprod" IS 'Grupo Desconto · VARCHAR2(15)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 268, 'GRUPODESCPROD', 'VARCHAR2', '15', 'Grupo Desconto', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupoibscbs" IS 'Grupo IBS/CBS · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 269, 'GRUPOIBSCBS', 'NUMBER', '10', 'Grupo IBS/CBS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupoicms" IS 'Grupo ICMS · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 270, 'GRUPOICMS', 'NUMBER', '10', 'Grupo ICMS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupoicms2" IS 'Grupo de ICMS 2 · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 271, 'GRUPOICMS2', 'NUMBER', '10', 'Grupo de ICMS 2', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupois" IS 'Grupo IS · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 272, 'GRUPOIS', 'NUMBER', '10', 'Grupo IS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupoquimico" IS 'Grupo químico · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 273, 'GRUPOQUIMICO', 'NUMBER', '10', 'Grupo químico', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."grupotransg" IS 'Grupo transg. · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 274, 'GRUPOTRANSG', 'NUMBER', '10', 'Grupo transg.', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."homepage" IS 'Home Page · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 275, 'HOMEPAGE', 'VARCHAR2', '255', 'Home Page', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."idenotc" IS 'Identificação de OTC · VARCHAR2(30) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 276, 'IDENOTC', 'VARCHAR2', '30', 'Identificação de OTC', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."idenportaria" IS 'Identificação de Portaria · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 277, 'IDENPORTARIA', 'VARCHAR2', '30', 'Identificação de Portaria', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."identimob" IS 'Identificação do Imobilizado · NUMBER(5) · valores: 1 -> Edif.e Benfeitorias em Imóveis Próprios | 2 -> Edif.e Benfeitorias em Imóveis de Terceiros | 3 -> Instalações | 4 -> Máquinas | 5 -> Equipamentos | 6 -> Veículos | 99 -> Outros';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 278, 'IDENTIMOB', 'NUMBER', '5', 'Identificação do Imobilizado', false, NULL, '1;2;3;4;5;6;99', '1 -> Edif.e Benfeitorias em Imóveis Próprios | 2 -> Edif.e Benfeitorias em Imóveis de Terceiros | 3 -> Instalações | 4 -> Máquinas | 5 -> Equipamentos | 6 -> Veículos | 99 -> Outros', false, NULL);
COMMENT ON COLUMN carga.tgfpro."idgrade" IS 'Modelo de Grade · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 279, 'IDGRADE', 'NUMBER', '10', 'Modelo de Grade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."impetiqsepwms" IS 'Imprime etiqueta para separação · CHAR(1) · valores: N -> Não | P -> Sim (por produto) | S -> Sim (por unidade)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 280, 'IMPETIQSEPWMS', 'CHAR', '1', 'Imprime etiqueta para separação', false, NULL, 'N;P;S', 'N -> Não | P -> Sim (por produto) | S -> Sim (por unidade)', false, NULL);
COMMENT ON COLUMN carga.tgfpro."incpesobruto" IS 'Incremento de peso bruto · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 281, 'INCPESOBRUTO', 'FLOAT', '10,2', 'Incremento de peso bruto', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."incpesoliquido" IS 'Incremento de peso líquido · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 282, 'INCPESOLIQUIDO', 'FLOAT', '10,2', 'Incremento de peso líquido', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."indescala" IS 'Indicador de Escala Relevante · CHAR(1) · valores: N -> Produzido em Escala NÃO Relevante | S -> Produzido em Escala Relevante | null -> Não se aplica';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 283, 'INDESCALA', 'CHAR', '1', 'Indicador de Escala Relevante', false, NULL, 'N;S;null', 'N -> Produzido em Escala NÃO Relevante | S -> Produzido em Escala Relevante | null -> Não se aplica', false, NULL);
COMMENT ON COLUMN carga.tgfpro."indespprodepe" IS 'Indicador Esp. Inc. PRODEPE/FUNCRESCE · VARCHAR2(2) · valores: 01 -> Sem incentivo | 02 -> Com incentivo';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 284, 'INDESPPRODEPE', 'VARCHAR2', '2', 'Indicador Esp. Inc. PRODEPE/FUNCRESCE', false, NULL, '01;02', '01 -> Sem incentivo | 02 -> Com incentivo', false, NULL);
COMMENT ON COLUMN carga.tgfpro."indtiprefbcicmsst" IS 'Indicador de Tipo de Referência da BC do ICMS ST · CHAR(1) · valores: 0 -> 0 - Base de cálculo referente ao preço tabelado ou preço máximo sugerido | 1 -> 1 - Base cálculo – Margem de valor agregado | 2 -> 2 - Base de cálculo referente à Lista Negativa | 3 -> 3 - Base de cálculo referente à Lista Positiva | 4 -> 4 - Base de cálculo referente à Lista Neutra';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 285, 'INDTIPREFBCICMSST', 'CHAR', '1', 'Indicador de Tipo de Referência da BC do ICMS ST', false, NULL, '0;1;2;3;4', '0 -> 0 - Base de cálculo referente ao preço tabelado ou preço máximo sugerido | 1 -> 1 - Base cálculo – Margem de valor agregado | 2 -> 2 - Base de cálculo referente à Lista Negativa | 3 -> 3 - Base de cálculo referente à Lista Positiva | 4 -> 4 - Base de cálculo referente à Lista Neutra', false, NULL);
COMMENT ON COLUMN carga.tgfpro."integrafox" IS 'Integra com Sankhya Checkout · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 286, 'INTEGRAFOX', 'NUMBER', '10', 'Integra com Sankhya Checkout', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."intervalo" IS 'Intervalo (dias) · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 287, 'INTERVALO', 'NUMBER', '10', 'Intervalo (dias)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."largura" IS 'Largura · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 288, 'LARGURA', 'FLOAT', '10,2', 'Largura', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."lastro" IS 'Lastro · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 289, 'LASTRO', 'NUMBER', '10', 'Lastro', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."leadtime" IS 'Lead time de compra · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 290, 'LEADTIME', 'NUMBER', '10', 'Lead time de compra', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."liscontest" IS 'Lista Controle de estoque · VARCHAR2(4000)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 291, 'LISCONTEST', 'VARCHAR2', '4000', 'Lista Controle de estoque', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."localizacao" IS 'Localização · VARCHAR2(15)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 292, 'LOCALIZACAO', 'VARCHAR2', '15', 'Localização', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."lotecompras" IS 'Lote de Compra (dias úteis) · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 293, 'LOTECOMPRAS', 'NUMBER', '5', 'Lote de Compra (dias úteis)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."manejoint" IS 'Manejo integrado · VARCHAR2(120)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 294, 'MANEJOINT', 'VARCHAR2', '120', 'Manejo integrado', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."marglucro" IS '% Margem de lucro · FLOAT(10,2) · origem TOTVS: B1_OUTIMP';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 295, 'MARGLUCRO', 'FLOAT', '10,2', '% Margem de lucro', false, NULL, NULL, NULL, false, 'B1_OUTIMP');
COMMENT ON COLUMN carga.tgfpro."maxmulteconect" IS 'Máx. Multiplicador · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 296, 'MAXMULTECONECT', 'NUMBER', '5', 'Máx. Multiplicador', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."medaux" IS 'Medida auxiliar · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 297, 'MEDAUX', 'FLOAT', '10,2', 'Medida auxiliar', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."modetiqsepwms" IS 'Modelo de etiqueta para separação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 298, 'MODETIQSEPWMS', 'NUMBER', '5', 'Modelo de etiqueta para separação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."modoaplic" IS 'Modo de aplicação · VARCHAR2(240)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 299, 'MODOAPLIC', 'VARCHAR2', '240', 'Modo de aplicação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."motisencaoanvisa" IS 'Motivo Isenção Anvisa · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 300, 'MOTISENCAOANVISA', 'VARCHAR2', '255', 'Motivo Isenção Anvisa', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."motivoincexc" IS 'Filtro para motivos SubOS · VARCHAR2(1) · valores: E -> Exceção (Não pode ser usado com) | I -> Restrição (Só pode ser usado com) | N -> Nenhum';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 301, 'MOTIVOINCEXC', 'VARCHAR2', '1', 'Filtro para motivos SubOS', false, NULL, 'E;I;N', 'E -> Exceção (Não pode ser usado com) | I -> Restrição (Só pode ser usado com) | N -> Nenhum', false, NULL);
COMMENT ON COLUMN carga.tgfpro."multipvenda" IS 'Multiplicador para venda · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 302, 'MULTIPVENDA', 'FLOAT', '10,2', 'Multiplicador para venda', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."mvaoriginaladrcst" IS 'MVA Original para ADRC-ST (PR) · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 303, 'MVAORIGINALADRCST', 'FLOAT', '10,2', 'MVA Original para ADRC-ST (PR)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."mvaoriginaldrcst" IS 'MVA Original para DRCST · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 304, 'MVAORIGINALDRCST', 'FLOAT', '10,2', 'MVA Original para DRCST', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."mvapadrao" IS 'MVA Padrão · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 305, 'MVAPADRAO', 'FLOAT', '10,2', 'MVA Padrão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."m3" IS 'Metros Cúbicos · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 306, 'M3', 'FLOAT', '10,2', 'Metros Cúbicos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."natefdcontm410m810" IS 'Cód. Natureza (PIS/COFINS M410/M810) · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 307, 'NATEFDCONTM410M810', 'NUMBER', '5', 'Cód. Natureza (PIS/COFINS M410/M810)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."naturezaoperdes" IS 'Natureza da Operação de Declaração Eletrônica de Serviços · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 308, 'NATUREZAOPERDES', 'VARCHAR2', '2', 'Natureza da Operação de Declaração Eletrônica de Serviços', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."nometab" IS 'Nome da tabela · VARCHAR2(32)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 309, 'NOMETAB', 'VARCHAR2', '32', 'Nome da tabela', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."notifconf" IS 'Notificação para conferência · VARCHAR2(500)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 310, 'NOTIFCONF', 'VARCHAR2', '500', 'Notificação para conferência', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."nprocsuframa" IS 'Número do Processo na Suframa · VARCHAR2(12)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 311, 'NPROCSUFRAMA', 'VARCHAR2', '12', 'Número do Processo na Suframa', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."nroprocesso" IS 'Nro do Processo Judicial/Adm (ISS) · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 312, 'NROPROCESSO', 'VARCHAR2', '30', 'Nro do Processo Judicial/Adm (ISS)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."numitemrea" IS 'Nro.Item REA/ICMS · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 313, 'NUMITEMREA', 'NUMBER', '10', 'Nro.Item REA/ICMS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."nurfe" IS 'Modelo de etiqueta · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 314, 'NURFE', 'NUMBER', '10', 'Modelo de etiqueta', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."nuversao" IS 'Versão · NUMBER(19)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 315, 'NUVERSAO', 'NUMBER', '19', 'Versão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."obraconstcivil" IS 'Obra de Construção Civil · NUMBER(5) · valores: 1 -> 1 - Empreitada Total | 2 -> 2 - Empreitada Parcial';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 316, 'OBRACONSTCIVIL', 'NUMBER', '5', 'Obra de Construção Civil', false, NULL, '1;2', '1 -> 1 - Empreitada Total | 2 -> 2 - Empreitada Parcial', false, NULL);
COMMENT ON COLUMN carga.tgfpro."obsetiqueta" IS 'Observação · VARCHAR2(120)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 317, 'OBSETIQUETA', 'VARCHAR2', '120', 'Observação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."obtstantmedent" IS 'Obtém ST Anterior pela média das entradas? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 318, 'OBTSTANTMEDENT', 'CHAR', '1', 'Obtém ST Anterior pela média das entradas?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."opeexpfethab" IS 'Resp. pelo Recolhimento em Operações de Exportação · CHAR(1) · valores: D -> Destinatário | R -> Remetente';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 319, 'OPEEXPFETHAB', 'CHAR', '1', 'Resp. pelo Recolhimento em Operações de Exportação', false, NULL, 'D;R', 'D -> Destinatário | R -> Remetente', false, NULL);
COMMENT ON COLUMN carga.tgfpro."opeintestfethab" IS 'Resp. pelo Recolhimento em Operações Interestaduais · CHAR(1) · valores: D -> Destinatário | R -> Remetente';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 320, 'OPEINTESTFETHAB', 'CHAR', '1', 'Resp. pelo Recolhimento em Operações Interestaduais', false, NULL, 'D;R', 'D -> Destinatário | R -> Remetente', false, NULL);
COMMENT ON COLUMN carga.tgfpro."opeintfethab" IS 'Resp. pelo Recolhimento em Operações Internas · CHAR(1) · valores: D -> Destinatário | R -> Remetente';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 321, 'OPEINTFETHAB', 'CHAR', '1', 'Resp. pelo Recolhimento em Operações Internas', false, NULL, 'D;R', 'D -> Destinatário | R -> Remetente', false, NULL);
COMMENT ON COLUMN carga.tgfpro."ordemmedida" IS 'Ordem medida · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 322, 'ORDEMMEDIDA', 'FLOAT', '10,2', 'Ordem medida', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."origprod" IS 'Origem do produto · VARCHAR2(1) · default 0 · valores: 0 -> 0-Nacional, exceto as indicadas nos códigos 3, 4, 5 e 8 | 1 -> 1-Estrangeira, importação direta, exceto a indicada no código 6 | 2 -> 2-Estrangeira, adquirida no mercado interno, exceto a indicada no código 7 | 3 -> 3-Nacional, mercadoria ou bem com conteúdo de importação superior a 40% e inferior ou igual a 70% | 4 -> 4-Nacional, cuja produção tenha sido feita em conformidade com os processos produtivos básicos | 5 -> 5-Nacional, mercadoria ou bem com conteúdo de importação inferior ou igual a 40% | 6 -> 6-Estrangeira, importação direta, sem similar nacional, constante em lista da CAMEX | 7 -> 7-Estrangeira, adquirida no mercado interno, sem similar nacional, constante em lista da CAMEX | 8 -> 8-Nacional, mercadoria ou bem com Conteúdo de Importação superior a 70% · origem TOTVS: B1_ORIGEM';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 323, 'ORIGPROD', 'VARCHAR2', '1', 'Origem do produto', false, '0', '0;1;2;3;4;5;6;7;8', '0 -> 0-Nacional, exceto as indicadas nos códigos 3, 4, 5 e 8 | 1 -> 1-Estrangeira, importação direta, exceto a indicada no código 6 | 2 -> 2-Estrangeira, adquirida no mercado interno, exceto a indicada no código 7 | 3 -> 3-Nacional, mercadoria ou bem com conteúdo de importação superior a 40% e inferior ou igual a 70% | 4 -> 4-Nacional, cuja produção tenha sido feita em conformidade com os processos produtivos básicos | 5 -> 5-Nacional, mercadoria ou bem com conteúdo de importação inferior ou igual a 40% | 6 -> 6-Estrangeira, importação direta, sem similar nacional, constante em lista da CAMEX | 7 -> 7-Estrangeira, adquirida no mercado interno, sem similar nacional, constante em lista da CAMEX | 8 -> 8-Nacional, mercadoria ou bem com Conteúdo de Importação superior a 70%', false, 'B1_ORIGEM');
COMMENT ON COLUMN carga.tgfpro."participaadrcst" IS 'Considerar geração da ADRC-ST (PR)? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 324, 'PARTICIPAADRCST', 'CHAR', '1', 'Considerar geração da ADRC-ST (PR)?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."percaumentcusto" IS '% Aviso Var. Custo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 325, 'PERCAUMENTCUSTO', 'FLOAT', '10,2', '% Aviso Var. Custo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percentseppul" IS 'Percentual para separação pulmão(0-100) · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 326, 'PERCENTSEPPUL', 'FLOAT', '10,2', 'Percentual para separação pulmão(0-100)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percindmistura" IS 'Percentual do Índice de Mistura · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 327, 'PERCINDMISTURA', 'FLOAT', '10,2', 'Percentual do Índice de Mistura', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percinssespecial" IS '% INSS Especial · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 328, 'PERCINSSESPECIAL', 'FLOAT', '10,2', '% INSS Especial', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percirf" IS '% IRF · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 329, 'PERCIRF', 'FLOAT', '10,2', '% IRF', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percmistglp" IS 'Percentual de mistura GLP · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 330, 'PERCMISTGLP', 'FLOAT', '10,2', 'Percentual de mistura GLP', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percmistgni" IS 'Percentual de mistura de Gás Natural Importado · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 331, 'PERCMISTGNI', 'FLOAT', '10,2', 'Percentual de mistura de Gás Natural Importado', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percmistgnn" IS 'Percentual de mistura de Gás Natural Nacional · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 332, 'PERCMISTGNN', 'FLOAT', '10,2', 'Percentual de mistura de Gás Natural Nacional', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percquebratec" IS '% Quebra Técnica · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 333, 'PERCQUEBRATEC', 'FLOAT', '10,2', '% Quebra Técnica', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."percredbaseicmsefet" IS 'Perc. Red. Base Icms Efetivo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 334, 'PERCREDBASEICMSEFET', 'FLOAT', '10,2', 'Perc. Red. Base Icms Efetivo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."perctolpesomaior" IS '% de tolerância de peso a maior no recebimento · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 335, 'PERCTOLPESOMAIOR', 'FLOAT', '10,2', '% de tolerância de peso a maior no recebimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."perctolpesomaiorsep" IS '% de tolerância de peso a maior na separação · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 336, 'PERCTOLPESOMAIORSEP', 'FLOAT', '10,2', '% de tolerância de peso a maior na separação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."perctolpesomenor" IS '% de tolerância de peso a menor no recebimento · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 337, 'PERCTOLPESOMENOR', 'FLOAT', '10,2', '% de tolerância de peso a menor no recebimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."perctolpesomenorsep" IS '% de tolerância de peso a menor na separação · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 338, 'PERCTOLPESOMENORSEP', 'FLOAT', '10,2', '% de tolerância de peso a menor na separação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."prazoval" IS 'Prazo validade/tolerância · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 339, 'PRAZOVAL', 'NUMBER', '5', 'Prazo validade/tolerância', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."princativo" IS 'Princípio ativo · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 340, 'PRINCATIVO', 'NUMBER', '10', 'Princípio ativo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."prodaliadrcst" IS 'Produto alimentício conforme art. 119 do Anexo IX do RICMS/2017 PR? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 341, 'PRODALIADRCST', 'CHAR', '1', 'Produto alimentício conforme art. 119 do Anexo IX do RICMS/2017 PR?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."prodinterno" IS 'Considerar na Integração Impostos · VARCHAR2(1) · valores: N -> Código de barras | S -> Código do produto';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 342, 'PRODINTERNO', 'VARCHAR2', '1', 'Considerar na Integração Impostos', false, NULL, 'N;S', 'N -> Código de barras | S -> Código do produto', false, NULL);
COMMENT ON COLUMN carga.tgfpro."prodsujfecop" IS 'Produto sujeito ao FECOP? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 343, 'PRODSUJFECOP', 'CHAR', '1', 'Produto sujeito ao FECOP?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."qtdagrupamentomtz" IS 'Qtd. multiplicador Compra · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 344, 'QTDAGRUPAMENTOMTZ', 'FLOAT', '10,2', 'Qtd. multiplicador Compra', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."qtdemb" IS 'Quantidade de embalagens · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 345, 'QTDEMB', 'NUMBER', '5', 'Quantidade de embalagens', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."qtdidentif" IS 'Qtd. identificadores · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 346, 'QTDIDENTIF', 'NUMBER', '10', 'Qtd. identificadores', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."receituario" IS 'Exige receituário agronômico · VARCHAR2(1) · default N';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 347, 'RECEITUARIO', 'VARCHAR2', '1', 'Exige receituário agronômico', false, 'N', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."redbaseirf" IS '% Red. Base IRF · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 348, 'REDBASEIRF', 'FLOAT', '10,2', '% Red. Base IRF', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."registrarpeso" IS 'Registrar peso · VARCHAR2(2) · valores: A -> Pela balança | AM -> Balança/manual | M -> Manualmente | N -> Não Registrar';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 349, 'REGISTRARPESO', 'VARCHAR2', '2', 'Registrar peso', false, NULL, 'A;AM;M;N', 'A -> Pela balança | AM -> Balança/manual | M -> Manualmente | N -> Não Registrar', false, NULL);
COMMENT ON COLUMN carga.tgfpro."rendimento" IS 'Rendimento · VARCHAR2(50)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 350, 'RENDIMENTO', 'VARCHAR2', '50', 'Rendimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."rendimentoha" IS 'Dosagem/Ha Planejamento · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 351, 'RENDIMENTOHA', 'FLOAT', '10,2', 'Dosagem/Ha Planejamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."selecionado" IS 'Seleção · VARCHAR2(1)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 352, 'SELECIONADO', 'VARCHAR2', '1', 'Seleção', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."seqsca" IS 'Sub-Categoria · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 353, 'SEQSCA', 'NUMBER', '5', 'Sub-Categoria', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."seqspr" IS 'Sub-Classificação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 354, 'SEQSPR', 'NUMBER', '5', 'Sub-Classificação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."seqste" IS 'Sub-Terapêutica · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 355, 'SEQSTE', 'NUMBER', '5', 'Sub-Terapêutica', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."serfaturcon" IS 'Série para faturamento em contratos · VARCHAR2(3)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 356, 'SERFATURCON', 'VARCHAR2', '3', 'Série para faturamento em contratos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."servdespntrib" IS 'Tratar serviço como despesa não tributável no JSON? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 357, 'SERVDESPNTRIB', 'CHAR', '1', 'Tratar serviço como despesa não tributável no JSON?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."servprestter" IS 'Serviço prestado por terceiro? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 358, 'SERVPRESTTER', 'CHAR', '1', 'Serviço prestado por terceiro?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."shelflife" IS 'Shelf life · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 359, 'SHELFLIFE', 'NUMBER', '10', 'Shelf life', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."shelflifemin" IS 'Shelf life mín. em recebimentos · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 360, 'SHELFLIFEMIN', 'NUMBER', '10', 'Shelf life mín. em recebimentos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."statusincexc" IS 'Filtro para status SubOS · VARCHAR2(1) · valores: E -> Exceção (Não pode ser usado com) | I -> Restrição (Só pode ser usado com) | N -> Nenhum';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 361, 'STATUSINCEXC', 'VARCHAR2', '1', 'Filtro para status SubOS', false, NULL, 'E;I;N', 'E -> Exceção (Não pode ser usado com) | I -> Restrição (Só pode ser usado com) | N -> Nenhum', false, NULL);
COMMENT ON COLUMN carga.tgfpro."statusncm" IS 'NCM Válido · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 362, 'STATUSNCM', 'VARCHAR2', '1', 'NCM Válido', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tamanhomediopeca" IS 'Tamanho médio por peça (metros) · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 363, 'TAMANHOMEDIOPECA', 'FLOAT', '10,2', 'Tamanho médio por peça (metros)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."tamlote" IS 'Tamanho Lote · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 364, 'TAMLOTE', 'NUMBER', '5', 'Tamanho Lote', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."tamserie" IS 'Tamanho Série · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 365, 'TAMSERIE', 'NUMBER', '5', 'Tamanho Série', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."temcredpiscofinsaqui" IS 'Tem Créd. PIS/COFINS sobre Aquisição? · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 366, 'TEMCREDPISCOFINSAQUI', 'CHAR', '1', 'Tem Créd. PIS/COFINS sobre Aquisição?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tempmaxima" IS 'Temperatura Máxima em ºC · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 367, 'TEMPMAXIMA', 'FLOAT', '10,2', 'Temperatura Máxima em ºC', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."tempminima" IS 'Temperatura Mínima em ºC · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 368, 'TEMPMINIMA', 'FLOAT', '10,2', 'Temperatura Mínima em ºC', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."temposerv" IS 'Tempo Estimado (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 369, 'TEMPOSERV', 'DATE', NULL, 'Tempo Estimado (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."tiplancnota" IS 'Digitação na nota · VARCHAR2(1) · default A · valores: A -> Quant. e Valor Unitário | Q -> Quantidade | T -> Valor Total | U -> Valor Unitário | V -> Quant. e Valor Total';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 370, 'TIPLANCNOTA', 'VARCHAR2', '1', 'Digitação na nota', false, 'A', 'A;Q;T;U;V', 'A -> Quant. e Valor Unitário | Q -> Quantidade | T -> Valor Total | U -> Valor Unitário | V -> Quant. e Valor Total', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipoidentif" IS 'Tipo identificador · VARCHAR2(50) · valores: IMEI -> IMEI | SERIAL -> Número serial';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 371, 'TIPOIDENTIF', 'VARCHAR2', '50', 'Tipo identificador', false, NULL, 'IMEI;SERIAL', 'IMEI -> IMEI | SERIAL -> Número serial', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipoinssespecial" IS 'Tipo de INSS Especial · CHAR(1) · valores: 1 -> INSS 15 anos | 2 -> INSS 20 anos | 3 -> INSS 25 anos';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 372, 'TIPOINSSESPECIAL', 'CHAR', '1', 'Tipo de INSS Especial', false, NULL, '1;2;3', '1 -> INSS 15 anos | 2 -> INSS 20 anos | 3 -> INSS 25 anos', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipoitemsped" IS 'Tipo do item p/ SPED · VARCHAR2(2) · valores: 00 -> Mercadoria para revenda | 01 -> Matéria-Prima | 02 -> Embalagem | 03 -> Produtos em Processo | 04 -> Produto Acabado | 05 -> Subproduto | 06 -> Produto Intermediário | 07 -> Material de Uso e Consumo | 08 -> Ativo Imobilizado | 09 -> Serviços | 10 -> Outros Insumos | 99 -> Outras | null -> Utilizar do "Usado como"';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 373, 'TIPOITEMSPED', 'VARCHAR2', '2', 'Tipo do item p/ SPED', false, NULL, '00;01;02;03;04;05;06;07;08;09;10;99;null', '00 -> Mercadoria para revenda | 01 -> Matéria-Prima | 02 -> Embalagem | 03 -> Produtos em Processo | 04 -> Produto Acabado | 05 -> Subproduto | 06 -> Produto Intermediário | 07 -> Material de Uso e Consumo | 08 -> Ativo Imobilizado | 09 -> Serviços | 10 -> Outros Insumos | 99 -> Outras | null -> Utilizar do "Usado como"', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tiposn" IS 'Tipo de Partilha/Anexo · NUMBER(5) · valores: 1 -> Anexo I - Comércio | 2 -> Anexo II - Indústria | 3 -> Anexo III - Rec. de locação de bens/móveis e prest. de serv. não relac. no § 5o-C do art. 18 da Lei | 4 -> Anexo IV - Rec. decorrentes da prest. de serv. relacionados no § 5o-C do art. 18 da Lei | 5 -> Serviços de Atividades Físicas, Computação, Adm. e Loc. de Imóveis de Terceiros, Outros | 6 -> Serviços da Atividade Intelectual como Medicina, Consultorias, Engenharia, Outros | 7 -> Anexo V - Rec. decorrentes da prest. de serv. relacionados no § 5o-I do art. 18 da Lei';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 374, 'TIPOSN', 'NUMBER', '5', 'Tipo de Partilha/Anexo', false, NULL, '1;2;3;4;5;6;7', '1 -> Anexo I - Comércio | 2 -> Anexo II - Indústria | 3 -> Anexo III - Rec. de locação de bens/móveis e prest. de serv. não relac. no § 5o-C do art. 18 da Lei | 4 -> Anexo IV - Rec. decorrentes da prest. de serv. relacionados no § 5o-C do art. 18 da Lei | 5 -> Serviços de Atividades Físicas, Computação, Adm. e Loc. de Imóveis de Terceiros, Outros | 6 -> Serviços da Atividade Intelectual como Medicina, Consultorias, Engenharia, Outros | 7 -> Anexo V - Rec. decorrentes da prest. de serv. relacionados no § 5o-I do art. 18 da Lei', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipsernfe" IS 'Tipo de série para NF-e · CHAR(1) · valores: F -> Fabricante | P -> Padrão';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 375, 'TIPSERNFE', 'CHAR', '1', 'Tipo de série para NF-e', false, NULL, 'F;P', 'F -> Fabricante | P -> Padrão', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tipsubst" IS 'Tipo de substituição · VARCHAR2(1) · default N · valores: A -> Subst. na compra e na venda | C -> Revenda com subst. tributária (cálculo de Subst. na compra) | N -> Não tem | P -> Venda com subst. tributária (cálculo de Subst. na venda)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 376, 'TIPSUBST', 'VARCHAR2', '1', 'Tipo de substituição', false, 'N', 'A;C;N;P', 'A -> Subst. na compra e na venda | C -> Revenda com subst. tributária (cálculo de Subst. na compra) | N -> Não tem | P -> Venda com subst. tributária (cálculo de Subst. na venda)', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tiputilcom" IS 'Tipo de Utilização · NUMBER(5) · valores: 1 -> 1 - Telefonia | 2 -> 2 - Comunicação de dados | 3 -> 3 - TV por Assinatura | 4 -> 4 - Provimento de acesso à Internet | 5 -> 5 - Multimídia | 6 -> 6 - Outros | 7 -> 7 - Vários';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 377, 'TIPUTILCOM', 'NUMBER', '5', 'Tipo de Utilização', false, NULL, '1;2;3;4;5;6;7', '1 -> 1 - Telefonia | 2 -> 2 - Comunicação de dados | 3 -> 3 - TV por Assinatura | 4 -> 4 - Provimento de acesso à Internet | 5 -> 5 - Multimídia | 6 -> 6 - Outros | 7 -> 7 - Vários', false, NULL);
COMMENT ON COLUMN carga.tgfpro."titcontest" IS 'Título Controle de estoque · VARCHAR2(10)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 378, 'TITCONTEST', 'VARCHAR2', '10', 'Título Controle de estoque', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."topfaturcon" IS 'TOP para faturamento em contratos · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 379, 'TOPFATURCON', 'NUMBER', '5', 'TOP para faturamento em contratos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."tpcredpresibszfm" IS 'Classificação para subapuração do IBS na ZFM · VARCHAR2(2) · valores: 0 -> 0 - Sem Crédito Presumido | 1 -> 1 - Bens de consumo final (55%) | 2 -> 2 - Bens de capital (75%) | 3 -> 3 - Bens intermediários (90,25%) | 4 -> 4 - Bens de informática e outros definidos em legislação (100%)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 380, 'TPCREDPRESIBSZFM', 'VARCHAR2', '2', 'Classificação para subapuração do IBS na ZFM', false, NULL, '0;1;2;3;4', '0 -> 0 - Sem Crédito Presumido | 1 -> 1 - Bens de consumo final (55%) | 2 -> 2 - Bens de capital (75%) | 3 -> 3 - Bens intermediários (90,25%) | 4 -> 4 - Bens de informática e outros definidos em legislação (100%)', false, NULL);
COMMENT ON COLUMN carga.tgfpro."tpirrfext" IS 'Tributação IRRF - Exterior REINF · NUMBER(5) · valores: 10 -> 10 - Retenção do IRRF - alíquota padrão | 11 -> 11 - Retenção do IRRF - alíquota da tabela progressiva | 12 -> 12 - Retenção do IRRF - alíquota diferenciada (países com tributação favorecida) | 13 -> 13 - Retenção do IRRF - alíquota limitada conforme cláusula em convênio | 30 -> 30 - Retenção do IRRF - outras hipóteses';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 381, 'TPIRRFEXT', 'NUMBER', '5', 'Tributação IRRF - Exterior REINF', false, NULL, '10;11;12;13;30', '10 -> 10 - Retenção do IRRF - alíquota padrão | 11 -> 11 - Retenção do IRRF - alíquota da tabela progressiva | 12 -> 12 - Retenção do IRRF - alíquota diferenciada (países com tributação favorecida) | 13 -> 13 - Retenção do IRRF - alíquota limitada conforme cláusula em convênio | 30 -> 30 - Retenção do IRRF - outras hipóteses', false, NULL);
COMMENT ON COLUMN carga.tgfpro."unidminarmaz" IS 'Unid. Min. Armazenagem WMS · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 382, 'UNIDMINARMAZ', 'VARCHAR2', '2', 'Unid. Min. Armazenagem WMS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."usacontpesovar" IS 'Produto controlado por peso variável · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 383, 'USACONTPESOVAR', 'CHAR', '1', 'Produto controlado por peso variável', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usalotedtfab" IS 'Utiliza data de Fabricação · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 384, 'USALOTEDTFAB', 'VARCHAR2', '1', 'Utiliza data de Fabricação', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usalotedtval" IS 'Utiliza data de Validade · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 385, 'USALOTEDTVAL', 'VARCHAR2', '1', 'Utiliza data de Validade', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."usaseriefab" IS 'Exige Nro de Série do Fabricante · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 386, 'USASERIEFAB', 'CHAR', '1', 'Exige Nro de Série do Fabricante', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."utilimob" IS 'Utilização do Imobilizado · NUMBER(5) · valores: 1 -> Produção de Bens Destinados a Venda | 2 -> Prestação de Serviços | 3 -> Locação a Terceiros | 9 -> Outros';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 387, 'UTILIMOB', 'NUMBER', '5', 'Utilização do Imobilizado', false, NULL, '1;2;3;9', '1 -> Produção de Bens Destinados a Venda | 2 -> Prestação de Serviços | 3 -> Locação a Terceiros | 9 -> Outros', false, NULL);
COMMENT ON COLUMN carga.tgfpro."utilizaendflut" IS 'Utiliza endereço flutuante · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 388, 'UTILIZAENDFLUT', 'CHAR', '1', 'Utiliza endereço flutuante', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."vencompindiv" IS 'Aceitar venda fora do KIT · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 389, 'VENCOMPINDIV', 'CHAR', '1', 'Aceitar venda fora do KIT', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."visivelappos" IS 'Apresentar no aplicativo de Ordem de Serviço · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 390, 'VISIVELAPPOS', 'CHAR', '1', 'Apresentar no aplicativo de Ordem de Serviço', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfpro."vlrcomerc" IS 'Valor de Comercialização - (R$) · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 391, 'VLRCOMERC', 'FLOAT', '10,2', 'Valor de Comercialização - (R$)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."vlrparcimpext" IS 'Valor da Parcela Importada do Exterior - (R$) · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 392, 'VLRPARCIMPEXT', 'FLOAT', '10,2', 'Valor da Parcela Importada do Exterior - (R$)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."vlrpartidaglp" IS 'Valor de Partida GLP · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 393, 'VLRPARTIDAGLP', 'FLOAT', '10,2', 'Valor de Partida GLP', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."voldosagem" IS 'Unidade dosagem · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 394, 'VOLDOSAGEM', 'VARCHAR2', '2', 'Unidade dosagem', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."voldosagempor" IS 'Volume dosagem por · VARCHAR2(2)';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 395, 'VOLDOSAGEMPOR', 'VARCHAR2', '2', 'Volume dosagem por', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfpro."wmsprodrastsermed" IS 'Produto rastreado por série e controle de medicamento · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFPRO', 396, 'WMSPRODRASTSERMED', 'CHAR', '1', 'Produto rastreado por série e controle de medicamento', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);

CREATE TABLE IF NOT EXISTS carga.tcscon (
    "ad_idexterno" text,
    "acessahistsubos" text,
    "cobproporcar" text,
    "codcencus" text,
    "codcontato" text,
    "codemp" text,
    "codparc" text,
    "codproj" text,
    "codprojsint" text,
    "codusu" text,
    "codusualter" text,
    "diapag" text,
    "diautil" text,
    "dtbasereaj" text,
    "dtcontrato" text,
    "exigepedidopes" text,
    "faturprorata" text,
    "freqreaj" text,
    "gatilho" text,
    "gerarfinnota" text,
    "gerarnf" text,
    "imprime" text,
    "imprprecindiv" text,
    "locacaobem" text,
    "modalidade" text,
    "numcontrato" text,
    "percobra" text,
    "percobraar" text,
    "perdesc" text,
    "perdescon" text,
    "ppautasc" text,
    "qtdneg" text,
    "reglaudsaida" text,
    "retemiss" text,
    "sitcont" text,
    "temirf" text,
    "temiss" text,
    "tipcobr" text,
    "tipo" text,
    "tipoarm" text,
    "tipocontrato" text,
    "tipotitulo" text,
    "tippag" text,
    "tipquebra" text,
    "ulttabumi" text,
    "valnegsc" text,
    "valpedfin" text,
    "ad_contanexo" text,
    "ad_sequencia" text,
    "ambiente" text,
    "ativo" text,
    "cif_fob" text,
    "clauscontrato" text,
    "cobproque" text,
    "codbeneffis" text,
    "codcencusar" text,
    "codcencusex" text,
    "codcid" text,
    "codclc" text,
    "codcriterio" text,
    "codimplant" text,
    "codmoealtreaj" text,
    "codmoeda" text,
    "codmonsankhya" text,
    "codnat" text,
    "codnatar" text,
    "codnatex" text,
    "codnatoperiss" text,
    "codobs" text,
    "codparcprest" text,
    "codparcsec" text,
    "codsaf" text,
    "codservex" text,
    "codtipvenda" text,
    "codtipvendaar" text,
    "codtipvendaex" text,
    "controlocbens" text,
    "controrgpublico" text,
    "deftipa" text,
    "diacarecar" text,
    "diacarenc" text,
    "diacarencex" text,
    "diafimmed" text,
    "diafixo" text,
    "dtenvioemail" text,
    "dtfinentrega" text,
    "dtinientrega" text,
    "dtrefarmaze" text,
    "dtrefexprec" text,
    "dtrefproxfat" text,
    "dttermino" text,
    "duracao" text,
    "equipamento" text,
    "feriadoest" text,
    "feriadomun" text,
    "feriadonac" text,
    "formfatarmaze" text,
    "formfatexprec" text,
    "freqvisitas" text,
    "grupo" text,
    "grupofaturprorata" text,
    "numcontin" text,
    "numcontratoorigem" text,
    "numcstc" text,
    "nunota" text,
    "nunotapedloc" text,
    "nunotarefarmaze" text,
    "nunotarefexprec" text,
    "nusla" text,
    "observacoes" text,
    "padclass" text,
    "parcelaatual" text,
    "parcelaqtd" text,
    "percdeducao" text,
    "percirf" text,
    "perciss" text,
    "percloc" text,
    "perctolexced" text,
    "prazomensal" text,
    "prazovencto" text,
    "qtdparcpgcom" text,
    "qtdprovisao" text,
    "quebratec" text,
    "reajustenegativo" text,
    "recdesp" text,
    "resppagar" text,
    "serfaturcon" text,
    "tabprecumi" text,
    "tabprecumiar" text,
    "temmed" text,
    "tipcon" text,
    "tipisencao" text,
    "tipodeducao" text,
    "tipotituloar" text,
    "tipotituloex" text,
    "topfaturcon" text,
    "umidpadra" text,
    "uniconvsc" text,
    "valquebtrans" text
);
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "acessahistsubos" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "cobproporcar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codcencus" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codcontato" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codemp" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codparc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codproj" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codprojsint" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codusu" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codusualter" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "diapag" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "diautil" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dtbasereaj" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dtcontrato" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "exigepedidopes" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "faturprorata" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "freqreaj" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "gatilho" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "gerarfinnota" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "gerarnf" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "imprime" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "imprprecindiv" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "locacaobem" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "modalidade" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "numcontrato" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "percobra" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "percobraar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "perdesc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "perdescon" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "ppautasc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "qtdneg" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "reglaudsaida" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "retemiss" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "sitcont" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "temirf" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "temiss" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipcobr" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipo" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipoarm" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipocontrato" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipotitulo" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tippag" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipquebra" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "ulttabumi" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "valnegsc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "valpedfin" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "ad_contanexo" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "ad_sequencia" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "ambiente" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "ativo" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "cif_fob" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "clauscontrato" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "cobproque" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codbeneffis" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codcencusar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codcencusex" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codcid" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codclc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codcriterio" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codimplant" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codmoealtreaj" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codmoeda" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codmonsankhya" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codnat" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codnatar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codnatex" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codnatoperiss" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codobs" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codparcprest" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codparcsec" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codsaf" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codservex" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codtipvenda" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codtipvendaar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "codtipvendaex" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "controlocbens" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "controrgpublico" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "deftipa" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "diacarecar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "diacarenc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "diacarencex" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "diafimmed" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "diafixo" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dtenvioemail" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dtfinentrega" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dtinientrega" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dtrefarmaze" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dtrefexprec" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dtrefproxfat" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "dttermino" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "duracao" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "equipamento" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "feriadoest" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "feriadomun" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "feriadonac" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "formfatarmaze" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "formfatexprec" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "freqvisitas" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "grupo" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "grupofaturprorata" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "numcontin" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "numcontratoorigem" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "numcstc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "nunota" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "nunotapedloc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "nunotarefarmaze" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "nunotarefexprec" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "nusla" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "observacoes" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "padclass" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "parcelaatual" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "parcelaqtd" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "percdeducao" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "percirf" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "perciss" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "percloc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "perctolexced" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "prazomensal" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "prazovencto" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "qtdparcpgcom" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "qtdprovisao" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "quebratec" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "reajustenegativo" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "recdesp" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "resppagar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "serfaturcon" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tabprecumi" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tabprecumiar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "temmed" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipcon" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipisencao" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipodeducao" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipotituloar" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "tipotituloex" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "topfaturcon" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "umidpadra" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "uniconvsc" text;
ALTER TABLE carga.tcscon ADD COLUMN IF NOT EXISTS "valquebtrans" text;
COMMENT ON TABLE carga.tcscon IS 'Template Sankhya: templates-sankhya/contratos/TCSCON (2)/TCSCON.csv';
COMMENT ON COLUMN carga.tcscon."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256) · origem TOTVS: cliente+loja+revenda final (TRM)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, 'cliente+loja+revenda final (TRM)');
COMMENT ON COLUMN carga.tcscon."acessahistsubos" IS 'Visualizar histórico na consulta Web · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 2, 'ACESSAHISTSUBOS', 'VARCHAR2', '1', 'Visualizar histórico na consulta Web', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."cobproporcar" IS 'Tipo de Cobrança · ESSENCIAL · VARCHAR2(1) · default N · valores: E -> Sobre a Entrada | I -> Isento | S -> Sobre o Saldo';
INSERT INTO carga.dicionario VALUES ('TCSCON', 3, 'COBPROPORCAR', 'VARCHAR2', '1', 'Tipo de Cobrança', true, 'N', 'E;I;S', 'E -> Sobre a Entrada | I -> Isento | S -> Sobre o Saldo', false, NULL);
COMMENT ON COLUMN carga.tcscon."codcencus" IS 'Centro Resultado · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 4, 'CODCENCUS', 'NUMBER', '10', 'Centro Resultado', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codcontato" IS 'Contato · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 5, 'CODCONTATO', 'NUMBER', '10', 'Contato', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codemp" IS 'Empresa · ESSENCIAL · NUMBER(5) · origem TOTVS: empresa 02 (Content)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 6, 'CODEMP', 'NUMBER', '5', 'Empresa', true, NULL, NULL, NULL, false, 'empresa 02 (Content)');
COMMENT ON COLUMN carga.tcscon."codparc" IS 'Parceiro · ESSENCIAL · NUMBER(10) · origem TOTVS: E1_CLIENTE+E1_LOJA → CNPJ';
INSERT INTO carga.dicionario VALUES ('TCSCON', 7, 'CODPARC', 'NUMBER', '10', 'Parceiro', true, NULL, NULL, NULL, false, 'E1_CLIENTE+E1_LOJA → CNPJ');
COMMENT ON COLUMN carga.tcscon."codproj" IS 'Projeto · ESSENCIAL · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSCON', 8, 'CODPROJ', 'NUMBER', '10', 'Projeto', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codprojsint" IS 'Projeto sintético · ESSENCIAL · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSCON', 9, 'CODPROJSINT', 'NUMBER', '10', 'Projeto sintético', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codusu" IS 'Usuário Inclusão · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 10, 'CODUSU', 'NUMBER', '5', 'Usuário Inclusão', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codusualter" IS 'Usuário Última Alteração · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 11, 'CODUSUALTER', 'NUMBER', '5', 'Usuário Última Alteração', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."diapag" IS 'Dia do pagamento · ESSENCIAL · NUMBER(5) · default 5 · origem TOTVS: dia do E1_VENCREA';
INSERT INTO carga.dicionario VALUES ('TCSCON', 12, 'DIAPAG', 'NUMBER', '5', 'Dia do pagamento', true, '5', NULL, NULL, false, 'dia do E1_VENCREA');
COMMENT ON COLUMN carga.tcscon."diautil" IS 'Considera dia do pagamento como dia útil · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 13, 'DIAUTIL', 'VARCHAR2', '1', 'Considera dia do pagamento como dia útil', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."dtbasereaj" IS 'Data base reajuste (Exemplo: 31/12/2021) · ESSENCIAL · DATE';
INSERT INTO carga.dicionario VALUES ('TCSCON', 14, 'DTBASEREAJ', 'DATE', NULL, 'Data base reajuste (Exemplo: 31/12/2021)', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."dtcontrato" IS 'Data do contrato (Exemplo: 31/12/2021) · ESSENCIAL · DATE';
INSERT INTO carga.dicionario VALUES ('TCSCON', 15, 'DTCONTRATO', 'DATE', NULL, 'Data do contrato (Exemplo: 31/12/2021)', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."exigepedidopes" IS 'Exige Pedido na Pesagem · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 16, 'EXIGEPEDIDOPES', 'VARCHAR2', '1', 'Exige Pedido na Pesagem', true, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."faturprorata" IS 'Faturamento pro rata? · ESSENCIAL · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 17, 'FATURPRORATA', 'CHAR', '1', 'Faturamento pro rata?', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."freqreaj" IS 'Frequência reajuste · ESSENCIAL · NUMBER(5) · default 1';
INSERT INTO carga.dicionario VALUES ('TCSCON', 18, 'FREQREAJ', 'NUMBER', '5', 'Frequência reajuste', true, '1', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."gatilho" IS 'Gatilho · ESSENCIAL · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSCON', 19, 'GATILHO', 'NUMBER', '10', 'Gatilho', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."gerarfinnota" IS 'Gerar Financeiro da nota como · ESSENCIAL · CHAR(1) · default R · valores: P -> Provisão | R -> Real';
INSERT INTO carga.dicionario VALUES ('TCSCON', 20, 'GERARFINNOTA', 'CHAR', '1', 'Gerar Financeiro da nota como', true, 'R', 'P;R', 'P -> Provisão | R -> Real', false, NULL);
COMMENT ON COLUMN carga.tcscon."gerarnf" IS 'Gerar NF · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 21, 'GERARNF', 'VARCHAR2', '1', 'Gerar NF', true, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."imprime" IS 'Imprime · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 22, 'IMPRIME', 'VARCHAR2', '1', 'Imprime', true, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."imprprecindiv" IS 'Imprime preço individualizado · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 23, 'IMPRPRECINDIV', 'VARCHAR2', '1', 'Imprime preço individualizado', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."locacaobem" IS 'Contrato de locação de bens · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 24, 'LOCACAOBEM', 'VARCHAR2', '1', 'Contrato de locação de bens', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."modalidade" IS 'Modalidade do Contrato · ESSENCIAL · VARCHAR2(1) · default A · valores: A -> Armazenagem | C -> Comercialização';
INSERT INTO carga.dicionario VALUES ('TCSCON', 25, 'MODALIDADE', 'VARCHAR2', '1', 'Modalidade do Contrato', true, 'A', 'A;C', 'A -> Armazenagem | C -> Comercialização', false, NULL);
COMMENT ON COLUMN carga.tcscon."numcontrato" IS 'Número do contrato · ESSENCIAL · NUMBER(10) · origem TOTVS: reconstruído (TRM)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 26, 'NUMCONTRATO', 'NUMBER', '10', 'Número do contrato', true, NULL, NULL, NULL, false, 'reconstruído (TRM)');
COMMENT ON COLUMN carga.tcscon."percobra" IS 'Periodicidade de Cobrança · ESSENCIAL · CHAR(1) · default D · valores: F -> Final do Contrato | M -> Mensal | Q -> Quinzenal';
INSERT INTO carga.dicionario VALUES ('TCSCON', 27, 'PERCOBRA', 'CHAR', '1', 'Periodicidade de Cobrança', true, 'D', 'F;M;Q', 'F -> Final do Contrato | M -> Mensal | Q -> Quinzenal', false, NULL);
COMMENT ON COLUMN carga.tcscon."percobraar" IS 'Periodicidade de Cobrança · ESSENCIAL · VARCHAR2(1) · default D · valores: F -> Final do Contrato | I -> Quinzenal - A partir Início Período Cobrança | M -> Mensal | Q -> Quinzenal - A partir da Data de Entrada';
INSERT INTO carga.dicionario VALUES ('TCSCON', 28, 'PERCOBRAAR', 'VARCHAR2', '1', 'Periodicidade de Cobrança', true, 'D', 'F;I;M;Q', 'F -> Final do Contrato | I -> Quinzenal - A partir Início Período Cobrança | M -> Mensal | Q -> Quinzenal - A partir da Data de Entrada', false, NULL);
COMMENT ON COLUMN carga.tcscon."perdesc" IS 'Periodicidade de Desconto · ESSENCIAL · CHAR(1) · default D · valores: D -> Diária | F -> Final do Contrato | M -> Mensal | Q -> Quinzenal';
INSERT INTO carga.dicionario VALUES ('TCSCON', 29, 'PERDESC', 'CHAR', '1', 'Periodicidade de Desconto', true, 'D', 'D;F;M;Q', 'D -> Diária | F -> Final do Contrato | M -> Mensal | Q -> Quinzenal', false, NULL);
COMMENT ON COLUMN carga.tcscon."perdescon" IS 'Periodicidade de Desconto · ESSENCIAL · CHAR(1) · default D';
INSERT INTO carga.dicionario VALUES ('TCSCON', 30, 'PERDESCON', 'CHAR', '1', 'Periodicidade de Desconto', true, 'D', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."ppautasc" IS 'Preço de Pauta/SC · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSCON', 31, 'PPAUTASC', 'FLOAT', '10,2', 'Preço de Pauta/SC', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."qtdneg" IS 'Quantidade Negociada · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSCON', 32, 'QTDNEG', 'FLOAT', '10,2', 'Quantidade Negociada', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."reglaudsaida" IS 'Regra p/ Laudo nas Saídas · ESSENCIAL · VARCHAR2(1) · default D · valores: D -> Vincula e desconta | N -> Não vincula | V -> Vincula e não desconta';
INSERT INTO carga.dicionario VALUES ('TCSCON', 33, 'REGLAUDSAIDA', 'VARCHAR2', '1', 'Regra p/ Laudo nas Saídas', true, 'D', 'D;N;V', 'D -> Vincula e desconta | N -> Não vincula | V -> Vincula e não desconta', false, NULL);
COMMENT ON COLUMN carga.tcscon."retemiss" IS 'Retém ISS · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 34, 'RETEMISS', 'VARCHAR2', '1', 'Retém ISS', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."sitcont" IS 'Situação do contrato · ESSENCIAL · CHAR(1) · default A · valores: A -> Ativo | C -> Cancelado | F -> Finalizado';
INSERT INTO carga.dicionario VALUES ('TCSCON', 35, 'SITCONT', 'CHAR', '1', 'Situação do contrato', true, 'A', 'A;C;F', 'A -> Ativo | C -> Cancelado | F -> Finalizado', false, NULL);
COMMENT ON COLUMN carga.tcscon."temirf" IS 'Calcular IRF · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 36, 'TEMIRF', 'VARCHAR2', '1', 'Calcular IRF', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."temiss" IS 'Calcular ISS · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 37, 'TEMISS', 'VARCHAR2', '1', 'Calcular ISS', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipcobr" IS 'Tipo de Cobrança · ESSENCIAL · CHAR(1) · default V · valores: I -> Isento | P -> Percentual | V -> Por valor';
INSERT INTO carga.dicionario VALUES ('TCSCON', 38, 'TIPCOBR', 'CHAR', '1', 'Tipo de Cobrança', true, 'V', 'I;P;V', 'I -> Isento | P -> Percentual | V -> Por valor', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipo" IS 'Periodicidade do Faturamento · ESSENCIAL · VARCHAR2(1) · default M · valores: A -> Anual | B -> Bimestral | L -> Livre | M -> Mensal | Q -> Quadrimestral | S -> Semestral | T -> Trimestral';
INSERT INTO carga.dicionario VALUES ('TCSCON', 39, 'TIPO', 'VARCHAR2', '1', 'Periodicidade do Faturamento', true, 'M', 'A;B;L;M;Q;S;T', 'A -> Anual | B -> Bimestral | L -> Livre | M -> Mensal | Q -> Quadrimestral | S -> Semestral | T -> Trimestral', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipoarm" IS 'TIPOARM · ESSENCIAL · VARCHAR2(1) · default D';
INSERT INTO carga.dicionario VALUES ('TCSCON', 40, 'TIPOARM', 'VARCHAR2', '1', 'TIPOARM', true, 'D', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."tipocontrato" IS 'Tipo contrato · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não Exclusivo | S -> Exclusivo';
INSERT INTO carga.dicionario VALUES ('TCSCON', 41, 'TIPOCONTRATO', 'VARCHAR2', '1', 'Tipo contrato', true, 'S', 'N;S', 'N -> Não Exclusivo | S -> Exclusivo', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipotitulo" IS 'Tipo de título · ESSENCIAL · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSCON', 42, 'TIPOTITULO', 'NUMBER', '5', 'Tipo de título', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."tippag" IS 'Tipo de Pagamento · ESSENCIAL · VARCHAR2(1) · default V · valores: A -> Antecipado | C -> Mês corrente | V -> Vencido';
INSERT INTO carga.dicionario VALUES ('TCSCON', 43, 'TIPPAG', 'VARCHAR2', '1', 'Tipo de Pagamento', true, 'V', 'A;C;V', 'A -> Antecipado | C -> Mês corrente | V -> Vencido', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipquebra" IS 'Tipo de Quebra · ESSENCIAL · CHAR(1) · default T · valores: B -> Quebra de Transbordo | I -> Isento | M -> Quebra de Massa | T -> Quebra Técnica';
INSERT INTO carga.dicionario VALUES ('TCSCON', 44, 'TIPQUEBRA', 'CHAR', '1', 'Tipo de Quebra', true, 'T', 'B;I;M;T', 'B -> Quebra de Transbordo | I -> Isento | M -> Quebra de Massa | T -> Quebra Técnica', false, NULL);
COMMENT ON COLUMN carga.tcscon."ulttabumi" IS 'Utilizar tabela de preços por umidade? · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 45, 'ULTTABUMI', 'VARCHAR2', '1', 'Utilizar tabela de preços por umidade?', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."valnegsc" IS 'Valor Negociado/SC · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSCON', 46, 'VALNEGSC', 'FLOAT', '10,2', 'Valor Negociado/SC', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."valpedfin" IS 'Valida pendência financeira x estoque disponível · ESSENCIAL · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 47, 'VALPEDFIN', 'VARCHAR2', '1', 'Valida pendência financeira x estoque disponível', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."ad_contanexo" IS '[Contrato/Anexo] · VARCHAR2(100)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 48, 'AD_CONTANEXO', 'VARCHAR2', '100', '[Contrato/Anexo]', false, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tcscon."ad_sequencia" IS '[Revenda/Cons. Final] · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 49, 'AD_SEQUENCIA', 'NUMBER', '10', '[Revenda/Cons. Final]', false, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tcscon."ambiente" IS 'Ambiente · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 50, 'AMBIENTE', 'VARCHAR2', '20', 'Ambiente', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."ativo" IS 'Ativo · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 51, 'ATIVO', 'VARCHAR2', '1', 'Ativo', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."cif_fob" IS 'CIF / FOB · VARCHAR2(1) · valores: C -> CIF | D -> Transp. Próprio Destinatário | F -> FOB | R -> Transp. Próprio Remetente | S -> Sem Frete | T -> Terceiros';
INSERT INTO carga.dicionario VALUES ('TCSCON', 52, 'CIF_FOB', 'VARCHAR2', '1', 'CIF / FOB', false, NULL, 'C;D;F;R;S;T', 'C -> CIF | D -> Transp. Próprio Destinatário | F -> FOB | R -> Transp. Próprio Remetente | S -> Sem Frete | T -> Terceiros', false, NULL);
COMMENT ON COLUMN carga.tcscon."clauscontrato" IS 'Cláusulas do Contrato · VARCHAR2(4000)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 53, 'CLAUSCONTRATO', 'VARCHAR2', '4000', 'Cláusulas do Contrato', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."cobproque" IS 'Cobrar Proporcional · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 54, 'COBPROQUE', 'VARCHAR2', '1', 'Cobrar Proporcional', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."codbeneffis" IS 'Número de identificação do Benefício Municipal · VARCHAR2(14)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 55, 'CODBENEFFIS', 'VARCHAR2', '14', 'Número de identificação do Benefício Municipal', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codcencusar" IS 'Centro Resultado · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 56, 'CODCENCUSAR', 'NUMBER', '10', 'Centro Resultado', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codcencusex" IS 'Centro Resultado · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 57, 'CODCENCUSEX', 'NUMBER', '10', 'Centro Resultado', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codcid" IS 'Cidade de Execução do Serviço · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 58, 'CODCID', 'NUMBER', '10', 'Cidade de Execução do Serviço', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codclc" IS 'Característica Analisável · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 59, 'CODCLC', 'NUMBER', '10', 'Característica Analisável', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codcriterio" IS 'Critério de Rateio · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 60, 'CODCRITERIO', 'NUMBER', '5', 'Critério de Rateio', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codimplant" IS 'Responsável Técnico da Contratante · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 61, 'CODIMPLANT', 'NUMBER', '5', 'Responsável Técnico da Contratante', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codmoealtreaj" IS 'Moeda alternativa para reajuste · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 62, 'CODMOEALTREAJ', 'NUMBER', '5', 'Moeda alternativa para reajuste', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codmoeda" IS 'Moeda · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 63, 'CODMOEDA', 'NUMBER', '5', 'Moeda', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codmonsankhya" IS 'Gerente do Contrato · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 64, 'CODMONSANKHYA', 'NUMBER', '5', 'Gerente do Contrato', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codnat" IS 'Natureza · NUMBER(10) · origem TOTVS: E1_NATUREZ → de-para SED';
INSERT INTO carga.dicionario VALUES ('TCSCON', 65, 'CODNAT', 'NUMBER', '10', 'Natureza', false, NULL, NULL, NULL, false, 'E1_NATUREZ → de-para SED');
COMMENT ON COLUMN carga.tcscon."codnatar" IS 'Natureza · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 66, 'CODNATAR', 'NUMBER', '10', 'Natureza', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codnatex" IS 'Natureza · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 67, 'CODNATEX', 'NUMBER', '10', 'Natureza', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codnatoperiss" IS 'Cód. Natureza Oper. ISS (NFS-e) · VARCHAR2(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 68, 'CODNATOPERISS', 'VARCHAR2', '5', 'Cód. Natureza Oper. ISS (NFS-e)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codobs" IS 'Observação padrão · NUMBER((*,0))';
INSERT INTO carga.dicionario VALUES ('TCSCON', 69, 'CODOBS', 'NUMBER', '(*,0)', 'Observação padrão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codparcprest" IS 'Parceiro prest. serviço · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 70, 'CODPARCPREST', 'NUMBER', '10', 'Parceiro prest. serviço', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codparcsec" IS 'Parceiro atendido · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSCON', 71, 'CODPARCSEC', 'NUMBER', '10', 'Parceiro atendido', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codsaf" IS 'Safra · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 72, 'CODSAF', 'NUMBER', '10', 'Safra', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codservex" IS 'Serviço · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 73, 'CODSERVEX', 'NUMBER', '5', 'Serviço', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codtipvenda" IS 'Tipo negociação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 74, 'CODTIPVENDA', 'NUMBER', '5', 'Tipo negociação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codtipvendaar" IS 'Tipo negociação · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 75, 'CODTIPVENDAAR', 'NUMBER', '5', 'Tipo negociação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."codtipvendaex" IS 'Tipo negociação · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 76, 'CODTIPVENDAEX', 'NUMBER', '10', 'Tipo negociação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."controlocbens" IS 'Contrato de locação de bens · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 77, 'CONTROLOCBENS', 'CHAR', '1', 'Contrato de locação de bens', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."controrgpublico" IS 'Contrato de órgão público · CHAR(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 78, 'CONTRORGPUBLICO', 'CHAR', '1', 'Contrato de órgão público', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."deftipa" IS 'Tipo de Armazenador · CHAR(1) · valores: C -> Comprador | D -> Depositante';
INSERT INTO carga.dicionario VALUES ('TCSCON', 79, 'DEFTIPA', 'CHAR', '1', 'Tipo de Armazenador', false, NULL, 'C;D', 'C -> Comprador | D -> Depositante', false, NULL);
COMMENT ON COLUMN carga.tcscon."diacarecar" IS 'Períodos de Carência · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 80, 'DIACARECAR', 'NUMBER', '10', 'Períodos de Carência', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."diacarenc" IS 'Prazo de Carência · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 81, 'DIACARENC', 'NUMBER', '10', 'Prazo de Carência', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."diacarencex" IS 'Tipo de Apuração por Percentual · NUMBER(10) · valores: 0 -> Estoque | 1 -> Serviço';
INSERT INTO carga.dicionario VALUES ('TCSCON', 82, 'DIACARENCEX', 'NUMBER', '10', 'Tipo de Apuração por Percentual', false, NULL, '0;1', '0 -> Estoque | 1 -> Serviço', false, NULL);
COMMENT ON COLUMN carga.tcscon."diafimmed" IS 'Dia final p/ medição · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 83, 'DIAFIMMED', 'NUMBER', '5', 'Dia final p/ medição', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."diafixo" IS 'Dia Fixo para vencimento · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 84, 'DIAFIXO', 'VARCHAR2', '1', 'Dia Fixo para vencimento', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."dtenvioemail" IS 'Data envio email (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSCON', 85, 'DTENVIOEMAIL', 'DATE', NULL, 'Data envio email (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."dtfinentrega" IS 'Data Final da Entrega (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSCON', 86, 'DTFINENTREGA', 'DATE', NULL, 'Data Final da Entrega (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."dtinientrega" IS 'Data Início da Entrega (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSCON', 87, 'DTINIENTREGA', 'DATE', NULL, 'Data Início da Entrega (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."dtrefarmaze" IS 'Data Referência Faturamento (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSCON', 88, 'DTREFARMAZE', 'DATE', NULL, 'Data Referência Faturamento (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."dtrefexprec" IS 'Data Referência Faturamento (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSCON', 89, 'DTREFEXPREC', 'DATE', NULL, 'Data Referência Faturamento (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."dtrefproxfat" IS 'Referência próximo faturamento (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSCON', 90, 'DTREFPROXFAT', 'DATE', NULL, 'Referência próximo faturamento (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."dttermino" IS 'Data de término (Exemplo: 31/12/2021) · DATE · origem TOTVS: último E1_VENCREA TRM';
INSERT INTO carga.dicionario VALUES ('TCSCON', 91, 'DTTERMINO', 'DATE', NULL, 'Data de término (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, 'último E1_VENCREA TRM');
COMMENT ON COLUMN carga.tcscon."duracao" IS 'Duração da visita (horas e minutos) · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 92, 'DURACAO', 'NUMBER', '5', 'Duração da visita (horas e minutos)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."equipamento" IS 'Equipamento · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 93, 'EQUIPAMENTO', 'VARCHAR2', '20', 'Equipamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."feriadoest" IS 'Feriado estadual · VARCHAR2(1) · valores: A -> Considerar em ambos | E -> Considerar na Contratante | N -> Não considerar | O -> Considerar no Contratado';
INSERT INTO carga.dicionario VALUES ('TCSCON', 94, 'FERIADOEST', 'VARCHAR2', '1', 'Feriado estadual', false, NULL, 'A;E;N;O', 'A -> Considerar em ambos | E -> Considerar na Contratante | N -> Não considerar | O -> Considerar no Contratado', false, NULL);
COMMENT ON COLUMN carga.tcscon."feriadomun" IS 'Feriado municipal · VARCHAR2(1) · valores: A -> Considerar em ambos | E -> Considerar na Contratante | N -> Não considerar | O -> Considerar no Contratado';
INSERT INTO carga.dicionario VALUES ('TCSCON', 95, 'FERIADOMUN', 'VARCHAR2', '1', 'Feriado municipal', false, NULL, 'A;E;N;O', 'A -> Considerar em ambos | E -> Considerar na Contratante | N -> Não considerar | O -> Considerar no Contratado', false, NULL);
COMMENT ON COLUMN carga.tcscon."feriadonac" IS 'Feriado nacional · VARCHAR2(1) · valores: A -> Considerar em ambos | E -> Considerar na Contratante | N -> Não considerar | O -> Considerar no Contratado';
INSERT INTO carga.dicionario VALUES ('TCSCON', 96, 'FERIADONAC', 'VARCHAR2', '1', 'Feriado nacional', false, NULL, 'A;E;N;O', 'A -> Considerar em ambos | E -> Considerar na Contratante | N -> Não considerar | O -> Considerar no Contratado', false, NULL);
COMMENT ON COLUMN carga.tcscon."formfatarmaze" IS 'Apurar por peso líquido · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 97, 'FORMFATARMAZE', 'VARCHAR2', '1', 'Apurar por peso líquido', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."formfatexprec" IS 'Apurar por peso líquido · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 98, 'FORMFATEXPREC', 'VARCHAR2', '1', 'Apurar por peso líquido', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."freqvisitas" IS 'Intervalo entre visitas · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 99, 'FREQVISITAS', 'NUMBER', '5', 'Intervalo entre visitas', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."grupo" IS 'Grupo · VARCHAR2(30)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 100, 'GRUPO', 'VARCHAR2', '30', 'Grupo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."grupofaturprorata" IS 'Grupo de Faturamento · VARCHAR2(15)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 101, 'GRUPOFATURPRORATA', 'VARCHAR2', '15', 'Grupo de Faturamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."numcontin" IS 'Contrato Interno · VARCHAR2(15)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 102, 'NUMCONTIN', 'VARCHAR2', '15', 'Contrato Interno', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."numcontratoorigem" IS 'Aditivo de · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 103, 'NUMCONTRATOORIGEM', 'NUMBER', '10', 'Aditivo de', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."numcstc" IS 'Característica de Serviço de Tele/Comunicação · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 104, 'NUMCSTC', 'NUMBER', '10', 'Característica de Serviço de Tele/Comunicação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."nunota" IS 'Pedido de Captação · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 105, 'NUNOTA', 'NUMBER', '10', 'Pedido de Captação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."nunotapedloc" IS 'Número Pedido · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 106, 'NUNOTAPEDLOC', 'NUMBER', '10', 'Número Pedido', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."nunotarefarmaze" IS '% Ultima nota Armazenagem · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 107, 'NUNOTAREFARMAZE', 'NUMBER', '10', '% Ultima nota Armazenagem', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."nunotarefexprec" IS '% Ultima nota Expedição · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 108, 'NUNOTAREFEXPREC', 'NUMBER', '10', '% Ultima nota Expedição', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."nusla" IS 'SLA · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 109, 'NUSLA', 'NUMBER', '10', 'SLA', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."observacoes" IS 'Observações · VARCHAR2(4000)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 110, 'OBSERVACOES', 'VARCHAR2', '4000', 'Observações', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."padclass" IS 'Padrão de Classificação · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 111, 'PADCLASS', 'NUMBER', '10', 'Padrão de Classificação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."parcelaatual" IS 'Parcela atual · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 112, 'PARCELAATUAL', 'NUMBER', '5', 'Parcela atual', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."parcelaqtd" IS 'Qtd. parcelas · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 113, 'PARCELAQTD', 'NUMBER', '5', 'Qtd. parcelas', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."percdeducao" IS 'Perc. de dedução na base do ISS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 114, 'PERCDEDUCAO', 'FLOAT', '10,2', 'Perc. de dedução na base do ISS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."percirf" IS '% IRF · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 115, 'PERCIRF', 'FLOAT', '10,2', '% IRF', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."perciss" IS '% ISS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 116, 'PERCISS', 'FLOAT', '10,2', '% ISS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."percloc" IS 'Perc. Locação · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 117, 'PERCLOC', 'FLOAT', '10,2', 'Perc. Locação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."perctolexced" IS '% Tolerância Excedente · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 118, 'PERCTOLEXCED', 'FLOAT', '10,2', '% Tolerância Excedente', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."prazomensal" IS 'Prazo Mensal para Pagamento · NUMBER(2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 119, 'PRAZOMENSAL', 'NUMBER', '2', 'Prazo Mensal para Pagamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."prazovencto" IS 'Prazo de vencimento · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 120, 'PRAZOVENCTO', 'NUMBER', '5', 'Prazo de vencimento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."qtdparcpgcom" IS 'Qtd parcelas p/ pagto de comissão · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 121, 'QTDPARCPGCOM', 'NUMBER', '10', 'Qtd parcelas p/ pagto de comissão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."qtdprovisao" IS 'Qtd. Provisão · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 122, 'QTDPROVISAO', 'NUMBER', '5', 'Qtd. Provisão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."quebratec" IS '% Quebra Técnica · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 123, 'QUEBRATEC', 'FLOAT', '10,2', '% Quebra Técnica', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."reajustenegativo" IS 'Aceita reajuste com índice negativo · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 124, 'REAJUSTENEGATIVO', 'VARCHAR2', '1', 'Aceita reajuste com índice negativo', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."recdesp" IS 'Tipo de Financeiro · NUMBER(5) · valores: -1 -> Despesa | 0 -> Renegociado | 1 -> Receita';
INSERT INTO carga.dicionario VALUES ('TCSCON', 125, 'RECDESP', 'NUMBER', '5', 'Tipo de Financeiro', false, NULL, '-1;0;1', '-1 -> Despesa | 0 -> Renegociado | 1 -> Receita', false, NULL);
COMMENT ON COLUMN carga.tcscon."resppagar" IS 'Responsável pelo Pagamento · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 126, 'RESPPAGAR', 'NUMBER', '10', 'Responsável pelo Pagamento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."serfaturcon" IS 'Série para faturamento em contratos · VARCHAR2(3)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 127, 'SERFATURCON', 'VARCHAR2', '3', 'Série para faturamento em contratos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."tabprecumi" IS 'Tabela de Preços por Umidade · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 128, 'TABPRECUMI', 'NUMBER', '10', 'Tabela de Preços por Umidade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."tabprecumiar" IS 'Tabela de Preços por Umidade · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 129, 'TABPRECUMIAR', 'NUMBER', '10', 'Tabela de Preços por Umidade', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."temmed" IS 'Tem medição · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSCON', 130, 'TEMMED', 'VARCHAR2', '1', 'Tem medição', false, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipcon" IS 'Tipo de Contrato · VARCHAR2(1) · valores: B -> Compra a Fixar | C -> Compra Fixada | V -> Venda Fixada';
INSERT INTO carga.dicionario VALUES ('TCSCON', 131, 'TIPCON', 'VARCHAR2', '1', 'Tipo de Contrato', false, NULL, 'B;C;V', 'B -> Compra a Fixar | C -> Compra Fixada | V -> Venda Fixada', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipisencao" IS 'Tipo de Isenção · CHAR(1) · default D · valores: D -> Por dias | P -> Por períodos';
INSERT INTO carga.dicionario VALUES ('TCSCON', 132, 'TIPISENCAO', 'CHAR', '1', 'Tipo de Isenção', false, 'D', 'D;P', 'D -> Por dias | P -> Por períodos', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipodeducao" IS 'Tipo de dedução de base do ISS · VARCHAR2(1) · valores: M -> Materiais | P -> Por percentual | S -> Sub-Empreito';
INSERT INTO carga.dicionario VALUES ('TCSCON', 133, 'TIPODEDUCAO', 'VARCHAR2', '1', 'Tipo de dedução de base do ISS', false, NULL, 'M;P;S', 'M -> Materiais | P -> Por percentual | S -> Sub-Empreito', false, NULL);
COMMENT ON COLUMN carga.tcscon."tipotituloar" IS 'Tipo de título · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 134, 'TIPOTITULOAR', 'NUMBER', '10', 'Tipo de título', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."tipotituloex" IS 'Tipo de título · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 135, 'TIPOTITULOEX', 'NUMBER', '10', 'Tipo de título', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."topfaturcon" IS 'TOP para faturamento em contratos · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 136, 'TOPFATURCON', 'NUMBER', '5', 'TOP para faturamento em contratos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."umidpadra" IS '% Umidade Padrão Quebra de Massa · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 137, 'UMIDPADRA', 'FLOAT', '10,2', '% Umidade Padrão Quebra de Massa', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."uniconvsc" IS 'Unidade de Conversão p/ SC · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 138, 'UNICONVSC', 'FLOAT', '10,2', 'Unidade de Conversão p/ SC', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcscon."valquebtrans" IS '% Quebra Transbordo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSCON', 139, 'VALQUEBTRANS', 'FLOAT', '10,2', '% Quebra Transbordo', false, NULL, NULL, NULL, false, NULL);

CREATE TABLE IF NOT EXISTS carga.tcspsc (
    "ad_idexterno" text,
    "ad_dtativacao" text,
    "ad_prevrea" text,
    "codprod" text,
    "imprnota" text,
    "numcontrato" text,
    "sitprod" text,
    "codparcpref" text,
    "codusualtreg" text,
    "dhaltreg" text,
    "dtversao" text,
    "frequencia" text,
    "grupimpressao" text,
    "impros" text,
    "limitante" text,
    "numserie" text,
    "numusuarios" text,
    "observacao" text,
    "prodprinc" text,
    "qtdeprevista" text,
    "qtdmeses" text,
    "qtdusu" text,
    "serfaturcon" text,
    "topfaturcon" text,
    "versao" text,
    "vlrunit" text
);
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "ad_dtativacao" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "ad_prevrea" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "codprod" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "imprnota" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "numcontrato" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "sitprod" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "codparcpref" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "codusualtreg" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "dhaltreg" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "dtversao" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "frequencia" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "grupimpressao" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "impros" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "limitante" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "numserie" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "numusuarios" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "observacao" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "prodprinc" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "qtdeprevista" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "qtdmeses" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "qtdusu" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "serfaturcon" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "topfaturcon" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "versao" text;
ALTER TABLE carga.tcspsc ADD COLUMN IF NOT EXISTS "vlrunit" text;
COMMENT ON TABLE carga.tcspsc IS 'Template Sankhya: templates-sankhya/contratos/TCSPSC (1)/TCSPSC.csv';
COMMENT ON COLUMN carga.tcspsc."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256) · origem TOTVS: contrato+part number+série';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, 'contrato+part number+série');
COMMENT ON COLUMN carga.tcspsc."ad_dtativacao" IS '[Data de ativação] (Exemplo: 31/12/2021 23:59:59) · ESSENCIAL · DATE · origem TOTVS: planilha de controle (data de ativação do Termo)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 2, 'AD_DTATIVACAO', 'DATE', NULL, '[Data de ativação] (Exemplo: 31/12/2021 23:59:59)', true, NULL, NULL, NULL, true, 'planilha de controle (data de ativação do Termo)');
COMMENT ON COLUMN carga.tcspsc."ad_prevrea" IS '[Previsão de Reajuste] (Exemplo: 31/12/2021) · ESSENCIAL · DATE · origem TOTVS: planilha de controle (próximo reajuste)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 3, 'AD_PREVREA', 'DATE', NULL, '[Previsão de Reajuste] (Exemplo: 31/12/2021)', true, NULL, NULL, NULL, true, 'planilha de controle (próximo reajuste)');
COMMENT ON COLUMN carga.tcspsc."codprod" IS 'Produto · ESSENCIAL · NUMBER(10) · origem TOTVS: E1_PNUMBER → SKU → CODPROD';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 4, 'CODPROD', 'NUMBER', '10', 'Produto', true, NULL, NULL, NULL, false, 'E1_PNUMBER → SKU → CODPROD');
COMMENT ON COLUMN carga.tcspsc."imprnota" IS 'Imprimir nota · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 5, 'IMPRNOTA', 'VARCHAR2', '1', 'Imprimir nota', true, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcspsc."numcontrato" IS 'Número do contrato · ESSENCIAL · NUMBER(10) · origem TOTVS: reconstruído (TRM)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 6, 'NUMCONTRATO', 'NUMBER', '10', 'Número do contrato', true, NULL, NULL, NULL, false, 'reconstruído (TRM)');
COMMENT ON COLUMN carga.tcspsc."sitprod" IS 'Situação · ESSENCIAL · VARCHAR2(1) · default A · valores: A -> Ativo | B -> Bonificado | C -> Cancelado | S -> Suspenso';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 7, 'SITPROD', 'VARCHAR2', '1', 'Situação', true, 'A', 'A;B;C;S', 'A -> Ativo | B -> Bonificado | C -> Cancelado | S -> Suspenso', false, NULL);
COMMENT ON COLUMN carga.tcspsc."codparcpref" IS 'Cód. Parceiro Fornecedor preferencial · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 8, 'CODPARCPREF', 'NUMBER', '10', 'Cód. Parceiro Fornecedor preferencial', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."codusualtreg" IS 'Cód. Usuário Alteração · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 9, 'CODUSUALTREG', 'NUMBER', '10', 'Cód. Usuário Alteração', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."dhaltreg" IS 'Dt. Alteração (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 10, 'DHALTREG', 'DATE', NULL, 'Dt. Alteração (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."dtversao" IS 'Data da versão (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 11, 'DTVERSAO', 'DATE', NULL, 'Data da versão (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."frequencia" IS 'Frequência · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 12, 'FREQUENCIA', 'NUMBER', '5', 'Frequência', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."grupimpressao" IS 'Grupo de impressão · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 13, 'GRUPIMPRESSAO', 'NUMBER', '5', 'Grupo de impressão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."impros" IS 'Imprimir OS · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 14, 'IMPROS', 'VARCHAR2', '1', 'Imprimir OS', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcspsc."limitante" IS 'Limitante · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 15, 'LIMITANTE', 'VARCHAR2', '1', 'Limitante', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcspsc."numserie" IS 'Número de série · VARCHAR2(10) · origem TOTVS: E1_SNUMBER';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 16, 'NUMSERIE', 'VARCHAR2', '10', 'Número de série', false, NULL, NULL, NULL, false, 'E1_SNUMBER');
COMMENT ON COLUMN carga.tcspsc."numusuarios" IS 'Número de usuários · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 17, 'NUMUSUARIOS', 'FLOAT', '10,2', 'Número de usuários', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."observacao" IS 'Local de instalação · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 18, 'OBSERVACAO', 'VARCHAR2', '255', 'Local de instalação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."prodprinc" IS 'Produto principal · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 19, 'PRODPRINC', 'VARCHAR2', '1', 'Produto principal', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tcspsc."qtdeprevista" IS 'Qtd. Prevista · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 20, 'QTDEPREVISTA', 'FLOAT', '10,2', 'Qtd. Prevista', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."qtdmeses" IS 'Quantidade de meses do contrato · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 21, 'QTDMESES', 'NUMBER', '10', 'Quantidade de meses do contrato', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."qtdusu" IS 'Quantidade de usuário / login · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 22, 'QTDUSU', 'NUMBER', '10', 'Quantidade de usuário / login', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."serfaturcon" IS 'Série para faturamento em contratos · VARCHAR2(3)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 23, 'SERFATURCON', 'VARCHAR2', '3', 'Série para faturamento em contratos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."topfaturcon" IS 'TOP para faturamento em contratos · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 24, 'TOPFATURCON', 'NUMBER', '5', 'TOP para faturamento em contratos', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."versao" IS 'Versão · VARCHAR2(5)';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 25, 'VERSAO', 'VARCHAR2', '5', 'Versão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspsc."vlrunit" IS 'Valor unitário · FLOAT(10,2) · default 0 · origem TOTVS: E1_VALOR da próxima parcela';
INSERT INTO carga.dicionario VALUES ('TCSPSC', 26, 'VLRUNIT', 'FLOAT', '10,2', 'Valor unitário', false, '0', NULL, NULL, false, 'E1_VALOR da próxima parcela');

CREATE TABLE IF NOT EXISTS carga.tcspre (
    "ad_idexterno" text,
    "codprod" text,
    "numcontrato" text,
    "referencia" text,
    "valor" text,
    "codserv" text,
    "codterrespar" text,
    "codusualtreg" text,
    "dhaltreg" text
);
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "codprod" text;
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "numcontrato" text;
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "referencia" text;
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "valor" text;
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "codserv" text;
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "codterrespar" text;
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "codusualtreg" text;
ALTER TABLE carga.tcspre ADD COLUMN IF NOT EXISTS "dhaltreg" text;
COMMENT ON TABLE carga.tcspre IS 'Template Sankhya: templates-sankhya/contratos/TCSPRE/TCSPRE.csv';
COMMENT ON COLUMN carga.tcspre."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256)';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tcspre."codprod" IS 'Produto · ESSENCIAL · NUMBER(10) · origem TOTVS: E1_PNUMBER → CODPROD';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 2, 'CODPROD', 'NUMBER', '10', 'Produto', true, NULL, NULL, NULL, false, 'E1_PNUMBER → CODPROD');
COMMENT ON COLUMN carga.tcspre."numcontrato" IS 'Número do contrato · ESSENCIAL · NUMBER(10) · origem TOTVS: reconstruído (TRM)';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 3, 'NUMCONTRATO', 'NUMBER', '10', 'Número do contrato', true, NULL, NULL, NULL, false, 'reconstruído (TRM)');
COMMENT ON COLUMN carga.tcspre."referencia" IS 'Referência (Exemplo: 31/12/2021) · ESSENCIAL · DATE · origem TOTVS: data de vigência (1º venc. após o corte)';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 4, 'REFERENCIA', 'DATE', NULL, 'Referência (Exemplo: 31/12/2021)', true, NULL, NULL, NULL, false, 'data de vigência (1º venc. após o corte)');
COMMENT ON COLUMN carga.tcspre."valor" IS 'Valor · ESSENCIAL · FLOAT(10,2) · origem TOTVS: E1_VALOR';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 5, 'VALOR', 'FLOAT', '10,2', 'Valor', true, NULL, NULL, NULL, false, 'E1_VALOR');
COMMENT ON COLUMN carga.tcspre."codserv" IS 'Serviço · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 6, 'CODSERV', 'NUMBER', '10', 'Serviço', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspre."codterrespar" IS 'Cód. Terceiro Responsável · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 7, 'CODTERRESPAR', 'NUMBER', '10', 'Cód. Terceiro Responsável', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspre."codusualtreg" IS 'Cód. Usuário Alteração · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 8, 'CODUSUALTREG', 'NUMBER', '10', 'Cód. Usuário Alteração', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcspre."dhaltreg" IS 'Dt. Alteração (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSPRE', 9, 'DHALTREG', 'DATE', NULL, 'Dt. Alteração (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);

CREATE TABLE IF NOT EXISTS carga.tcsocc (
    "ad_idexterno" text,
    "codcontato" text,
    "codocor" text,
    "codparc" text,
    "codprod" text,
    "codusu" text,
    "descricao" text,
    "dtocor" text,
    "numcontrato" text,
    "codusualtreg" text,
    "dhaltreg" text
);
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "codcontato" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "codocor" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "codparc" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "codprod" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "codusu" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "descricao" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "dtocor" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "numcontrato" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "codusualtreg" text;
ALTER TABLE carga.tcsocc ADD COLUMN IF NOT EXISTS "dhaltreg" text;
COMMENT ON TABLE carga.tcsocc IS 'Template Sankhya: templates-sankhya/contratos/TCSOCC (2)/TCSOCC.csv';
COMMENT ON COLUMN carga.tcsocc."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tcsocc."codcontato" IS 'Contato · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 2, 'CODCONTATO', 'NUMBER', '10', 'Contato', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."codocor" IS 'Ocorrência · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 3, 'CODOCOR', 'NUMBER', '5', 'Ocorrência', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."codparc" IS 'Cód. Parceiro · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 4, 'CODPARC', 'NUMBER', '10', 'Cód. Parceiro', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."codprod" IS 'Produto · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 5, 'CODPROD', 'NUMBER', '10', 'Produto', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."codusu" IS 'Cód. Usuário · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 6, 'CODUSU', 'NUMBER', '5', 'Cód. Usuário', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."descricao" IS 'Descrição · ESSENCIAL · VARCHAR2(4000)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 7, 'DESCRICAO', 'VARCHAR2', '4000', 'Descrição', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."dtocor" IS 'Dt. ocorrência (Exemplo: 31/12/2021) · ESSENCIAL · DATE';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 8, 'DTOCOR', 'DATE', NULL, 'Dt. ocorrência (Exemplo: 31/12/2021)', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."numcontrato" IS 'Número do contrato · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 9, 'NUMCONTRATO', 'NUMBER', '10', 'Número do contrato', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."codusualtreg" IS 'Cód. Usuário Alteração · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 10, 'CODUSUALTREG', 'NUMBER', '10', 'Cód. Usuário Alteração', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcsocc."dhaltreg" IS 'Dt. Alteração (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TCSOCC', 11, 'DHALTREG', 'DATE', NULL, 'Dt. Alteração (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);

CREATE TABLE IF NOT EXISTS carga.tgfest (
    "ad_idexterno" text,
    "ativo" text,
    "codemp" text,
    "codlocal" text,
    "codparc" text,
    "codprod" text,
    "controle" text,
    "estmax" text,
    "estmin" text,
    "estoque" text,
    "statuslote" text,
    "tipo" text,
    "codagregacao" text,
    "codbarra" text,
    "dtfabricacao" text,
    "dtval" text,
    "percgermin" text,
    "percpureza" text,
    "reservado" text,
    "wmsbloqueado" text
);
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "ativo" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "codemp" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "codlocal" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "codparc" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "codprod" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "controle" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "estmax" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "estmin" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "estoque" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "statuslote" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "tipo" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "codagregacao" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "codbarra" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "dtfabricacao" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "dtval" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "percgermin" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "percpureza" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "reservado" text;
ALTER TABLE carga.tgfest ADD COLUMN IF NOT EXISTS "wmsbloqueado" text;
COMMENT ON TABLE carga.tgfest IS 'Template Sankhya: templates-sankhya/estoque/TGFEST/TGFEST.csv';
COMMENT ON COLUMN carga.tgfest."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tgfest."ativo" IS 'Ativo · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFEST', 2, 'ATIVO', 'VARCHAR2', '1', 'Ativo', true, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfest."codemp" IS 'Empresa · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 3, 'CODEMP', 'NUMBER', '5', 'Empresa', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."codlocal" IS 'Local · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 4, 'CODLOCAL', 'NUMBER', '10', 'Local', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."codparc" IS 'Parceiro · ESSENCIAL · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFEST', 5, 'CODPARC', 'NUMBER', '10', 'Parceiro', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."codprod" IS 'Cód. Prod. · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 6, 'CODPROD', 'NUMBER', '10', 'Cód. Prod.', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."controle" IS 'Controle · ESSENCIAL · VARCHAR2(17) · default  ';
INSERT INTO carga.dicionario VALUES ('TGFEST', 7, 'CONTROLE', 'VARCHAR2', '17', 'Controle', true, ' ', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."estmax" IS 'Estoque Máximo · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFEST', 8, 'ESTMAX', 'FLOAT', '10,2', 'Estoque Máximo', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."estmin" IS 'Estoque Mínimo · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFEST', 9, 'ESTMIN', 'FLOAT', '10,2', 'Estoque Mínimo', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."estoque" IS 'Estoque · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFEST', 10, 'ESTOQUE', 'FLOAT', '10,2', 'Estoque', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."statuslote" IS 'Status Lote · ESSENCIAL · VARCHAR2(1) · default N';
INSERT INTO carga.dicionario VALUES ('TGFEST', 11, 'STATUSLOTE', 'VARCHAR2', '1', 'Status Lote', true, 'N', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."tipo" IS 'Tipo · ESSENCIAL · VARCHAR2(1) · default P · valores: P -> Próprio | T -> Terceiro';
INSERT INTO carga.dicionario VALUES ('TGFEST', 12, 'TIPO', 'VARCHAR2', '1', 'Tipo', true, 'P', 'P;T', 'P -> Próprio | T -> Terceiro', false, NULL);
COMMENT ON COLUMN carga.tgfest."codagregacao" IS 'Cód. de Agregação · VARCHAR2(20)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 13, 'CODAGREGACAO', 'VARCHAR2', '20', 'Cód. de Agregação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."codbarra" IS 'Cód. de Barras · VARCHAR2(25)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 14, 'CODBARRA', 'VARCHAR2', '25', 'Cód. de Barras', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."dtfabricacao" IS 'Data de Fabricação (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFEST', 15, 'DTFABRICACAO', 'DATE', NULL, 'Data de Fabricação (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."dtval" IS 'Data de Validade (Exemplo: 31/12/2021) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFEST', 16, 'DTVAL', 'DATE', NULL, 'Data de Validade (Exemplo: 31/12/2021)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."percgermin" IS '% Germinação · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 17, 'PERCGERMIN', 'FLOAT', '10,2', '% Germinação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."percpureza" IS '% Pureza · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 18, 'PERCPUREZA', 'FLOAT', '10,2', '% Pureza', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."reservado" IS 'Reservado · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFEST', 19, 'RESERVADO', 'FLOAT', '10,2', 'Reservado', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfest."wmsbloqueado" IS 'Bloqueado no WMS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFEST', 20, 'WMSBLOQUEADO', 'FLOAT', '10,2', 'Bloqueado no WMS', false, NULL, NULL, NULL, false, NULL);

CREATE TABLE IF NOT EXISTS carga.tgfcus (
    "ad_idexterno" text,
    "automatico" text,
    "codemp" text,
    "codlocal" text,
    "codprod" text,
    "controle" text,
    "cusger" text,
    "cusmed" text,
    "cusmedcalc" text,
    "cusmedicm" text,
    "cusrep" text,
    "cussemicm" text,
    "cusvariavel" text,
    "dtatual" text,
    "nunota" text,
    "sequencia" text,
    "altpreco" text,
    "entradacomicms" text,
    "entradasemicms" text,
    "processo" text,
    "qtdneg" text,
    "totalcomicms" text,
    "totalcomicmsant" text,
    "totalsemicms" text,
    "totalsemicmsant" text,
    "vlrvendafixo" text
);
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "automatico" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "codemp" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "codlocal" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "codprod" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "controle" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "cusger" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "cusmed" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "cusmedcalc" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "cusmedicm" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "cusrep" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "cussemicm" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "cusvariavel" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "dtatual" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "nunota" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "sequencia" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "altpreco" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "entradacomicms" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "entradasemicms" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "processo" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "qtdneg" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "totalcomicms" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "totalcomicmsant" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "totalsemicms" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "totalsemicmsant" text;
ALTER TABLE carga.tgfcus ADD COLUMN IF NOT EXISTS "vlrvendafixo" text;
COMMENT ON TABLE carga.tgfcus IS 'Template Sankhya: templates-sankhya/custos/TGFCUS.csv';
COMMENT ON COLUMN carga.tgfcus."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tgfcus."automatico" IS 'Automático · ESSENCIAL · VARCHAR2(1) · default S · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 2, 'AUTOMATICO', 'VARCHAR2', '1', 'Automático', true, 'S', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfcus."codemp" IS 'Empresa · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 3, 'CODEMP', 'NUMBER', '5', 'Empresa', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."codlocal" IS 'Local · ESSENCIAL · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 4, 'CODLOCAL', 'NUMBER', '10', 'Local', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."codprod" IS 'Produto · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 5, 'CODPROD', 'NUMBER', '10', 'Produto', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."controle" IS 'Controle · ESSENCIAL · VARCHAR2(17) · default  ';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 6, 'CONTROLE', 'VARCHAR2', '17', 'Controle', true, ' ', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."cusger" IS 'Custo Gerencial · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 7, 'CUSGER', 'FLOAT', '10,2', 'Custo Gerencial', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."cusmed" IS 'Custo Médio Gerencial · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 8, 'CUSMED', 'FLOAT', '10,2', 'Custo Médio Gerencial', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."cusmedcalc" IS 'Custo Médio Calculado · ESSENCIAL · CHAR(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 9, 'CUSMEDCALC', 'CHAR', '1', 'Custo Médio Calculado', true, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfcus."cusmedicm" IS 'Custo Médio com ICMS · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 10, 'CUSMEDICM', 'FLOAT', '10,2', 'Custo Médio com ICMS', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."cusrep" IS 'Custo de Reposição · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 11, 'CUSREP', 'FLOAT', '10,2', 'Custo de Reposição', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."cussemicm" IS 'Custo Médio sem ICMS · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 12, 'CUSSEMICM', 'FLOAT', '10,2', 'Custo Médio sem ICMS', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."cusvariavel" IS 'Custo Variável · ESSENCIAL · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 13, 'CUSVARIAVEL', 'FLOAT', '10,2', 'Custo Variável', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."dtatual" IS 'Data Atualização (Exemplo: 31/12/2021) · ESSENCIAL · DATE';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 14, 'DTATUAL', 'DATE', NULL, 'Data Atualização (Exemplo: 31/12/2021)', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."nunota" IS 'Nro. Nota · ESSENCIAL · NUMBER(10) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 15, 'NUNOTA', 'NUMBER', '10', 'Nro. Nota', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."sequencia" IS 'Sequência · ESSENCIAL · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 16, 'SEQUENCIA', 'NUMBER', '5', 'Sequência', true, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."altpreco" IS 'Altera Preço? · VARCHAR2(1) · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 17, 'ALTPRECO', 'VARCHAR2', '1', 'Altera Preço?', false, NULL, 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfcus."entradacomicms" IS 'Entrada com ICMS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 18, 'ENTRADACOMICMS', 'FLOAT', '10,2', 'Entrada com ICMS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."entradasemicms" IS 'Entrada sem ICMS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 19, 'ENTRADASEMICMS', 'FLOAT', '10,2', 'Entrada sem ICMS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."processo" IS 'Processo · VARCHAR2(255)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 20, 'PROCESSO', 'VARCHAR2', '255', 'Processo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."qtdneg" IS 'Quantidade Negociada · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 21, 'QTDNEG', 'FLOAT', '10,2', 'Quantidade Negociada', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."totalcomicms" IS 'Total com ICMS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 22, 'TOTALCOMICMS', 'FLOAT', '10,2', 'Total com ICMS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."totalcomicmsant" IS 'Total com ICMS Antigo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 23, 'TOTALCOMICMSANT', 'FLOAT', '10,2', 'Total com ICMS Antigo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."totalsemicms" IS 'Total sem ICMS · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 24, 'TOTALSEMICMS', 'FLOAT', '10,2', 'Total sem ICMS', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."totalsemicmsant" IS 'Total sem ICMS Antigo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 25, 'TOTALSEMICMSANT', 'FLOAT', '10,2', 'Total sem ICMS Antigo', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfcus."vlrvendafixo" IS 'Valor de Venda Fixo · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFCUS', 26, 'VLRVENDAFIXO', 'FLOAT', '10,2', 'Valor de Venda Fixo', false, NULL, NULL, NULL, false, NULL);

CREATE TABLE IF NOT EXISTS carga.tgfmbc (
    "ad_idexterno" text,
    "codctabcoint" text,
    "codlanc" text,
    "codtipoper" text,
    "dtlanc" text,
    "nubco" text,
    "origmov" text,
    "recdesp" text,
    "vlrlanc" text,
    "codlancdest" text,
    "codctabcointdest" text,
    "codusu" text,
    "conciliado" text,
    "dhtipoper" text,
    "dtalter" text,
    "dtinclusao" text,
    "codctabcocontra" text,
    "codpdv" text,
    "dhconciliacao" text,
    "dtcontab" text,
    "historico" text,
    "nroimport" text,
    "nubcocp" text,
    "nucaixa" text,
    "numdoc" text,
    "numtransf" text,
    "predata" text,
    "saldo" text,
    "talao" text,
    "vlrmoeda" text
);
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "ad_idexterno" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "codctabcoint" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "codlanc" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "codtipoper" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "dtlanc" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "nubco" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "origmov" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "recdesp" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "vlrlanc" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "codlancdest" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "codctabcointdest" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "codusu" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "conciliado" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "dhtipoper" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "dtalter" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "dtinclusao" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "codctabcocontra" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "codpdv" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "dhconciliacao" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "dtcontab" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "historico" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "nroimport" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "nubcocp" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "nucaixa" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "numdoc" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "numtransf" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "predata" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "saldo" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "talao" text;
ALTER TABLE carga.tgfmbc ADD COLUMN IF NOT EXISTS "vlrmoeda" text;
COMMENT ON TABLE carga.tgfmbc IS 'Template Sankhya: templates-sankhya/mov-bancarias/TABELA_MOVIMENTACOES_BANCARIAS_Importador_de_dados_Todos_campos/movimentacoes_bancarias.csv';
COMMENT ON COLUMN carga.tgfmbc."ad_idexterno" IS 'Id do Sistema de Origem · ESSENCIAL · VARCHAR2(256)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 1, 'AD_IDEXTERNO', 'VARCHAR2', '256', 'Id do Sistema de Origem', true, NULL, NULL, NULL, true, NULL);
COMMENT ON COLUMN carga.tgfmbc."codctabcoint" IS 'Conta Origem · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 2, 'CODCTABCOINT', 'NUMBER', '5', 'Conta Origem', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."codlanc" IS 'Lanç. Origem · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 3, 'CODLANC', 'NUMBER', '5', 'Lanç. Origem', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."codtipoper" IS 'Cód.Tipo Operação · ESSENCIAL · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 4, 'CODTIPOPER', 'NUMBER', '5', 'Cód.Tipo Operação', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."dtlanc" IS 'Dt. Lançamento (Exemplo: 31/12/2021) · ESSENCIAL · DATE';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 5, 'DTLANC', 'DATE', NULL, 'Dt. Lançamento (Exemplo: 31/12/2021)', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."nubco" IS 'Núm. Único Bancário · ESSENCIAL · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 6, 'NUBCO', 'NUMBER', '10', 'Núm. Único Bancário', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."origmov" IS 'Tipo de Movimento · ESSENCIAL · VARCHAR2(1) · valores: A -> Aplicação | D -> Depósito | F -> Financeiro | R -> Resgate | S -> Saque | T -> Transferência';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 7, 'ORIGMOV', 'VARCHAR2', '1', 'Tipo de Movimento', true, NULL, 'A;D;F;R;S;T', 'A -> Aplicação | D -> Depósito | F -> Financeiro | R -> Resgate | S -> Saque | T -> Transferência', false, NULL);
COMMENT ON COLUMN carga.tgfmbc."recdesp" IS 'Receita/Despesa · ESSENCIAL · NUMBER(5) · default 0 · valores: -1 -> Despesa | 1 -> Receita';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 8, 'RECDESP', 'NUMBER', '5', 'Receita/Despesa', true, '0', '-1;1', '-1 -> Despesa | 1 -> Receita', false, NULL);
COMMENT ON COLUMN carga.tgfmbc."vlrlanc" IS 'Vlr. Lançamento · ESSENCIAL · FLOAT(10,2)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 9, 'VLRLANC', 'FLOAT', '10,2', 'Vlr. Lançamento', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."codlancdest" IS 'Código do Tipo de Lançamento da Conta Destino · ESSENCIAL';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 10, 'CODLANCDEST', NULL, NULL, 'Código do Tipo de Lançamento da Conta Destino', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."codctabcointdest" IS 'Id da Conta Bancária de Destino · ESSENCIAL';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 11, 'CODCTABCOINTDEST', NULL, NULL, 'Id da Conta Bancária de Destino', true, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."codusu" IS 'Cód. Usuário · NUMBER(5) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 12, 'CODUSU', 'NUMBER', '5', 'Cód. Usuário', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."conciliado" IS 'Conciliado · VARCHAR2(1) · default N · valores: N -> Não | S -> Sim';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 13, 'CONCILIADO', 'VARCHAR2', '1', 'Conciliado', false, 'N', 'N;S', 'N -> Não | S -> Sim', false, NULL);
COMMENT ON COLUMN carga.tgfmbc."dhtipoper" IS 'Dh. Operação (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 14, 'DHTIPOPER', 'DATE', NULL, 'Dh. Operação (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."dtalter" IS 'Dt. Alteração (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 15, 'DTALTER', 'DATE', NULL, 'Dt. Alteração (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."dtinclusao" IS 'Dt. Inclusão (Exemplo: 31/12/2021 23:59:59) · DATE · default SYSDATE';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 16, 'DTINCLUSAO', 'DATE', NULL, 'Dt. Inclusão (Exemplo: 31/12/2021 23:59:59)', false, 'SYSDATE', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."codctabcocontra" IS 'Cód. conta bancária · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 17, 'CODCTABCOCONTRA', 'NUMBER', '5', 'Cód. conta bancária', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."codpdv" IS 'Cod. PDV · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 18, 'CODPDV', 'NUMBER', '5', 'Cod. PDV', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."dhconciliacao" IS 'Dh. Conciliação (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 19, 'DHCONCILIACAO', 'DATE', NULL, 'Dh. Conciliação (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."dtcontab" IS 'Dt. Contabilização (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 20, 'DTCONTAB', 'DATE', NULL, 'Dt. Contabilização (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."historico" IS 'Histórico · VARCHAR2(90)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 21, 'HISTORICO', 'VARCHAR2', '90', 'Histórico', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."nroimport" IS 'Nro da importação · NUMBER((*,0))';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 22, 'NROIMPORT', 'NUMBER', '(*,0)', 'Nro da importação', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."nubcocp" IS 'Núm. Banco · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 23, 'NUBCOCP', 'NUMBER', '10', 'Núm. Banco', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."nucaixa" IS 'Núm. Caixa · NUMBER((*,0))';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 24, 'NUCAIXA', 'NUMBER', '(*,0)', 'Núm. Caixa', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."numdoc" IS 'Núm. Documento · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 25, 'NUMDOC', 'NUMBER', '10', 'Núm. Documento', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."numtransf" IS 'Número · NUMBER(10)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 26, 'NUMTRANSF', 'NUMBER', '10', 'Número', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."predata" IS 'Pré-Data (Exemplo: 31/12/2021 23:59:59) · DATE';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 27, 'PREDATA', 'DATE', NULL, 'Pré-Data (Exemplo: 31/12/2021 23:59:59)', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."saldo" IS 'Saldo · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 28, 'SALDO', 'FLOAT', '10,2', 'Saldo', false, '0', NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."talao" IS 'Talão · NUMBER(5)';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 29, 'TALAO', 'NUMBER', '5', 'Talão', false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tgfmbc."vlrmoeda" IS 'Vlr. Moeda · FLOAT(10,2) · default 0';
INSERT INTO carga.dicionario VALUES ('TGFMBC', 30, 'VLRMOEDA', 'FLOAT', '10,2', 'Vlr. Moeda', false, '0', NULL, NULL, false, NULL);

CREATE TABLE IF NOT EXISTS carga.tcblan (
    "codemp" text,
    "referencia" text,
    "numlote" text,
    "numlanc" text,
    "tiplanc" text,
    "codctactb" text,
    "codcencus" text,
    "dtmov" text,
    "vlrlanc" text,
    "codhistctb" text,
    "complhist" text,
    "numdoc" text,
    "liberado" text,
    "codusu" text,
    "codproj" text,
    "sequencia" text,
    "ad_codparc" text
);
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "codemp" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "referencia" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "numlote" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "numlanc" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "tiplanc" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "codctactb" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "codcencus" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "dtmov" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "vlrlanc" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "codhistctb" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "complhist" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "numdoc" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "liberado" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "codusu" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "codproj" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "sequencia" text;
ALTER TABLE carga.tcblan ADD COLUMN IF NOT EXISTS "ad_codparc" text;
COMMENT ON TABLE carga.tcblan IS 'Template Sankhya: templates-sankhya/contabil/LAYOUT TCBLAN ORIGINAL.xlsx';
INSERT INTO carga.dicionario VALUES ('TCBLAN', 1, 'CODEMP', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 2, 'REFERENCIA', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 3, 'NUMLOTE', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 4, 'NUMLANC', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcblan."tiplanc" IS 'origem TOTVS: D/R pelo saldo';
INSERT INTO carga.dicionario VALUES ('TCBLAN', 5, 'TIPLANC', NULL, NULL, NULL, false, NULL, NULL, NULL, false, 'D/R pelo saldo');
COMMENT ON COLUMN carga.tcblan."codctactb" IS 'origem TOTVS: CQ1/CT2 + de-para CT1';
INSERT INTO carga.dicionario VALUES ('TCBLAN', 6, 'CODCTACTB', NULL, NULL, NULL, false, NULL, NULL, NULL, false, 'CQ1/CT2 + de-para CT1');
COMMENT ON COLUMN carga.tcblan."codcencus" IS 'origem TOTVS: CTT';
INSERT INTO carga.dicionario VALUES ('TCBLAN', 7, 'CODCENCUS', NULL, NULL, NULL, false, NULL, NULL, NULL, false, 'CTT');
INSERT INTO carga.dicionario VALUES ('TCBLAN', 8, 'DTMOV', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcblan."vlrlanc" IS 'origem TOTVS: saldo por conta 31/12';
INSERT INTO carga.dicionario VALUES ('TCBLAN', 9, 'VLRLANC', NULL, NULL, NULL, false, NULL, NULL, NULL, false, 'saldo por conta 31/12');
INSERT INTO carga.dicionario VALUES ('TCBLAN', 10, 'CODHISTCTB', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 11, 'COMPLHIST', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 12, 'NUMDOC', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 13, 'LIBERADO', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 14, 'CODUSU', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 15, 'CODPROJ', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
INSERT INTO carga.dicionario VALUES ('TCBLAN', 16, 'SEQUENCIA', NULL, NULL, NULL, false, NULL, NULL, NULL, false, NULL);
COMMENT ON COLUMN carga.tcblan."ad_codparc" IS 'origem TOTVS: parceiro das contas de clientes/fornecedores';
INSERT INTO carga.dicionario VALUES ('TCBLAN', 17, 'AD_CODPARC', NULL, NULL, NULL, false, NULL, NULL, NULL, true, 'parceiro das contas de clientes/fornecedores');

-- TGFFIN (títulos a pagar e a receber): sem template da Sankhya; ver carga.tgffin_provisorio.
