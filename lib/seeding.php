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

if (!defined('_PS_VERSION_')) {
    exit;
}

function cex_seeding_saved_modeships()
{
    $nombreTabla = 'savedmodeships';
    
    if (comprobarEjecucionMigracion('Seeding => '.$nombreTabla)) {
        return true;
    }
    
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "PAQ 10",             'id_bc'=>    (int)61,    'id_carrier' =>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "PAQ 14",             'id_bc'=>    (int)62,    'id_carrier' => ''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "PAQ 24",             'id_bc'=>    (int)63,    'id_carrier' =>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>   "Baleares",            'id_bc'=>    (int)66,    'id_carrier' =>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>  "Canarias Express",     'id_bc'=>    (int)67,    'id_carrier' =>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>  "Canarias Aéreo",       'id_bc'=>    (int)68,    'id_carrier' =>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>   "Canarias Marítimo",   'id_bc'=>    (int)69,    'id_carrier' =>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>   "CEX Portugal Óptica", 'id_bc'=>    (int)73,    'id_carrier' =>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>   "Paquetería Óptica",   'id_bc'=>    (int)76,    'id_carrier' =>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>"Internacional Express",  'id_bc'=>    (int)91,    'id_carrier'=>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       => "Internacional Estandard",'id_bc'=>    (int)90,    'id_carrier'=>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "Paq Empresa 14",      'id_bc'=>   (int)92,    'id_carrier'=>''), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "ePaq 24",            'id_bc'=>    (int)93,    'id_carrier'=>''), 'INSERT');
    $comprobante = Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "Campaña CEX",        'id_bc'=>    (int)27,    'id_carrier'=>''), 'INSERT');

    if (!$comprobante) {
        return false;
    } else {
        registrarEjecucionMigracion('Seeding => '.$nombreTabla);

        return true;
    }
}

function cex_seeding_customer_options()
{
    $nombreTabla ='customer_options';

    if (comprobarEjecucionMigracion('Seeding => '.$nombreTabla)) {
        return true;
    }

    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_ENABLEOFFICEDELIVERY"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_ORDER_PROCESS_TYPE"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_MSG_DELIVERY_OFFICE"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_CHECK_ENABLESHIPPINGTRACK"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_MSG_ALERT_OFICINACORREOS"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_CLASS_CONTRAREEMBOLSO"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_USER"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_PASSWD"), 'INSERT');
    
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => 'https://www.correosexpress.com/wpsc/services/GrabacionEnvio?wsdl',
        'clave' =>    "MXPS_WSURL"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => 'https://www.correosexpress.com/wpsc/services/GrabacionRecogida?wsdl',
        'clave' =>    "MXPS_WSURLREC"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => 'https://www.correosexpress.com/wpsc/services/SeguimientoEnvio?wsdl',
        'clave' =>    "MXPS_WSURLSEG"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => 'https://www.cexpr.es/wspsc/apiRestOficina/v1/oficinas/listadoOficinasCoordenadas',
        'clave' =>    "MXPS_APIRESTOFI"), 'INSERT');

    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_DEFAULTKG"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_ENABLEWEIGHT"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_ENABLESHIPPINGTRACK"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_DEFAULTBUL"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_DEFAULTPDF"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_DEFAULTSEND"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_DEFAULTPAYBACK"), 'INSERT');

    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_ENABLESENDCRON"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_SENDCRONSTATE1"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_SENDCRONSTATE2"), 'INSERT');

    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_ENABLEDELIVERCRON"), 'INSERT');
    Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_DELIVERCRONSTATE1"), 'INSERT');
    $comprobante = Db::getInstance()->insert($nombreTabla, array(
        'valor'   => ' ',       'clave' =>    "MXPS_DELIVERCRONSTATE2"), 'INSERT');

    if (!$comprobante) {
        return false;
    } else {
        registrarEjecucionMigracion('Seeding => '.$nombreTabla);

        return true;
    }
}

function cex_seeding_saved_modeships1()
{
    $nombreTabla = 'savedmodeships';

    if (comprobarEjecucionMigracion('Seeding => '.$nombreTabla.'  -1')) {
        return true;
    }

    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "Entrega en Oficina",             'id_bc'=>    (int)44,    'id_carrier' =>''), 'INSERT');

    Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "Entrega + Recogida Multichrono",             'id_bc'=>    (int)54,    'id_carrier' =>''), 'INSERT');
    $comprobante = Db::getInstance()->insert($nombreTabla, array(
    'name'       =>    "Entrega + recogida + Manip Multichrono",      'id_bc'=>    (int)55,    'id_carrier'=>''), 'INSERT');

    if (!$comprobante) {
        return false;
    } else {
        registrarEjecucionMigracion('Seeding => '.$nombreTabla.'  -1');

        return true;
    }
}

function cexSeedingSavedModeshipsIslas()
{
    $nombreTabla = 'cex_savedmodeships';

    if (comprobarEjecucionMigracion('Seeding Islas => '.$nombreTabla)) {
        return true;
    }

    $result = Db::getInstance()->insert($nombreTabla, array(
            'name' => "Islas Express", 'id_bc'=> (int)26, 'id_carrier' =>';', 'checked' =>'0'));
    if(!$result){
        Db::getInstance()->insert($nombreTabla, array(
                'name' => "Islas Express", 'id_bc' => (int)26, 'id_carrier' =>';', 'checked' =>'0'), true);
    }

    $result = Db::getInstance()->insert($nombreTabla, array(
            'name' => "Islas Docs", 'id_bc'=> (int)46, 'id_carrier' =>';', 'checked' =>'0'));
    if(!$result){
        Db::getInstance()->insert($nombreTabla, array(
                'name' => "Islas Docs", 'id_bc' => (int)46, 'id_carrier' =>';', 'checked' =>'0'), true);
    }

    $comprobante = Db::getInstance()->insert($nombreTabla, array(
        'name' => "Islas Marítimo", 'id_bc'=> (int)79, 'id_carrier' =>';', 'checked' =>'0'));
    if(!$comprobante){
        $comprobante = Db::getInstance()->insert($nombreTabla, array(
                    'name' => "Islas Marítimo", 'id_bc' => (int)79, 'id_carrier' =>';', 'checked' =>'0'), true);
    }

    if (!$comprobante) {
        return false;
    } else {
        registrarEjecucionMigracion('Seeding Islas => '.$nombreTabla);

        return true;
    }
}

function cexSeedingSavedModeshipsIslas_update()
{
    $tablePrefix    = _DB_PREFIX_.'cex_savedmodeships';
    $nombreMigracion = "Seeding Islas Old Senders => ".$tablePrefix;
    if (comprobarEjecucionMigracion($nombreMigracion )) {
        return true;
    }

    $sql            = "SELECT DISTINCT id_customer_code FROM $tablePrefix  WHERE id_customer_code IS NOT null";
    $remitentes     = Db::getInstance()->executeS($sql);
    $nombreTabla    = 'cex_savedmodeships';
    $comprobante    = false;
    if(!empty($remitentes)){
        foreach ($remitentes as $remitente) {             
            $id_customer_code   = $remitente['id_customer_code'];
            $sql2               = "SELECT COUNT(*) as contador FROM $tablePrefix WHERE id_customer_code=".$id_customer_code." AND id_bc=26"; 
            $checkIfExist       = Db::getInstance()->getValue($sql2);
            if($checkIfExist < 1){
                $result = Db::getInstance()->insert($nombreTabla, array(
                        'name' => "Islas Express", 'id_bc'=> (int)26, 'id_carrier' =>';', 'checked' =>'0', 'id_customer_code' => (int)$id_customer_code));
                if(!$result){
                    Db::getInstance()->insert($nombreTabla, array(
                            'name' => "Islas Express", 'id_bc' => (int)26, 'id_carrier' =>';', 'checked' =>'0', 'id_customer_code' => (int)$id_customer_code), true);
                }
                
                $result = Db::getInstance()->insert($nombreTabla, array(
                        'name' => "Islas Docs", 'id_bc'=> (int)46, 'id_carrier' =>';', 'checked' =>'0', 'id_customer_code' => (int)$id_customer_code));
                if(!$result){
                    Db::getInstance()->insert($nombreTabla, array(
                            'name' => "Islas Docs", 'id_bc' => (int)46, 'id_carrier' =>';', 'checked' =>'0', 'id_customer_code' => (int)$id_customer_code), true);
                }
            
                $comprobante = Db::getInstance()->insert($nombreTabla, array(
                    'name' => "Islas Marítimo", 'id_bc'=> (int)79, 'id_carrier' =>';', 'checked' =>'0', 'id_customer_code' => (int)$id_customer_code));
                if(!$comprobante){
                    $comprobante = Db::getInstance()->insert($nombreTabla, array(
                                'name' => "Islas Marítimo", 'id_bc' => (int)79, 'id_carrier' =>';', 'checked' =>'0', 'id_customer_code' => (int)$id_customer_code), true);
                }
            }           
        }          
    }

    if (!$comprobante) {
        return false;
    } else {
        registrarEjecucionMigracion($nombreMigracion);
        return true;
    }    
}
