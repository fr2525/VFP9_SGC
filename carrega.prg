DECLARE INTEGER GetPrivateProfileString IN WIN32API;
	STRING Seccion,;
	STRING Clave,;
	STRING PorDefecto,;
	STRING @CadenaRetorno,;
	INTEGER longitud,;
	STRING NombreFichero

PUBLIC m.pnivel,m.data,gOperador, gDesenv
PUBLIC m.gEmpresa
PUBLIC m.gpalavra
PUBLIC m.gImpresso 
PUBLIC gSenha 
PUBLIC gDivcupom 
PUBLIC gMensa1 
PUBLIC gMensa2 
PUBLIC gDemo
PUBLIC lcdatabase

*-- Declarando variáveis globais
RELEASE gnConnect
PUBLIC  gnConnect
gnConnect = 0 && esta variável serve para guardar o número de conexão com o banco

PUBLIC gcConnString

M.DATA = DATE() 
gOperador = 'MASTER' 
gNivel=1
gSenha = .T.
gDesenv = .T.
gEmpresa = "Empresa Demo"
gPalavra = "Orçamento"
gImpresso = "80"
gDivcupom = .F. 
gMensa1 = "Mensagem 1"
gMensa2 = "Mensagem 2"

gDemo = .F.
*lcDrive = inputbox("Letra do pen drive") + ":" 
lcDrive = SYS(5)
lcpath = lcDrive + '\aplics\vfp9\sgc;' + lcDrive + '\aplics\vfp9\sgc\bitmaps;' + lcDrive + '\aplics\vfp9\sgc\classes;' 
lcpath = lcPath +  lcDrive + '\aplics\vfp9\sgc\forms;' + lcDrive + '\aplics\vfp9\sgc\menus;' 
lcpath = lcPath + '\aplics\vfp9\sgc\prgs;' + lcDrive + '\aplics\vfp9\sgc\rpts'
SET DEFAULT TO  "C:\aplics\vfp9\sgc"
SET PATH to &lcpath

gcConnString = "Provider=vfpoledb;Data Source=" + SYS(5) + CURDIR()+ "dados\dbsgc.dbc;Collating Sequence=machine;"

*!*	SET CLASSLIB TO reposito ADDITIVE

*: Establecemos los path con la creación del objeto configuración:*
*!*	goconfig = CREATEOBJECT('configura')
*goConfig.pcini = GETENV("windir") + "dbsMG.INI"

*{ Abertura da base de dados }*

*lcdatabase = goconfig.pdatabasepath + 'Dbsgc.dbc'
lcdatabase =  SYS(5) + CURDIR()+ "dados\dbsgc.dbc"
*!*	lcdatabase = SYS(5) + SYS(2003) +"\Dados\" +  'dbsgc.dbc'
*!*	*SET DEFA TO &goconfig.pdatabasepath
*!*	*OPEN DATABASE Dbsgl.mdb SHARED 
OPEN DATABASE (lcdatabase)
SET DATABASE TO (lcdatabase)

SET DATE BRITI
SET CENTURY ON
SET CURRENCY TO 'R$'
SET SEPARATOR TO '.'
SET POINT TO ','
SET ENGINEBEHAVIOR 70

*SET CLOCK ON
*SET PROCEDURE TO funcoes.prg

