<?php

/**

 * NOTICE OF LICENSE

 *

 * This file is licenced under the Software License Agreement.

 * With the purchase or the installation of the software in your application

 * you accept the licence agreement.

 *

 * You must not modify, adapt or create derivative works of this source code

 *

 *  @author    CorreosExpress/Departamento de integracion y desarrollo

 *  @copyright 2015-2022 Correos Express - Grupo Correos

 *  @license   LICENSE.txt

 *  @email integracion.clientes@correosexpress.com

 */

include_once(dirname(__FILE__)."/helpers.php");



if (!defined('_PS_VERSION_')) {

    exit;

}



function cex_uninstall()

{

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_envios_bultos;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_history;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_customer_codes;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_customer_options;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_officedeliverycorreo;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_savedmodeships;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_savedsenders;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_savedships;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_savedships_backup;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_migrations;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_respuesta_cron;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_envios_cron;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_service_deliveryPoints;");

    Db::getInstance()->Execute("DROP TABLE IF EXISTS " . _DB_PREFIX_ . "cex_service_products;");





    return true;

}



function uninstallMo()

{

    if (comprobarEjecucionMigracion("UNISTALL MO")) {

        return true;

    }



    unistallTableMo();

    migrarSavedshipsBackup();



    $correosexpress = new CorreosExpress();

    $correosexpress->unistallHooksMo();

    $correosexpress->addHooks();



    uninstallTabMo();//Quitar las pestañas que añadimos al menu.

    uninstallConfigurationCex(); // Borrar todo lo que este en la tabla configuration



    if (registrarEjecucionMigracion("UNISTALL MO")) {

        return true;

    }



    return false;

}



function migrarSavedshipsBackup()

{

    if (comprobarEjecucionMigracion("UNISTALL MO  -->migrarSavedshipsBackup")

     || comprobarEjecucionMigracion("UNISTALL MO[NO]  -->migrarSavedshipsBackup")) {

        return true;

    }



    try {

        $table      = _DB_PREFIX_.'savedships';

        $sql        = "ALTER TABLE "._DB_PREFIX_."savedships RENAME TO "._DB_PREFIX_."cex_savedships_backup";

        $result     = Db::getInstance()->Execute($sql);



        if ($result) {

            cex_migracion1();



            $table1     = _DB_PREFIX_.'savedships';

            $table2     = _DB_PREFIX_.'cex_savedships_backup';

            $sql        = "INSERT INTO $table1 (id_ship, date, numcollect, numship, collectfrom, postalcode, id_order, id_mode, id_sender, 

                            type, kg, package, payback_val, insured_value, id_bc, mode_ship_name, status, id_ship_expired, id_group, note_collect, 

                            note_deliver, iso_code, devolution, deliver_sat, mailLabel, desc_ref_1, desc_ref_2, from_hour, from_minute, to_hour, 

                            to_minute, sender_name, sender_contact, sender_address, sender_postcode, sender_city, sender_phone, sender_country, 

                            sender_email, receiver_name, receiver_contact, receiver_address, receiver_postcode, receiver_city, receiver_phone, 

                            receiver_phone2, receiver_email, receiver_country, codigo_cliente, oficina_entrega, created_at, updated_at) 

                            SELECT id_ship, date, numcollect, numship, collectfrom, postalcode, id_order, id_mode, id_sender, type, kg, 

                            package, payback_val, insured_value, id_bc, mode_ship_name, status, id_ship_expired, id_group, note_collect, 

                            note_deliver, iso_code, devolution, deliver_sat, mailLabel, desc_ref_1, desc_ref_2, from_hour, from_minute, to_hour, 

                            to_minute, sender_name, sender_contact, sender_address, sender_postcode, sender_city, sender_phone, '', sender_email, 

                            receiver_name, receiver_contact, receiver_address, receiver_postcode, receiver_city, receiver_phone, '', receiver_email, 

                            '', '', oficina_entrega, date, date FROM $table2";

            $result     = Db::getInstance()->Execute($sql);

        }

    } catch (Exception $e) {

        registrarEjecucionMigracion("UNISTALL MO[NO]  -->".$e->getMessage());

        return false;

    }



    if (registrarEjecucionMigracion("UNISTALL MO  --> migrarSavedshipsBackup")) {

        try {

            $table      = _DB_PREFIX_.'cex_savedships_backup';

            $result     = Db::getInstance()->Execute('DROP TABLE IF EXISTS '.$table);

        } catch (Exception $e) {

            registrarEjecucionMigracion("UNISTALL MO ERROR [DROP TABLE]  -->".$e->getMessage());

            return fasle;

        }



        if (registrarEjecucionMigracion("UNISTALL MO  --> drop temporary table ")) {

            return true;

        }

    } else {

        return false;

    }

}



function uninstallTabMo()

{

    if (comprobarEjecucionMigracion("UNISTALL ---> uninstallTabMo")

      ||comprobarEjecucionMigracion("UNISTALL[NO] ---> uninstallTabMo")) {

        return true;

    }



    try {

        if (!uninstallModuleTab('AdminCorreosExpress')

            || !uninstallModuleTab('AdminPedidosMasivosListado')) {

            return false; //Last remove parent

        }

    } catch (Exception $e) {

        registrarEjecucionMigracion("UNISTALL MO[NO]  --> migrarSavedshipsBackup");

        return false;

    }

}



function uninstallConfigurationCex()

{

    //file_put_contents("log_MIGRATIONS_uninstallConfigurationCex.txt", "uninstallConfigurationCex".PHP_EOL);

    if (comprobarEjecucionMigracion("UNISTALL MO  -->uninstallConfigurationCex")

      ||comprobarEjecucionMigracion("UNISTALL MO[NO]  -->uninstallConfigurationCex")) {

        return true;

    }



    try {

        if (!Configuration::deleteByName('MXPS_CODECUSTOMER')

            || !Configuration::deleteByName('MXPS_CODETAG')

            || !Configuration::deleteByName('MXPS_CODEDEMAND')

            || !Configuration::deleteByName('MXPS_USER')

            || !Configuration::deleteByName('MXPS_PASSWD')

            || !Configuration::deleteByName('MXPS_WSURL')

            || !Configuration::deleteByName('MXPS_WSURLREC')

            || !Configuration::deleteByName('MXPS_WSURLSEG')

            || !Configuration::deleteByName('MXPS_SELMODESHIP')

            || !Configuration::deleteByName('MXPS_DEFAULTPDF')

            || !Configuration::deleteByName('MXPS_DEFAULTKG')

            || !Configuration::deleteByName('MXPS_DEFAULTBUL')

            || !Configuration::deleteByName('MXPS_DEFAULTPAYBACK')

            || !Configuration::deleteByName('MXPS_ENABLESENDCRON')

            || !Configuration::deleteByName('MXPS_ENABLEDELIVERCRON')

            || !Configuration::deleteByName('MXPS_SENDCRONSTATE1')

            || !Configuration::deleteByName('MXPS_SENDCRONSTATE2')

            || !Configuration::deleteByName('MXPS_DELIVERCRONSTATE1')

            || !Configuration::deleteByName('MXPS_DELIVERCRONSTATE2')

            || !Configuration::deleteByName('MXPS_DEFAULTSEND')

            || !Configuration::deleteByName('MXPS_APIRESTOFI')

            || !Configuration::deleteByName('MXPS_ENABLEOFFICEDELIVERY')

            || !Configuration::deleteByName('MXPS_ENABLESHIPPINGTRACK')

            || !Configuration::deleteByName('MXPS_MSG_DELIVERY_OFFICE')

            || !Configuration::deleteByName('MXPS_ORDER_PROCESS_TYPE')

            || !Configuration::deleteByName('MXPS_CLASS_CONTRAREEMBOLSO')

            || !Configuration::deleteByName('MXPS_MSG_ALERT_OFICINACORREOS')

            || !Configuration::deleteByName('MXPS_CHECK_ENABLESHIPPINGTRACK')

            || !Configuration::deleteByName('MXPS_VERSION_SCRIPT')) {

            return false;

        }

    } catch (Exception $e) {

        registrarEjecucionMigracion("UNISTALL MO[NO]  -->uninstallConfigurationCex");

        return false;

    }



    if (registrarEjecucionMigracion("UNISTALL MO  -->uninstallConfigurationCex")) {

        return true;

    } else {

        return false;

    }

}



function unistallTableMo()

{

    //file_put_contents("log_MIGRATIONS_unistallTableMo.txt", "unistallTableMo".PHP_EOL);

    if (comprobarEjecucionMigracion("UNISTALL MO  -->unistallTableMo")

      ||comprobarEjecucionMigracion("UNISTALL MO[NO]  -->unistallTableMo")) {

        return true;

    }



    try {

        if (!Db::getInstance()->Execute('DROP TABLE IF EXISTS '._DB_PREFIX_.'savedclientcode')) {

            return false;

        }



        if (!Db::getInstance()->Execute('DROP TABLE IF EXISTS '._DB_PREFIX_.'savedsenders')) {

            return false;

        }



        if (!Db::getInstance()->Execute('DROP TABLE IF EXISTS '._DB_PREFIX_.'savedmodeships')) {

            return false;

        }



        if (!Db::getInstance()->Execute('DROP TABLE IF EXISTS '._DB_PREFIX_.'officedeliverycorreo')) {

            return false;

        }

    } catch (Exception $e) {

        registrarEjecucionMigracion("UNISTALL MO[NO]  -->unistallTableMo");

        return false;

    }



    if (registrarEjecucionMigracion("UNISTALL MO  -->unistallTableMo")) {

        return true;

    } else {

        return false;

    }

}



function crearIfNotExistsCamposConfiguration($imprimir = 0)

{

    if (comporbarSiExistenEstadosCex() || comprobarEjecucionMigracion("crearIfNotExistsCamposConfiguration")) {

        return true;

    }



    $table                  = _DB_PREFIX_."configuration";

    $sql                    = "SELECT * FROM $table WHERE name LIKE 'CEX_TOKEN'";

    $results                = Db::getInstance()->ExecuteS($sql);



    if (sizeof($results)==0) {

        $token = uniqid(rand(), true);

        $comprobanteToken = Configuration::updateValue('CEX_TOKEN', $token, 0, 0, 0);

    }



    $sql                    = "SELECT * FROM $table WHERE name LIKE 'CEX_CRON'";

    $results                = Db::getInstance()->ExecuteS($sql);



    if (sizeof($results)==0) {

        $fecha              = date("Y-m-d H:i:s");

        $comprobanteCron    = Configuration::updateValue('CEX_CRON', $fecha, 0, 0, 0);

    }



    if (registrarEjecucionMigracion("crearIfNotExistsCamposConfiguration")) {

        return true;

    } else {

        return false;

    }

}



function crearIfNotExistsEstadosCex($imprimir = 0)

{

    if (comprobarEjecucionMigracion("crearIfNotExistsEstadosCex")) {

        return true;

    }



    $order          = new OrderState();

    $estados        = $order->getOrderStates(1);

    $comprobante    = comporbarSiExistenEstadosCex();



    if (!$comprobante) {

        $OrderState         = new OrderState();

        $OrderState->color  = '#f8dbec';

        $OrderState->name   = array();

        $languages          = Language::getLanguages(false);

        foreach ($languages as $language) {

            $OrderState->name[ $language['id_lang'] ] = 'En curso CEX';

        }

        $OrderState->add();



        // cancelled-cex

        $OrderState         = new OrderState();

        $OrderState->color  = '#f8dbec';

        $OrderState->name   = array();

        $languages          = Language::getLanguages(false);

        foreach ($languages as $language) {

            $OrderState->name[ $language['id_lang'] ] = 'Anulado CEX';

        }

        $OrderState->add();



        // returned-cex

        $OrderState         = new OrderState();

        $OrderState->color  = '#f8dbec';

        $OrderState->name   = array();

        $languages          = Language::getLanguages(false);

        foreach ($languages as $language) {

            $OrderState->name[ $language['id_lang'] ] = 'Devuelto CEX';

        }

        $OrderState->add();



        // delivered-cex

        $OrderState         = new OrderState();

        $OrderState->color  = '#f8dbec';

        $OrderState->name   = array();

        $languages          = Language::getLanguages(false);

        foreach ($languages as $language) {

            $OrderState->name[ $language['id_lang'] ] = 'Entregado CEX';

        }

        $OrderState->add();

    }

    try {

        if (registrarEjecucionMigracion("crearIfNotExistsEstadosCex")) {

            return true;

        } else {

            return false;

        }

    } catch (Exception $e) {

    }



    return true;

}



function install_db($ejecutarMigracion0 = 1)

{

    if ($ejecutarMigracion0) {

        cex_migracion0();

    }



    uninstallMo();

    cex_migracion1();

    cex_migracion2();

    cex_migracion3();

    cex_seeding_saved_modeships();

    cex_migracion4();

    cex_migracion5();

    cex_seeding_customer_options();

    cex_migracion6();

    cex_migracion7();

    cex_migracion8();

    cex_migracion9();

    cex_migracion10();

    if (comprobarModeShip1()) {

        cex_seeding_saved_modeships1();

    }

    cex_migracion11();

    cex_migracion12();

    cex_migracion13();

    cex_migracion14();

    cex_migracion15();

    cex_migracion16();

    cex_migracion17();

    cex_migracion18();

    cex_migracion19();

    cex_migracion20();

    cex_migracion21();

    cex_migracion22();

    cex_migracion23();

    cex_migracion24();

    cex_migracion25();

    cex_migracion26();

    crearIfNotExistsCamposConfiguration();

    crearIfNotExistsEstadosCex();

    cex_migracion27();

    cex_migracion28();

    cex_migracion29();

    cex_migracion30();

    cex_migracion31();

    cex_migracion32();

    cex_migracion33();

    cex_migracion34Rest();

    cex_migracion35();

    cex_migracion36();

    cex_migracion37();

    cex_migracion38();

    if (comprobarModeShip_Islas()) {

        cexSeedingSavedModeshipsIslas();

    }

    cex_migracion39();

    cex_migracion40();

    cex_migracion41();

    cex_migracion42();

    cex_migracion43();

    cex_migracion44();

    cex_migracion45();

    cex_migracion46();

    cex_migracion47();

    cex_migracion48();

    cex_migracion49();

    cex_migracion50();

    cex_migracion51();

    cex_migracion52();

    cex_migracion53();

    cex_migracion54();

    cex_migracion55();

    cex_migracion56();

    cex_migracion57();

    cex_migracion58();

    cex_migracion59();

    cex_migracion60();

    cex_migracion61();

    cex_migracion69();

    cex_migracion70();
     
    cex_migracion71();

    cexSeedingSavedModeshipsIslas_update();

   



}



function comprobarModeShip1()

{

    $nombreTabla    = _DB_PREFIX_.'savedmodeships';

    // ejecutar una select sobre la tabla de migraciones pa ver si existe el metodo.

    $sql            = "SELECT count(*)

                        FROM $nombreTabla

                        WHERE name = 'Entrega + Recogida Multichrono'";



    try {

        // retornamos false si ya ha sido ejecutada

        // retornamos true si aun no ha sido ejecuta.

        $cuantos = Db::getInstance()->getValue($sql);

        if ($cuantos >= 1) {

            return false;

        } else {

            return true;

        }

    } catch (Exception $e) {

        return false;

    }

}



function comprobarEjecucionMigracion($nombre_migracion)

{

    // ejecutar una select sobre la tabla de migraciones pa ver si existe el metodo.

    $nombreTabla    = _DB_PREFIX_.'cex_migrations';

    $sql            = "SELECT  count(*)

            FROM $nombreTabla

            WHERE metodoEjecutado = '$nombre_migracion'";



    try {

        // retornamos true si ya ha sido ejecutada

        // retornamos false si aun no ha sido ejecuta.

        $cuantos    = Db::getInstance()->getValue($sql);



        if ($cuantos >= 1) {

            return true;

        } else {

            return false;

        }

    } catch (Exception $e) {

        return false;

    }

}



function registrarEjecucionMigracion($nombreMigracion)

{

    try {

        $migraciones = 'cex_migrations';

        Db::getInstance()->insert(

            $migraciones,

            array(

            'metodoEjecutado'   =>    $nombreMigracion,

            'created_at'        =>    date("Y-m-d H:i:s"),

            ),

            'INSERT'

        );

        return true;

    } catch (Exception $e) {

        return false;

    }

}



function cex_migracion0()

{

    $nombreTabla    = _DB_PREFIX_.'cex_migrations';



    $sql            = "CREATE TABLE IF NOT EXISTS $nombreTabla (

                        id INT NOT NULL AUTO_INCREMENT,

                        metodoEjecutado VARCHAR(255) NOT NULL,

                        created_at DATETIME NOT NULL,

                        PRIMARY KEY (id)    

                    )";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    } else {

        registrarEjecucionMigracion($nombreTabla);

        return true;

    }

}



function cex_migracion1()

{

    $nombreTabla = _DB_PREFIX_.'savedships';

    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql = "CREATE TABLE IF NOT EXISTS $nombreTabla (

        id_ship INT NOT NULL AUTO_INCREMENT,

        date DATE NOT NULL,

        numcollect VARCHAR(50) NOT NULL,

        numship VARCHAR(20) NULL DEFAULT NULL,

        collectfrom VARCHAR(50) NOT NULL,

        postalcode VARCHAR(10) NOT NULL,

        id_order INT NOT NULL,

        id_mode INT NULL DEFAULT NULL,

        id_sender INT NULL DEFAULT NULL,

        type ENUM('Recogida','Envio','Recogida Agrupada','Envio Agrupado') NULL DEFAULT NULL,

        kg DECIMAL(7,2) NOT NULL,

        package INT NOT NULL,

        payback_val DECIMAL(20,2) NULL DEFAULT NULL,

        insured_value DECIMAL(20,2) NULL DEFAULT NULL,

        id_bc INT NOT NULL,

        mode_ship_name VARCHAR(50) NOT NULL,

        status ENUM('Creado','Guardado','Grabado','Agrupado','Caducado') NOT NULL DEFAULT 'Creado',

        id_ship_expired INT NULL DEFAULT NULL,

        id_group INT NULL DEFAULT NULL,

        note_collect LONGTEXT NULL,

        note_deliver LONGTEXT NULL,

        iso_code VARCHAR(10) NOT NULL,

        devolution BOOLEAN NULL DEFAULT NULL,

        deliver_sat BOOLEAN NULL DEFAULT NULL,

        mailLabel BOOLEAN NULL DEFAULT NULL,

        desc_ref_1 VARCHAR(255) NULL DEFAULT NULL,

        desc_ref_2 VARCHAR(255) NULL DEFAULT NULL,

        from_hour VARCHAR(50) NOT NULL,

        from_minute VARCHAR(50) NOT NULL,

        to_hour VARCHAR(50) NOT NULL,

        to_minute VARCHAR(50) NOT NULL,

        sender_name VARCHAR(50) NOT NULL,

        sender_contact VARCHAR(50) NOT NULL,

        sender_address VARCHAR(120) NOT NULL,

        sender_postcode VARCHAR(11) NOT NULL,

        sender_city VARCHAR(50) NOT NULL,

        sender_phone VARCHAR(50) NOT NULL,

        sender_country VARCHAR(20) NOT NULL,

        sender_email VARCHAR(255) NOT NULL,

        receiver_name VARCHAR(50) NOT NULL,

        receiver_contact VARCHAR(50) NOT NULL,

        receiver_address VARCHAR(120) NOT NULL,

        receiver_postcode VARCHAR(11) NOT NULL,

        receiver_city VARCHAR(50) NOT NULL,

        receiver_phone VARCHAR(50) NOT NULL,

        receiver_phone2 VARCHAR(50) NOT NULL,

        receiver_email VARCHAR(255) NOT NULL,

        receiver_country VARCHAR(20) NOT NULL,

        codigo_cliente VARCHAR(50) NOT NULL,

        oficina_entrega TEXT NULL,

        created_at DATETIME NOT NULL,

        updated_at DATETIME NOT NULL,



        PRIMARY KEY (id_ship),

        UNIQUE INDEX referencias_unicas (numcollect, type)

    )";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }

    registrarEjecucionMigracion($nombreTabla);

    return true;

}



function cex_migracion2()

{

    $nombreTabla = _DB_PREFIX_.'savedsenders';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql = "CREATE TABLE IF NOT EXISTS $nombreTabla(

        id_sender INT NOT NULL AUTO_INCREMENT PRIMARY KEY ,

        name VARCHAR(50) NOT NULL,

        address VARCHAR(90) NOT NULL,

        postcode VARCHAR(11) NOT NULL,

        city VARCHAR(20) NOT NULL,

        contact VARCHAR(30) NOT NULL,

        phone VARCHAR(14) NOT NULL,

        from_hour INT(2) NOT NULL,

        from_minute INT(2) NOT NULL,

        to_hour INT(2) NOT NULL,

        to_minute INT(2) NOT NULL,

        iso_code_pais VARCHAR(4) NOT NULL,

        email VARCHAR(255) NOT NULL,

        id_cod_cliente INT(3) NOT NULL,

        UNIQUE INDEX Senders_unicos_completos(name, address, postcode,

        city, contact, phone,

        from_hour,from_minute,to_hour,

        to_minute)

    )";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreTabla);



    return true;

}



function cex_migracion3()

{

    $nombreTabla = _DB_PREFIX_.'savedmodeships';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql= "CREATE TABLE IF NOT EXISTS $nombreTabla (

        id_mode INT NOT NULL AUTO_INCREMENT PRIMARY KEY ,

        name VARCHAR(50) NOT NULL,

        id_bc VARCHAR(5) NOT NULL, 

        id_carrier VARCHAR(255) NULL,

        checked BOOLEAN NULL

    )";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreTabla);



    return true;

}



function cex_migracion4()

{

    $nombreTabla = _DB_PREFIX_.'officedeliverycorreo';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql = "CREATE TABLE IF NOT EXISTS $nombreTabla (

        id_officeDeliveryCorreo INT NOT NULL AUTO_INCREMENT,

        id_cart INT NULL DEFAULT NULL,

        id_carrier INT NULL DEFAULT NULL,

        id_customer INT NULL DEFAULT NULL,

        codigo_oficina VARCHAR(300) NULL DEFAULT NULL,

        PRIMARY KEY (id_officeDeliveryCorreo)

    )";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreTabla);



    return true;

}



function cex_migracion5()

{

    $nombreTabla = _DB_PREFIX_.'customer_options';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql = "CREATE TABLE IF NOT EXISTS $nombreTabla (

    id INT NOT NULL AUTO_INCREMENT,

    clave VARCHAR(30) NOT NULL,

    valor VARCHAR(300) NOT NULL,

    PRIMARY KEY (id))";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreTabla);



    return true;

}



function cex_migracion6()

{

    $nombreTabla = _DB_PREFIX_.'customer_codes';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql= "CREATE TABLE IF NOT EXISTS $nombreTabla (

        id INT(3) NOT NULL AUTO_INCREMENT,

        customer_code VARCHAR(30) NOT NULL,

        code_demand VARCHAR(300) NOT NULL,

    PRIMARY KEY (id))";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreTabla);



    return true;

}



function cex_migracion7()

{

    $nombreTabla = _DB_PREFIX_.'cex_history';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql= "CREATE TABLE IF NOT EXISTS $nombreTabla(

            id INT NOT NULL AUTO_INCREMENT PRIMARY KEY ,

            id_order INT NOT NULL,

            numCollect VARCHAR(15),

            type ENUM('Recogida','Envio','Tracking','Envio Recogida Oficina') NULL DEFAULT NULL,

            numShip VARCHAR(20) NULL,

            resultado VARCHAR(20) NULL,

            mensajeRetorno VARCHAR(255) NULL,

            codigoRetorno INT NULL, 

            envioWS TEXT NOT NULL,

            respuestaWS TEXT NOT NULL,

            fecha DATETIME NOT NULL)";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreTabla);



    return true;

}



function cex_migracion8()

{

    $nombreTabla = _DB_PREFIX_.'envios_bultos';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql= "CREATE TABLE IF NOT EXISTS $nombreTabla(

    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY ,

    id_order INT NOT NULL,

    numcollect VARCHAR(255) NOT NULL,

    numShip VARCHAR(20) NOT NULL,

    codUnicoBulto VARCHAR(30) NOT NULL,

    id_bulto INT NOT NULL,

    fecha DATETIME NOT NULL)";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreTabla);



    return true;

}



function cex_migracion9()

{

    // alter tabla savedships

    /*

    $nombreTabla        = _DB_PREFIX_.'savedships';

    $nombreTabla2       = _DB_PREFIX_.'cex_savedships';

    $nombreMigracion    = $nombreTabla." ADD WS_ESTADO_TRACKING";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    if(Db::getInstance()->execute("SELECT 1 FROM $nombreTabla") == false){

        try {

            if(Db::getInstance()->execute("SELECT WS_ESTADO_TRACKING FROM $nombreTabla") == true){

                registrarEjecucionMigracion($nombreMigracion);

                return true;

            }else{

                Db::getInstance()->execute("ALTER TABLE $nombreTabla2 ADD WS_ESTADO_TRACKING INT DEFAULT 0");

                registrarEjecucionMigracion($nombreMigracion);

                return false;

            }

        } catch (Exception $e) {

            Db::getInstance()->execute("ALTER TABLE $nombreTabla ADD WS_ESTADO_TRACKING INT DEFAULT 0");

            registrarEjecucionMigracion($nombreMigracion);

        }

    }else{

        try {

            if(Db::getInstance()->execute("SELECT WS_ESTADO_TRACKING FROM $nombreTabla2") == true){

                registrarEjecucionMigracion($nombreMigracion);

                return true;

            }else{

                Db::getInstance()->execute("ALTER TABLE $nombreTabla2 ADD WS_ESTADO_TRACKING INT DEFAULT 0");

                registrarEjecucionMigracion($nombreMigracion);

                return false;

            }

        } catch (Exception $e) {

            Db::getInstance()->execute("ALTER TABLE $nombreTabla2 ADD WS_ESTADO_TRACKING INT DEFAULT 0");

            registrarEjecucionMigracion($nombreMigracion);

        }

    }

    return false;

    */

}



function cex_migracion10()

{

    // alter tabla savedships

    $nombreTabla        = 'customer_options';

    $nombreTabla2       = _DB_PREFIX_.'customer_options';

    $nombreMigracion    = $nombreTabla." DROP CRON STATES";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }

    $comprobante = "SELECT count(*) FROM $nombreTabla2 WHERE clave = 'MXPS_TRACKINGCEX'";

    if ( Db::getInstance()->getValue($comprobante) <= 0) {

        // añadir nuevo campo para el tracking de pedidos.

        // insertamos el nuevo campo AutoTracking

        Db::getInstance()->insert($nombreTabla, array(

            'clave'     => "MXPS_TRACKINGCEX",

            'valor'     => '',

        ));



        Db::getInstance()->insert($nombreTabla, array(

            'clave'     => "MXPS_CHANGESTATUS",

            'valor'     => '',

        ));



        $sql                = "DELETE FROM $nombreTabla2 WHERE clave in ('MXPS_ENABLESENDCRON','MXPS_SENDCRONSTATE1','MXPS_SENDCRONSTATE2',

                                'MXPS_DELIVERCRONSTATE2','MXPS_DELIVERCRONSTATE1','MXPS_ENABLEDELIVERCRON')";



        if (!$result = Db::getInstance()->Execute($sql)) {

            return false;

        }

    }

    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion11()

{

    // alter tabla savedships

    $nombreTabla        = _DB_PREFIX_.'officedeliverycorreo';

    $nombreMigracion    = $nombreTabla." ADD TEXTO_OFICINA";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    // añadir nuevo campo para el tracking de pedidos.

    $sql                = "ALTER TABLE $nombreTabla ADD texto_oficina TEXT";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }

    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion12()

{

    // alter tabla savedships

    $nombreTabla        = _DB_PREFIX_.'savedships';

    $nombreMigracion    = $nombreTabla." CHANGE ENUM";

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    // añadir nuevo campo para el tracking de pedidos.

    $sql                = "ALTER TABLE $nombreTabla MODIFY COLUMN status enum(

                            'Creado','Guardado','Grabado','Agrupado','Caducado','Enviado','Entregado','Anulado','Devuelto')";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion13()

{

    // alter tabla savedships

    $nombreTabla        = _DB_PREFIX_.'savedships';

    $nombreMigracion    = $nombreTabla." ADD deleted_at";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    // añadir nuevo campo para el tracking de pedidos.

    $sql                = "ALTER TABLE $nombreTabla ADD deleted_at datetime DEFAULT null";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion14()

{

    $nombreTabla        = _DB_PREFIX_.'customer_options';

    $nombreMigracion    = $nombreTabla." ADD Estados Cron Orden";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $nombreTabla        = 'customer_options';

    // añadir el mapeo de los 4 posibles estados de los pedidos.

    Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_RECORDSTATUS",

        'valor'     => ' ',

    ));



    Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_SENDINGSTATUS",

        'valor'     => ' ',

    ));



    Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_DELIVEREDSTATUS",

        'valor'     => ' ',

    ));



    Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_CANCELEDSTATUS",

        'valor'     => ' ',

    ));



    $resultado = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_RETURNEDSTATUS",

        'valor'     => ' ',

    ));



    if (!$resultado) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion15()

{

    $nombreTabla        = _DB_PREFIX_.'customer_options';

    $nombreMigracion    = $nombreTabla." ADD Quitar remitente etiqueta";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $nombreTabla        = 'customer_options';

    // añadir el mapeo de los 4 posibles estados de los pedidos.

    $resultado          = Db::getInstance()->insert($nombreTabla, array(

                            'clave'     => "MXPS_LABELSENDER",

                            'valor'     => ' ',

                        ));



    if (!$resultado) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion16()

{

    $nombreMigracion = 'CHANGE PREFIX TABLES (CEX)';



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql    = "ALTER TABLE "._DB_PREFIX_."envios_bultos RENAME TO "._DB_PREFIX_."cex_envios_bultos";

    $result = Db::getInstance()->Execute($sql);



    $sql    = "ALTER TABLE "._DB_PREFIX_."customer_codes RENAME TO "._DB_PREFIX_."cex_customer_codes";

    $result = Db::getInstance()->Execute($sql);



    $sql    = "ALTER TABLE "._DB_PREFIX_."customer_options RENAME TO "._DB_PREFIX_."cex_customer_options";

    $result = Db::getInstance()->Execute($sql);



    $sql    = "ALTER TABLE "._DB_PREFIX_."officedeliverycorreo RENAME TO "._DB_PREFIX_."cex_officedeliverycorreo";

    $result = Db::getInstance()->Execute($sql);



    $sql    = "ALTER TABLE "._DB_PREFIX_."savedmodeships RENAME TO "._DB_PREFIX_."cex_savedmodeships";

    $result = Db::getInstance()->Execute($sql);



    $sql    = "ALTER TABLE "._DB_PREFIX_."savedsenders RENAME TO "._DB_PREFIX_."cex_savedsenders";

    $result = Db::getInstance()->Execute($sql);



    $sql    = "ALTER TABLE "._DB_PREFIX_."savedships RENAME TO "._DB_PREFIX_."cex_savedships";

    $result = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion17()

{

    $nombreMigracion = 'CHANGE FOREIGN KEYS (foreign like table)';

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $table  = _DB_PREFIX_."cex_savedsenders";

    $sql    = "ALTER TABLE $table CHANGE id_cod_cliente id_customer_code INT(3) NOT NULL";

    $result = Db::getInstance()->Execute($sql);



    $table  = _DB_PREFIX_."cex_savedmodeships";

    $sql    = "ALTER TABLE  $table ADD COLUMN id_shop INT NULL";

    $result = Db::getInstance()->Execute($sql);



    $table  = _DB_PREFIX_."cex_customer_codes";

    $sql    = "ALTER TABLE  $table ADD COLUMN id_shop INT NOT NULL";

    $result = Db::getInstance()->Execute($sql);



    $sql    = "ALTER TABLE  $table ADD COLUMN id_shop_group INT NOT NULL";

    $result = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion18()

{

    $nombreMigracion    = 'ADD MXPS_SAVEDSTATUS';

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $nombreTabla        = 'cex_customer_options';

    $resultado          = Db::getInstance()->insert($nombreTabla, array(

                            'clave'     => "MXPS_SAVEDSTATUS",

                            'valor'     => ' ',

                        ));



    if (!$resultado) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion19()

{

    //alter tabla savedships

    $nombreTabla        = _DB_PREFIX_.'cex_envios_bultos';

    $nombreMigracion    = $nombreTabla." ADD DELETED_AT";

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    //añadir nuevo campo para el tracking de pedidos.

    $sql                = "ALTER TABLE $nombreTabla ADD deleted_at DATETIME DEFAULT NULL";

    $result             = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion20()

{

    //alter tabla savedships

    $nombreTabla        = _DB_PREFIX_.'cex_savedships';

    $nombreMigracion    = $nombreTabla." ADD INDEX";

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }

    //añadir nuevo campo para el tracking de pedidos.

    $sql                = "ALTER TABLE $nombreTabla DROP INDEX referencias_unicas";

    $result             = Db::getInstance()->Execute($sql);



    $sql                = "ALTER TABLE $nombreTabla ADD UNIQUE INDEX referencias_unicas (numcollect, type, created_at)";

    $result             = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



//Actualizamos el token a valores null para poder usarlo como token de seguridad

//en todas las tiendas del plugin.

function cex_migracion21()

{

    $nombreMigracion    = 'UPDATE CEX_TOKEN MULTISITE';

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $token      = uniqid(rand(), true);

    $table      = _DB_PREFIX_."configuration";

    $sql        = "UPDATE $table

                    SET id_shop = NULL,

                    id_shop_group = NULL, 

                    value = '$token'

                    WHERE name = 'CEX_TOKEN'";

    $resultado  = Db::getInstance()->Execute($sql);



    $sql        = "UPDATE $table SET id_shop = NULL, id_shop_group = NULL WHERE name = 'CEX_CRON'";

    $resultado  = Db::getInstance()->Execute($sql);



    if (!$resultado) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion22()

{

    $nombreMigracion = 'UPDATE FOREIGN KEY  cex_savedsenders';

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $table          = _DB_PREFIX_."cex_savedmodeships";

    $sql            = "ALTER TABLE $table CHANGE id_shop id_customer_code INT(11) NULL";

    $result         = Db::getInstance()->Execute($sql);



    $nombreTabla    = _DB_PREFIX_.'cex_savedsenders';

    $sql            = "ALTER TABLE $nombreTabla DROP INDEX Senders_unicos_completos";

    $result         = Db::getInstance()->Execute($sql);



    $sql            = "ALTER TABLE $nombreTabla

                        ADD UNIQUE INDEX Senders_unicos_completos 

                        (name, address, postcode, city,contact,phone,from_hour,from_minute, to_hour,to_minute, id_customer_code);";

    $result         = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion23()

{

    $nombreMigracion = 'UPDATE CUSTOMER OPTIONS IF SINGLE SITE';



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $table          = _DB_PREFIX_.'shop';

    $sql            = "SELECT id_shop, id_shop_group 

                        FROM "._DB_PREFIX_."shop 

                        WHERE active = '1' and deleted = 0";

    $datos          = Db::getInstance()->getRow($sql);



    $table          = _DB_PREFIX_.'cex_customer_options';

    $sql            = "SELECT valor 

                        FROM $table 

                        WHERE clave = 'MXPS_DEFAULTSEND'";

    $remitente      = Db::getInstance()->getValue($sql);



    //dejamos el remitente por defecto

    //Si lo hay.....

    if (!empty($remitente) && $remitente != '' && $remitente != ' ') {

        $table      = _DB_PREFIX_.'configuration';

        $sql        = "INSERT INTO $table (id_shop, id_shop_group, name, value)

                            VALUES (".(int)$datos['id_shop'].", ".(int)$datos['id_shop_group'].", 'CEX_REMITENTE_DEFECTO', ".(int)$remitente.")";

        $result     = Db::getInstance()->Execute($sql);



        if ($result) {

            //Borrar el remitente por defecto viejo

            $table  = _DB_PREFIX_.'cex_customer_options';

            $sql    = "DELETE FROM $table WHERE clave = 'MXPS_DEFAULTSEND'";

            $result = Db::getInstance()->Execute($sql);

        }

    }



    //hacer un count de cuantas tiendas tiene.

    $sql            = "SELECT count(*) FROM "._DB_PREFIX_."shop WHERE active = '1' and deleted = 0";

    $contador       = Db::getInstance()->getValue($sql);



    // Asignar id_shop al remitente

    $table          = _DB_PREFIX_."cex_customer_codes";

    $sql            = "UPDATE $table

                        SET id_shop = ".(int)$datos['id_shop'].",

                        id_shop_group = ".(int)$datos['id_shop_group']." 

                        WHERE id_shop = 0 and id_shop_group = 0";

    $actualizar     = Db::getInstance()->Execute($sql);



    //Obtenemos el remitente por defecto

    $sql            = "SELECT id

                        FROM "._DB_PREFIX_."cex_customer_codes

                        WHERE id_shop = ".(int)$datos['id_shop']." and id_shop_group = ".(int)$datos['id_shop_group'];

    $id_customer_code = Db::getInstance()->getValue($sql);



    // Mapear productos al remitente.

    if ($id_customer_code) {

        $table  = _DB_PREFIX_.'cex_savedmodeships';

        $sql    = "INSERT INTO $table (name, id_bc, id_carrier,checked, id_customer_code)

                    SELECT name, id_bc, id_carrier, checked , ".(int)$id_customer_code."

                    FROM $table

                    WHERE id_customer_code is null";

        $result = Db::getInstance()->Execute($sql);

    }



    $table      = _DB_PREFIX_.'cex_savedmodeships';

    $sql        = "UPDATE $table SET id_carrier = ';', checked = '0'

                    WHERE id_customer_code IS NULL";

    $result     = Db::getInstance()->Execute($sql);



    //Hasta la version 2.1.9 no se tiene en cuenta el id_shop

    //Las multitiendas no las podemos reconfigurar de forma automatica

    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion24()

{

    $nombreTabla        = _DB_PREFIX_.'shop';

    $nombreMigracion    = $nombreTabla." ADD ID_SHOP AND ID_SHOP_GROUP IN CEX_CUSTOMER_CODES";

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    // Comprobamos que tienda tiene activa

    $sql                = "SELECT * FROM $nombreTabla WHERE active = 1 and deleted = 0";

    $result             = Db::getInstance()->getRow($sql);



    $idShopActive       = $result['id_shop'];

    $idShopGroupActive  = $result['id_shop_group'];



    // Actualizamos los codigos de cliente si tienen un valor de 0 o NULL

    $nombreTabla        = _DB_PREFIX_.'cex_customer_codes';

    $sql                = "UPDATE $nombreTabla

                            SET id_shop = $idShopActive,

                            id_shop_group = $idShopGroupActive 

                            WHERE ((id_shop = 0 OR id_shop IS NULL) AND (id_shop_group = 0 OR id_shop_group IS NULL))";

    $resultado          = Db::getInstance()->Execute($sql);



    if (!$resultado) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion25()

{

    $nombreTabla        = _DB_PREFIX_.'cex_savedships';

    $nombreMigracion    = $nombreTabla." ADD modificacionAutomatica IN CEX_SAVEDSHIPS";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql                = "ALTER TABLE $nombreTabla ADD modificacionAutomatica integer DEFAULT 0";



    if (!$result=Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion26()

{

    //alter tabla savedships

    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD CHECK DATA PROTECTION POLICY";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $result1 = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_NODATAPROTECTION",

        'valor'     => 'false',

    ));



    $result2 = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_DATAPROTECTIONVALUE",

        'valor'     => '0',

    ));



    if (!$result1 || !$result2) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion27()

{

    $nombreMigracion    = "Mig27  --  UPDATE TABS";





    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    if (!uninstallModuleTab('AdminUtilidades') ||

        !uninstallModuleTab('AdminConfiguracion')||

        !uninstallModuleTab('AdminInicio')||

        !uninstallModuleTab('AdminCorreosExpress')) {

        $devolucion=false;

    } else {

        installTab();

        multiLanguageTab();

        $devolucion=true;

    }





    registrarEjecucionMigracion($nombreMigracion);

    return true;



}



function cex_migracion28()

{

    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD MXPS_SHOW_DELETED_TRANSPORTS";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_SHOW_DELETED_TRANSPORTS",

        'valor'     => 'true',

    ));





    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;



}



function cex_migracion29()

{

    $nombreTabla        = _DB_PREFIX_.'configuration';

    $nombreMigracion    = $nombreTabla." ADD CEX_CRON_START";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }





    $fecha  = date("Y-m-d H:i:s");

    $result = Configuration::updateValue('CEX_CRON_START', $fecha, 0, 0, 0);

    $result = Configuration::updateValue('CEX_CRONINTERVAL', '4',0,0,0);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion30()

{

    $nombreTabla        = _DB_PREFIX_.'configuration';

    $nombreMigracion    = $nombreTabla.' ADD CEX_TOKEN_USER';

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $tokenUser = uniqid(rand(), true);

    $fecha  = date("Y-m-d H:i:s");

    $result = Configuration::updateValue('CEX_TOKEN_USER', $tokenUser, 0, 0, 0);





    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



// modificamos el nombre del menu correos express

function cex_migracion31()

{

    $nombreMigracion    = 'UPDT TAB CORREOS EXPRESS';

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $table      = _DB_PREFIX_."tab_lang";

    $sql        = "UPDATE $table

                    SET name = 'Correos Express'

                    WHERE name = 'CorreosExpress'";

    $resultado  = Db::getInstance()->Execute($sql);



    if (!$resultado) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion32()

{

    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD MXPS_CRYPT";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_CRYPT",

        'valor'     => base64_encode(uniqid(mt_rand()))

    ));





    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;



}



function cex_migracion33()

{

    //alter tabla savedships

    $nombreTabla = _DB_PREFIX_.'cex_customer_options';

    $nombreMigracion = $nombreTabla." ENCRYPT MXPS_USER AND MXPS_PASS";

    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return false;

        //return "$nombreTabla -- YA HA SIDO EJECUTADA";

    }

    $user = Db::getInstance()->getValue("SELECT valor FROM $nombreTabla where clave='MXPS_USER'");

    $pass = Db::getInstance()->getValue("SELECT valor FROM $nombreTabla where clave='MXPS_PASSWD'");

    if ($pass!=' ' && strlen($pass)<12) {

        if ($user!=' ') {

            $user=cexEncryptDecrypt('encrypt',$user);

            $sql = "UPDATE $nombreTabla SET valor='$user' WHERE clave='MXPS_USER'";

            $comprobante1=Db::getInstance()->Execute($sql);

        }

        $pass=cexEncryptDecrypt('encrypt',$pass);

        $sql = "UPDATE $nombreTabla SET valor='$pass' WHERE clave='MXPS_PASSWD'";

        $comprobante2=Db::getInstance()->Execute($sql);

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

    //return "SE HA ACTUALIZADO LA TABLA DE CUSTOMER_OPTIONS";

}



function cex_migracion34Rest()

{



    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD REST_CONF";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_DEFAULTWS",

        'valor'     => 'REST',

    ));

     $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_WSURL_REST",

        'valor'     => 'https://www.cexpr.es/wspsc/apiRestGrabacionEnviok8s/json/grabacionEnvio',

    ));

    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_WSURLSEG_REST",

        'valor'     => 'https://www.cexpr.es/wspsc/apiRestListaEnvios/json/listaEnvios',

    ));



    //logo cliente

    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_UPLOADFILE",

        'valor'     => 'undefined',

    ));

    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_CHECKUPLOADFILE",

        'valor'     => 'false',

    ));



    //texto alternativo etiqueta

    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_LABELSENDER_TEXT",

        'valor'     => ' ',

    ));



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;





}



function cex_migracion35()

{

    $nombreTabla        =  _DB_PREFIX_.'cex_history';

    $nombreMigracion    = $nombreTabla." ADD DATE_HOURS PICK UP";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql = "ALTER TABLE $nombreTabla 

            ADD fecha_recogida DATE NULL, 

            ADD hora_recogida_desde TIME NULL,

            ADD hora_recogida_hasta TIME NULL";

    $result = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion36()

{

    $nombreTabla        =  _DB_PREFIX_.'cex_history';

    $nombreMigracion    = $nombreTabla." CHANGE ENUM";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql = "ALTER TABLE $nombreTabla

    MODIFY type ENUM('Recogida','Envio','Tracking',

    'Envio Recogida Oficina','Borrar Recogida', 'Modificar Recogida','Borrar Envio');";



    $result = Db::getInstance()->Execute($sql);



    if(!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion37()

{



    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD_URL_ANUL_MODF_REC";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_WSURLMODF_REST",

        'valor'     => 'https://www.cexpr.es/wspsc/apiRestGrabacionRecogidaEnviok8s/json/modificarRecogida',

    ));

    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_WSURLANUL_REST",

        'valor'     => 'https://www.cexpr.es/wspsc/apiRestGrabacionRecogidaEnviok8s/json/anularRecogida',

    ));



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion38()

{



    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." UPDATE APIRESTOFI";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $urlApiRestNew = "https://www.cexpr.es/wspsc/apiRestOficina/v1/oficinas/listadoOficinasCoordenadas";



    $table      = _DB_PREFIX_."cex_customer_options";

    $sql        = "UPDATE $table

                    SET valor = '$urlApiRestNew'

                    WHERE clave = 'MXPS_APIRESTOFI'";



    $result  = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function comprobarModeShip_Islas()

{

    $nombreTabla    = _DB_PREFIX_.'cex_savedmodeships';

    // ejecutar una select sobre la tabla de migraciones pa ver si existe el metodo.

    $sql            = "SELECT count(*)

                        FROM $nombreTabla

                        WHERE name='Islas Express' OR name='Islas Docs' OR name='Islas Marítimo'";



    try {

        // retornamos false si ya ha sido ejecutada

        // retornamos true si aun no ha sido ejecuta.

        $cuantos = Db::getInstance()->getValue($sql);

        if ($cuantos >= 1) {

            return false;

        } else {

            return true;

        }

    } catch (Exception $e) {

        return false;

    }

}



function cex_migracion39()

{

    $nombreTabla        = _DB_PREFIX_.'cex_history';

    $nombreMigracion    = $nombreTabla." ADD CEX PRODUCT WS";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql        = "ALTER TABLE $nombreTabla

                    ADD id_bc_ws INTEGER NULL, 

                    ADD mode_ship_name_ws VARCHAR(50) NULL";



    $result  = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion40()

{

    $nombreTabla        = _DB_PREFIX_.'cex_savedsenders';

    $nombreMigracion    = $nombreTabla." ALTER CITY SAVEDSENDERS";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql = "ALTER TABLE $nombreTabla 

            MODIFY COLUMN city VARCHAR(40)";



    $result  = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion41()

{

    $nombreTabla        = _DB_PREFIX_.'cex_savedmodeships';

    $nombreMigracion    = $nombreTabla." UPDATE SAVEDMODESHIPS";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql = "ALTER TABLE $nombreTabla 

            ADD short_name VARCHAR(30) null";



    $result  = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    }



    $updates = array(

                        [

                            'name'=>'Islas Express',

                            'id_bc'=>'26',

                            'short_name' => 'ISEXP'

                        ],

                        [

                            'name'=>'Campaña Cex',

                            'id_bc'=>'27',

                            'short_name' => 'CCEX'

                        ],

                        [

                            'name'=>'Entrega en Oficina',

                            'id_bc'=>'44',

                            'short_name' => 'EOFEL'

                        ],

                        [

                            'name'=>'Islas Documentación',

                            'id_bc'=>'46',

                            'short_name' => 'ISDOC'

                        ],

                        [

                            'name'=>'Entrega Plus',

                            'id_bc'=>'54',

                            'short_name' => '54ER'

                        ],

                        [

                            'name'=>'Entrega Plus con manipulación',

                            'id_bc'=>'55',

                            'short_name' => '55ERM'

                        ],

                        [

                            'name'=>'Paq 10',

                            'id_bc'=>'61',

                            'short_name' => 'PAQ10'

                        ],

                        [

                            'name'=>'Paq 14',

                            'id_bc'=>'62',

                            'short_name' => 'PAQ14'

                        ],

                        [

                            'name'=>'Paq 24',

                            'id_bc'=>'63',

                            'short_name' => 'PAQ24'

                        ],

                        [

                            'name'=>'Baleares Express',

                            'id_bc'=>'66',

                            'short_name' => 'BAL'

                        ],

                        [

                            'name'=>'Canarias Express',

                            'id_bc'=>'67',

                            'short_name' => 'CANE'

                        ],

                        [

                            'name'=>'Canarias Aéreo',

                            'id_bc'=>'68',

                            'short_name' => 'CANA'

                        ],

                        [

                            'name'=>'Canarias Marítimo',

                            'id_bc'=>'69',

                            'short_name' => 'CANM'

                        ],

                        [

                            'name'=>'Portugal Óptica',

                            'id_bc'=>'73',

                            'short_name' => 'CEXPOROPT'

                        ],

                        [

                            'name'=>'Paquetería Ópticas',

                            'id_bc'=>'76',

                            'short_name' => 'PQOP'

                        ],

                        [

                            'name'=>'Islas Marítimo',

                            'id_bc'=>'79',

                            'short_name' => 'ISEST'

                        ],

                        [

                            'name'=>'Internacional Estándar',

                            'id_bc'=>'90',

                            'short_name' => 'IE'

                        ],

                        [

                            'name'=>'Internacional Express',

                            'id_bc'=>'91',

                            'short_name' => 'IEX'

                        ],

                        [

                            'name'=>'Paq Empresa 14',

                            'id_bc'=>'92',

                            'short_name' => 'PAQE14'

                        ],

                        [

                            'name'=>'ePaq 24',

                            'id_bc'=>'93',

                            'short_name' => 'ePAQ24'

                        ],

                        

                    );



    $count = 0;

    $tabla = "cex_savedmodeships";

    foreach ($updates as $update) {

        $where = "id_bc = '".$update["id_bc"]."'";

        $comprobante = Db::getInstance()->update($tabla,$update,$where);

        $count += $comprobante;

    }



    if ($count == 20) {

        registrarEjecucionMigracion($nombreMigracion);

        return true;

    } else {

        return false;

    }

}



function cex_migracion42()

{

    $nombreTabla = _DB_PREFIX_ . 'cex_customer_options';

    $nombreMigracion = $nombreTabla . " MODIFY MXPS_WSURL_REST";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $MXPS_WSURL_NEW = "https://www.cexpr.es/wspsc/apiRestGrabacionEnviok8s/json/grabacionEnvio/V2";

    $clave          = "MXPS_WSURL_REST";



    $sql = "UPDATE $nombreTabla o 

                        SET o.valor ='$MXPS_WSURL_NEW'

                        WHERE o.clave='$clave';";



    $result = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    } else {

        registrarEjecucionMigracion($nombreMigracion);

        return true;

    }

}



function cex_migracion43()

{

    $nombreTabla = _DB_PREFIX_ . 'cex_savedships';

    $nombreMigracion = $nombreTabla . " ADD ID_SHOP AND NAME_SHOP";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql = "ALTER TABLE $nombreTabla 

            ADD id_shop INTEGER NULL,

            ADD name_shop VARCHAR(50) NULL";



    $result = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    } else {

        registrarEjecucionMigracion($nombreMigracion);

        return true;

    }

}



function cex_migracion44(){

    $nombreTabla = _DB_PREFIX_ . 'cex_savedships';

    $nombreMigracion = $nombreTabla . " ADD AT PORTUGAL";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql = "ALTER TABLE $nombreTabla

            ADD at_portugal VARCHAR(50) NULL";



    $result = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    } else {

        registrarEjecucionMigracion($nombreMigracion);

        return true;

    }

}



function cex_migracion45(){

    $nombreTabla = _DB_PREFIX_ . 'cex_savedships';

    $nombreMigracion = $nombreTabla . " CHANGE DECIMAL(10,3) KG";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }

    $sql = "ALTER TABLE $nombreTabla CHANGE COLUMN kg kg DECIMAL(10,3) NOT NULL AFTER TYPE";



    $result = Db::getInstance()->Execute($sql);



    if (!$result) {

        return false;

    } else {

        registrarEjecucionMigracion($nombreMigracion);

        return true;

    }

}



function cex_migracion46()

{

    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD CHECK_LOG";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_CHECK_LOG",

        'valor'     => 'true',

    ));



    if (!$result) {

        return false;

    }

    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion47()

{

    $nombreTabla       = _DB_PREFIX_.'cex_savedships';

    $nombreMigracion    = $nombreTabla." ADD WS_ESTADO_TRACKING 2.0";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    Db::getInstance()->Execute("ALTER TABLE $nombreTabla ADD WS_ESTADO_TRACKING INT DEFAULT 0");

    registrarEjecucionMigracion($nombreMigracion);

    return true;



}



function cex_migracion48()

{

    $nombreTabla = _DB_PREFIX_.'cex_envios_cron';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql= "CREATE TABLE IF NOT EXISTS $nombreTabla (

        id_envio_cron INT(11) NOT NULL AUTO_INCREMENT,

        peticion_envio LONGTEXT NOT NULL,

        respuesta_envio TEXT NULL,

        codError INT(11) NULL,

        descError VARCHAR(80) NULL, 

        codCliente VARCHAR(20) NULL, 

        created_at DATETIME NOT NULL,

        updated_at DATETIME NULL DEFAULT NULL,

        deleted_at DATETIME NULL DEFAULT NULL,

        PRIMARY KEY (id_envio_cron)       

        )";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }

    registrarEjecucionMigracion($nombreTabla);

    return true;

}



function cex_migracion49()

{

    $nombreTabla = _DB_PREFIX_.'cex_respuesta_cron';

    $nombreTablaPadre = _DB_PREFIX_.'cex_envios_cron';



    if (comprobarEjecucionMigracion($nombreTabla)) {

        return true;

    }



    $sql= "CREATE TABLE IF NOT EXISTS $nombreTabla (

        id_respuesta_cron INT(11) NOT NULL AUTO_INCREMENT,

        nEnvioCliente LONGTEXT NOT NULL,

        referencia LONGTEXT NOT NULL,

        codigoIncidencia INT(11) NULL, 

        descripcionIncidencia VARCHAR(80) NULL, 

        codigoEstado INT(11) NULL, 

        descripcionEstado VARCHAR(80) NULL,

        estadoAntiguo INT(11) NULL,                 

        created_at DATETIME NOT NULL,

        updated_at DATETIME NULL DEFAULT NULL,

        deleted_at DATETIME NULL DEFAULT NULL,

        id_envio_cron INT(11) NOT NULL,      

        PRIMARY KEY (id_respuesta_cron),

        FOREIGN KEY(id_envio_cron) REFERENCES $nombreTablaPadre(id_envio_cron)

        )";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }

    registrarEjecucionMigracion($nombreTabla);

    return true;

}



function cex_migracion50()

{



    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD URL REPRINT";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



//url reimpresion test

//'valor'     => 'https://www.test.cexpr.es/wspsc/apiRestImpresionEtiquetas/json/impresionEtiquetas',

    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_REPRINTWS",

        'valor'     => 'https://www.cexpr.es/wspsc/apiRestImpresionEtiquetas/json/impresionEtiquetas'

    ));



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion51()

{

    $nombreTabla        = _DB_PREFIX_.'cex_history';

    $nombreMigracion    = $nombreTabla."MOD Type ENUM";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql= "ALTER TABLE $nombreTabla

                MODIFY type ENUM('Recogida',

                                 'Envio','Tracking',

                                 'Envio Recogida Oficina',

                                 'Borrar Recogida', 

                                 'Modificar Recogida',

                                 'Borrar Envio',

                                 'Reimpresion')";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion52()

{

    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD DEFAULTDELIVER";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_DEFAULTDELIVER",

        'valor'     => 'ENVIO',

    ));



    if (!$result) {

        return false;

    }

    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion53()

{

    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD URL REPORTS";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }





    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_REPORTWS",

        'valor'     => 'https://www.cexpr.es/wspsc/apiRestGeneracionInformes/json/generarInforme'

    ));



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion54()

{

    $nombreTabla        = _DB_PREFIX_.'cex_history';

    $nombreMigracion    = $nombreTabla."MOD Type ENUM Login";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql= "ALTER TABLE $nombreTabla

                MODIFY type ENUM('Recogida',

                                 'Envio','Tracking',

                                 'Envio Recogida Oficina',

                                 'Borrar Recogida', 

                                 'Modificar Recogida',

                                 'Borrar Envio',

                                 'Reimpresion',

                                 'Login')";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion55()

{

    $nombreTabla        = 'cex_customer_options';

    $nombreMigracion    = $nombreTabla." ADD REFERENCE ORDER OPTION";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }





    $result = Db::getInstance()->insert($nombreTabla, array(

        'clave'     => "MXPS_IDORREF",

        'valor'     => 'false'

    ));



    if (!$result) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);

    return true;

}



function cex_migracion56()

{

    $tableName = _DB_PREFIX_ . 'cex_savedships';

    $migrationName = $tableName . ' CHANGE FIELD LENGTH';



    if (comprobarEjecucionMigracion($migrationName)) {

        return true;

    }



    $fields = [

        'sender_name' => 'varchar(40) NOT NULL',

        'sender_contact' => 'varchar(40) NOT NULL',

        'sender_address' => 'varchar(300) NOT NULL',

        'sender_city' => 'varchar(40) NOT NULL',

        'sender_email' => 'varchar(75) NOT NULL',

        'receiver_name' => 'varchar(40) NOT NULL',

        'receiver_contact' => 'varchar(40) NOT NULL',

        'receiver_address' => 'varchar(300) NOT NULL',

        'receiver_city' => 'varchar(40) NOT NULL',

    ];



    $db = Db::getInstance();



    foreach ($fields as $field => $type) {

        $sql = "ALTER TABLE $tableName MODIFY $field $type;";



        $result = $db->execute($sql);



        if (!$result)

            throw new \Exception('Error ejecutando sentencia SQL');

    }



    registrarEjecucionMigracion($migrationName);



    return true;

}



function cex_migracion57()

{

    $nombreTabla = _DB_PREFIX_ . 'cex_service_products';

    $nombreMigracion = $nombreTabla . " CREATE new (CityPaq,Disashop,Mondial) TABLES";



    if (comprobarEjecucionMigracion($nombreMigracion))

        return true;



    $sql = "CREATE TABLE IF NOT EXISTS $nombreTabla

            (

                id_serv_product INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,

                service_type    VARCHAR(30)      NOT NULL,

                id_store        INT(10) UNSIGNED NOT NULL,

                id_product      INT(10) UNSIGNED NOT NULL,

                product_name    VARCHAR(30)      NOT NULL,

                alto            FLOAT UNSIGNED       NULL,

                ancho           FLOAT UNSIGNED       NULL,

                largo           FLOAT UNSIGNED       NULL,

                peso            FLOAT UNSIGNED       NULL,

                created_at      DATETIME         NOT NULL,

                updated_at      DATETIME         NOT NULL,

                deleted_at      DATETIME             NULL,

                UNIQUE KEY unique_service_key (id_product, service_type, id_store),

                PRIMARY KEY (id_serv_product)

            )";



    if (!$result = Db::getInstance()->Execute($sql)) {

        return false;

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion58()

{

    $nombreTabla = _DB_PREFIX_ . 'cex_savedmodeships';

    $nombreMigracion = $nombreTabla . " add new Services to savedModeShips";



    if (comprobarEjecucionMigracion($nombreMigracion))

        return true;



    $sql = "SELECT DISTINCT id_customer_code FROM $nombreTabla";

    $id_webs = Db::getInstance()->ExecuteS($sql);



    foreach ($id_webs as $id_customer_code) {



        if (is_null($id_customer_code['id_customer_code'])) {

            $sql = "INSERT INTO $nombreTabla (name, id_bc, id_carrier, checked, id_customer_code, short_name) VALUES 

                    ('CityPaq', 201, ';', 0, null, 'CITYPAQ'), 

                    ('Disashop', 202, ';', 0, null, 'DISASHOP')";



        } else {

            $sql = "INSERT INTO $nombreTabla (name, id_bc, id_carrier, checked, id_customer_code, short_name) VALUES 

                    ('CityPaq', 201, ';', 0, {$id_customer_code['id_customer_code']}, 'CITYPAQ'), 

                    ('Disashop', 202, ';', 0, {$id_customer_code['id_customer_code']}, 'DISASHOP')";

        }



        $result = Db::getInstance()->Execute($sql);

    }



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion59()

{

    $nombreTabla = _DB_PREFIX_ . 'cex_service_deliveryPoints';

    $nombreMigracion = $nombreTabla . " add new Delivery Point table";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }



    $sql = "CREATE TABLE IF NOT EXISTS $nombreTabla (

                id_serv_delivery    INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,

                id_cart             INT(11) NOT NULL,

                service_type        VARCHAR(20) NOT NULL,

                cod_punto           VARCHAR(9)  NOT NULL,

                nombre_punto        VARCHAR(70) not null,

                tipo_via_punto      VARCHAR(20) NOT NULL,

                nombre_via_punto    VARCHAR(70) NOT NULL,

                numero_via_punto    VARCHAR(10) NOT NULL,

                poblacion_punto     VARCHAR(70) NOT NULL,

                cp_punto            VARCHAR(5)  NOT NULL,

                created_at          DATETIME NOT NULL,

                updated_at          DATETIME NOT NULL,

                deleted_at          DATETIME NULL,

                PRIMARY KEY (id_serv_delivery),

                UNIQUE KEY unique_delivery_key (id_cart)

            )";



    if (!$result = Db::getInstance()->Execute($sql))

        return false;



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion60()

{

    $nombreTabla = 'cex_customer_options';

    $nombreMigracion = $nombreTabla . " add new URL (CityPaq,Disashop,Mondial)";



    if (comprobarEjecucionMigracion($nombreMigracion))

        return true;



    $result = Db::getInstance()->insert($nombreTabla, array(

        [

            'clave'     => "MXPS_WSURLCTP",

            'valor'     => 'http://localizadoroficinas.correos.es/localizadoroficinas'

        ],

        [

            'clave'     => "MXPS_WSURLDISA",

            'valor'     => 'https://www.cexpr.es/wspsc/apiRestInterfacePuntosEntrega/json/getPuntosEntrega'

        ]

    ));



    registrarEjecucionMigracion($nombreMigracion);



    return true;

}



function cex_migracion61()

{

		//alter tabla savedships

		$nombreTabla     = _DB_PREFIX_. 'cex_savedmodeships';

		$nombreMigracion = $nombreTabla . " MODIFY PRICE SAVEMODSHIPS";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }

		$sql     = "ALTER TABLE $nombreTabla

				ADD price float

				DEFAULT NULL";



		if (!$result = Db::getInstance()->Execute($sql)) {

                return false;

            }

		registrarEjecucionMigracion($nombreMigracion);

	

		return true;

}



function cex_migracion69()

{



		$nombreTabla     = _DB_PREFIX_. 'cex_savedmodeships';

		$nombreMigracion = $nombreTabla . " INSERTAR Paq. Punto  SAVEDMODESHIPS";

	    if (comprobarEjecucionMigracion($nombreMigracion)) {

            return true;

        }

    

        $table          = _DB_PREFIX_.'shop';

        $sqlDatos            = "SELECT id_shop, id_shop_group 

                        FROM "._DB_PREFIX_."shop 

                        WHERE active = '1' and deleted = 0";

        $datos          = Db::getInstance()->getRow($sqlDatos);





        $sqlRemi            = "SELECT id

                        FROM "._DB_PREFIX_."cex_customer_codes

                        WHERE id_shop = ".(int)$datos['id_shop']." and id_shop_group = ".(int)$datos['id_shop_group'];

        $id_customer_code = Db::getInstance()->getValue($sqlRemi);



        if($id_customer_code == NULL){

            $sql = "INSERT INTO $nombreTabla (name, id_bc, id_carrier, checked, id_customer_code, short_name) VALUES 

            ('Paq. Punto', 18, ';', 0, NULL, 'PTOCONV')"; 



            Db::getInstance()->Execute($sql);

        }else{

            $sql = "INSERT INTO $nombreTabla (name, id_bc, id_carrier, checked, id_customer_code, short_name) VALUES 

            ('Paq. Punto', 18, ';', 0, $id_customer_code , 'PTOCONV')"; 



            Db::getInstance()->Execute($sql);

        }

	

        registrarEjecucionMigracion($nombreMigracion);

	

		return true;

	

}



function cex_migracion70()

{



		$nombreTabla     = _DB_PREFIX_. 'cex_savedmodeships';

		$nombreMigracion = $nombreTabla . " INSERTAR Pack Ecommerce  SAVEDMODESHIPS";

	    if (comprobarEjecucionMigracion($nombreMigracion)) {

            return true;

        }

    

        $table          = _DB_PREFIX_.'shop';

        $sqlDatos            = "SELECT id_shop, id_shop_group 

                        FROM "._DB_PREFIX_."shop 

                        WHERE active = '1' and deleted = 0";

        $datos          = Db::getInstance()->getRow($sqlDatos);





        $sqlRemi            = "SELECT id

                        FROM "._DB_PREFIX_."cex_customer_codes

                        WHERE id_shop = ".(int)$datos['id_shop']." and id_shop_group = ".(int)$datos['id_shop_group'];

        $id_customer_code = Db::getInstance()->getValue($sqlRemi);



        if($id_customer_code == NULL){

            $sql = "INSERT INTO $nombreTabla (name, id_bc, id_carrier, checked, id_customer_code, short_name) VALUES 

            ('Pack Ecommerce', 24, ';', 0, NULL, 'PCKECOM')"; 



            Db::getInstance()->Execute($sql);

        }else{

            $sql = "INSERT INTO $nombreTabla (name, id_bc, id_carrier, checked, id_customer_code, short_name) VALUES 

            ('Pack Ecommerce', 24, ';', 0, $id_customer_code , 'PACKECOM')"; 



            Db::getInstance()->Execute($sql);

        }

	

        registrarEjecucionMigracion($nombreMigracion);

	

		return true;

	

}

function cex_migracion71(){

    	$nombreTabla     = _DB_PREFIX_. 'cex_service_deliveryPoints';

		$nombreMigracion = $nombreTabla . " MODIFY VARCHAR DE COD_PUNTO";



    if (comprobarEjecucionMigracion($nombreMigracion)) {

        return true;

    }

		$sql     = "ALTER TABLE $nombreTabla

				MODIFY COLUMN cod_punto VARCHAR(10)";


		if (!$result = Db::getInstance()->Execute($sql)) {

                return false;

            }

		registrarEjecucionMigracion($nombreMigracion);

	

		return true;

}

