**************************************************
*!* Librería: FoxyDb.prg
*!* Autor: Antonio Meza Pérez
*!* Date: 04/07/2015 07:52:08 PM
*!* Licencia: Open Source
*!* Descripción: Capa de Acceso a Datos
*!* Descripción: requiere FoxyDb_library.prg para funcionar
*!* ------------------------------------------------------------------------------------

DEFINE CLASS FoxyDb As foxyDb_library OF "foxydb_library2.5.prg"
	* Propiedades
		version_acceso 		= "1"				&& Versión de la libreria
		revision_acceso 	= "24/11/2015"		&& Revisión
		estable_acceso 		= .t.				&& Estable

	* Procedimientos
		* Init
			PROCEDURE Init
				* this.Iniciar()
			ENDPROC

		* Iniciar
			PROCEDURE Iniciar
				this.configurar()
			ENDPROC

		* Abrir DBF de Configuración de Conexión
			PROCEDURE dbf_configuracion
				IF NOT USED("foxydb")
					SELECT 0
					USE foxydb.dbf SHARED
				ENDIF
			ENDPROC

		* Configurar Conexión a la Base de Datos
			PROCEDURE Configurar
				LOCAL _configurar as Boolean
				_configurar = .t.
				* Abrir Archivo de Configuración de la Conexión
					this.dbf_configuracion()
				* Configurar Parametros
					this.handle_Network			= .f.	&& Conexión a la Red Permanente
					this.handle_Verify			= .f.	&& Verificar estado de la red
					this.handle_Reconnection	= .t.	&& Intentar Reconectar 
					this.error_Show				= .t.	&& Mostrar Errores SQL
					this.Debug					= .f.	&& Depurar
				* Conexión
					this.handle_driver 		= foxydb.driver
					this.handle_server		= ALLTRIM(foxydb.servidor)
					this.handle_user		= ALLTRIM(foxydb.usuario)
					this.handle_password 	= ALLTRIM(foxydb.passwd)
					this.handle_database	= ALLTRIM(foxydb.base)
					this.handle_port		= ALLTRIM(STR(foxydb.puerto))
					this.engine				= foxydb.motordb
				* Cerrar Archivo de Configuración
					SELECT foxydb
					USE
				RETURN _configurar
			ENDPROC

	* Configurar para Pruebas
		PROCEDURE Test
			* Para Realizar pruebas con la librería en diferentes servidores y probar diferentes configuraciones
			* Esto permite tener un método que no interfiere con la librería si no es llamado de forma manual.
			SET DATE BRITISH
			SET CENTURY ON
			SET DELETED ON
			* Depurar y Errores SQL
				this.handle_Network			= false		&& Si mantiene permanente la conexión
				this.handle_Reconnection	= true		&& Si se intenta reconectar al servidor
				this.handle_Verify			= false		&& Si Verifica el estado de la conexión al servidor
				this.debug 					= false		&& Depurar mostrando paso a paso lo que hace la librería
				this.error_Show				= true		&& Mostrar Errores SQL devueltos por Aerror()
			* Motor de Base de datos
*				this.engine	= this.Mysql
				this.engine	= this.MariaDb
*				this.engine	= this.FireBird
*				this.engine	= this.PostgreSql
*				this.engine	= this.SqlServer
*				this.engine	= this.sqlLite
			LOCAL _local as Boolean
			_local = true
			DO case
				CASE this.engine = this.mySql
					this.handle_driver 		= this.driver_Mysql_51
					this.handle_server		= "localhost"
					this.handle_user		= "root"
					this.handle_password 	= "****"
					this.handle_database	= "db"
					this.handle_port		= this.port_Mysql
				CASE this.engine = this.mariaDb
					IF _local
*						this.handle_driver 		= this.driver_MariaDb
						this.handle_driver 		= this.driver_Mysql_51
						this.handle_server		= "localhost"
						this.handle_user		= "root"
						this.handle_password 	= "****"
						this.handle_database	= "db"
						this.handle_port		= "3310"
					ELSE
						this.handle_driver 		= this.driver_Mysql_51
						this.handle_server		= "99.99.99.99"
						this.handle_user		= "root"
						this.handle_password 	= "****"
						this.handle_database	= "db"
						this.handle_port		= "3316"
					ENDIF
				CASE this.engine = this.fireBird
					this.handle_driver 		= this.driver_firebird
					this.handle_server		= "localhost"
					this.handle_user		= "sysdba"
					this.handle_password 	= "masterkey"
					this.handle_database	= "C:\firebird\ampdb.fdb"
					this.handle_port		= this.port_firebird
				CASE this.engine = this.postgreSql
				CASE this.engine = this.sqlServer
				CASE this.engine = this.sqlLite
					this.handle_driver 		= this.driver_SQLite
					this.handle_server		= ""
					this.handle_user		= ""
					this.handle_password 	= ""
					this.handle_database	= "C:\BaseDeDatos.s3db"  && *.db, *.s3db, ó *.sqlite
					this.handle_port		= ""
			ENDCASE
	ENDPROC
	
ENDDEFINE
