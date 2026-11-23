********************************************************************** 
***
***    Programa : Main.prg (Programa Principal)
*** Descricao   : Programa principal da Aplicacao 
***  Parámetros : 
***       Notas : 
*** Programador : Fabio Reinert
***       Data  : 10 / Outubro /2001
***     Versión : 1.0
***    Historia : * 
***
**********************************************************************
Local lnWinHandle

*--- Limpeza do ambiente
CLEAR ALL

*** DECLARAMOS A FUNCÃO API PARA LER DOS ARQUIVOS .INI

DECLARE INTEGER GetPrivateProfileString IN WIN32API;
	STRING Seccion,;
	STRING Clave,;
	STRING PorDefecto,;
	STRING @CadenaRetorno,;
	INTEGER longitud,;
	STRING NombreFichero

*** Declaramos as API para a criação do ODBC

DECLARE Integer RegOpenKeyEx IN Win32API ;
	Integer nKey, ;
	String cSubKey,;
	Integer nReserved, ;
	Integer nSamDesired, ;
	Integer @nResult

DECLARE Integer RegQueryValueEx In Win32API ;
	Integer nKey, ;
	String cValueName, ;
	Integer nReserved, ;
	Integer @nType, ;
	String @cData, ;
	Integer @nSizeData

DECLARE Integer RegCloseKey In Win32API ;
	Integer nKey

DECLARE Integer RegDeleteValue In WIN32API ;
	Integer  nKey, ;
	String cValueName

DECLARE Integer RegCreateKeyEx In Win32API ;
	Integer nKey, ;
	String cSubKey, ;
	Integer nReserved, ;
	String cClass, ;
	Integer nOptions,;
	Integer nDesired, ;
	String @cSecurityAttributes, ;
	Integer @nResult, ;
	Integer @nDisposition

DECLARE Integer RegSetValueEx In Win32API ;
	Integer nKey, ;
	String cValueName, ;
	Integer nReserved, ;
	Integer nType, ;
	String cData, ;
	Integer nSizeData

*** Declaro as API para manter ativa a tela de preview do report
	
*DECLARE LONG GetActiveWindow IN USER32

*DECLARE LONG IsWindow IN USER32 LONG hndventana
	
PUBLIC gousuario, goconfig
PUBLIC gDesenv

*--- verifica se o aplicativo está sendo rodado dentro do VFP
* FILE() Verifica se o arquivo existe em disco
* HOME() Retorna o diretorio do 1o. programa executado

IF FILE(HOME()+"VFP.EXE") ;
OR FILE(HOME()+"VFP6.EXE") ;
OR FILE(HOME()+"VFP7.EXE") ; 
OR FILE(HOME()+"VFP8.EXE") ; 
OR FILE(HOME()+"VFP9.EXE") 
   m.gDesenv = .t.
ELSE
   m.gDesenv = .F.
ENDIF

*--> Variavel onde será armazenada a variavel indicadora de nivel de usuario
PUBLIC gNivel
*--> Variavel publica onde será guardado o codigo do operador
PUBLIC m.gOperador 
PUBLIC m.gEmpresa
PUBLIC m.gpalavra
PUBLIC m.gImpresso 
PUBLIC gSenha 
PUBLIC gDivcupom 
PUBLIC gMensa1 
PUBLIC gMensa2 
PUBLIC gDemo
PUBLIC gnConexao

PUBLIC gcConnString
*-- Declarando variáveis globais
RELEASE gnConnect
PUBLIC  gnConnect
gnConnect = 0 && esta variável serve para guardar o número de conexão com o banco

gcConnString = "Provider=vfpoledb;Data Source=" + SYS(5) + SYS(2003) + "\dados\dbsgc.dbc;Collating Sequence=machine;"

gOperador = "Master"
gDemo = .F.

IF m.gDesenv 
*!*	   ** desabilita as opções de desenvolvimento
*!*	   PUSH MENU _MSYSMENU
*!*	   IF WVISIBLE("project manager")
*!*	      DEACTIVATE WINDOW "project manager"
*!*	   ENDIF   
*!*	   IF WVISIBLE("standard")
*!*	      DEACTIVATE WINDOW "standard"
*!*	   ENDIF       	
*!*	       		   
*!*	   RELEASE WINDOWS "layout",;
*!*	                   "form controls".;
*!*	                   "report controls",;
*!*	                   "form designer",;
*!*	                   "database designer",;
*!*	                   "view designer",;
*!*	                   "query designer",;
*!*	                   "color pallete"
ELSE
   ON SHUTDOWN quit     && sai da aplicação pelo X
ENDIF
                         		   
*--- Preparação do ambiente
* Salva configurações

oldFundo = _screen.picture
oldTalk = SET("talk")
oldPath = SET("path")
oldDate = SET("date")
oldDel = SET("Deleted" )
oldCurrency = SET("Currency",1)
oldPoint = SET("point")
oldSeparator = SET("Separator")
oldExclusive = SET("Exclusive" )
oldReprocess = SET("Reprocess")
oldRefresh = SET("refresh")
*olderror = ON("error")

SET TALK OFF
SET NOTIFY OFF
SET CONSOLE OFF
SET DATE TO DMY
SET DELETED ON
SET CURRENCY TO "R$"
SET POINT TO ","
SET SEPARATOR TO "."
SET ENGINEBEHAVIOR 70

SET EXCLUSIVE OFF
SET REPROCESS TO 5
SET REFRESH TO 5

_SCREEN.WindowState = 2

*DO FORM frmsplash

PUBLIC gcdatabase

LOCAL lcPathAtual, lcPathNovo, lcNovo, lcAtual

CLOSE DATABASES

SET CLASSLIB TO SYS(5) + SYS(2003) + "\classes\reposito" ADDITIVE

*: Establecemos los path con la creación del objeto configuración:*
goconfig = CREATEOBJECT('configura')
IF .not. gdesenv
   goConfig.lcini = GETENV("windir") + "\" + "SGC.INI"
ELSE
   goConfig.lcini = "sgc.INI"
endif   
goconfig.acha_db()

*{ Abertura da base de dados }*

*gcdatabase = goconfig.pdatabasepath + 'Dbsgc.mdb'

*lcdatabase = gcdatabase

lcdatabase = SYS(5) + SYS(2003) +"\sgc\Dados\" +  'dbsgc.dbc'
OPEN DATABASE (lcdatabase)

*!*	*-- Conectando com o banco
*!*	*!* ODBC Driver for MS Access

*!*	lcConnString="Driver={Microsoft Access Driver (*.mdb)};"+;
*!*	                         "Dbq="+gcdatabase+";Uid=Admin;Pwd=;"
*!*	gnConexao = SQLStringConnect(lcConnString)

*!*	IF gnConexao < 0
*!*	   MESSAGEBOX("Erro na Conexao com o Banco")
*!*	   RELEASE ALL
*!*	endif   

*!* Using a Workgroup (System database)
*!*	Conn.Open "Driver={Microsoft Access Driver (*.mdb)};" & _
*!*	"Dbq=\\path\\mydb.mdb;SystemDB=\\somepath\\mydb.mdw;", "admin",""

*!*	ODBC Driver for MS Excel
*!*	lcConnString = "Driver={Microsoft Excel Driver (*.xls)};DriverId=790;" + "Dbq=\\somepath\\Sheet1.xls;DefaultDir=\\somepath;"

*!*	ODBC Driver for MySQL (MyODBC)
*!*	lcConnString ="Driver={mySQL};Server=MyServerName;Option=16834;Database=mydb;"

*!*	ODBC Driver for Oracle
*!*	lcConnString ="Driver={Microsoft ODBC for Oracle};Server=OracleServer.world;" + "Uid=myUsername;Pwd=myPassword;"

*!*	ODBC Driver for Paradox
*!*	lcConnString = "Driver={Microsoft Paradox Driver (*.db)};DriverID=538;Fil=Paradox 5.X;" + ;
*!*	"DefaultDir=c:\\dbpath\\;Dbq=c:\\dbpath\\;CollatingSequence=ASCII;"

*!*	ODBC Driver for SQL Server
*!*	lcConnString = "Driver={SQL Server};Server=MyServerName;Database=myDatabaseName;" + "Uid=myUsername;Pwd=myPassword 

**--->> Verifica se existem atualizacoes nas tabelas

*--> Abrimos o arquivo de Parametros 
*instrucaoSQL = "select * from tab_loja" 

select * from tab_loja INTO CURSOR curLoja 

*sqlexec(gnConexao,instrucaoSQL,"curLoja") 
*sqldisconnect(gnConexao) 

gEmpresa = curLoja.Nome
*gImpresso = cadLoja.impresso
gPalavra = curLoja.palavra
gSenha = curLoja.senha
gDivcupom = curLoja.divcupom
gMensa1 = curLoja.Mensagem1
gMensa2 = curLoja.mensagem2 

*!*	Declare Integer FindWindow In Win32API Integer, String 
*!*	lnWinHandle = FindWindow( 0, "Sistema de Gerenciamento Comercial" )
*!*	If lnWinHandle # 0 
*!*	   =Messagebox( "O aplicativo já está sendo executado!", 16 )
*!*	   Cancel
*!*	Endif

IF m.gDesenv 
   gNivel = 1
   DO FORM frmprinc

	*{ Ocultamos a tela do fox }*
	_SCREEN.Hide
   
*   frmprinc.picture = "figura.bmp"
   frmprinc.caption = frmprinc.caption + " - " + gEmpresa 
   frmprinc.show
ELSE
	*: Ativamos o formulario de entrada que não esta visivel :*
	DO FORM frmlogin

	*{ Ocultamos a tela do fox }*
	_SCREEN.Hide

	*( Criamos o objeto de criptografia )*
	gOcripta = CREATEOBJECT('crypto')


	*{ Mostramos o formulário de entrada}*
	frmLogin.show()
ENDIF

READ EVENTS


