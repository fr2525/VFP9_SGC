#DEFINE SQLITE_OK   0
#DEFINE SQLITE_ROW  100
#DEFINE SQLITE_DONE 101

* 1. Declaração das funções da API do SQLite
DECLARE INTEGER sqlite3_open IN sqlite3.dll STRING cFilename, INTEGER @nDbHandle
DECLARE INTEGER sqlite3_close IN sqlite3.dll INTEGER nDbHandle
DECLARE INTEGER sqlite3_exec IN sqlite3.dll INTEGER nDbHandle, STRING cSql, INTEGER nCallback, INTEGER nArg, STRING @cErrMsg
DECLARE INTEGER sqlite3_prepare_v2 IN sqlite3.dll INTEGER nDbHandle, STRING cSql, INTEGER nByte, INTEGER @nStmtHandle, INTEGER @nTail
DECLARE INTEGER sqlite3_step IN sqlite3.dll INTEGER nStmtHandle
DECLARE INTEGER sqlite3_finalize IN sqlite3.dll INTEGER nStmtHandle
DECLARE INTEGER sqlite3_column_int IN sqlite3.dll INTEGER nStmtHandle, INTEGER iCol
DECLARE STRING  sqlite3_column_text IN sqlite3.dll INTEGER nStmtHandle, INTEGER iCol
DECLARE STRING  sqlite3_errmsg IN sqlite3.dll INTEGER nDbHandle

public lnDb, lcErro, lcSql, lnStmt, lnId, lcNome

lnDb = 0
lcErro = ""

* 2. Abre ou cria o banco de dados
IF sqlite3_open(STRCONV("dbsgc.db", 9), @lnDb) <> 0
    MESSAGEBOX("Erro ao abrir o banco: " + sqlite3_errmsg(lnDb))
    RETURN
ENDIF

*!*		SET PROCEDURE TO funcoes.prg
*!*		criaBanco()
*!*		*
*!*		* 3. Cria tabela e insere dados (comandos sem retorno de linhas)
*!*		lcSql = "CREATE TABLE IF NOT EXISTS clientes (id INTEGER PRIMARY KEY, nome TEXT);" + ;
*!*		    "INSERT INTO clientes (nome) VALUES ('João Silva');"

*!*		IF sqlite3_exec(lnDb, STRCONV(lcSql, 9), 0, 0, @lcErro) <> SQLITE_OK
*!*		MESSAGEBOX("Erro SQL: " + sqlite3_errmsg(lnDb))
*!*		ENDIF

*!*		* 4. Consulta dados (SELECT) e joga para um cursor VFP
*!*		CREATE CURSOR curClientes (id I, nome C(50))

*!*		lnStmt = 0
*!*		lcSql = "SELECT id, nome FROM clientes"

*!*		IF sqlite3_prepare_v2(lnDb, STRCONV(lcSql, 9), -1, @lnStmt, 0) = SQLITE_OK
*!*		DO WHILE sqlite3_step(lnStmt) = SQLITE_ROW
*!*		    * Índices das colunas no SQLite começam em 0
*!*		    lnId   = sqlite3_column_int(lnStmt, 0)
*!*		    lcNome = STRCONV(sqlite3_column_text(lnStmt, 1), 11)
*!*		    
*!*		    INSERT INTO curClientes (id, nome) VALUES (lnId, lcNome)
*!*		ENDDO
*!*		sqlite3_finalize(lnStmt)
*!*		ENDIF

*!*		* 5. Fecha a conexão
*!*		sqlite3_close(lnDb)

*!*		SELECT curClientes
BROWSE
