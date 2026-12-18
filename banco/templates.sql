-- GERADO por banco/gerar_templates.py a partir do inventário dos templates. Não editar à mão.
-- Uma tabela por template de importação da Sankhya, colunas na ordem do template (todas texto).
CREATE SCHEMA IF NOT EXISTS carga;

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
COMMENT ON COLUMN carga.tgfpar."ad_idexterno" IS 'Essencial · Campo customizado Apli · Origem TOTVS: A1_CGC/A2_CGC (só dígitos); sem doc: alias-emp-cod+loja';
COMMENT ON COLUMN carga.tgfpar."ativo" IS 'Essencial · Origem TOTVS: A1_MSBLQL/A2_MSBLQL';
COMMENT ON COLUMN carga.tgfpar."cliente" IS 'Essencial · Origem TOTVS: existe em SA1';
COMMENT ON COLUMN carga.tgfpar."id_externo_codbai" IS 'Essencial · Origem TOTVS: Busca CEP (A1_BAIRRO)';
COMMENT ON COLUMN carga.tgfpar."id_externo_codcid" IS 'Essencial · Origem TOTVS: Busca CEP (A1_COD_MUN)';
COMMENT ON COLUMN carga.tgfpar."id_externo_codend" IS 'Essencial · Origem TOTVS: Busca CEP (A1_END)';
COMMENT ON COLUMN carga.tgfpar."fornecedor" IS 'Essencial · Origem TOTVS: existe em SA2';
COMMENT ON COLUMN carga.tgfpar."nomeparc" IS 'Essencial · Origem TOTVS: A1_NREDUZ/A2_NREDUZ';
COMMENT ON COLUMN carga.tgfpar."tippessoa" IS 'Essencial · Origem TOTVS: A1_PESSOA/A2_TIPO';
COMMENT ON COLUMN carga.tgfpar."cep" IS 'Essencial · Origem TOTVS: A1_CEP/A2_CEP';
COMMENT ON COLUMN carga.tgfpar."cgc_cpf" IS 'Essencial · Origem TOTVS: A1_CGC/A2_CGC';
COMMENT ON COLUMN carga.tgfpar."email" IS 'Essencial · Origem TOTVS: A1_EMAIL/A2_EMAIL';
COMMENT ON COLUMN carga.tgfpar."identinscestad" IS 'Essencial · Origem TOTVS: A1_INSCR/A2_INSCR';
COMMENT ON COLUMN carga.tgfpar."numend" IS 'Essencial · Origem TOTVS: A1_END/A2_END (após a vírgula)';
COMMENT ON COLUMN carga.tgfpar."observacoes" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpar."razaosocial" IS 'Essencial · Origem TOTVS: A1_NOME/A2_NOME';
COMMENT ON COLUMN carga.tgfpar."telefone" IS 'Essencial · Origem TOTVS: A1_DDD+A1_TEL';
COMMENT ON COLUMN carga.tgfpar."cpl_cepentrega" IS 'Essencial · Origem TOTVS: A1_CEPE';
COMMENT ON COLUMN carga.tgfpar."cpl_numentrega" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpar."cpl_id_externo_codbaientrega" IS 'Essencial · Origem TOTVS: A1_BAIRROE';
COMMENT ON COLUMN carga.tgfpar."cpl_id_externo_codcidentrega" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpar."cpl_id_externo_codendentrega" IS 'Essencial · Origem TOTVS: A1_ENDENT';
COMMENT ON COLUMN carga.tgfpar."ad_nivelrev" IS 'Campo customizado Apli · Origem TOTVS: A DEFINIR — regra de desconto comercial (ver dicionário)';
COMMENT ON COLUMN carga.tgfpar."ad_part" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tgfpar."ad_tipochavepix" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tgfpar."ad_tipoforn" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tgfpar."complemento" IS 'Origem TOTVS: A1_COMPLEM/A2_COMPLEM';
COMMENT ON COLUMN carga.tgfpar."inscmun" IS 'Origem TOTVS: A1_INSCRM/A2_INSCRM';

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
COMMENT ON COLUMN carga.tgfpro."ad_idexterno" IS 'Essencial · Campo customizado Apli · Origem TOTVS: B1_COD (forma com/sem -S pelo merge)';
COMMENT ON COLUMN carga.tgfpro."codgrupoprod" IS 'Origem TOTVS: de-para B1_GRUPO/fabricante';
COMMENT ON COLUMN carga.tgfpro."id_externo_codgrupoprod" IS 'Essencial · Origem TOTVS: trocar por CODGRUPOPROD';
COMMENT ON COLUMN carga.tgfpro."codvol" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpro."descrprod" IS 'Essencial · Origem TOTVS: B1_DESC';
COMMENT ON COLUMN carga.tgfpro."temipicompra" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpro."temipivenda" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpro."unidade" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpro."usacodbarrasqtd" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpro."usoprod" IS 'Essencial · Origem TOTVS: B1_TIPO (SV→S, demais→R)';
COMMENT ON COLUMN carga.tgfpro."marca" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpro."ncm" IS 'Essencial · Origem TOTVS: B1_POSIPI';
COMMENT ON COLUMN carga.tgfpro."referencia" IS 'Essencial · Origem TOTVS: SKU (base unificada), 15 car.';
COMMENT ON COLUMN carga.tgfpro."refforn" IS 'Essencial';
COMMENT ON COLUMN carga.tgfpro."ad_grupoicmsprod" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tgfpro."ad_categ" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tgfpro."ad_cientifico" IS 'Campo customizado Apli · Origem TOTVS: B5_CEME completo';
COMMENT ON COLUMN carga.tgfpro."ad_origdeploy" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tgfpro."ad_pilar" IS 'Campo customizado Apli · Origem TOTVS: base de produtos (planilha)';
COMMENT ON COLUMN carga.tgfpro."ad_referencia_completa" IS 'Campo customizado Apli · Origem TOTVS: SKU (base unificada)';
COMMENT ON COLUMN carga.tgfpro."ad_sigla" IS 'Campo customizado Apli · Origem TOTVS: base de produtos (planilha)';
COMMENT ON COLUMN carga.tgfpro."ad_solicompra" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tgfpro."ad_solucao" IS 'Campo customizado Apli · Origem TOTVS: base de produtos (planilha)';
COMMENT ON COLUMN carga.tgfpro."ad_tecnologia" IS 'Campo customizado Apli · Origem TOTVS: base de produtos (planilha)';
COMMENT ON COLUMN carga.tgfpro."ad_tipgrupo" IS 'Campo customizado Apli · Origem TOTVS: base de produtos (planilha)';
COMMENT ON COLUMN carga.tgfpro."ad_tpsku" IS 'Campo customizado Apli · Origem TOTVS: base de produtos (planilha)';
COMMENT ON COLUMN carga.tgfpro."cientifico" IS 'Origem TOTVS: B5_CEME (80 car.)';
COMMENT ON COLUMN carga.tgfpro."codlst" IS 'Origem TOTVS: B1_CODISS';
COMMENT ON COLUMN carga.tgfpro."codnbs" IS 'Origem TOTVS: B5_NBS';
COMMENT ON COLUMN carga.tgfpro."fabricante" IS 'Origem TOTVS: B1_FABRIC';
COMMENT ON COLUMN carga.tgfpro."marglucro" IS 'Origem TOTVS: B1_OUTIMP';
COMMENT ON COLUMN carga.tgfpro."origprod" IS 'Origem TOTVS: B1_ORIGEM';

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
COMMENT ON COLUMN carga.tcscon."ad_idexterno" IS 'Campo customizado Apli · Origem TOTVS: cliente+loja+revenda final (TRM)';
COMMENT ON COLUMN carga.tcscon."codemp" IS 'Origem TOTVS: empresa 02 (Content)';
COMMENT ON COLUMN carga.tcscon."codparc" IS 'Origem TOTVS: E1_CLIENTE+E1_LOJA → CNPJ';
COMMENT ON COLUMN carga.tcscon."diapag" IS 'Origem TOTVS: dia do E1_VENCREA';
COMMENT ON COLUMN carga.tcscon."numcontrato" IS 'Origem TOTVS: reconstruído (TRM)';
COMMENT ON COLUMN carga.tcscon."ad_contanexo" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tcscon."ad_sequencia" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tcscon."codnat" IS 'Origem TOTVS: E1_NATUREZ → de-para SED';
COMMENT ON COLUMN carga.tcscon."dttermino" IS 'Origem TOTVS: último E1_VENCREA TRM';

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
COMMENT ON COLUMN carga.tcspsc."ad_idexterno" IS 'Campo customizado Apli · Origem TOTVS: contrato+part number+série';
COMMENT ON COLUMN carga.tcspsc."ad_dtativacao" IS 'Campo customizado Apli · Origem TOTVS: planilha de controle (data de ativação do Termo)';
COMMENT ON COLUMN carga.tcspsc."ad_prevrea" IS 'Campo customizado Apli · Origem TOTVS: planilha de controle (próximo reajuste)';
COMMENT ON COLUMN carga.tcspsc."codprod" IS 'Origem TOTVS: E1_PNUMBER → SKU → CODPROD';
COMMENT ON COLUMN carga.tcspsc."numcontrato" IS 'Origem TOTVS: reconstruído (TRM)';
COMMENT ON COLUMN carga.tcspsc."numserie" IS 'Origem TOTVS: E1_SNUMBER';
COMMENT ON COLUMN carga.tcspsc."vlrunit" IS 'Origem TOTVS: E1_VALOR da próxima parcela';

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
COMMENT ON COLUMN carga.tcspre."ad_idexterno" IS 'Campo customizado Apli';
COMMENT ON COLUMN carga.tcspre."codprod" IS 'Origem TOTVS: E1_PNUMBER → CODPROD';
COMMENT ON COLUMN carga.tcspre."numcontrato" IS 'Origem TOTVS: reconstruído (TRM)';
COMMENT ON COLUMN carga.tcspre."referencia" IS 'Origem TOTVS: data de vigência (1º venc. após o corte)';
COMMENT ON COLUMN carga.tcspre."valor" IS 'Origem TOTVS: E1_VALOR';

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
COMMENT ON COLUMN carga.tcsocc."ad_idexterno" IS 'Campo customizado Apli';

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
COMMENT ON COLUMN carga.tgfest."ad_idexterno" IS 'Campo customizado Apli';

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
COMMENT ON COLUMN carga.tgfcus."ad_idexterno" IS 'Campo customizado Apli';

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
COMMENT ON COLUMN carga.tgfmbc."ad_idexterno" IS 'Essencial · Campo customizado Apli';
COMMENT ON COLUMN carga.tgfmbc."codctabcoint" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."codlanc" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."codtipoper" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."dtlanc" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."nubco" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."origmov" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."recdesp" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."vlrlanc" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."codlancdest" IS 'Essencial';
COMMENT ON COLUMN carga.tgfmbc."codctabcointdest" IS 'Essencial';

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
COMMENT ON COLUMN carga.tcblan."tiplanc" IS 'Origem TOTVS: D/R pelo saldo';
COMMENT ON COLUMN carga.tcblan."codctactb" IS 'Origem TOTVS: CQ1/CT2 + de-para CT1';
COMMENT ON COLUMN carga.tcblan."codcencus" IS 'Origem TOTVS: CTT';
COMMENT ON COLUMN carga.tcblan."vlrlanc" IS 'Origem TOTVS: saldo por conta 31/12';
COMMENT ON COLUMN carga.tcblan."ad_codparc" IS 'Campo customizado Apli · Origem TOTVS: parceiro das contas de clientes/fornecedores';

-- TGFFIN (títulos a pagar e a receber): aguardando o template da Sankhya.
