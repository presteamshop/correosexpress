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



include_once(dirname(__FILE__)."/class_cron.php");



if (!defined('_PS_VERSION_')) {

    exit;

}



function installTab()

{

    $idTabCreate = "";



    if (!$idTabCreate = installModuleTab('AdminCorreosExpress', 'Correos Express', 0)) {

        return false;

    } 

    if (!installModuleTab('AdminInicio', 'Inicio', $idTabCreate)) {

        return false;

    }

    if (!installModuleTab('AdminConfiguracion', 'Ajustes', $idTabCreate)) {

        return false;

    }

    if (!installModuleTab('AdminUtilidades', 'Utilidades', $idTabCreate)) {

        return false;

    }



    return true;

}



function multiLanguageTab()

{

    $table              = _DB_PREFIX_.'lang';

    $sql                = "SELECT id_lang, iso_code FROM $table";

    $results            = Db::getInstance()->ExecuteS($sql);

    $terminoSinTraducir = array('Inicio','Ajustes','Utilidades');

    foreach ($results as $result) {

        $id             = $result['id_lang'];

        $iso_code       = $result['iso_code'];



        switch ($iso_code) {

            case 'ca':

                $terminoTraducido = array('Inicio','Ajustaments','Utilitats');

                break;

            case 'gb':

                $terminoTraducido = array('Home','Settings','Utilities');

                break;

            case 'en':

                $terminoTraducido = array('Home','Settings','Utilities');

                break;

            case 'pt':

                $terminoTraducido = array('Inicio','Configurações','Utilidades');

                break;

            default:

                $terminoTraducido = array();

                break;

        }

        

        if (isset($terminoTraducido) && count($terminoTraducido)>0) {

            $table  = _DB_PREFIX_.'tab_lang';

            for($i = 0; $i <count($terminoTraducido); $i++){                

                $sql = "UPDATE $table SET name = '".$terminoTraducido[$i]."'  WHERE name='".$terminoSinTraducir[$i]."' and id_lang = $id";                

                Db::getInstance()->Execute($sql);                            

            }                      

        }

    }

}



function installModuleTab($tabClass, $tabName, $idTabParent)

{

    $tab        = new Tab();

    $languages  = Language::getLanguages();



    foreach ($languages as $language) {

        $tab->{'name'}[(int)($language['id_lang'])] = $tabName;

    }



    $tab->class_name    = $tabClass;

    $tab->module        = 'correosexpress';

    $tab->id_parent     = $idTabParent;

    $tab->active        = 1;

    

    if (!$tab->save()) {

        return false;

    }



    return $tab->id;

}



function uninstallTab(){

    if (!uninstallModuleTab('AdminUtilidades') ||

        !uninstallModuleTab('AdminConfiguracion')||

        !uninstallModuleTab('AdminInicio')||

        !uninstallModuleTab('AdminCorreosExpress')) {

        return false; // Last remove parent

    } else {

        return true;

    }

}



function uninstallModuleTab($tabClass)

{

    $idTab = Tab::getIdFromClassName($tabClass);



    if ($idTab != 0) {

        $tab = new Tab($idTab);

        $tab->delete();



        return true;

    }



    return false;

}



function rellenarCeros($valor, $longitud)

{

    $res = str_pad($valor, $longitud, '0', STR_PAD_LEFT);



    return $res;

}



function retornarBultos()

{

    $opciones   = getCustomerOptions();



    if (empty($opciones['MXPS_DEFAULTBUL'])) {

        $opciones['MXPS_DEFAULTBUL'] = 1;

    }

    

    return $opciones['MXPS_DEFAULTBUL'];

}



function calcularPesoEnKilos($peso){

    $peso = floatval($peso);

    $unidadMedida=Configuration::get('PS_WEIGHT_UNIT');    

    $nuevoPeso=1;

    switch($unidadMedida){

        case 'g';

            $nuevoPeso=$peso/1000;        

            break;

        case 'kg';

            $nuevoPeso=$peso;

            break;

        case 'oz';

            $nuevoPeso=$peso*0.02835;

            break;

        case 'lbs';

            $nuevoPeso=$peso*0.453592;

            break;

        default:

            $nuevoPeso=$peso;

            break;

    }

    return round($nuevoPeso,3, PHP_ROUND_HALF_UP);

}



function retornarPesoPedido($id, $kilos = 0)

{

    if ($kilos!= 0) {

        $kilos = calcularPesoEnKilos($kilos);

        return $kilos;

    }



    $order      = new Order($id);

    $carrito    = new Cart($order->id_cart);

    $opciones   = getCustomerOptions();



    if ($opciones['MXPS_ENABLEWEIGHT'] == "true") {

        if ($opciones['MXPS_DEFAULTKG'] == "") {

            $opciones['MXPS_DEFAULTKG'] = 1;

        }

        return $opciones['MXPS_DEFAULTKG'];

    } else {

        if ($carrito->getTotalWeight() > 0) {

            $pesoTotal = round($carrito->getTotalWeight(), 2);

            $pesoTotal = calcularPesoEnKilos($pesoTotal);

            return number_format($pesoTotal, 2);

        } else {

            return 1;

        }

    }

    return 1;

}



function getCustomerOptions()

{

    $table      = _DB_PREFIX_.'cex_customer_options';

    $sql        = "SELECT clave, valor FROM $table";

    $results    = Db::getInstance()->ExecuteS($sql);

    $retorno    = array();



    foreach ($results as $result) {

        $clave = $result['clave'];

        $valor = $result['valor'];

        $retorno[$clave] = trim($valor);

    }



    return $retorno;

}



function getCustomerOptionsClave($clave)

{

    $table      = _DB_PREFIX_.'cex_customer_options';

    $sql        = "SELECT valor FROM $table where clave='$clave'";

    $result     = Db::getInstance()->getValue($sql);

    

    return $result;

}



 function codificarLogo(){

     $comprobante = getCustomerOptionsClave('MXPS_CHECKUPLOADFILE');



     if ($comprobante == 'true') {

         $results = getCustomerOptionsClave('MXPS_UPLOADFILE');

         $datos = file_get_contents($results, true);



         if ($datos == false) {

             $fileName = end(explode('/', $results));

             $datos = file_get_contents(_PS_MODULE_DIR_ . "/correosexpress/views/img/" . $fileName);

         }



         $retorno = base64_encode($datos);

     } else {

         $retorno = "";

     }



     return $retorno;

}



function comprobarContrareembolso($idOrder)

{

    $order          = new Order($idOrder);

    $opciones       = getCustomerOptions();

    $datosOrden     = $order->getFields();



    $comprobante    = getIdMetodoPago($order->module, $opciones['MXPS_DEFAULTPAYBACK']);



    if ($comprobante != null) {

        $contrareembolso = $datosOrden['total_paid_tax_incl'];

        $contrareembolso = round($contrareembolso, 2);

    } else {

        $contrareembolso = null;

    }



    return $contrareembolso;

}



function getIdMetodoPago($nombreModulo, $id_contrarembolso)

{

    if (!empty($id_contrarembolso) && strcmp($id_contrarembolso, 'Ninguno')!==0) {

        $modulo = Module::getInstanceById($id_contrarembolso);

        if (strcmp($modulo->name, $nombreModulo)==0) {

            return $modulo->id;

        }

    }



    return null;

}



function cronPrestashop()

{

    try {

        $intervaloCron          = Configuration::get('CEX_CRONINTERVAL');

        $ultimaEjecucion        = Configuration::get('CEX_CRON_START');

        $fechaActual            = date("Y-m-d H:i:s");

        $ultimaEjecucionSeg     = DateTime::createFromFormat("Y-m-d H:i:s", $ultimaEjecucion)->getTimestamp();        

        $horaActualSeg          = DateTime::createFromFormat("Y-m-d H:i:s", date("Y-m-d H:i:s"))->getTimestamp();

        $horas                  = ($horaActualSeg - $ultimaEjecucionSeg)/60/60;

        $minutos                = $horas * 60;

        echo "Última ejecución del cambio de estados : ".$ultimaEjecucion." \n";        



        if(getCustomerOptionsClave('MXPS_TRACKINGCEX') == 'true'){

            if($horas >= $intervaloCron || $minutos > 10){

                Configuration::updateValue('CEX_CRON_START', $fechaActual, 0, 0, 0);

                try {

                    $cron = new CexCron();

                    $cron->cron_function();

                } catch (Exception $e) {

                    echo 'Excepcion capturada: '.$e->getMessage(). "\n";

                }

            }else{

                switch (intval($horas)) {

                    case 0:

                        echo 'Se ha comprobado el cambio de estados hace menos de una hora';

                        break;

                    case 1:

                    case 2:

                        echo 'El cambio de estados se ejecutará en menos de  ' . ($intervaloCron - intval($horas)) . ' horas';

                        break;

                    case 3:

                        echo 'El cambio de estados se ejecutará en menos de una hora';

                        break;

                }

            }



        }else{

            echo 'Seguimiento de envíos desactivado, si lo desea actívelo en la configuración';

        }

    } catch (Exception $e) {

        echo 'Excepcion capturada: '.$e->getMessage(). "\n";

    }

}



function getCexOrderStatus()

{

    $estadosUsuario                 = getCustomerOptions();

    $retorno                        = array();

    $retorno['Grabado CEX']         = $estadosUsuario['MXPS_RECORDSTATUS'];

    $retorno['En curso CEX']        = $estadosUsuario['MXPS_SENDINGSTATUS'];

    $retorno['Anulado CEX']         = $estadosUsuario['MXPS_CANCELEDSTATUS'];

    $retorno['Devuelto CEX']        = $estadosUsuario['MXPS_RETURNEDSTATUS'];

    $retorno['Entregado CEX']       = $estadosUsuario['MXPS_DELIVEREDSTATUS'];



    return $retorno;

}



function getURLForms()

{



    return Tools::getAdminUrl()."/modules/correosexpress/controllers/admin/index.php";

    /*

    $urlFinal           = '';

    $protocolo_nav      = 'http://';



    if (array_key_exists("HTTPS", $_SERVER) && 'on' === $_SERVER["HTTPS"]) {

        $protocolo_nav  = "https://";

    }

    if (array_key_exists("SERVER_PORT", $_SERVER) && 443 === (int)$_SERVER["SERVER_PORT"]) {

        $protocolo_nav  = "https://";

    }

    if (array_key_exists("HTTP_X_FORWARDED_SSL", $_SERVER) && 'on' === $_SERVER["HTTP_X_FORWARDED_SSL"]) {

        $protocolo_nav  = "https://";

    }

    if (array_key_exists("HTTP_X_FORWARDED_PROTO", $_SERVER) && 'https' === $_SERVER["HTTP_X_FORWARDED_PROTO"]) {

        $protocolo_nav  = "https://";

    }



    $sql                = "SELECT domain, physical_uri, virtual_uri FROM  "._DB_PREFIX_."shop_url WHERE main = ".(int)1;

    $results            = Db::getInstance()->ExecuteS($sql);



    if (count($results)>0) {

        foreach ($results as $result) {

            if (strpos($_SERVER["HTTP_HOST"], $result['domain']) !== false || strpos($result['domain'], $_SERVER["HTTP_HOST"]) !== false) {

                $urlFinal = $protocolo_nav.$_SERVER["HTTP_HOST"].$result['physical_uri'].$result['virtual_uri']."modules/correosexpress/controllers/admin/index.php";

            }

        }

    }



    return $urlFinal;

    */



}



function cexSetWsShippingNumber($shippingNumber, $idOrder)

{

    $id_order_carrier = Db::getInstance()->getValue(" SELECT id_order_carrier

                                                FROM "._DB_PREFIX_.'order_carrier'."

                                                WHERE id_order = ".(int) $idOrder);



    if ($id_order_carrier) {

        try {

            $order_carrier                  = new OrderCarrier($id_order_carrier);

            $order_carrier->tracking_number = $shippingNumber;

            $order_carrier->update();

        } catch (Exception $e) {

            // echo "ORDER CARRIER --- SHIPPING NUMBER";

        }

    }



    try {

        $order                              = new Order($idOrder);

        $order->shipping_number             = $shippingNumber;

        $order->update();

    } catch (Exception $e) {

        // echo "ORDER --- SHIPPING NUMBER";

    }



    return true;

}



function cexEncryptDecrypt($action,$pass){        

    $nP=false;

    $results = getCustomerOptionsClave('MXPS_CRIPT');   

    $encrypt_method='AES-256-CBC';

    $salt=base64_decode($results);  

    $salt1=hash('sha256',$salt);

    $salt2=substr(hash('sha256',$salt),0,16);   

    if ($action == 'encrypt') {

        $nP=base64_encode(openssl_encrypt($pass,$encrypt_method,$salt1,0,$salt2));

    } else if ($action == 'decrypt') {

        $nP=openssl_decrypt(base64_decode($pass),$encrypt_method,$salt1,0,$salt2);

    }

    return $nP;

}



function fileDebug($nombreArchivo,$variable,$sobrescribir=false){

    if($sobrescribir){

        file_put_contents(dirname(__DIR__,1)."./log/".$nombreArchivo, print_r($variable,true),LOCK_EX);

    }

    else{

        file_put_contents(dirname(__DIR__,1)."./log/".$nombreArchivo, print_r($variable,true),FILE_APPEND);

    }

}



function getIdShopByIdOrder($idOrden){

    $order = new Order($idOrden);



    $idShop     = $order->id_shop;



    $respuesta = array(

        'id_shop' => $idShop,

        'name_shop' => getNameShopByIdShop($idShop)

    );



    return $respuesta;

}



function getNameShopByIdShop($idShop){



    $tableShop  = _DB_PREFIX_.'shop';

    $sql        = "SELECT name FROM $tableShop WHERE id_shop = $idShop";

    $nameShop   = Db::getInstance()->getValue($sql);



    return $nameShop;

}



 function retornarNombresProductos($order_id)

    {

        $id                         = $order_id;

        $order                      = new Order($id);

        $retorno                    = '';

        $delimitador                = ' , ';

        $MXPS_NODATAPROTECTION      = getCustomerOptionsClave('MXPS_NODATAPROTECTION');       

        $MXPS_DATAPROTECTIONVALUE   = getCustomerOptionsClave('MXPS_DATAPROTECTIONVALUE');



        /*

            1 => ID

            2 => NOMBRE

            3 => VACIO

         */

        if ($MXPS_NODATAPROTECTION == "true") {

            switch ($MXPS_DATAPROTECTIONVALUE) {

                case '1':

                    $table      = _DB_PREFIX_."cart_product";

                    $sql        = "SELECT id_product FROM $table WHERE id_cart = '".(int)$order->id_cart."' ";

                    $products   = Db::getInstance()->ExecuteS($sql);

                    break;

                case '2':

                    $table      = _DB_PREFIX_."order_detail";

                    $sql        = "SELECT product_name, product_quantity FROM $table WHERE id_order = '".(int)$id."' ";

                    $products   = Db::getInstance()->ExecuteS($sql);

                    break;

                case '3':

                    $table      = _DB_PREFIX_."order_detail";

                    $sql        = "SELECT product_reference, product_quantity FROM $table WHERE id_order = '".(int)$id."' ";

                    $products   = Db::getInstance()->ExecuteS($sql);

                    break;

                case '4':

                    $products   = '';

                    break;

            }



            foreach ($products as $index => $producto) {

                switch ($MXPS_DATAPROTECTIONVALUE) {

                    case '1':

                        if($index != count($products) - 1) {

                            $retorno .= 'Ref#'.$producto['id_product'].$delimitador;

                        }else{

                            $retorno .= 'Ref#'.$producto['id_product'];    

                        }

                        break;

                    case '2':

                        if($index != count($products) - 1) {

                            $retorno .= '#'.$producto['product_name'].'('.$producto['product_quantity'].')'.$delimitador;     

                        }else{

                            $retorno .= '#'.$producto['product_name'].'('.$producto['product_quantity'].')';     

                        }

                        break;



                    case '3':

                        if($index != count($products) - 1) {

                            $retorno .= '#'.$producto['product_reference'].'('.$producto['product_quantity'].')'.$delimitador;     

                        }else{

                            $retorno .= '#'.$producto['product_reference'].'('.$producto['product_quantity'].')';     

                        }

                        break;

                    case '4':

                        $retorno = '';

                        break;

                }

            }

        }



        return $retorno;

    }



    function cexCrearError($id_order, $num_collect, $decripcion_error, $codigo_error)

    {

        $error = [

            'codigo_error'      => $codigo_error,

            'decripcion_error'  => $decripcion_error,

            'id_order'          => $id_order,

            'num_collect'       => $num_collect

        ];        

        return $error;

    }



    function comporbarSiExistenEstadosCex()

    {

        $order          = new OrderState();

        $estados        = $order->getOrderStates(1);

        $flag           = false;

        foreach ($estados as $estado) {

            if (strpos($estado['name'], 'CEX') != null) {

                $orderState = new OrderState($estado['id_order_state']);

                $orderState->hidden = 0;

                $orderState->save();

                $flag = true;        

            }

        }

        return $flag;

    }



    function guardarHistorico($tipo, $mensaje, $codigoRetorno, $numship, $numCollect, $id_order, $resultado, $envioWS, $respuestaWS, $fecha){

        $nombreTabla                = "cex_history";

        $historyEnv = array(

                'type'                  => $tipo,

                'mensajeRetorno'        => $mensaje,

                'codigoRetorno'         => $codigoRetorno,

                'numShip'               => $numship,

                'numCollect'            => $numCollect,

                'id_order'              => $id_order,

                'resultado'             => $resultado,

                'envioWS'               => $envioWS,

                'respuestaWS'           => $respuestaWS,

                'fecha'                 => $fecha,

            );

        $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

        if(!$result){

           Db::getInstance()->insert($nombreTabla, $historyEnv,true);

        }



    }



