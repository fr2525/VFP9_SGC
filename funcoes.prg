FUNCTION criaBanco
*
* 3. Cria tabela e insere dados (comandos sem retorno de linhas)
lcSql = "CREATE TABLE IF NOT EXISTS tb_lojas (id INTEGER PRIMARY KEY auto_increment, nome TEXT, endereco text,bairro text, cidade text, estado text );" 

IF sqlite3_exec(lnDb, STRCONV(lcSql, 9), 0, 0, @lcErro) <> 0
    MESSAGEBOX("Erro SQL: " + sqlite3_errmsg(lnDb))
ENDIF

* 4. Consulta dados (SELECT) e joga para um cursor VFP
CREATE CURSOR curLojas (id I, nome C(50))

lnStmt = 0
lcSql = "SELECT id, nome FROM curLojas"

IF sqlite3_prepare_v2(lnDb, STRCONV(lcSql, 9), -1, @lnStmt, 0) = 0
    DO WHILE sqlite3_step(lnStmt) = SQLITE_ROW
        * Índices das colunas no SQLite começam em 0
        lnId   = sqlite3_column_int(lnStmt, 0)
        lcNome = STRCONV(sqlite3_column_text(lnStmt, 1), 11)
        
        INSERT INTO curClientes (id, nome) VALUES (lnId, lcNome)
    ENDDO
    sqlite3_finalize(lnStmt)
ENDIF

* 5. Fecha a conexão
sqlite3_close(lnDb)

SELECT curClientes
BROWSE
RETURN

