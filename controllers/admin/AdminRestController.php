<?php

use Ramsey\Uuid\Type\Integer;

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



include_once(dirname(__FILE__)."/../../lib/helpers.php");

include_once(dirname(__FILE__)."/../../lib/class_cron.php");



if (!defined('_PS_VERSION_')) {

    exit;

}



class AdminRestController extends Module

{

    const PAQ24_PRODUCT = 'Paq24';

    const PAQ24_IDBC = 63;

    const PTOCONV_PRODUCT = 'Paq. Punto';

    const PTOCONV_IDBC = 18;

    const EOF_PRODUCT = 'EOF';

    const EOF_IDBC = 44;

    const CITYPAQ_PRODUCT = 'CityPaq';

    const CITYPAQ_IDBC = 201;

    const MONDIAL_PRODUCT = 'Mondial';

    const MONDIAL_IDBC = 203;

    const DISASHOP_PRODUCT = 'Disashop';

    const DISASHOP_IDBC = 202;



    private function comprobarIdPedidoNumShip($numcollect, $type)

    {

        $table      = _DB_PREFIX_.'cex_savedships';

        $sql        = "SELECT  count(*)

                        FROM $table

                        WHERE type= '".pSQL($type)."' 

                        AND numcollect= '".pSQL($numcollect)."' 

                        AND status='Grabado' AND deleted_at IS NULL";

        $numship    = Db::getInstance()->getValue($sql);

        if ($numship == 0 || $numship == '0') {

            return true;

        } else {

            return false;

        }

    }



    private function guardarMensajeOrden($idOrden, $mensaje, $private)

    {

        $message            = new Message();

        $message->message   = $mensaje;

        $message->id_order  = (int)$idOrden;

        $message->private   = $private;

        $message->add();





        $order              = new Order((int)$idOrden);

        $customer           = new Customer($order->id_customer);





        $customer_thread                =  new CustomerThread();



        $customer_thread->id_shop       = $this->context->shop->id;

        $customer_thread->id_lang       = $this->context->language->id;

        $customer_thread->id_contact    = 1;

        $customer_thread->id_customer   = $order->id_customer ;

        $customer_thread->id_order      = (int)$idOrden;

        $customer_thread->id_product    = null;

        $customer_thread->status        = 'open';

        $customer_thread->email         = $customer->email;

        $customer_thread->token         = Tools::passwdGen(12);;



        $customer_thread->add();





        $customer_message                       = new CustomerMessage();

        $customer_message->message              = $mensaje;

        $customer_message->id_order             = (int)$idOrden;

        $customer_message->id_customer_thread   = $customer_thread->id;

        $customer_message->private              = $private;

        $customer_message->add();



    }



    private function retornarMetodoEnvioYTexto($id, $id_customer_code, $productoPost = false)

    {

        $order          = new Order($id);

        $id_carrier     = $order->id_carrier;



        $table          = _DB_PREFIX_.'cex_savedmodeships';

        if(empty($productoPost)){

            $sql            = "SELECT id_bc, name FROM $table WHERE id_carrier LIKE '%;". pSQL($id_carrier).";%' AND id_customer_code=".(int)$id_customer_code;

            $result         =  Db::getInstance()->getRow($sql);

        }else{

            $sql            = "SELECT id_bc, name FROM $table WHERE id_bc=".(int)$productoPost." AND id_customer_code=".(int)$id_customer_code;

            $result         =  Db::getInstance()->getRow($sql);

        }



        return $result;

    }



    public function retornarDatosOficina($id)

    {

        $sql            = "SELECT po.id_order,ofd.codigo_oficina,ofd.texto_oficina FROM "._DB_PREFIX_."orders po INNER JOIN "._DB_PREFIX_."cex_officedeliverycorreo ofd ON (po.id_cart = ofd.id_cart) WHERE po.id_order = '".(int)$id."'";



        if ($row_data_ofi = Db::getInstance()->getRow($sql)) {

            return $row_data_ofi;

        } else {

            return false;

        }

    }



    private function obtenerDatosRequestSavedShips($idOrder, $numcollect, $bultos,$productoPost, $oficinaOrden)

    {

        $order                  = new Order($idOrder);

        $datosOrden             = $order->getFields();

        $opciones               = getCustomerOptions();

        $usuario                = new Customer($datosOrden['id_customer']);

        $datosUser              = $usuario->getFields();

        $delivery               = $order->id_address_delivery;

        $delivery_address       = new Address($delivery);

        $mensaje                = Message::getMessagesByOrderId($idOrder);

        $nota                   = "";

        $modificacionAutomatica = 0;

        $id_pais_dest           = $delivery_address->id_country;

        $table                  = _DB_PREFIX_."country";



        $sql                    = "SELECT iso_code FROM $table WHERE id_country = $id_pais_dest";

        $iso_code_destinatario  = Db::getInstance()->getValue($sql);



        if (count($mensaje)>0) {

            $literal            = $this->l('Ya puede hacer seguimiento de su pedido con referencia ');



            if ($mensaje[sizeof($mensaje)-1]['private'] == 0

                && strpos($mensaje[sizeof($mensaje)-1]['message'], $literal)=== false && $mensaje[sizeof($mensaje)-1]['id_customer']==$datosOrden['id_customer']) {

                $nota = $mensaje[sizeof($mensaje)-1]['message'];

            } else {

                $nota = '';

            }

        }



        $opciones               = getCustomerOptions();

        $table                  = _DB_PREFIX_.'configuration';

        $sql                    = "SELECT value FROM $table 

                                    WHERE name = 'CEX_REMITENTE_DEFECTO' AND 

                                    ((id_shop = ".(int)$datosOrden['id_shop']." 

                                    AND id_shop_group = ".(int)$datosOrden['id_shop_group'].") OR 

                                    (id_shop IS NULL AND id_shop_group IS NULL))";

        $id_remitente           = Db::getInstance()->getValue($sql);



        if ($id_remitente) {

            $remitente          = $this->getSavedSender($id_remitente);

            $metodo             = $this->retornarMetodoEnvioYTexto($idOrder, $remitente['id_customer_code'], $productoPost);

            $country            = '';

            $postcode_rec       = $delivery_address->postcode;

            $entrega_oficina    =false;

            $codigo_oficina     ='';

            $text_oficina       ='';



            if ((int)$metodo['id_bc'] == self::CITYPAQ_IDBC) {

                $entrega_producto = true;

                $codigo_producto = $oficinaOrden['codigo_oficina'];

                $text_oficina = '';

            }



            if((int)$metodo['id_bc'] == self::EOF_IDBC) {

                $entrega_oficina    =true;

                $codigo_oficina     =$oficinaOrden['codigo_oficina'];

                $splitofi=explode("#!#", $oficinaOrden['texto_oficina']);

                $text_oficina       =$splitofi[1].' '.$splitofi[3].' - '.$splitofi[4];

            }



            if ($iso_code_destinatario == 'ES') {

                $country = 'España';

                $codigo_postal_destino = $postcode_rec;

            } elseif ($iso_code_destinatario == 'PT') {

                $country = 'Portugal';

                if (strpos($postcode_rec, '-')) {

                    $postcode_rec = explode('-', $postcode_rec);

                    $codigo_postal_destino = $postcode_rec[0];

                } else {

                    $codigo_postal_destino = $postcode_rec;

                }

            } elseif ($iso_code_destinatario == 'AD') {

                $country = 'Andorra';

                $codigo_postal_destino = $postcode_rec;

            } else {

                $codigo_postal_destino = $postcode_rec;

            }



            $contrareembolso =  comprobarContrareembolso($idOrder);



            $modificacionAutomatica = 0;



            if ($delivery_address->company == '' ||$delivery_address->company == null ||$delivery_address->company ==' '){

                $contacto_destinatario = $delivery_address->firstname.' '.$delivery_address->lastname;

            }else{

                $contacto_destinatario = $delivery_address->company;

            }



            if ($delivery_address->phone_mobile == '' ||$delivery_address->phone_mobile == null ||$delivery_address->phone_mobile ==' '){

                $telefono   = $delivery_address->phone;

            }else{

                $telefono   = $delivery_address->phone_mobile;

            }



            $aux        = array(

                                'id'                        => $idOrder,

                                'loadSender'                => $id_remitente,

                                'name_sender'               => $remitente['name'],

                                'contact_sender'            => $remitente['contact'],

                                'address_sender'            => $remitente['address'],

                                'postcode_sender'           => $remitente['postcode'],

                                'city_sender'               => $remitente['city'],

                                'country_sender'            => $country,

                                'iso_code_remitente'        => $remitente['iso_code_pais'],

                                'phone_sender'              => $remitente['phone'],

                                'email_sender'              => $remitente['email'],

                                'grabar_recogida'           => 'false',

                                'note_collect'              => '',



                                'loadReceiver'              => 'false',

                                'name_receiver'             => $delivery_address->firstname.' '.$delivery_address->lastname,

                                'contact_receiver'          => $contacto_destinatario,

                                'address_receiver'          => $delivery_address->address1.' '. $delivery_address->address2,

                                'postcode_receiver'         => $codigo_postal_destino,

                                'city_receiver'             => $delivery_address->city,

                                'phone_receiver1'           => $telefono,

                                'phone_receiver2'           => '',

                                'email_receiver'            => $datosUser['email'],

                                'country_receiver'          => $delivery_address->country,

                                'note_deliver'              => Tools::substr($nota, 0, 70),



                                'id_codigo_cliente'         => $remitente['id_customer_code'],

                                'codigo_cliente'            => $remitente['customer_code'],

                                'codigo_solicitante'        => $remitente['code_demand'],

                                'datepicker'                => date("Y-m-d"),

                                'fromHH_sender'             => $remitente['from_hour'],

                                'fromMM_sender'             => $remitente['from_minute'],

                                'toHH_sender'               => $remitente['to_hour'],

                                'toMM_sender'               => $remitente['to_minute'],

                                'ref_ship'                  => $numcollect,

                                'desc_ref_1'                => '',

                                'desc_ref_2'                => '',

                                'selCarrier'                => $metodo['id_bc'],

                                'nombre_modalidad'          => $metodo['name'],

                                'deliver_sat'               => '',

                                'iso_code'                  => $iso_code_destinatario,

                                'entrega_oficina'           => $entrega_oficina,

                                'codigo_oficina'            => $codigo_oficina,

                                'text_oficina'              => $oficinaOrden['texto_oficina'],

                                'payback_val'               => $contrareembolso,

                                'insured_value'             => '',

                                'bultos'                    => $bultos,

                                'kilos'                     => retornarPesoPedido($idOrder),

                                'modificacionAutomatica'   => $modificacionAutomatica,

                        );

        } else {

            $aux = false;

        }
        
        return $aux;

    }



    private function deleteSavedShip($numCollect)

    {

        $table  = _DB_PREFIX_.'cex_savedships';

        $sql    = "DELETE FROM $table WHERE numcollect = '".pSQL($numCollect)."' ";

        Db::getInstance()->Execute($sql);

    }



    public function cexFormPedidoRest($datosOrden = null)

    {



        if ($datosOrden == null)

            $datosOrden = $_REQUEST;



        $numcollect = Tools::getValue('ref_ship');

        $id_employee = Tools::getValue('id_employee');

        $opciones = getCustomerOptions();

        $respuesta_envio = '';

        $numship = '';



        if ($this->comprobarIdPedidoNumShip($numcollect, 'Envio')) {

            $type = 'Envio';

            $this->guardarSavedships($datosOrden, $numship, $type);

            $rest = $this->enviarPeticionEnvioRestCex($datosOrden);

            $retorno = $this->procesarCurl($rest);

            $respuesta_envio = $this->procesarPeticionEnvioRestCex($rest['peticion'], $retorno, Tools::getValue('id'), $type, $numcollect);

            $datosOrden["address_receiver"] = substr($datosOrden["address_receiver"], 0, 119);

            $datosOrden["address_sender"] = substr($datosOrden["address_sender"], 0, 119);

            $this->guardarSavedships($datosOrden, $respuesta_envio['numShip'], $type);



            if (!empty($respuesta_envio['numRecogida'])) {

                $this->guardarSavedships($datosOrden, $respuesta_envio['numRecogida'], 'Recogida');

            } else {

                $this->guardarSavedships($datosOrden, "Recogida Erronea", 'Recogida');

            }



            if (!empty($respuesta_envio['numShip'])) {





                if ($opciones['MXPS_ENABLESHIPPINGTRACK'] == 'true') {

                    $literal = $this->l('Ya puede hacer seguimiento de su pedido con referencia ');

                    $mensaje = $literal . $respuesta_envio['numShip'] . " <a href='https://s.correosexpress.com/c?n=" . $respuesta_envio['numShip'] . "' target='blank'>aqui</a>";

                    $this->guardarMensajeOrden(Tools::getValue('id'), $mensaje, 0);

                }



                if ($opciones['MXPS_SAVEDSTATUS'] == 'true') {



                    try {

                        $cron = new CexCron();

                        $cron->cambiarEstadoOrder(Tools::getValue('id'), $opciones['MXPS_RECORDSTATUS'], $id_employee);

                    } catch (Exception $e) {

                        echo 'Excepción capturada: ' . $e->getMessage() . "\n";

                    }



                }



            } else {

                $this->deleteSavedShip($numcollect);

            }



        } else {

            $literal = $this->l('Error [PSDBE] al guardar el env&iacute;o, referencia duplicada en la BD [SAVED]. Cambie la referencia y vuelva a intentarlo. ');

            $respuesta_envio = array('mensajeRetorno' => $literal, 'numShip' => '', 'resultado' => '0',);

        }



        echo json_encode($respuesta_envio);

    }



    /**

     * solo se graban envios a granel

     *

     * @return void

     */

    public function cexFormPedidosRest()

    {

        $id_employee = Tools::getValue('id_employee');

        $idiomaContexto = Tools::getValue('idiomaContexto');

        $ordenes = Tools::getValue('ordenes');

        $retorno = array();

        $numCollectsErrores = array();

        $numCollectsEtiqueta = array();

        $opciones = getCustomerOptions();

        $respuesta_envio = '';

        $token = Tools::getAdminToken('AdminOrders' . (int)Tab::getIdFromClassName('AdminOrders') . $id_employee);

        $errores = [];



        if ($ordenes == null || $ordenes == false) {

            $ret = json_encode("NO HAY ORDENES");

            echo $ret;

            exit;

        }



        foreach ($ordenes as $orden) {

            $numShip = '';

            $oficinaOrden = $this->obtenerOficinaByOrden($orden['id']);

            $numcollect = $orden['id'] . 'ga';



            if (strcmp('true', getCustomerOptionsClave('MXPS_IDORREF')) == 0) {

                $order = new Order($orden['id']);

                $numcollect = $order->reference . 'ga';

            }



            $datosOrden = $this->obtenerDatosRequestSavedShips($orden['id'], $numcollect, $orden['bultos'], $orden['productosCex'], $oficinaOrden);



            if ($datosOrden) {



                if ($this->comprobarIdPedidoNumShip($numcollect, 'Envio')) {

                    $type = 'Envio';

                    $this->guardarSavedships($datosOrden, $numShip, $type);

                    $rest = $this->enviarPeticionMasivasRestCex($datosOrden);

                    $retorno = $this->procesarCurl($rest);

                    $respuesta_envio = $this->procesarPeticionEnvioRestCex($rest['peticion'], $retorno, $orden['id'], $type, $numcollect);

                    $datosOrden["address_receiver"] = substr($datosOrden["address_receiver"], 0, 119);

                    $datosOrden["address_sender"] = substr($datosOrden["address_sender"], 0, 119);

                    $this->guardarSavedships($datosOrden, $respuesta_envio['numShip'], $type);



                    if (!empty($respuesta_envio['numShip'])) {



                        if ($opciones['MXPS_ENABLESHIPPINGTRACK'] == 'true') {

                            $literal = $this->l('Ya puede hacer seguimiento de su pedido con referencia ');

                            $mensaje = $literal . $respuesta_envio['numShip'] . " <a   href='https://s.correosexpress.com/c?n=" . $respuesta_envio['numShip'] . "   ' target='blank'>aqui</a>";

                            $this->guardarMensajeOrden($orden['id'], $mensaje, 0);

                        }



                        if ($opciones['MXPS_SAVEDSTATUS'] == 'true') {

                            try {

                                $cron = new CexCron();

                                $cron->cambiarEstadoOrder($orden['id'], $opciones['MXPS_RECORDSTATUS'], $id_employee);

                            } catch (Exception $e) {

                                echo 'Excepción capturada: ' . $e->getMessage() . "\n";

                            }

                        }



                        array_push($numCollectsEtiqueta, $numcollect);



                    } else {

                        $error = cexCrearError($respuesta_envio['id_order'], $numcollect, $respuesta_envio['mensajeRetorno'], '-2');

                        array_push($errores, $error);

                        array_push($numCollectsErrores, $numcollect);

                    }



                    switch ($datosOrden['modificacionAutomatica']) {



                        case 1:

                            $error = cexCrearError($orden['id'], $numcollect, $this->l('Modificada relación transportista, se asigna PAQ 24'), '-2');

                            array_push($errores, $error);

                            array_push($numCollectsErrores, $numcollect);

                            break;



                        case 2:

                            $error = cexCrearError($orden['id'], $numcollect, $this->l('Modificados productos configurados, se asigna y añade PAQ 24'), '-2');

                            array_push($errores, $error);

                            array_push($numCollectsErrores, $numcollect);

                            break;



                        default:

                            break;

                    }



                } else {

                    $error = cexCrearError($orden['id'], $numcollect, $this->l('El envío ya está grabado, reimprima la etiqueta en la sección de Reimpresión'), '-2');

                    array_push($errores, $error);

                }



            } else {

                $error = cexCrearError($orden['id'], $numcollect, $this->l('No hay remitente por defecto'), '-2');

                array_push($errores, $error);

                array_push($numCollectsErrores, $numcollect);

            }



        }



        if (count($numCollectsErrores) != 0) {

            $this->deleteMultipleSavedShip($numCollectsErrores);

        }



        if (count($numCollectsEtiqueta) != 0) {

            $retorno = $this->generarEtiquetasReimpresion($numCollectsEtiqueta, $_POST['tipoEtiqueta'], $_POST['posicion'], 1, $errores);

            echo json_encode($retorno);
            
            exit;

        } else {

            $retorno = array('errores' => $this->cexPintarErroresMasiva($errores, 'erroresMasiva', $tipoReimpresion=false), 'etiquetas' => false);

            
          

            exit;

        }



    }



    public function obtenerListaErrores($desErr,$codError,$idOrder){

         $listaErrores = new stdClass();

            $listaErrores->desErr          = $desErr;

            $listaErrores->codError        = $codError;

            $listaErrores->idOrder         = $idOrder;

            $listaErrores->nEnvio          = null;

            $listaErrores->numCollect      = null;

        return $listaErrores;

    }



    public function obtenerProductosCex($id_order = 0)

    {

        /*

        Compruebo desde donde recibo la peticion

            Pedido

            Utilidades

        */

        if (Tools::getValue("id_customer_code")) {

            $id_customer_code   = Tools::getValue("id_customer_code");

        } else {

            $table1             = _DB_PREFIX_.'orders';

            $table2             = _DB_PREFIX_.'cex_customer_codes';



            $sql                = "SELECT cod.id FROM $table1 o

                                    LEFT JOIN $table2 cod 

                                        ON cod.id_shop = o.id_shop 

                                            AND cod.id_shop_group = o.id_shop_group

                                    WHERE o.id_order = $id_order";

            $id_customer_code   = Db::getInstance()->getValue($sql);

        }



        $update         = false;

        $contenido      = false;

        $table          = _DB_PREFIX_.'cex_savedmodeships';



        $sql            = "SELECT checked FROM $table

                            WHERE id_customer_code = $id_customer_code AND id_bc='63'";

        $results        = Db::getInstance()->getValue($sql);



        /*

            En caso de que ya este checkado el producto

        */

        if (strcmp($results, "1") == 0) {

            $contenido  = true;

        } else {

            $table      = _DB_PREFIX_.'cex_savedmodeships';



            $sql        = "UPDATE $table SET checked = 1

                            WHERE id_customer_code = $id_customer_code AND id_bc='63'";

            $results    = Db::getInstance()->Execute($sql);



            if ($results) {

                $update = true;

            }

        }

        $retorno = array(

            'contenido' => $contenido,

            'update'    => $update,

        );

        /*

            Tratamiento del metodo de retorno diferente si se

            pide la informacion desde utilidades o desde el pedido

         */

        if (Tools::getValue("id_customer_code")) {

            echo json_encode($retorno);

            return;

        } else {

            return $retorno;

        }

    }



    public function guardarSavedships($datos, $num_ship, $type = '')

    {

        $nombreTabla    = _DB_PREFIX_."cex_savedships";

        $nombreTabla2   = "cex_savedships";

        $status         = '';



        $numcollect     = $datos['ref_ship'];



        $sql            = "SELECT  count(*) 

                            FROM $nombreTabla 

                            WHERE type= '".pSQL($type)."' AND numcollect= '".pSQL($numcollect)."' AND deleted_at IS NULL";

        $cuantos        = Db::getInstance()->getValue($sql);

        $tipo_peticion  = '';



        if ($cuantos == 0) {

            $tipo_peticion ='create';

        } else {

            $tipo_peticion ='update';

        }



        $numship        = ($datos['grabar_recogida']=='false' && $type=='Recogida') ? 'Automatico' : '';

        $devolucion     = '';



        $numship        = $num_ship;

        $status         = 'Grabado';



        if ($datos['loadReceiver']=='true') {

            $devolucion = 1;

        } else {

            $devolucion = 0;

        }



        if ($datos['deliver_sat']=='true') {

            $entrega_sabado = 1;

        } else {

            $entrega_sabado = 0;

        }



        $longitud           = 5;



        $postcode_sender    = $datos['postcode_sender'];

        $postcode_receiver  = $datos['postcode_receiver'];



        if ($datos['iso_code_remitente'] == "ES") {

            $postcode_sender = rellenarCeros($postcode_sender, $longitud);

        }



        if ($datos['selCarrier'] != 63) {

            $postcode_receiver = rellenarCeros($postcode_receiver, $longitud);

        }



        $datosShop = getIdShopByIdOrder($datos['id']);



        $savedship = array(

            'date'                  =>$datos['datepicker'],

            'numcollect'            =>$numcollect,

            'numShip'               =>$numship,

            'collectfrom'           =>$datos['name_sender'],

            'postalcode'            =>$postcode_sender,

            'id_order'              =>$datos['id'],

            'id_mode'               =>null,

            'id_sender'             =>$datos['loadSender'],

            'type'                  =>$type,

            'kg'                    =>retornarPesoPedido($datos['id'], $datos['kilos']),

            'package'               =>$datos['bultos'],

            'payback_val'           =>$datos['payback_val'],

            'insured_value'         =>$datos['insured_value'],

            'id_bc'                 =>$datos['selCarrier'],

            'mode_ship_name'        =>$datos['nombre_modalidad'],

            'status'                =>$status,

            'note_collect'          =>addslashes($datos['note_collect']),

            'note_deliver'          =>addslashes($datos['note_deliver']),

            'iso_code'              =>$datos['iso_code'],

            'devolution'            =>$devolucion,

            'deliver_sat'           =>$entrega_sabado,

            'mailLabel'             =>0,

            'desc_ref_1'            =>$datos['desc_ref_1'],

            'desc_ref_2'            =>$datos['desc_ref_2'],

            'from_hour'             =>$datos['fromHH_sender'],

            'from_minute'           =>$datos['fromMM_sender'],

            'to_hour'               =>$datos['toHH_sender'],

            'to_minute'             =>$datos['toMM_sender'],

            'sender_name'           =>addslashes($datos['name_sender']),

            'sender_contact'        =>addslashes($datos['contact_sender']),

            'sender_address'        =>addslashes($datos['address_sender']),

            'sender_postcode'       =>$postcode_sender,

            'sender_city'           =>addslashes($datos['city_sender']),

            'sender_country'        =>addslashes($datos['country_sender']),

            'sender_phone'          =>$datos['phone_sender'],

            'sender_email'          =>$datos['email_sender'],

            'receiver_name'         =>addslashes($datos['name_receiver']),

            'receiver_contact'      =>addslashes($datos['contact_receiver']),

            'receiver_address'      =>addslashes($datos['address_receiver']),

            'receiver_postcode'     =>addslashes($postcode_receiver),

            'receiver_city'         =>addslashes($datos['city_receiver']),

            'receiver_country'      =>addslashes($datos['country_receiver']),

            'receiver_phone'        =>$datos['phone_receiver1'],

            'receiver_phone2'       =>$datos['phone_receiver2'],

            'receiver_email'        =>$datos['email_receiver'],

            'codigo_cliente'        =>$datos['codigo_cliente'],

            'oficina_entrega'       =>addslashes($datos['text_oficina']),

            'modificacionAutomatica'=>$datos['modificacionAutomatica'],

            'id_shop'               =>(int)$datosShop['id_shop'],

            'name_shop'             =>$datosShop['name_shop'],

        );



        if (array_key_exists('at_portugal', $datos))

            $savedship['at_portugal'] = $datos['at_portugal'];



        switch ($tipo_peticion) {

            case 'create':

                $savedship['created_at'] = date("Y-m-d H:i:s");

                $savedship['updated_at'] = date("Y-m-d H:i:s");

                $result = Db::getInstance()->insert($nombreTabla2, $savedship);

                if(!$result){

                    Db::getInstance()->insert($nombreTabla2, $savedship,true);

                }

                break;

            case 'update':

                $savedship['updated_at'] = date("Y-m-d H:i:s");

                $where = "type='".pSQL($type)."' AND numcollect='".pSQL($numcollect)."' ";

                Db::getInstance()->update($nombreTabla2, $savedship, $where);

                break;

        }

        return $savedship;

    }



    private function sanearString($string)

    {

        $string = trim($string);



        $string = str_replace(

            array('á', 'à', 'ä', 'â', 'ã', 'ª', 'Á', 'À', 'Â', 'Ä', 'Ã'),

            array('a', 'a', 'a', 'a', 'a', 'a', 'A', 'A', 'A', 'A', 'A'),

            $string

        );

        $string = str_replace(

            array('é', 'è', 'ë', 'ê', 'É', 'È', 'Ê', 'Ë'),

            array('e', 'e', 'e', 'e', 'E', 'E', 'E', 'E'),

            $string

        );

        $string = str_replace(

            array('í', 'ì', 'ï', 'î', 'Í', 'Ì', 'Ï', 'Î'),

            array('i', 'i', 'i', 'i', 'I', 'I', 'I', 'I'),

            $string

        );

        $string = str_replace(

            array('ó', 'ò', 'ö', 'ô', 'õ', 'Ó', 'Ò', 'Ö', 'Ô', 'Õ'),

            array('o', 'o', 'o', 'o', 'o', 'O', 'O', 'O', 'O', 'O'),

            $string

        );

        $string = str_replace(

            array('ú', 'ù', 'ü', 'û', 'Ú', 'Ù', 'Û', 'Ü'),

            array('u', 'u', 'u', 'u', 'U', 'U', 'U', 'U'),

            $string

        );

        $string = str_replace(

            array('ñ', 'Ñ', 'Ń', 'ç', 'Ç', 'º', '&', 'ª', '°', 'ń', '—', '№','ß'),

            array('n', 'N', 'N', 'c', 'C', '', '', '', '', 'n', '-', 'N','B'),

            $string

        );

        return $string;

    }



    private function quitarCeros($valor)

    {

        $res    = ltrim($valor, "0");

        return $res;

    }



     private function getUserCredentials()

    {

        $usuario      = getCustomerOptionsClave('MXPS_USER');

        $password     = getCustomerOptionsClave('MXPS_PASSWD');

        $credenciales = array(

            'usuario'  => cexEncryptDecrypt('decrypt',$usuario),

            'password' => cexEncryptDecrypt('decrypt',$password)

        );



        return $credenciales;

    }



    private function enviarPeticionRecogidaRestCex($datos)

    {

        $url            = getCustomerOptionsClave('MXPS_WSURLREC_REST');

        $longitud       = 5;

        $cprem          = $datos['postcode_sender'];

        $cpdest         = $datos['postcode_receiver'];



        if ($datos['iso_code_remitente'] == 'ES') {

            $postcode_sender = rellenarCeros($cprem, $longitud);

        } else {

            $postcode_sender = $cprem;

        }



        $postcode_receiver  = '';

        $fecha              = $datos['datepicker'];

        $fechaformat        = explode('-', $fecha);

        $data = array(

            "solicitante"     => $datos['codigo_solicitante'],

            "password"        => "",

            "canalEntrada"    => $datos['canalentrada'],

            "refRecogida"     => $datos['ref_ship'],

            "fechaRecogida"   => $fechaformat[2].'-'.$fechaformat[1].'-'.$fechaformat[0],

            "horaDesde1"      => $datos['fromHH_sender'].':'.$datos['fromMM_sender'],

            "horaDesde2"      => "",

            "horaHasta1"      => $datos['toHH_sender'].':'.$datos['toMM_sender'],

            "horaHasta2"      => "",

            "clienteRecogida" => $datos['codigo_cliente'],

            "codRemit"        => $datos['codigo_cliente'],

            "nomRemit"        => $datos['name_sender'],

            "nifRemit"        => $datos['nifRte'],

            "dirRecog"        => $datos['address_sender'],

            "poblRecog"       => $datos['city_sender'],

            "cpRecog"         => $cprem,

            "paisISORte"      => $datos['iso_code_remitente'],

            "codPosIntRte"    => $datos['codPosIntRte'],

            "contRecog"       => $datos['contact_sender'],

            "tlfnoRecog"      => $datos['phone_sender'],

            "oTlfnRecog"      => "",

            "emailRecog"      => $datos['email_sender'],

            "observ"          => $datos['note_collect'],

            "tipoServ"        => "",

            "codDest"         => "",

            "nomDest"         => $datos['name_receiver'],

            "nifDest"         => $datos['nifDest'],

            "dirDest"         => $datos['address_receiver'],

            "pobDest"         => $datos['city_receiver'],

            "cpDest"          => "",

            "paisDest"        => $datos['iso_code'],

            "cpiDest"         => "",

            "contacDest"      => $datos['contact_receiver'],

            "telefDest"       => $datos['phone_receiver1'],

            "emailDest"       => $datos['email_receiver'],

            "nEnvio"          => "",

            "refEnvio"        => "",

            "producto"        => $datos['selCarrier'],

            "kilos"           => $datos['kilos'],

            "bultos"          => $datos['bultos'],

            "volumen"         => $datos['volumen'],

            "alto"            => $datos['alto'],

            "largo"           => $datos['largo'],

            "ancho"           => $datos['ancho'],

            "tipoPortes"      => $datos['portes'],

            "importReembol"   => $datos['payback_val'],

            "idPtoExterno" => "",

            "valDeclMerc"     => "",

            "infTec"          => "",

            "nSerie"          => "",

            "modelo"          => "",

            "latente"         => "0"

        );



        if ($datos['iso_code'] == 'ES') {

            $data['cpDest']=$cpdest;

            $data['paisDest']=$datos['iso_code'];

            $data['cpiDest']="";

        }elseif ($datos['iso_code'] == 'PT') {

            $data['cpDest']="";

            $data['paisDest']=$datos['iso_code'];

            $data['cpiDest']=$cpdest;

        }else {

            $data['cpDest']="";

            $data['iso_code']=$datos['iso_code'];

            $data['cpiDest']=$cpdest;

        }



        $retorno = [

                'peticion' => json_encode($data),

                'url'  => $url

        ];







    return $retorno;

    }



    private function valorHideSender(){

        $hideSender     = getCustomerOptionsClave('MXPS_LABELSENDER');

        $textoAdicional = getCustomerOptionsClave('MXPS_LABELSENDER_TEXT');



        if($hideSender == 'true'){

            $retorno = [

                'hideSender' => '1',

                'textoRemiAlternativo'  => $textoAdicional

            ];

        }else{

            $retorno = [

                'hideSender' => '0',

                'textoRemiAlternativo'  => ''

            ];

        }

        return $retorno;

    }



    private function enviarPeticionEnvioRestCex($datos)

    {



        $url            = getCustomerOptionsClave('MXPS_WSURL_REST');

        $fecha          = $datos['datepicker'];

        $fechaformat    = explode('-', $fecha);



        $longitud       = 5;

        $cprem          = $datos['postcode_sender'];

        $cpdest         = $datos['postcode_receiver'];



        if ($datos['iso_code_remitente'] == 'ES') {

            $postcode_sender = rellenarCeros($cprem, $longitud);

        } else {

            $postcode_sender = $cprem;

        }



        $postcode_receiver  = '';



        $codigo_cliente= substr($datos["codigo_cliente"], 0, 5);

        $codigo_solicitante = $this->obtenerCodigoSolicitante().$codigo_cliente;


      
        $data = [

            "solicitante"   => $codigo_solicitante,

            "canalEntrada"  => "",

            "numEnvio"      => "",

            "ref"           => $datos['ref_ship'],

            "refCliente"    => $datos['ref_ship'],

            "fecha"         => $fechaformat[2].$fechaformat[1].$fechaformat[0],

            "codRte"        => $datos['codigo_cliente'],

            "nomRte"        => $datos['name_sender'],

            "nifRte"        => "",

            "dirRte"        => $datos['address_sender'],

            "pobRte"        => $datos['city_sender'],

            "codPosNacRte"  => $postcode_sender,

            "paisISORte"    => $datos['iso_code_remitente'],

            "codPosIntRte"  => "",

            "contacRte"     => $datos['contact_sender'],

            "telefRte"      => $datos['phone_sender'],

            "emailRte"      => $datos['email_sender'],

            "codDest"       => "",

            "nomDest"       => $datos['name_receiver'],

            "nifDest"       => "",

            "dirDest"       => $datos['address_receiver'],

            "pobDest"       => $datos['city_receiver'],

            "codPosNacDest" => $cpdest,

            "paisISODest"   => $datos['iso_code'],

            "codPosIntDest" => "",

            "contacDest"    => $datos['contact_receiver'],

            "telefDest"     => $datos['phone_receiver1'],

            "emailDest"     => $datos['email_receiver'],

            "contacOtrs"    => "",

            "telefOtrs"     => $datos['phone_receiver2'],

            "emailOtrs"     => "",

            "observac"      => $datos['note_deliver'],

            "numBultos"     => $datos['bultos'],

            "kilos"         => number_format(retornarPesoPedido($datos['id'], $datos['kilos']),2),

            "volumen"       => "",

            "alto"          => "",

            "largo"         => "",

            "ancho"         => "",

            "producto"      => $datos['selCarrier'], 

            "portes"        => "P",

            "reembolso"     => "",

            "entrSabado"    => "",

            "seguro"        => $datos['insured_value'],

            "numEnvioVuelta"=> "",

            "listaBultos"   => [],

           // "idPtoExterno" => $datos['codigo_oficina'],//$datos['cod_punto'],

            "origen" => "10",

            "password"      => "",

            "listaInformacionAdicional"=> []

        ];

       

        if($datos['selCarrier'] =="18"){

            $data["idPtoExterno"] = $datos['codigo_oficina'];

        }



        if ($datos['iso_code_remitente'] == 'ES') {

            $data['codPosNacRte'] = $postcode_sender;

            $data['paisISORte'] = $datos['iso_code_remitente'];

            $data['codPosIntRte'] = "";

        }elseif ($datos['iso_code_remitente'] == 'PT') {

            $data['codPosNacRte'] = "";

            $data['paisISORte'] = $datos['iso_code_remitente'];

            $data['codPosIntRte'] = $postcode_sender;

        }else {

            $data['codPosNacRte'] = "";

            $data['paisISORte'] = $datos['iso_code_remitente'];

            $data['codPosIntRte'] = $postcode_sender;

        }

        if ($datos['iso_code'] == 'ES') {

            $data['codPosNacDest'] = $cpdest;

            $data['paisISODest'] = $datos['iso_code'];

            $data['codPosIntDest'] = "";

        }elseif ($datos['iso_code'] == 'PT') {

            $data['codPosNacDest'] = "";

            $data['paisISODest'] = $datos['iso_code'];

            $data['codPosIntDest'] = $datos['postcode_receiver'];

        }else {

            $data['codPosNacDest'] = "";

            $data['paisISODest'] = $datos['iso_code'];

            $data['codPosIntDest'] = $datos['postcode_receiver'];

        }



        if (!empty($datos['payback_val'])) {

            $data['reembolso'] = strval($datos['payback_val']);

        }



        if ($datos['deliver_sat']=='true') {

            $data['entrSabado'] = 'S';

        }



       // if ($datos['entrega_oficina']=='true') {

         //   $data['codDirecDestino'] = $datos['codigo_oficina'];

       // }



        for ($i=1; $i<=$datos['bultos']; $i++) {

            $interior = new stdClass();

            $interior->alto = "";

            $interior->ancho = "";

            $interior->codBultoCli = $i;

            $interior->codUnico = "";

            $interior->descripcion = "";

            $interior->kilos = "";

            $interior->largo = "";

            $interior->observaciones = "";

            $interior->orden = $i;

            $interior->referencia = "";

            $interior->volumen = "";

            $data["listaBultos"][] = $interior;

        }



        $data["listaInformacionAdicional"][] = $this->obtenerListaAdicional($datos);



       // $data = $this->generateCityPaqData($datos, $data);



       if(!is_numeric($datos["codigo_producto"])){



        $data = $this->generateDisashopData($datos, $data);



       }else{



   

    

             

             $oficina =$this->retornarDatosOficina( $datos['id'] );

              //$outData['selCarrier']="44";

              $data['idPtoExterno']=$oficina['codigo_oficina'];

              $data['codigo_oficina']=$oficina['codigo_oficina'];

              $data['texto_oficina']=$oficina['texto_oficina'];

              

              $order = new Order($datos['id']);

              $cart = new Cart($order->id_cart);

              $productInCartFromStore = $cart->getProducts();

              $width=0.0;

              $height=0.0;

              $depth=0.0;

              foreach ($productInCartFromStore as $item){

                $width+=$item["width"] * $item["quantity"];

                $height+=$item["height"] * $item["quantity"];
   
                $depth+=$item["depth"] * $item["quantity"];

              }

            



             $dimension= $this->ConverDimensionUnits($height,$width,$depth);

      

            $data['alto']=$dimension[0]["alto"];

            $data['ancho']=$dimension[0]["ancho"];

            $data['largo']=$dimension[0]["largo"];



        

          

       }


       
        return [

            'peticion' => json_encode($data),
            
            'url'  => $url,

        ];

    }



     private function enviarPeticionMasivasRestCex($datos)

    {

        $url            = getCustomerOptionsClave('MXPS_WSURL_REST');

        $fecha          = $datos['datepicker'];

        $fechaformat    = explode('-', $fecha);



        $longitud       = 5;

        $cprem          = $datos['postcode_sender'];

        $cpdest         = $datos['postcode_receiver'];



        if ($datos['iso_code_remitente'] == 'ES') {

            $postcode_sender = rellenarCeros($cprem, $longitud);

        } else {

            $postcode_sender = $cprem;

        }



        $codigo_cliente= substr($datos["codigo_cliente"], 0, 5);

        $codigo_solicitante = $this->obtenerCodigoSolicitante().$codigo_cliente;



        $postcode_receiver  = '';



         $data = array(

            "solicitante"   => $codigo_solicitante,

            "canalEntrada"  => "",

            "numEnvio"      => "",

            "ref"           => $datos['ref_ship'],

            "refCliente"    => $datos['ref_ship'],

            "fecha"         => $fechaformat[2].$fechaformat[1].$fechaformat[0],

            "codRte"        => $datos['codigo_cliente'],

            "nomRte"        => $datos['name_sender'],

            "nifRte"        => "",

            "dirRte"        => $datos['address_sender'],

            "pobRte"        => $datos['city_sender'],

            "codPosNacRte"  => $postcode_sender,

            "paisISORte"    => $datos['iso_code_remitente'],

            "codPosIntRte"  => "",

            "contacRte"     => $datos['contact_sender'],

            "telefRte"      => $datos['phone_sender'],

            "emailRte"      => $datos['email_sender'],

            "codDest"       => "",

            "nomDest"       => $datos['name_receiver'],

            "nifDest"       => "",

            "dirDest"       => $datos['address_receiver'],

            "pobDest"       => $datos['city_receiver'],

            "codPosNacDest" => $cpdest,

            "paisISODest"   => $datos['iso_code'],

            "codPosIntDest" => "",

            "contacDest"    => $datos['contact_receiver'],

            "telefDest"     => $datos['phone_receiver1'],

            "emailDest"     => $datos['email_receiver'],

            "contacOtrs"    => "",

            "telefOtrs"     => $datos['phone_receiver2'],

            "emailOtrs"     => "",

            "observac"      => $datos['note_deliver'],

            "numBultos"     => $datos['bultos'],

            "kilos"         => number_format($datos['kilos'],2),

            "volumen"       => "",

            "alto"          => "",

            "largo"         => "",

            "ancho"         => "",

            "producto"      => $datos['selCarrier'],

            "portes"        => "P",

            "reembolso"     => "",

            "entrSabado"    => "",

            "seguro"        => $datos['insured_value'],

            "numEnvioVuelta"=> "",

            "listaBultos"   => [],

            "codDirecDestino" =>"",

            "idPtoExterno" => $datos["codigo_oficina"],

            "origen" => "10",

            "password"      => "",

            "listaInformacionAdicional"=> []

        );



        if ($datos['iso_code_remitente'] == 'ES') {

            $data['codPosNacRte'] = $postcode_sender;

            $data['paisISORte'] = $datos['iso_code_remitente'];

            $data['codPosIntRte'] = "";

        }elseif ($datos['iso_code_remitente'] == 'PT') {

            $data['codPosNacRte'] = "";

            $data['paisISORte'] = $datos['iso_code_remitente'];

            $data['codPosIntRte'] = $postcode_sender;

        }else {

            $data['codPosNacRte'] = "";

            $data['paisISORte'] = $datos['iso_code_remitente'];

            $data['codPosIntRte'] = $postcode_sender;

        }

        if ($datos['iso_code'] == 'ES') {

            $data['codPosNacDest'] = $cpdest;

            $data['paisISODest'] = $datos['iso_code'];

            $data['codPosIntDest'] = "";

        }elseif ($datos['iso_code'] == 'PT') {

            $data['codPosNacDest'] = "";

            $data['paisISODest'] = $datos['iso_code'];

            $data['codPosIntDest'] = $datos['postcode_receiver'];

        }else {

            $data['codPosNacDest'] = "";

            $data['paisISODest'] = $datos['iso_code'];

            $data['codPosIntDest'] = $datos['postcode_receiver'];

        }









        if (!empty($datos['payback_val'])) {

            $data['reembolso'] = strval($datos['payback_val']);

        }

        if ($datos['deliver_sat']=='true') {

            $data['entrSabado'] = 'S';

        }





        if ($datos['entrega_oficina']=='true') {

         //   $data['codDirecDestino'] = $datos['codigo_oficina'];

        }



        for ($i=1; $i<=$datos['bultos']; $i++) {

            $interior = new stdClass();

            $interior->alto = "";

            $interior->ancho = "";

            $interior->codBultoCli = $i;

            $interior->codUnico = "";

            $interior->descripcion = "";

            $interior->kilos = "";

            $interior->largo = "";

            $interior->observaciones = "";

            $interior->orden = $i;

            $interior->referencia = "";

            $interior->volumen = "";

            $data["listaBultos"][] = $interior;

        }



        $data["listaInformacionAdicional"][] = $this->obtenerListaAdicional($datos,true);



       // $data = $this->generateCityPaqData($datos, $data);

       $oficina =$this->retornarDatosOficina( $datos['id'] );

       //$outData['selCarrier']="44";

      // $data['idPtoExterno']=$oficina['codigo_oficina'];

       //$data['codigo_oficina']=$oficina['codigo_oficina'];

      // $data['texto_oficina']=$oficina['texto_oficina'];



      // if(!is_numeric($datos["codigo_producto"])){



        $data = $this->generateDisashopData($datos, $data);



      // }else{

    

             

         /*    $oficina =$this->retornarDatosOficina( $datos['id'] );

              //$outData['selCarrier']="44";

              $data['idPtoExterno']=$oficina['codigo_oficina'];

              $data['codigo_oficina']=$oficina['codigo_oficina'];

              $data['texto_oficina']=$oficina['texto_oficina'];

*/

             

        

      

       //}




        return [

            'peticion' => json_encode($data),

            'url' => $url

        ];

    }



    /**

     * @param $inData

     * @param $outData

     * @return mixed

     */

    private function generateCityPaqData($inData, $outData)

    {

        $order = new Order($inData['id']);

        $cart = new Cart($order->id_cart);



        if ($inData['selCarrier'] == self::CITYPAQ_IDBC && $cart) {

            $idCart = $cart->id;



            $sql = 'SELECT * FROM ' . _DB_PREFIX_ . 'cex_service_deliveryPoints WHERE id_cart = ' . $idCart;

            $cityPaqData = Db::getInstance()->getRow($sql);

        }



        if ($inData['selCarrier'] == self::CITYPAQ_IDBC && (!array_key_exists('productoType', $inData) || $inData['productoType'] == self::CITYPAQ_PRODUCT)) {

            $inData['productoType'] = self::CITYPAQ_PRODUCT;

            $inData['entrega_producto'] = 'true';



            if ($cart) {

                $inData['codigo_producto'] = $cityPaqData['cod_punto'];

                $inData['postcode_receiver'] = $cityPaqData['cp_punto'];

                $inData['text_producto'] = $cityPaqData['tipo_via_punto'] . ' ' . $cityPaqData['nombre_via_punto'] . ' ' . $cityPaqData['numero_via_punto'];

            }



        }



        if ($inData['selCarrier'] == self::CITYPAQ_IDBC && $inData['productoType'] == self::CITYPAQ_PRODUCT && $inData['entrega_producto'] == 'true') {

            $outData['producto'] = "18";

            $outData['reembolso'] = ''; 

            $outData['idPtoExterno'] = $inData ['codigo_producto'];

            //$outData['codDirecDestino'] = $inData['codigo_producto']; 



            $outData['codPosNacDest'] =  $cityPaqData['cp_punto']; 

            $outData["pobDest"] = $cityPaqData['poblacion_punto'];



            $productInCartFromStore = $cart->getProducts(true)[0];

            $sql = 'SELECT * FROM ' . _DB_PREFIX_ . "cex_service_products WHERE service_type = 'CityPaq' AND id_product = {$productInCartFromStore['id_product']}";

            $productInCartFromOurTable = Db::getInstance()->getRow($sql);



            $width  = number_format( (is_null($productInCartFromOurTable['ancho']) ?  $productInCartFromStore['width']  : $productInCartFromOurTable['ancho']), 2, '.', '');

            $height = number_format( (is_null($productInCartFromOurTable['alto']) ?  $productInCartFromStore['height']  : $productInCartFromOurTable['alto']), 2, '.', '');

            $depth  = number_format( (is_null($productInCartFromOurTable['largo']) ?  $productInCartFromStore['depth']  : $productInCartFromOurTable['largo']), 2, '.', '');



            $outData['listaBultos'][0]->ancho = $width;

            $outData['ancho'] = $width;



            $outData['listaBultos'][0]->alto = $height;

            $outData['alto'] = $height;



            $outData['listaBultos'][0]->largo = $depth;

            $outData['largo'] = $depth;



            $outData['entregaCitypaq'] = [

                'cod_homepaq' => $inData['codigo_producto'],

                'tipoVia' => $inData['text_producto'],

                'nombreVia' => $inData['text_producto'],

                'numeroVia' => $inData['text_producto'],

                'poblacion' => $cityPaqData['poblacion_punto'],

                'cp' => $cityPaqData['cp_punto']

            ];

        }



        return $outData;

    }



    /**

     * @param $inData

     * @param $outData

     * @return mixed

     */

    private function generateDisashopData($inData, $outData)

    {

        $width=0.0;

        $height=0.0;

        $depth=0.0;



        $order = new Order($inData['id']);

        $cart = new Cart($order->id_cart);

        $productInCartFromStore = $cart->getProducts(true)[0];

       $width+=$productInCartFromStore["width"] * $productInCartFromStore["quantity"] ;

       $height+=$productInCartFromStore["height"]* $productInCartFromStore["quantity"];

       $depth+=$productInCartFromStore["depth"]* $productInCartFromStore["quantity"];



       $dimension= $this->ConverDimensionUnits($height,$width,$depth);


//15 --> 0.38 --> ancho


      

       $outData['listaBultos'][0]->ancho = $dimension[0]["largo"];

       $outData['ancho'] = $dimension[0]["largo"]; //alto



       $outData['listaBultos'][0]->alto = $dimension[0]["ancho"];

       $outData['alto'] = $dimension[0]["ancho"]; //ancho



       $outData['listaBultos'][0]->largo = $dimension[0]["alto"];

       $outData['largo'] = $dimension[0]["alto"];  //largo

   



        if ($inData['selCarrier'] == "18") {



   

            if ( $inData['codigo_oficina'] != '' ) {

           

                $oficina = $inData['codigo_oficina'];

            

            } else {

             

              /* $oficina =$this->retornarDatosOficina( $inData['id'] );

                $outData['selCarrier']="44";

                $outData['idPtoExterno']=$oficina['codigo_oficina'];

                $outData['codigo_oficina']=$oficina['codigo_oficina'];

                $outData['texto_oficina']=$oficina['texto_oficina'];

                $updateDeliveryPoint = true;*/

            }





            $sql = 'SELECT * FROM ' . _DB_PREFIX_ . 'cex_service_deliveryPoints WHERE id_cart = ' . $order->id_cart;

            $disashopData = Db::getInstance()->getRow($sql);



            if($disashopData==false){

               

               $valor= $this->obtenerOficinaByOrden($inData['id']);

               $outData['idPtoExterno']=$valor["codigo_oficina"];

               $outData['dirDest']=$valor["texto_oficina"];

              

            }else{

           

        

            $direccion_punto =  $disashopData['tipo_via_punto'] . ' ' . $disashopData['nombre_via_punto'] . ' ' . $disashopData['numero_via_punto'];

            $outData['producto'] = "18"; 



            $outData['dirDest'] = $direccion_punto; 

            $outData['codPosNacDest'] =  $disashopData['cp_punto']; 

            $outData["pobDest"] = $disashopData['poblacion_punto']; 

            $outData['idPtoExterno']=$disashopData['cod_punto'];

            $outData['puntoEntrega'] = [

                "idProveedor" => "4",

                "puntoConveniencia" => [

                    "idPuntoConveniencia" => $disashopData['cod_punto'],

                    "nombrePuntoConveniencia" => $disashopData['nombre_punto'],

                    "direccionPuntoConveniencia" => $direccion_punto,

                    "codigoPostalPuntoConveniencia" => $disashopData['cp_punto'],

                    "ciudadPuntoConveniencia" => $disashopData['poblacion_punto']

                ]

            ];





        

        

        }

    }

   





        return $outData;

    }



    public function obtenerListaAdicional($datos, $esMasiva=false){

        $fecha              = $datos['datepicker'];

        $fechaformat        = explode('-', $fecha);

        $lista              = new stdClass();

        $valorHideSender    = $this->valorHideSender();

        $packingList        = "";



        if($esMasiva==true){

            $lista->tipoEtiqueta = '';

            $lista->posicionEtiqueta = '';

            $lista->hideSender = $valorHideSender['hideSender'];

            $lista->codificacionUnicaB64 = "1";

            $lista->logoCliente = codificarLogo();

            $lista->idioma=$this->obtenerIdioma($datos);

            $lista->textoRemiAlternativo = $valorHideSender['textoRemiAlternativo'];

            $lista->etiquetaPDF =  "N";

            $lista->creaRecogida = 'N';





        }else{

            switch ($datos['tipoEtiqueta']) {

            

                case '1':

                $lista->tipoEtiqueta = "3";

                $lista->posicionEtiqueta = $this->obtenerPosicionEtiqueta($datos['posicionEtiqueta']);

                break;

            

                case '2':

                $lista->tipoEtiqueta = "4";

                $lista->posicionEtiqueta = $this->obtenerPosicionEtiqueta($datos['posicionEtiqueta']);

                break;

            

                case '3':

                $packingList = retornarNombresProductos($datos['id']);

                $lista->tipoEtiqueta = "5";

                break;



                default:

                $lista->tipoEtiqueta = "5";

                break;

            }



            $lista->hideSender = $valorHideSender['hideSender'];

            $lista->codificacionUnicaB64 = "1";

            $lista->logoCliente = codificarLogo();

            $lista->idioma= $this->obtenerIdioma($datos);

            $lista->textoRemiAlternativo = $valorHideSender['textoRemiAlternativo'];

            $lista->etiquetaPDF =  "";

            $lista->packingList = $packingList;



            if(strcmp('true', $datos['grabar_recogida'])==0){

                $lista->creaRecogida = 'S';

                $lista->fechaRecogida = $fechaformat[2].$fechaformat[1].$fechaformat[0];

                $lista->horaDesdeRecogida = $datos['fromHH_sender'].':'.$datos['fromMM_sender'];

                $lista->horaHastaRecogida = $datos['toHH_sender'].':'.$datos['toMM_sender'];

                $lista->referenciaRecogida = $datos['id'];

            }else{

                $lista->creaRecogida  = 'N';

            }

        }

        if(!empty($datos['at_portugal'])){

            $lista->codigoAT = $datos['at_portugal'];

        }

        return $lista;

    }



    public function obtenerIdioma($datos){

        $idiomaContexto = '';



        if (array_key_exists('idiomaContexto', $datos))

            $idiomaContexto = $datos['idiomaContexto'];



        if(strcmp($idiomaContexto, 'pt')==0)

            return 'PT';

        if(strcmp($idiomaContexto, 'en')==0)

            return 'EN';

        if(strcmp($idiomaContexto, 'ca')==0)

            return 'CA';



        return 'ES';

    }





    public function obtenerPosicionEtiqueta($posicionEtiqueta){

        switch ($posicionEtiqueta) {

            case '1':

                return '0';

                break;

            case '2':

                return '1';

                break;

            case '3':

                return '2';

                break;



            default:

                return '0';

                break;

        }



    }



    public function obtenerTipoEtiqueta($tipoEtiqueta){

        switch ($tipoEtiqueta) {

            

                case '1':

                return "3";

                break;

            

                case '2':

                return "4";

                break;

            

                case '3':

                default:

                return "5";

                break;

        }

    }



    public function enviarPeticionValidacion()

    {

        $url            = getCustomerOptionsClave('MXPS_WSURL_REST');

        $data = array(

            "solicitante"   => "",

            "numEnvio"      => "",

            "ref"           => "",

            "refCliente"    => "",

            "fecha"         => "",

            "codRte"        => "",

            "nomRte"        => "",

            "nifRte"        => "",

            "dirRte"        => "",

            "pobRte"        => "",

            "codPosNacRte"  => "",

            "paisISORte"    => "",

            "codPosIntRte"  => "",

            "contacRte"     => "",

            "telefRte"      => "",

            "emailRte"      => "",

            "codDest"       => "",

            "nomDest"       => "",

            "nifDest"       => "",

            "dirDest"       => "",

            "pobDest"       => "",

            "codPosNacDest" => "",

            "paisISODest"   => "",

            "codPosIntDest" => "",

            "contacDest"    => "",

            "telefDest"     => "",

            "emailDest"     => "",

            "contacOtrs"    => "",

            "telefOtrs"     => "",

            "emailOtrs"     => "",

            "observac"      => "",

            "numBultos"     => "",

            "kilos"         => "",

            "volumen"       => "",

            "alto"          => "",

            "largo"         => "",

            "ancho"         => "",

            "producto"      => "",

            "portes"        => "",

            "reembolso"     => "",

            "entrSabado"    => "",

            "seguro"        => "",

            "numEnvioVuelta"=> "",

            "listaBultos"   => [],

            "codDirecDestino" =>"",

            "password"      => "",

            "listaInformacionAdicional"=> []

        );
        



        $interior = new stdClass();

            $interior->alto = "";

            $interior->ancho = "";

            $interior->codBultoCli = "";

            $interior->codUnico = "";

            $interior->descripcion = "";

            $interior->kilos = "";

            $interior->largo = "";

            $interior->observaciones = "";

            $interior->orden = "";

            $interior->referencia = "";

            $interior->volumen = "";

        $data["listaBultos"][] = $interior;



        $lista = new stdClass();

            $lista->tipoEtiqueta = "";

            $lista->etiquetaPDF =  "";

            $lista->posicionEtiqueta = "";

            $lista->hideSender = "";

            $lista->logoCliente = "";

            $lista->codificacionUnicaB64 = "";

            $lista->textoRemiAlternativo ="";

            $lista->idioma ="";

            $lista->creaRecogida = "";

            $lista->fechaRecogida = "";

            $lista->horaDesdeRecogida = "";

            $lista->horaHastaRecogida = "";

            $lista->referenciaRecogida ="";

        $data["listaInformacionAdicional"][] = $lista;







        $ret = [

            'peticion' => json_encode($data),

            'url'  => $url,

        ];



        return $ret;



    }



    public function procesarCurl($peticion, $usuario = null, $pass = null)

    {

        $credenciales = null;

        $body = null;

        $status_code = null;

        $status_msg = null;



        if(!$usuario && !$pass)

            $credenciales = $this->getUserCredentials();

        else{

            $credenciales =  array();

            $credenciales['usuario'] = $usuario;

            $credenciales['password'] = $pass;

        }

         $url= $peticion['url'];

         $rest=$peticion['peticion'];



        $ch         = curl_init();

        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $rest);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

        curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'].":".$credenciales['password']);

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_HTTPHEADER, array(

            'Content-Type: application/json',

            'Content-Length: ' . Tools::strlen($rest),

        ));



        $output         = curl_exec($ch);

        $error          = curl_error($ch);

        $status_code    = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info           = curl_getinfo($ch);

        $codigo_error   = curl_errno($ch);

        curl_close($ch);



        $retorno = [

                'body' => $output,

                'status_code' => $status_code,

                'status_msg' => $this->getHttpStatusMessage($status_code)

        ];

        return $retorno;

    }

    public function procesarCurlCron($peticion, $usuario = null, $pass = null)

    {

        $credenciales = null;

        $body = null;

        $status_code = null;

        $status_msg = null;



        if(!$usuario && !$pass)

            $credenciales = $this->getUserCredentials();

        else{

            $credenciales =  array();

            $credenciales['usuario'] = $usuario;

            $credenciales['password'] = $pass;

        }

         $url= $peticion['url'];

         $rest=$peticion['peticion'];



        $ch         = curl_init();

        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $rest);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

        curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'].":".$credenciales['password']);

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_HTTPHEADER, array(

            'Content-Type: application/json',

            'Content-Length: ' . Tools::strlen($rest),

        ));



        $output         = curl_exec($ch);

        $error          = curl_error($ch);

        $status_code    = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info           = curl_getinfo($ch);

        $codigo_error   = curl_errno($ch);

        curl_close($ch);



        return $output;

    }



    public function getHttpStatusMessage($status_code){

        switch ($status_code) {

            case '200':

                return 'OK';

                break;

            case '400':

                return 'Bad Request';

                break;

            case '401':

                return 'UnAuthorized';

                break;

            case '404':

                return 'Not Found';

                break;

            case '500':

                return 'Internal Web Service Error';

                break;

            default:

                return 'Web Service Error';

                break;

        }



    }



    public function procesarCurlRecogida($peticion, $usuario = null, $pass = null){



        $credenciales   = $this->getUserCredentials();

        if (!empty($usuario) || !empty($pass)) {

            $credenciales['usuario']    = $usuario;

            $credenciales['password']   = $pass;

        }

        $url= $peticion['url'];

        $rest=$peticion['peticion'];

        $user=$credenciales['usuario'];

        $pass=$credenciales['password'];





       $header = array(   "Charset=\"utf-8\"",

        "Accept:  application/json",

        "Cache-Control: no-cache",

        "Pragma: no-cache",

        "Content-Type: application/json",

        "Content-length:".Tools::strlen($peticion['peticion'])

        );



        $ch = curl_init();



        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $rest);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

        curl_setopt($ch, CURLOPT_USERPWD,"$user:$pass");

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, false);

        curl_setopt($ch, CURLOPT_USERAGENT, "Mozilla/5.0 (Windows NT 6.1; WOW64; rv:21.0) Gecko/20100101 Firefox/21.0)");

        curl_setopt($ch, CURLOPT_POST, true);

        curl_setopt($ch, CURLOPT_SSLVERSION, CURL_SSLVERSION_TLSv1_2);

        curl_setopt($ch, CURLOPT_PROTOCOLS, CURLPROTO_HTTP | CURLPROTO_HTTPS);

        curl_setopt($ch, CURLOPT_BINARYTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPHEADER, $header);





        $output         = curl_exec($ch);

        $error          = curl_error($ch);

        $status_code    = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info           = curl_getinfo($ch);

        $codigo_error   = curl_errno($ch);



        curl_close($ch);



        return $output;



    }



    public function procesarCurlValidacion($peticion, $usuario = null, $pass = null)

    {

        $credenciales = null;



        if (!$usuario && !$pass)

            $credenciales = $this->getUserCredentials();

        else {

            $credenciales = array();

            $credenciales['usuario'] = $usuario;

            $credenciales['password'] = $pass;

        }



        $url = $peticion['url'];

        $rest = $peticion['peticion'];



        $ch = curl_init();

        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $rest);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

        curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'] . ":" . $credenciales['password']);

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_HTTPHEADER, [

            'Content-Type: application/json',

            'Content-Length: ' . Tools::strlen($rest)

        ]);



        $output = curl_exec($ch);

        $error = curl_error($ch);

        $status_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info = curl_getinfo($ch);

        $codigo_error = curl_errno($ch);

        curl_close($ch);



        $ret = ['output' => $output, 'status' => $status_code,];



        return $ret;

    }



    public function procesarCurlOficinaRest()

    {

        $credenciales = $this->getUserCredentials();

        $data = ["cod_postal" => trim(Tools::getValue("cod_postal"))];

        $data_json = json_encode($data);

        $url = getCustomerOptionsClave('MXPS_APIRESTOFI');



        $ch = curl_init();

        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $data_json);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

        curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'] . ":" . $credenciales['password']);

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_HTTPHEADER, [

            'Content-Type: application/json',

            'Content-Length: ' . Tools::strlen($data_json)

        ]);



        $result = curl_exec($ch);

        $status_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info = curl_getinfo($ch);

        curl_close($ch);



        if (empty($result)) {

            echo '';

        } else {

            $retorno = json_decode($result);

            $oficinas = $retorno->oficinas;

            $newOficinas = array_filter($oficinas, function($oficina) {

                return $oficina->admiteEntregaOficina === 'Si';

            });



            echo json_encode($newOficinas);

        }



        exit;

    }



    public function searchProductoRest()

    {

  

        $id_cart= trim(Tools::getValue("id_cart"));

        $postCode = trim(Tools::getValue("cod_postal"));

        $productType = trim(Tools::getValue("productType"));


//Se recoge del buscador de pudos del Admin
        $pais= trim(Tools::getValue("pais"));


        $alto = floatval(Tools::getValue("alto"));

        $largo = floatval(Tools::getValue("largo"));

        $ancho = floatval(Tools::getValue("ancho"));

        $peso= floatval(Tools::getValue("peso"));

      



        switch ($productType) {



            case self::EOF_PRODUCT:

                break;



            case self::CITYPAQ_PRODUCT:

               // $content = $this->getAvailableCityPaqRest($postCode);

               $content = $this->getAvailableDisashopRest($postCode,$alto,$largo,$ancho, $peso,$id_cart,$pais);

                break;



            case self::DISASHOP_PRODUCT:
                
                $content = $this->getAvailableDisashopRest($postCode,$alto,$largo,$ancho, $peso,$id_cart,$pais);
                
                break;

            

            case self::PTOCONV_PRODUCT:

                $content = $this->getAvailableDisashopRest($postCode,$alto,$largo,$ancho, $peso,$id_cart,$pais);

                break;    



            case self::MONDIAL_PRODUCT:

                break;





        }


        echo json_encode($content);

        exit;

    }



    /**

     * @param $postalCode

     * @return string[]

     * @throws Exception

     */

    private function getAvailableCityPaqRest($postalCode)

    {

        header('Content-Type:application/json');

        $url = getCustomerOptionsClave('MXPS_WSURLCTP');

        $response = [

            'content' => '',

            'message' => ''

        ];



        $request = '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ejb="http://ejb.mauo.correos.es">

                       <soapenv:Header/>

                       <soapenv:Body>

                          <ejb:homePaqConsultaCP1>

                             <ejb:codigoPostal>%value%</ejb:codigoPostal>

                          </ejb:homePaqConsultaCP1>

                       </soapenv:Body>

                    </soapenv:Envelope>';

        $requestXML = str_replace('%value%', $postalCode, $request);



        $ch             = curl_init();

        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $requestXML);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_HTTPHEADER, [

            "Content-Type: text/xml",

            "Content-Length: " . strlen($requestXML)

        ]);



        $result         = curl_exec($ch);

        $status_code    = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info           = curl_getinfo($ch);



        if ($status_code !== 200)

            $response['message'] = "Error: " . curl_error($ch);



        curl_close($ch);



        $response['content'] = $this->parseCityPaqOfficeResponse($result);



        return $response;

    }



    /**

     * @param $postalCode

     * @return string[]

     */

    // Variables para las peticiones:



    private function getAvailableDisashopRest($postalCode, $alto,$largo,$ancho, $peso,$id_cart,$pais)

    {
        $cuentaCaracter=strlen($postalCode);
        

       $dimension= $this->ConverDimensionUnits($alto,$ancho,$largo);

       $tabla= _DB_PREFIX_ . "configuration";

        $sql = "SELECT value FROM ". $tabla ." WHERE name = 'PS_WEIGHT_UNIT'" ;

        $peso_unit = Db::getInstance()->getvalue($sql);

       

        switch ($peso_unit){

            case "kg":
                //no hacemos nada ya que se recoge en Kg
                $pesoconv=$peso;
            break;
            case "g":
                $pesoconv= $peso / 1000;
            break;
            case "lbs":
               $pesoconv=$peso / 2.205;
            break;
            case "oz":
               $pesoconv= $peso / 35.274;

            break;

        }

       if($pais == ""){

      

       $tablec       = _DB_PREFIX_.'cart';
       $tablea        = _DB_PREFIX_.'address';
       $tablep       = _DB_PREFIX_.'country';

       $sql=" SELECT p.iso_code FROM $tablec c,$tablea a,$tablep p WHERE  c.id_address_delivery=a.id_address
       and a.id_country=p.id_country and c.id_cart='$id_cart'";

       $pais     = Db::getInstance()->getValue($sql);

    }

   
    if(($cuentaCaracter == 5) || ($cuentaCaracter == 4) && ($pais=="ES")) {
        if(($cuentaCaracter == 4)){
            $postalCode="0". $postalCode;
        }
        $pais="ES";

    }else{
     
        if(($cuentaCaracter = 4) || ($cuentaCaracter > 5) && ($pais=="PT")){
            $postalCode=substr("$postalCode", 0, 4);
            $pais="PT";
           
       
        }
    }

   
 

        header('Content-Type:application/json');

       // $url = getCustomerOptionsClave('MXPS_WSURLDISA');

       $url="https://www.cexpr.es/wspsc/apiRestInterfacePuntosEntrega/json/consultPudo";

        $credenciales = $this->getUserCredentials();



        $response = [

            'content' => '',

            'message' => ''

        ];



		$data_json = json_encode( [

            "Expedicion" => "", 

            "cpOrigen" => "", 

            "latitudOrigen" => "", 

            "longitudOrigen" => "", 

            "isoPaisOrigen" => "", 

            "cpDest" => "$postalCode",      

            "latitudDest" => "", 

            "longitudDest" => "", 

            "isoPaisDest" => "$pais", 

            "idCliente" => "555559999", 

            "idProducto" => "63", 

            "importeReembolso" =>"0", 

            "valorMercancia" =>"0", 

            "valorAsegurado" =>"0", 

            "nroBultos" => "1", //quantity

            "pod" =>"", 

            "entregaSabado" => "0", 

            "portes" => "P", 

            "largo" => $dimension[0]["largo"], //$largo

            "ancho" => $dimension[0]["ancho"], //$ancho

            "alto" => $dimension[0]["alto"], //$alto

            "peso" => number_format($pesoconv, 3, '.', ','), //$peso

            "volumen" => "1", 

            "servicioEntrega" => "", 

            "servicioRecogida" => ""    

    ] );

        //var_dump("ssa". $data_json);

        $ch = curl_init();

        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $data_json);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

        curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'] . ":" . $credenciales['password']);

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_HTTPHEADER, [

            'Content-Type: application/json',

            'Content-Length: ' . Tools::strlen($data_json)

        ]);



        $curlResult         = curl_exec($ch);



        $status_code    = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info           = curl_getinfo($ch);



        if ($status_code !== 200)

            $response['message'] = "Error: " . curl_error($ch);



        curl_close($ch);



        $curlResult = json_decode($curlResult, true);



        $result = $curlResult['ptoConv'];



        $response['ptoConv'] = $result;


        
        return $response;

    }



    /**

     * @param $soap_response

     * @return array

     * @throws Exception

     */

    private function parseCityPaqOfficeResponse($soap_response) {

        $DOM = new DOMDocument('1.0', 'utf-8');

        $DOM->loadXML($soap_response);

        $parsedData = [];



        $homepaqList = $DOM->getElementsByTagName('homePaq');



        foreach ($homepaqList as $homepaq) {

            $properties = [];



            foreach ($homepaq->childNodes as $node) {



                if ($node->nodeType == XML_ELEMENT_NODE)

                    $properties[$node->nodeName] = $node->nodeValue;



            }



            $parsedData[] = $properties;

        }



        $preoperativeCode = 1;

        $enabledCode = 2;



        $filteredByCode = array_filter($parsedData, function ($element) use ($enabledCode) {

            return $element['cod_estado'] == $enabledCode;

        });



        return [

            'TAP' => $filteredByCode,

        ];

    }



    public function procesarPeticionRecogidaRestCex($rest, $retorno, $id_orden, $type, $numcollect)

    {

            $fecha                      = date("Y-m-d H:i:s");

            $nombreTabla                = "cex_history";

            $retornoObj                 = json_decode($retorno,true);



            if (empty($retorno)) {

            $historyEnv = array(

                'type'                  =>$type ,

                'mensajeRetorno'        =>'RECError [WS] conection',

                'codigoRetorno'         =>'',

                'numShip'               =>'',

                'numCollect'            =>$numcollect,

                'id_order'              =>$id_orden,

                'resultado'             =>'0',

                'envioWS'               =>$rest,

                'respuestaWS'           =>$retorno,

                'fecha'                 =>$fecha,

            );

            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

            if(!$result){

               Db::getInstance()->insert($nombreTabla, $historyEnv,true);

            }



            $retorno = [

                'numCollect'        => $numcollect,

                'mensajeRetorno'    => 'RECError [WS] conection',

                'numShip'           => '',

                'resultado'         => '0',

                'id_order'          => $id_orden,



                ];

            return $retorno;

        }else {



            $mensajeRetorno     = $retornoObj['mensajeError'];

            $codigoRetorno      = $retornoObj['codigoError'];

            $datosResultado     = $retornoObj['numRecogida'];

            $listaBultos        = $retornoObj['listaBultos'];

            unset($retornoObj['etiqueta']);



            $retornoAux = json_encode($retornoObj);



            $historyEnv = array(

                'id_order'              =>$id_orden,

                'type'                  =>$type,

                'numcollect'            =>$numcollect,

                'numShip'               =>$datosResultado,

                'resultado'             =>'1',

                'mensajeRetorno'        =>$mensajeRetorno,

                'codigoRetorno'         =>$codigoRetorno,

                'envioWS'               =>$rest,

                'respuestaWS'           =>$retornoAux,

                'fecha'                 =>$fecha

            );



            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

            if(!$result){

               Db::getInstance()->insert($nombreTabla, $historyEnv,true);

            }



            $retorno = [

                'id_order'          => $id_orden,

                'numCollect'        => $numcollect,

                'mensajeRetorno'    => $mensajeRetorno,

                'numShip'           => $datosResultado,

                'resultado'         => '1'

            ];



            return $retorno;

        }

    }



    private function guardarRecogidaRestHistorico($rest, $retorno, $id_orden, $numcollect){

            $fecha                      = date("Y-m-d H:i:s");

            $nombreTabla                = "cex_history";

            $retornoObj                 = json_decode($retorno,true);



            if (empty($retorno)) {

            $historyEnv = array(

                'type'                  => 'Recogida',

                'mensajeRetorno'        =>'RECError [WS] conection',

                'codigoRetorno'         =>'',

                'numShip'               =>'',

                'numCollect'            =>$numcollect,

                'id_order'              =>$id_orden,

                'resultado'             =>'0',

                'envioWS'               =>$rest,

                'respuestaWS'           =>$retorno,

                'fecha'                 =>$fecha,

            );



            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

            if(!$result){

               Db::getInstance()->insert($nombreTabla, $historyEnv,true);

            }

        }else {



            $mensajeRetorno     = $retornoObj['mensajeRetorno'];

            $codigoRetorno      = $retornoObj['codigoRetorno'];

            $datosResultado     = $retornoObj['numRecogida'];

            $listaBultos        = $retornoObj['listaBultos'];

            $fechaRecogidaRet   = $retornoObj['fechaRecogida'];

            $fechaRecogida      = DateTime::createFromFormat('dmY', $fechaRecogidaRet);

            $fechaRecogida      = $fechaRecogida->format("Y-m-d");

            $horaRecogidaDesde  = $retornoObj['horaRecogidaDesde'];

            $horaRecogidaHasta  = $retornoObj['horaRecogidaHasta'];

            unset($retornoObj['etiqueta']);



            $retornoAux = json_encode($retornoObj);



            $historyEnv = array(

                'id_order'              =>$id_orden,

                'type'                  =>'Recogida',

                'numcollect'            =>$numcollect,

                'numShip'               =>$datosResultado,

                'resultado'             =>'1',

                'mensajeRetorno'        =>$mensajeRetorno,

                'codigoRetorno'         =>$codigoRetorno,

                'envioWS'               =>$rest,

                'respuestaWS'           =>$retornoAux,

                'fecha'                 =>$fecha,

                'fecha_recogida'        =>$fechaRecogida,

                'hora_recogida_hasta'   =>$horaRecogidaHasta,

                'hora_recogida_desde'   =>$horaRecogidaDesde,

            );



            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

            if(!$result){

               Db::getInstance()->insert($nombreTabla, $historyEnv,true);

            }

        }



    }



    private function procesarPeticionEnvioRestCex($rest, $retorno, $id_orden, $type, $numcollect)

    {

        $fecha                      = date("Y-m-d H:i:s");

        $nombreTabla                = "cex_history";

        $retornoObj                 = json_decode($retorno['body'],true);

        $restObj                    = json_decode($rest,true);

        $listaInfoAdicionalArray    = $restObj['listaInformacionAdicional'];



        $listaInfoAdicionalArray[0]['logoCliente'] = "";

        $restObj['listaInformacionAdicional'] = $listaInfoAdicionalArray;

        $restString = json_encode($restObj);



        $erroresHttp = $this->cex_errores_http($retorno);

        if ($erroresHttp['flag']== true) {

            $historyEnv = array(

                'type'                  =>$type ,

                'mensajeRetorno'        =>$erroresHttp['mensajeRetorno'],

                'codigoRetorno'         =>'',

                'numShip'               =>'',

                'numCollect'            =>$numcollect,

                'id_order'              =>$id_orden,

                'resultado'             =>'0',

                'envioWS'               =>$restString,

                'respuestaWS'           =>$retorno['body'],

                'fecha'                 =>$fecha,

            );



            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

            if(!$result){

               Db::getInstance()->insert($nombreTabla, $historyEnv,true);

            }



            $ret = [

                'numCollect'        => $numcollect,

                'mensajeRetorno'    => $erroresHttp['mensajeRetorno'],

                'numShip'           => '',

                'resultado'         => '0',

                'id_order'          => $id_orden,

            ];

            return $ret;



        }else {

            if(strcmp($retornoObj['codigoRetorno'], '0')!=0){

                $mensajeRetorno     = $retornoObj['mensajeRetorno'];

                $codigoRetorno      = $retornoObj['codigoRetorno'];

                $historyEnv = array(

                    'type'                  =>$type ,

                    'mensajeRetorno'        =>$mensajeRetorno,

                    'codigoRetorno'         =>$codigoRetorno,

                    'numShip'               =>'',

                    'numCollect'            =>$numcollect,

                    'id_order'              =>$id_orden,

                    'resultado'             =>'0',

                    'envioWS'               =>$restString,

                    'respuestaWS'           =>$retorno['body'],

                    'fecha'                 =>$fecha,

                );

                

                $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

                if(!$result){

                   Db::getInstance()->insert($nombreTabla, $historyEnv,true);

                }



                $ret = [

                    'numCollect'        => $numcollect,

                    'mensajeRetorno'    => $mensajeRetorno,

                    'numShip'           => '',

                    'resultado'         => '0',

                    'id_order'          => $id_orden,



                ];

                return $ret;

            }else{

                $mensajeRetorno     = $retornoObj['mensajeRetorno'];

                $codigoRetorno      = $retornoObj['codigoRetorno'];

                $datosResultado     = $retornoObj['datosResultado'];



                $listaBultos        = $retornoObj['listaBultos'];

                $etiqueta           = $retornoObj['etiqueta'][0]['etiqueta1'];

                $numRecogida        = $retornoObj['numRecogida'];

                unset($retornoObj['etiqueta']);
          
                $retornoAux = json_encode($retornoObj);

                $producto_ws = (int)$retornoObj["producto"];



                $historyEnv = array(

                    'id_order'              =>$id_orden,

                    'type'                  =>$type,

                    'numcollect'            =>$numcollect,

                    'numShip'               =>$datosResultado,

                    'resultado'             =>'1',

                    'mensajeRetorno'        =>$mensajeRetorno,

                    'codigoRetorno'         =>$codigoRetorno,

                    'envioWS'               =>$restString,

                    'respuestaWS'           =>$retornoAux,

                    'fecha'                 =>$fecha,

                    'fecha_recogida'        =>null,

                    'hora_recogida_desde'   =>null,

                    'hora_recogida_hasta'   =>null,

                    'id_bc_ws'              =>$producto_ws,

                    'mode_ship_name_ws'     =>$this->modeShipNameByIdBc($producto_ws)

                );
              //  var_dump("Pataa2 " .$historyEnv);
                

                $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

                if(!$result){

                   Db::getInstance()->insert($nombreTabla, $historyEnv,true);

                }



                $order                  = new Order($id_orden);

                cexSetWsShippingNumber($datosResultado, $order->id);



                foreach ($listaBultos as $bulto) {

                    $nombreTabla2 = "cex_envios_bultos";

                    $envio_bultos = array(

                        'id_order'              =>$id_orden,

                        'numCollect'            =>$numcollect,

                        'numShip'               =>$datosResultado,

                        'codUnicoBulto'         =>$bulto['codUnico'],

                        'id_bulto'              =>$bulto['orden'],

                        'fecha'                 =>$fecha

                    );



                    $result = Db::getInstance()->insert($nombreTabla2, $envio_bultos);

                    if(!$result){

                        Db::getInstance()->insert($nombreTabla2, $envio_bultos,true);

                    }

                }

                if(strcmp($restObj['listaInformacionAdicional'][0]['creaRecogida'], 'S') == 0){

                    $this->guardarRecogidaRestHistorico($restString, $retornoAux, $id_orden, $numcollect);

                    $ret = [

                        'id_order'          => $id_orden,

                        'numCollect'        => $numcollect,

                        'mensajeRetorno'    => $mensajeRetorno,

                        'numShip'           => $datosResultado,

                        'resultado'         => '1',

                        'etiqueta'          => $etiqueta,

                        'codigoRetorno'    =>  $codigoRetorno,

                        'numRecogida'       => $numRecogida

                    ];

                }

                else{

                    $ret = [

                        'id_order'          => $id_orden,

                        'numCollect'        => $numcollect,

                        'mensajeRetorno'    => $mensajeRetorno,

                        'numShip'           => $datosResultado,

                        'resultado'         => '1',

                        'etiqueta'          => $etiqueta,

                        'codigoRetorno'    =>  $codigoRetorno,

                        'numRecogida'       => 'Automatico'

                    ];
                    
                }


            
                return $ret;

            }

        }

    }



    function cex_errores_http($retorno){

    $ret            = [];

    $flag           = false;

    $mensajeRetorno = "";

    if(empty($retorno['body'])){

        $flag = true;

        $mensajeRetorno = $this->l('Petición sin respuesta');

    }else{

        switch($retorno['status_code']){

            case 404:

            case 500:

            case 401:

            case 400:

            case 503:

            case 408:

                $flag = true;

                $mensajeRetorno = $this->l("Error HTTP-> ".$retorno['status_code']." Mensaje de Error-> ".$retorno['status_msg']);

            break;



        }

    }



    $ret = array(

        'flag' => $flag,

        'mensajeRetorno' => $mensajeRetorno

    );

    return $ret;

}



    public function deleteMultipleSavedShip($ordenes){

        foreach($ordenes as $orden){

            $this->borrarOrdenByNumCollect($orden);

        }

    }



    public function modeShipNameByIdBc($id_bc){





        $table        = _DB_PREFIX_.'cex_savedmodeships';

        $sql          = "SELECT DISTINCT name FROM $table WHERE id_bc = '".$id_bc."'";

        $results      = Db::getInstance()->getRow($sql);



       

        return $results['name'];

    }



    public function devolverFechaRecogida($fecha){

        $dd=substr($fecha, 0,2);

        $mm=substr($fecha, 2,2);

        $aa=substr($fecha, 4);

        $fechaRecogida=$dd."-".$mm."-".$aa;

        return $fechaRecogida;

    }



    public function procesarPeticionValidacion($retorno)

    {

        $validacion = false;

        $msg        = 'Credenciales NO guardadas';

        switch($retorno['status']){

            case "404":

            case "0":

                $mensaje = array(

                    'title'     =>  'Error Validar Credenciales 1',

                    'mensaje'   =>  '',

                    'type'    =>  'error'

                    );

                $validacion = false;

                break;

            case "401":

                $mensaje = array(

                    'title'     =>  'Error Validar Credenciales 2',

                    'mensaje'   =>  '',

                    'type'    =>  'error'

                    );

                $validacion = false;

                break;

            case "200":

                $mensaje = array(

                    'title'     =>  'Credenciales correctas',

                    'mensaje'   =>  '',

                    'type'    =>  'success'

                    );

                $msg        = 'Credenciales guardadas';

                $validacion = true;

                break;

            default:

                $mensaje = array(

                    'title'     =>  'Error Validar Credenciales 1',

                    'mensaje'   =>  '',

                    'type'    =>  'error'

                    );

                $validacion = false;

                break;



        }

        guardarHistorico('Login', $msg, '0', '', '', -1, '0', '', $retorno['output'], date("Y-m-d H:i:s"));

        $retorno  = array(

            'mensaje'       => $mensaje,

            'validacion'    => $validacion

        );





       return $retorno;

    }



    public function getSavedSender($idSender)

    {

        $table1             = _DB_PREFIX_.'cex_savedsenders';

        $table2             = _DB_PREFIX_.'cex_customer_codes';

        $sql                = "SELECT * 

                                FROM $table1 sa left join $table2 cu

                                ON sa.id_customer_code = cu.id

                                WHERE sa.id_sender =".(int)$idSender."";

        $results            = Db::getInstance()->getRow($sql);



        return $results;

    }



    public function validarCredenciales()

    {

        $usuario            = Tools::getValue('user');

        $pass               = Tools::getValue('pass');

        $rest               = $this->enviarPeticionValidacion();

        $retorno            = $this->procesarCurlValidacion($rest, $usuario, $pass);

        $respuesta_tracking = $this->procesarPeticionValidacion($retorno);



        echo json_encode($respuesta_tracking);

    }



    public function enviarPeticionTrackingCex($ordenes)

    {



        $url            = getCustomerOptionsClave('MXPS_WSURLSEG_REST');

        $codigo_cliente = substr($ordenes[0]['codigo_cliente'], 0,5);



        $rest_request = array(

                "codigoCliente"     => $codigo_cliente,

                "nEnvios"           => [],

                "idioma"            => "ES"

            );



        $lista = array();

        foreach ($ordenes as $orden) {

            $numship = $orden['numship'];

            if($numship != ""){

                array_push($lista, $numship);

            }

        }



        $rest_request['nEnvios'] = $lista;



        $retorno        = array(

                            'peticion' => json_encode($rest_request),

                            'url'  => $url

                        );



        return $retorno;

    }



    public function obtenerOrdenByNumCollect($numcollect ){

        $table         = _DB_PREFIX_.'cex_savedships';

        $sql           = "SELECT * FROM $table WHERE numcollect = '".pSQL($numcollect)."'";

        $result        = Db::getInstance()->ExecuteS($sql);

        return $result;

    }



    public function obtenerOrdenRecogidaByNumCollect($numcollect ){

        $table         = _DB_PREFIX_.'cex_savedships';

        $sql           = "SELECT * FROM $table WHERE type='Recogida' AND numcollect = '".pSQL($numcollect)."'";

        $result        = Db::getInstance()->ExecuteS($sql);

        return $result;

    }





    public function borrarOrdenByNumCollect($numcollect){

        $table              = _DB_PREFIX_.'cex_savedships';

        $sql    = "UPDATE $table 

                    SET deleted_at = NOW() 

                    WHERE numcollect = '".pSQL($numcollect)."'";

        Db::getInstance()->Execute($sql);



        $nombreTabla        = _DB_PREFIX_.'cex_envios_bultos';

        $sql                = "UPDATE $nombreTabla 

                                SET deleted_at = NOW() 

                                WHERE  numcollect = '".pSQL($numcollect)."'";

        Db::getInstance()->Execute($sql);

    }



    public function obtenerCuantasOrdenesByNumShip($numship){

        $table              = _DB_PREFIX_.'cex_savedships';

        $sql                = "SELECT COUNT(*) FROM $table WHERE numship = '".pSQL($numship)."' AND deleted_at IS NULL";

        return Db::getInstance()->getValue($sql);

    }



    public function gestionarBorradoPedido(){

        $numship       = Tools::getValue('numship');

        $numcollect    = Tools::getValue('numcollect');

        $idioma        = Tools::getValue('idiomaContexto');



        $ordenes    = $this->obtenerOrdenRecogidaByNumCollect($numcollect);



        foreach ($ordenes as $orden) {

            if(strpos($orden['numship'] , 'Automatic') === false){

                $peticion       = $this->enviarPeticionAnuladoRecogida($orden['numship'], $orden['codigo_cliente'],$idioma);

                $retorno        = $this->procesarCurlModificarRecogida($peticion);

                $respuesta      = $this->procesarPeticionModificarRecogida($retorno, $orden['numship'], $orden['type'],$peticion, $numcollect);

            }

        }



        $this->borrarOrdenByNumCollect($numcollect);

        $retorno = [

            'codigoError' => '',

            'mensaje'     => $numcollect,

        ];

        return $retorno;



    }





    public function gestionarModificacionPedido(){

        $this->gestionarBorradoPedido();

        $orden      = $this->obtenerOrdenByNumCollect($numcollect);



        $respuesta  = $this->cexFormPedidoRest($orden);

        return $respuesta;

    }





    public function procesarCurlBorradoRecogida($peticion)

    {



        $credenciales = $this->getUserCredentials();

        $url= $peticion['url'];

        $rest=$peticion['peticion'];



        $ch         = curl_init();

        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $rest);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

        curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'].":".$credenciales['password']);

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_HTTPHEADER, array(

            'Content-Type: application/json',

            'Content-Length: ' . Tools::strlen($rest),

        ));



        $output         = curl_exec($ch);

        $error          = curl_error($ch);

        $status_code    = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info           = curl_getinfo($ch);

        $codigo_error   = curl_errno($ch);



        curl_close($ch);

        return $output;

    }







    public function procesarPeticionBorrado($curl,$numship,$tipo,$rest,$numcollect)

    {



        $nombreTabla        = "cex_history";

        $fecha              = date("Y-m-d H:i:s");

        $table              = _DB_PREFIX_.'cex_savedships';

        $sql                = "SELECT  id_order FROM $table WHERE numship = '".pSQL($numship)."'";

        $id_orden    = Db::getInstance()->getValue($sql);

        $curlDecode         = json_decode($curl);

        $codigoError        = $curlDecode->codError;

        $mensajeRetorno     = $curlDecode->mensError;

        $literalRecogida    = $this->l('La recogida '.$numship.'ha sido anulada correctamente');



        if(strcmp($codigoError, "0")!=0){

            $ret = [

                'codigoError' => $codigoError,

                'mensaje'  => $mensajeRetorno,

            ];



            $historyEnv = array(

                'type'                  => 'Borrar Recogida' ,

                'mensajeRetorno'        => $mensajeRetorno,

                'codigoRetorno'         => $codigoError,

                'numShip'               => $numship,

                'numCollect'            => $numcollect,

                'id_order'              => $id_orden,

                'resultado'             => '0',

                'envioWS'               => $rest['peticion'],

                'respuestaWS'           => $curl,

                'fecha'                 => $fecha,

            );



            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

            if(!$result){

               Db::getInstance()->insert($nombreTabla, $historyEnv,true);

            }



        }else{

            $ret = [

                'codigoError'   => $codigoError,

                'mensaje'       => $literalRecogida,

            ];



             $historyEnv = array(

                'type'                  => 'Borrar Recogida',

                'mensajeRetorno'        => $literalRecogida,

                'codigoRetorno'         => $codigoError,

                'numShip'               => $numship,

                'numCollect'            => $numcollect,

                'id_order'              => $id_orden,

                'resultado'             => '1',

                'envioWS'               => $rest['peticion'],

                'respuestaWS'           => $curl,

                'fecha'                 => $fecha,

            );



            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

            if(!$result){

               Db::getInstance()->insert($nombreTabla, $historyEnv,true);

            }

        }

        return $ret;

    }



    public function enviarPeticionAnuladoRecogida($numship,$codigo_cliente,$idioma)

    {

        $datos=[

            'idiomaContexto' => $idioma

        ];

        $url  = getCustomerOptionsClave('MXPS_WSURLANUL_REST');

        $data = array(

            "solicitante"       => "P".$codigo_cliente,

            "password"          => "",

            "keyRecogida"       => $numship,

            "strTextoAnulacion" => "Anulacion E-Commerce",

            "strUsuario"        => "",

            "strReferencia"     => "",

            "strCodCliente"     => "",

            "strFRecogida"      => "",

            "idioma"            => $this->obtenerIdioma($datos)

        );



        $ret = [

            'peticion' => json_encode($data),

            'url'  => $url,

        ];

        return $ret;

    }







    public function procesarCurlModificarRecogida($peticion)

    {



        $credenciales = $this->getUserCredentials();

        $url= $peticion['url'];

        $rest=$peticion['peticion'];



        $ch         = curl_init();

        curl_setopt($ch, CURLOPT_URL, $url);

        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

        curl_setopt($ch, CURLOPT_POSTFIELDS, $rest);

        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

        curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

        curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'].":".$credenciales['password']);

        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

        curl_setopt($ch, CURLOPT_HTTPHEADER, array(

            'Content-Type: application/json',

            'Content-Length: ' . Tools::strlen($rest),

        ));



        $output         = curl_exec($ch);

        $error          = curl_error($ch);

        $status_code    = curl_getinfo($ch, CURLINFO_HTTP_CODE);

        $info           = curl_getinfo($ch);

        $codigo_error   = curl_errno($ch);



        curl_close($ch);

        return $output;

    }







    public function procesarPeticionModificarRecogida($curl,$numship,$tipo,$rest,$numcollect)

    {

        $nombreTabla        = "cex_history";

        $fecha              = date("Y-m-d H:i:s");

        $table              = _DB_PREFIX_.'cex_savedships';

        $sql                = "SELECT  id_order

                                FROM $table

                                WHERE numship = '".pSQL($numship)."'";

        $id_orden           = Db::getInstance()->getValue($sql);

        $curlDecode         = json_decode($curl);

        $codigoError        = $curlDecode->codError;

        $mensajeRetorno     = $curlDecode->mensError;

        $literalRecogida    = $this->l('La recogida '.$numship.'ha sido anulada correctamente');

        $resultado          = '0';



        if(strcmp($codigoError, "0")==0){

            $mensajeRetorno = $literalRecogida;

            $resultado='1';

        }

        $historyEnv = array(

                'type'                  => 'Borrar Recogida' ,

                'mensajeRetorno'        => $mensajeRetorno,

                'codigoRetorno'         => $codigoError,

                'numShip'               => $numship,

                'numCollect'            => $numcollect,

                'id_order'              => $id_orden,

                'resultado'             => $resultado,

                'envioWS'               => $rest['peticion'],

                'respuestaWS'           => $curl,

                'fecha'                 => $fecha,

        );



        $result = Db::getInstance()->insert($nombreTabla, $historyEnv);

        if(!$result){

           Db::getInstance()->insert($nombreTabla, $historyEnv,true);

        }



        $ret = [

                'codigoError' => $codigoError,

                'mensaje'  => $mensajeRetorno,

        ];

        return $ret;

    }



    function obtenerOficinaByOrden($id_orden){

        $table      = _DB_PREFIX_.'orders';

        $table2     = _DB_PREFIX_.'cex_officedeliverycorreo';

        $sql        = "SELECT oficinas.*

                        FROM $table orders LEFT JOIN $table2 oficinas

                        ON orders.id_cart = oficinas.id_cart

                        WHERE orders.id_order = ".(int)$id_orden;

        $oficina   = Db::getInstance()->getRow($sql);



        return $oficina;

    }



    function obtenerCodigoSolicitante(){



        $table      = _DB_PREFIX_.'module';

        $table2     = _DB_PREFIX_.'configuration';

        $sql         = "SELECT version

                        FROM $table

                        WHERE name='correosexpress'";

        $versionCEX  = Db::getInstance()->getValue($sql);

        $versionCEX  = str_replace('.', '',$versionCEX);



        $sql2        = "SELECT value FROM $table2 WHERE name = 'PS_VERSION_DB'";

        $versionCms  = Db::getInstance()->getValue($sql2);

        $versionCms  = str_replace('.', '',$versionCms);

        $versionCms  = substr($versionCms, 0, 3);



        $codigo="P".$versionCms."_".$versionCEX."_";



        return $codigo;

    }



    public function generarEtiquetasReimpresion($numCollect = false,$tipoEtiqueta=false,$posicion=false, $tipoReimpresion=false,$erroresGrabacion = Array())

    {

        if(!$numCollect){

            $numCollect     = Tools::getValue('numCollect');

            $tipoEtiqueta   = intval(Tools::getValue('tipoEtiqueta'));

            $posicion       = intval(Tools::getValue('posicion'));

            $tipoReimpresion = intval(Tools::getValue('tipoReimpresion'));

        }

        $rest           = $this->cexEnviarPeticionReimpresion($numCollect, $tipoEtiqueta, $posicion);

        $curl           = $this->cexProcesarCurlReimpresion($rest);

        $retorno        = $this->cexProcesarRespuestaReimpresion($numCollect, $curl,$tipoReimpresion,$erroresGrabacion);


        
        echo json_encode($retorno);

        exit;

    }



    public function cexEnviarPeticionReimpresion($numCollect, $tipoEtiqueta, $posicion){

        $peticiones = [];

        $table2     = _DB_PREFIX_.'cex_savedships';

        $url        = getCustomerOptionsClave('MXPS_REPRINTWS');



        $in         = "(";

        $logo       = codificarLogo();

        $hideSender = $this->valorHideSender();



        foreach($numCollect as $ref){

            $in .= "'".$ref."',";

        }

        $in = substr($in,0,-1);

        $in              .=")";

        $sql             = "SELECT distinct(codigo_cliente) 

                                FROM $table2 

                                WHERE type = 'Envio' 

                                AND numcollect in ".$in;

        $codigosCliente  = Db::getInstance()->ExecuteS($sql);



        foreach($codigosCliente as $codigo_cliente){

            $lista          = [];

            $codigo_cliente = $codigo_cliente['codigo_cliente'];

            $sql            = "SELECT * 

                                FROM $table2 

                                WHERE  type = 'Envio' 

                                AND codigo_cliente = '$codigo_cliente' 

                                AND deleted_at IS NULL

                                AND numcollect in ".$in;

            $rows           = Db::getInstance()->ExecuteS($sql);



            $etiqueta = $this->obtenerTipoEtiqueta($tipoEtiqueta);



            foreach($rows as $row){

                $packingList = "";

                if(strcmp($etiqueta, "5") == 0){

                    $packingList = retornarNombresProductos($row['id_order']);

                }



                $datoEnvio              = new stdClass();

                $iso_code               = $row['iso_code'];

                $datoEnvio->nEnvio      = $row['numship'];

                $datoEnvio->packingList = $packingList;

                $aux['datoEnvio']       = $datoEnvio;

                array_push( $lista, $aux);

            }

            $data = array(

                "listaEnvios"           => $lista,

                "hideSender"            => $hideSender['hideSender'],

                "idioma"                => $iso_code,

                "keyCli"                => $codigo_cliente,

                "logoCliente"           => $logo,

                "posicionEtiqueta"      => $this->obtenerPosicionEtiqueta($posicion),

                "textoRemiAlternativo"  => $hideSender['textoRemiAlternativo'],

                "tipo"                  => $etiqueta

            );
            
            array_push($peticiones,json_encode($data));

        }



        $ret = [

                'peticiones' => $peticiones,

                'url'        => $url

            ];

        return $ret;

    }



    /**

     * @param $rest

     * @return array

     */

    public function cexProcesarCurlReimpresion($rest){

        $credenciales = $this->getUserCredentials();

        $url = $rest['url'];

        $retorno = [];



        foreach ($rest['peticiones'] as $request) {



            $ch = curl_init();

            curl_setopt($ch, CURLOPT_URL, $url);

            curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

            curl_setopt($ch, CURLOPT_POSTFIELDS, $request);

            curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

            curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

            curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'] . ":" . $credenciales['password']);

            curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

            curl_setopt($ch, CURLOPT_HTTPHEADER, array(

                'Content-Type: application/json',

                'Content-Length: ' . Tools::strlen($request)

            ));



            $output = curl_exec($ch);

            $error = curl_error($ch);

            $status_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);

            $info = curl_getinfo($ch);

            $codigo_error = curl_errno($ch);



            curl_close($ch);

            $this->guardarReimpresionRestHistorico($request, $output);



            $ret = [

                'result' => $output,

                'status' => $status_code

            ];



            array_push($retorno, $ret);

        }



        return $retorno;

    }



    public function cexProcesarRespuestaReimpresion($numCollect, $curl,$tipoReimpresion,$erroresGrabacion){

        $retorno            = [];

        $etiquetasErrores   = $this->cex_gestionar_errores($curl);

        $allErrors          = [];

        $allErrors          = array_merge($erroresGrabacion,$etiquetasErrores['errores']);

        $hayErrores         = count($allErrors);

        if($hayErrores != 0){



            switch($tipoReimpresion){

                case 0:

                    $retorno['errores'] = $this->cexPintarErroresMasiva($etiquetasErrores['errores'],'erroresReimpresion',$tipoReimpresion);

                break;

                case 1:

                    $retorno['errores'] = $this->cexPintarErroresMasiva($allErrors,'erroresMasiva',$tipoReimpresion);

                break;

                case 2:

                    $retorno['errores'] = $this->cexPintarErroresMasiva($etiquetasErrores['errores'],'',$tipoReimpresion);

                break;

            }

        }else{

            $retorno['errores'] = false;

        }

        $retorno['etiquetas'] = $etiquetasErrores['etiquetas'];

        return $retorno;

    }



    function cex_gestionar_errores($curl){

        $retorno    = [];

        $errores    = [];

        $etiquetas  = [];



        foreach($curl as $respuesta){

           if( !empty($respuesta['status']) || !empty($respuesta['result']) ){

                $http_status = $respuesta['status'];

                switch($http_status){

                    case 200:

                        $respuestaObj = json_decode($respuesta['result']);

                        $aux = $this->cex_obtener_errores_respuesta($respuestaObj);

                        if(count($aux['errores']) != 0){

                            foreach($aux['errores'] as $error){

                                array_push($errores,$error);

                            }

                        }

                        if(!is_null($aux['etiquetas'])){

                            foreach($aux['etiquetas'] as $etiqueta){

                                array_push($etiquetas,$etiqueta);



                            }

                        }

                    break;

                    case 400:

                    case 500:

                    case 404:

                    case 401:

                    default:

                        $error = cexCrearError(0, 0, $this->l('Error Http: ').$http_status, '-2');

                        array_push($errores,$error);

                    break;

                }

            }

        }

        $retorno = [

            'errores'   => $errores,

            'etiquetas' => $etiquetas

        ];

        return $retorno;

    }





    function cex_obtener_errores_respuesta($respuestaObj){

        $table      = _DB_PREFIX_.'cex_savedships';

        $etiquetas  = [];

        $errores    = [];



        if( isset($respuestaObj->codErr) ){

            switch($respuestaObj->codErr){

                case 0:

                break;

                case 1:

                    foreach($respuestaObj->listaErrores as $item){

                        $num_ship   = $item->nEnvio;

                        $query      = "SELECT *  FROM $table WHERE type = 'Envio' AND numship = $num_ship";

                        $row        = Db::getInstance()->getRow($query);

                        $error      = cexCrearError($row['id_order'], $row['numcollect'], $item->desErr, $item->codError) ;

                        array_push($errores, $error);

                    }

                    break;

                default:

                    $error = cexCrearError(0, 0, $respuestaObj->desErr, $respuestaObj->codErr);

                    array_push($errores, $error);

                    break;

            }

        }else{

            die('no hay codErr');

        }

        array_push($etiquetas, $respuestaObj->listaEtiquetas);



        $etiquetasErrores = [

            'errores'       => $errores,

            'etiquetas'     => $etiquetas

        ];

        return $etiquetasErrores;

    }



    public function obtenerPedidoByNumShip($numShip){

        $table      = _DB_PREFIX_.'cex_savedships';

        $sql  = "SELECT * 

                    FROM $table

                    WHERE type = 'Envio'

                    AND numship = $numShip";

        return Db::getInstance()->getRow($sql);

    }



    /**

     * @param $rest

     * @param $curl

     * @return void

     */

    private function guardarReimpresionRestHistorico($rest, $curl)

    {

        $fecha = date("Y-m-d H:i:s");

        $nombreTabla = "cex_history";

        $restObj = json_decode($rest, true);

        $curlObj = json_decode($curl, true);

        $curlObj['listaEtiquetas'] = '';

        $restObj['logoCliente'] = '';



        if (empty($curl)) {

            $historyEnv = [

                'type' => 'Reimpresion',

                'mensajeRetorno' => 'RECError [WS] conection',

                'codigoRetorno' => '',

                'numShip' => '',

                'numCollect' => null,

                'id_order' => '0',

                'resultado' => '0',

                'envioWS' => $rest,

                'respuestaWS' => $curl,

                'fecha' => $fecha

            ];



            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);



            if (!$result)

                Db::getInstance()->insert($nombreTabla, $historyEnv, true);



        } else {

            $mensajeRetorno = $curlObj['desErr'];

            $codigoRetorno = $curlObj['codErr'];



            $historyEnv = [

                'id_order' => '0',

                'type' => 'Reimpresion',

                'numcollect' => 0,

                'numShip' => 0,

                'resultado' => '1',

                'mensajeRetorno' => $mensajeRetorno,

                'codigoRetorno' => $codigoRetorno,

                'envioWS' => json_encode($restObj),

                'respuestaWS' => json_encode($curlObj),

                'fecha' => $fecha

            ];



            $result = Db::getInstance()->insert($nombreTabla, $historyEnv);



            if (!$result)

                Db::getInstance()->insert($nombreTabla, $historyEnv, true);



        }



    }





    function cexPintarErroresMasiva($errores, $nombreTabla,$tipoReimpresion)

    {

        $id_employee        = Tools::getValue('id_employee');

        $tokenEnlace        = Tools::getAdminToken('AdminOrders'.(int)Tab::getIdFromClassName('AdminOrders').$id_employee);

        $titulo             = $this->l('Gestiona los errores de tu pedido');

        $literalIdOrden     = $this->l('ID_ORDEN');

        $literalMensaje     = $this->l('MENSAJE');

        $literalEnlace      = $this->l('ENLACE');

        $literalEnlace      = $this->l('IR AL PEDIDO ');

        $literalEnlaceError = $this->l('ERROR GENERAL');

        $enlace = null;

        $cabecera   ="<h4>".$titulo."</h4>";



        $cabecera   .= "<table id='".$nombreTabla."' class='table w-100'>" .

                            "<thead><tr>" .

                            "<th>".$literalIdOrden." </th>" .

                            "<th>".$literalMensaje." </th>" .

                            "<th>".$literalEnlace."  </th>" .

                            "</tr></thead>";

        $finTabla   = "</table>";

        $contenido  = "<tbody>";

        foreach($errores as $error){



            if($tipoReimpresion == 2){

                return $error['decripcion_error'];

            }

            if($error['id_order'] != 0){

                $enlace = "<a href='index.php?controller=AdminOrders&id_order=" . $error['id_order'] . "&vieworder&token=" . $tokenEnlace  ."' target='_blank''>".$literalEnlace . $error['id_order'] ."</a>";

            }else{

                $enlace = "<span class='enlaceReimpresionTachado'>".$literalEnlaceError." </span>";

            }

            

            $contenido .= "<tr><td id='introJS".$nombreTabla."IdOrder'>". $error['id_order'] . "</td><td id='introJS".$nombreTabla."Mensaje'>" . $error['codigo_error'] . " - " . $error['decripcion_error'] . "</td><td id='introJS".$nombreTabla."Enlace'>" . $enlace . "</td></tr>";



        }



        $contenido  .= "</tbody>";

        $footer     ="<tfoot><tr>" .

                        "<th>".$literalIdOrden." </th>" .

                        "<th>".$literalMensaje." </th>" .

                        "<th>".$literalEnlace."  </th>" .

                        "</tr></tfoot>";

        $retorno    = $cabecera . $contenido . $footer . $finTabla;

        return $retorno;

    }



    function generarResumen(){

        $retorno = [];

        $numCollect     = Tools::getValue('numCollect');

        $rest           = $this->cexEnviarPeticionResumen($numCollect);

        $curl           = $this->cexProcesarCurlResumen($rest);

        $retorno        = $this->cexProcesarRespuestaResumen($curl);


        
        echo json_encode($retorno);

        exit;

    }



    public function cexEnviarPeticionResumen($numCollect)

    {

        $peticiones = [];

        $fecha = date("d-m-Y");

        $table = _DB_PREFIX_ . 'cex_savedships';

        $url = getCustomerOptionsClave('MXPS_REPORTWS');

        $logo = codificarLogo();

        $in = "(";



        foreach ($numCollect as $ref) {

            $in .= "'" . $ref . "',";

        }

        $in = substr($in, 0, -1);

        $in .= ")";



        $sql = "SELECT distinct(codigo_cliente) 

                                FROM $table 

                                WHERE type = 'Envio' 

                                AND numcollect in " . $in;

        $codigosCliente = Db::getInstance()->ExecuteS($sql);



        foreach ($codigosCliente as $codigo_cliente) {

            $jsonEnvio = new stdClass();

            $nEnvios = [];

            $codigo_cliente = $codigo_cliente['codigo_cliente'];

            $sql = "SELECT * 

                    FROM $table 

                    WHERE  type = 'Envio' 

                        AND codigo_cliente = '$codigo_cliente' 

                        AND deleted_at IS NULL

                        AND numcollect in " . $in;

            $rows = Db::getInstance()->ExecuteS($sql);



            foreach ($rows as $row) {

                array_push($nEnvios, $row['numship']);

            }



            $jsonEnvio->nEnvios = $nEnvios;

            $jsonEnvio->fecha = $fecha;

            $jsonEnvio->keyclifac = $codigo_cliente;

            $jsonEnvio->logoCliente = $logo;

            

            array_push($peticiones, json_encode($jsonEnvio));

        }



        return [

            'peticiones' => $peticiones,

            'url' => $url

        ];

    }



    public function cexProcesarCurlResumen($rest)

    {

        $credenciales = $this->getUserCredentials();

        $url = $rest['url'];

        $retorno = [];



        foreach ($rest['peticiones'] as $request) {



            $ch = curl_init();

            curl_setopt($ch, CURLOPT_URL, $url);

            curl_setopt($ch, CURLOPT_CUSTOMREQUEST, "POST");

            curl_setopt($ch, CURLOPT_POSTFIELDS, $request);

            curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

            curl_setopt($ch, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);

            curl_setopt($ch, CURLOPT_USERPWD, $credenciales['usuario'] . ":" . $credenciales['password']);

            curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);

            curl_setopt($ch, CURLOPT_HTTPHEADER, array(

                'Content-Type: application/json',

                'Content-Length: ' . Tools::strlen($request)

            ));



            $output = curl_exec($ch);

            $error = curl_error($ch);

            $status_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);

            $info = curl_getinfo($ch);

            $codigo_error = curl_errno($ch);

            curl_close($ch);



            $ret = [

                'result' => $output,

                'status' => $status_code

            ];



            array_push($retorno, $ret);

        }


        
        return $retorno;

    }



    public function cexProcesarRespuestaResumen($curl){

        $retorno            = [];

        $retorno['errors']  = false;

        $errors             = [];

        $reports            = [];



        foreach($curl as $item){

            $parseItem = json_decode($item['result']);

            $http_status = $item['status'];

                switch($http_status){

                    case 200:

                        $httpOk     = $this->cexProcesarHttpOk($parseItem);



                        if($httpOk['errors'] != false){

                            foreach($httpOk['errors'] as $err){

                                array_push($errors,$err);

                            }

                        }

                        array_push($reports,$httpOk['reports']);

                    break;

                    case 500:

                        break;

                    case 400:

                    case 404:

                    case 401:

                    default:

                        $error = cexCrearError(0, 0, $this->l('Error Http: ').$http_status.(' Mensaje-> ').$item['status_msg'], '-2');

                        array_push($errors,$error);

                    break;

                }

        }



        if(count($errors) != 0){

            $retorno['errors'] = $this->cexPintarErroresMasiva($errors,'erroresResumen',4);

        }



        $retorno['reports'] = $reports;

            return $retorno;

    }



    private function cexProcesarHttpOk($response){

        $errors             = false;

        $reports            = [];

        switch($response->codErr){

            case 0:

                array_push($reports,$response->result);

            break;

            case 999:

            case 1:

                $errors = [];

                foreach($response->listaErrores as $errorRespuesta){

                    $orden = $this->obtenerPedidoByNumShip($errorRespuesta->nEnvio);

                    $error = cexCrearError($orden['id_order'], $orden['num_collect'], $errorRespuesta->desErr, $errorRespuesta->codError);

                    array_push($errors,$error);

                }

                if(!is_null($response->result)){

                    array_push($reports,$response->result);

                }

            break;

            case -3:

            default:

                $errors = [];

                $error = cexCrearError(0, 0,$response->desErr, $response->codErr);

                array_push($errors,$error);

            break;

        }

        return array(

                'errors'    => $errors,

                'reports'   => $reports

            );

    }





     function ConverDimensionUnits ($alto,$ancho,$largo){



        $tabla= _DB_PREFIX_ . "configuration";

        $sql = "SELECT value FROM ". $tabla ." WHERE name = 'PS_DIMENSION_UNIT'" ;

        $results = Db::getInstance()->getvalue($sql);


       
        
        switch ($results){

            case "in":

                //39,37 metros

                $anchocv=$alto/39.37;

                $largocv=$ancho/39.37;

                $altocv=$largo/39.37;

                

            break;

            case "m":



                $anchocv=$alto;

                $largocv=$ancho;

                $altocv=$largo;

                

            break;    

            case "cm":



                $anchocv=$alto/100;

                $largocv=$ancho/100;

                $altocv=$largo/100;

                

            break; 

            case "mm":

               //0.001 metros

               $anchocv=$alto/1000;

               $largocv=$ancho/1000;

               $altocv=$largo/1000;

            break; 

            case "yd":

               //1.094 metros



                $anchocv=$alto/1.094;

                $largocv=$ancho/1.094;

                $altocv=$largo/1.094;

            break; 



        }



        $data = array( [

          

           "largo" => bcdiv($largocv, '1', 2), // Profundida

            "ancho" => bcdiv($anchocv, '1', 2), //$ancho

            "alto" => bcdiv($altocv, '1', 2) //$alto 
          

    ] );


            
        return $data;

    }



}

