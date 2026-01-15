<?php



use Symfony\Component\Validator\Constraints\Length;

/**

 * NOTICE OF LICENSE

 * * This file is licenced under the Software License Agreement.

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

require_once(dirname(__FILE__)."/../../lib/migrations.php");

require_once(dirname(__FILE__)."/../../lib/seeding.php");

require_once(_PS_MODULE_DIR_ . '/correosexpress/clases/CityPaqModel.php');



if (!defined('_PS_VERSION_')) {

    exit;

}



class AdminAjaxController extends Module

{

    const EOF_PRODUCT = 'Entrega en Oficina';

    const EOF_IDBC = 44;

    const CITYPAQ_PRODUCT = 'CityPaq';

    const CITYPAQ_IDBC = 201;

    const MONDIAL_PRODUCT = 'Mondial';

    const MONDIAL_IDBC = 203;

    const DISASHOP_PRODUCT = 'Disashop';

    const DISASHOP_IDBC = 202;



    const PTOCONV_PRODUCT= "Paq. Punto";

    const PTOCONV_IDBC = 203;



    const PCKECOM_PRODUCT= "Pack Ecommerce";

    const PCKECOM_IDBC = 24;

    const TIPO_VIA = ['Avenida','AVENIDA','CALLE','Calle'];



    const CITYPAQ_DIMENSION_REQUIREMENTS = [

        'width' => 0.2,

        'height' => 0.2,

        'depth' => 0.3,

        'weight' => 1.0

    ];





    public function __construct()

    {

        $this->module       = 'correosexpress';

        $this->lang         = true;

        $this->bootstrap    = true;

        parent::__construct();

        $this->className    = 'AdminAjax';

    }



    public function ejecutarUpdateDB()

    {

        $ejecutarMigracion0 = 0;

        install_db($ejecutarMigracion0);



        $table          = _DB_PREFIX_.'cex_migrations';

        $sql            = "SELECT metodoEjecutado 

                            FROM $table";

        $results        = Db::getInstance()->ExecuteS($sql);



        echo json_encode($results) ;

    }



    public function addWsTracking(){

        $nombreTabla       = _DB_PREFIX_.'cex_savedships';

        $comprobante = Db::getInstance()->Execute("ALTER TABLE $nombreTabla ADD WS_ESTADO_TRACKING INT DEFAULT 0");

        if($comprobante === false){

            echo json_encode('Can Not Add WS_ESTADO_TRACKING  to DB or it is already created');

        }else{

            echo json_encode('WS_ESTADO_TRACKING  Added to DB!!!');           

        }

    }



    public function resetToken()

    {

        $table          = _DB_PREFIX_.'configuration';

        $sql            = "UPDATE $table 

                            SET id_shop=null ,id_shop_group =null

                            WHERE name = 'CEX_TOKEN' or name = 'CEX_CRON'";

        $comprobante    = Db::getInstance()->Execute($sql);



        if ($comprobante) {

            $mensaje= array(

                'type'      => 'success',

                'title'     => 'Actualizar cliente',

                'mensaje'   => '',

            );

        } else {

            $mensaje= array(

                'type'      => 'error',

                'title'     => 'Actualizar cliente',

                'mensaje'   => '',

            );

        }



        return $mensaje;

    }



    public function comprobarEstadosyConfiguracion()

    {

        crearIfNotExistsCamposConfiguration(1);

        crearIfNotExistsEstadosCex(1);

    }



    public function getSavedSender($idSender)

    {

        $table1     = _DB_PREFIX_.'cex_savedsenders';

        $table2     = _DB_PREFIX_.'cex_customer_codes';

        $sql        = "SELECT * 

                        FROM $table1 sa 

                        LEFT JOIN $table2 cu 

                            ON sa.id_customer_code = cu.id

                        WHERE  sa.id_sender = ".(int)$idSender;

        $results    = Db::getInstance()->getRow($sql);



        return $results;

    }



    public function cexFormOrderTemplate()

    {

        $id               = Tools::getValue('id');

        $language         = Tools::getValue('id_language');

        $id_shop          = Tools::getValue('id_shop');

        $id_shop_group    = Tools::getValue('id_shop_group');

        

        $alto= floatval(Tools::getValue('alto'));

        $largo= floatval(Tools::getValue('largo'));

        $ancho= floatval(Tools::getValue('ancho'));


        $order = new Order($id);

        $cart = new Cart($order->id_cart);

        $productInCartFromStore = $cart->getProducts();
        $alto=0;
        $largo=0;
        $ancho=0;

        

        foreach($productInCartFromStore as $item){
            $alto+=$item["height"] * $item["quantity"];
            $largo+=$item["depth"]* $item["quantity"];
            $ancho+= $item["width"]* $item["quantity"];
        }

   


   //     $cart=$this->retornarDatosProductoService($id);



       // $cart = new Cart($cart["id_cart"]);

        //$cart_products = $cart->getProducts()[0];



        $data = $this->recuperarDatosEnvio($id);



      

        $data['customer_message'] = json_encode($data['customer_message'], JSON_INVALID_UTF8_IGNORE);

        $data['customer_message'] = json_decode($data['customer_message']);

        $valor=$this->retornarMetodoEnvio($id);



        $retorno = array(

            'etiquetaDefecto'       => $this->retornarEtiqueta(),

            'metodoEnvio'           => $this->retornarMetodoEnvio($id),

        //    'metodoEnvioFront' =>   $valor, 

            'selectCodCliente'      => $this->retornarSelectCodigosCliente($id_shop, $id_shop_group),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'selectDestinatarios'   => $this->retornarSelectDestinatario(),

            'productos'             => $this->retornarSelectProductosActivos($id, $id_shop, $id_shop_group),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

            'datosEnvio'            => $data,

            'paises'                => $this->retornarPaises($language),

            'contrareembolso'       => comprobarContrareembolso($id),

            'paisOrden'             => $this->retornarPaisElegido($language, $id),

            'datosOficina'          => $this->retornarDatosOficina($id),

            'datosProducto'         => $this->retornarDatosProductoService($id),

            'peso'                  => retornarPesoPedido($id),

            'alto'                  => $alto,//$productInCartFromStore["height"],// $alto,

            'largo'                 => $largo,//$productInCartFromStore["depth"],

            'ancho'                 => $ancho,//$productInCartFromStore["width"],

            'unidadMedida'          => Configuration::get('PS_WEIGHT_UNIT')

        );



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function inicializarToken()

    {

        $templateOrigen     = Tools::getValue('templateOrigen');

        $id_employee        = Tools::getValue('id_employee');

        $id                 = Tools::getValue('id');

        $literal            = Tools::getValue('literal');



        $order              = new Order($id);

        $id_shop            = $order->id_shop;

        $id_shop_group      = $order->id_shop_group;



        $table              = _DB_PREFIX_.'shop';

        $sql                = "SELECT name 

                                FROM $table 

                                WHERE id_shop = ".(int)$id_shop." 

                                    AND id_shop_group = ".(int)$id_shop_group;

        $nombreTienda       = Db::getInstance()->getValue($sql);



        $retorno            = "<a id='linkconfig' href=''>".$literal."  ".$nombreTienda."</a>";



        echo $retorno;

    }



    public function getInitForm()

    {

        $id_shop                    = Tools::getValue('id_shop');

        $id_shop_group              = Tools::getValue('id_shop_group');



        $retorno = array(

            'codigos'               => $this->retornarCodigosCliente($id_shop, $id_shop_group),

            'selectCodCliente'      => $this->retornarSelectCodigosCliente($id_shop, $id_shop_group),

            'remitentes'            => $this->retornarRemitentes(),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'selectDestinatarios'   => $this->retornarSelectDestinatario(),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

            'productos'             => $this->retornarProductosCex($id_shop, $id_shop_group),

            'selectEstados'         => $this->retornarEstadosProductos(),

            'selectTransportistas'  => $this->retornarMapeoTransportistas($id_shop, $id_shop_group),

            'active_gateways'       => $this->retornarSelectMetodosPagoActivos(),

            'botonUpdate'           => $this->retornarBotonUpdate(),

            'unidadMedida'          => Configuration::get('PS_WEIGHT_UNIT')

        );



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function retornarBotonUpdate()

    {

        $result = '';

        $table = _DB_PREFIX_.'cex_migrations';

        $sql = "SELECT count(*) 

                    FROM $table";

        $results =Db::getInstance()->getValue($sql);



        if ($results < 19) {

            $result = 'actualizar';

        }



        $result = '';



        return $result;

    }



    public function retornarCodigosCliente($id_shop, $id_shop_group)

    {

        $table          = _DB_PREFIX_.'cex_customer_codes';



        $sql            = "SELECT * 

                            FROM $table 

                            WHERE id_shop = ".(int)$id_shop." 

                                AND id_shop_group =".(int)$id_shop_group;

        $results        = Db::getInstance()->ExecuteS($sql);



        if (sizeof($results) == 0) {

            return '';

        }



        return $results;

    }



    private function retornarCheckTransportistasBorrados()

    {

        $results    = getCustomerOptionsClave('MXPS_SHOW_DELETED_TRANSPORTS');



        if (strcmp($results, 'true')) {

            return true;

        }

        return false;

    }



    public function retornarSelectCodigosCliente($id_shop, $id_shop_group)

    {

        $table      = _DB_PREFIX_.'cex_customer_codes';

        $sql        = "SELECT * 

                        FROM $table 

                        WHERE id_shop = ".(int)$id_shop." 

                            AND id_shop_group =".(int)$id_shop_group;

        $results    = Db::getInstance()->ExecuteS($sql);



        return $results;

    }



    public function retornarCodigoCliente()

    {

        $table      = _DB_PREFIX_.'cex_customer_codes';

        $id         = Tools::getValue('id');

        $sql        = "SELECT * 

                        FROM ".$table." 

                        WHERE id = ".(int)$id."";

        $codigo     = Db::getInstance()->getRow($sql);



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($codigo);

    }



    public function guardarCodigoCliente()

    {

        $retorno            = '';

        $id_shop            = Tools::getValue("id_shop");

        $id_shop_group      = Tools::getValue("id_shop_group");



        $customer_code      = Tools::getValue('customer_code');

        $code_demand        = Tools::getValue('code_demand');

        $table              = 'cex_customer_codes';

        $data               = array(

                                'customer_code' => pSQL($customer_code),

                                'code_demand'   => pSQL($code_demand),

                                'id_shop'       => (int)$id_shop,

                                'id_shop_group' => (int)$id_shop_group

                            );



        $resultado          = Db::getInstance()->insert($table, $data, 'INSERT');



        if ($resultado) {

            $mensaje= array(

                'type'              => 'success',

                'title'             => 'Crear cliente',

                'mensaje'           => '',

            );

        } else {

            $mensaje= array(

                'type'              => 'error',

                'title'             => 'Crear cliente',

                'mensaje'           => '',

            );

        }



        $retorno                    = array(

            'mensaje'               => $mensaje,

            'remitentes'            => $this->retornarRemitentes(),

            'codigos'               => $this->retornarCodigosCliente($id_shop, $id_shop_group),

            'selectCodCliente'      => $this->retornarSelectCodigosCliente($id_shop, $id_shop_group),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'selectDestinatarios'   => $this->retornarSelectDestinatario(),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

        );



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function actualizarCodigoCliente()

    {

        $table          = _DB_PREFIX_.'cex_customer_codes';

        $id             = Tools::getValue('id');

        $id_shop        = Tools::getValue('id_shop');

        $id_shop_group  = Tools::getValue('id_shop_group');

        $customer_code  = Tools::getValue('customer_code');

        $code_demand    = 'P'.Tools::getValue('customer_code');



        $sql            = "UPDATE $table 

                            SET customer_code='".pSQL($customer_code)."',code_demand ='".pSQL($code_demand)."' 

                            WHERE id = ".(int)$id;

        $comprobante    = Db::getInstance()->Execute($sql);



        if ($comprobante) {

            $mensaje = array(

                'type'      => 'success',

                'title'     => 'Actualizar cliente',

                'mensaje'   => '',

            );

        } else {

            $mensaje = array(

                'type'      => 'error',

                'title'     => 'Actualizar cliente',

                'mensaje'   => '',

            );

        }

        

        $retorno = array(

            'mensaje'               => $mensaje,

            'remitentes'            => $this->retornarRemitentes(),

            'codigos'               => $this->retornarCodigosCliente($id_shop, $id_shop_group),

            'selectCodCliente'      => $this->retornarSelectCodigosCliente($id_shop, $id_shop_group),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'selectDestinatarios'   => $this->retornarSelectDestinatario(),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

        );

        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function borrarCodigoCliente()

    {

        /*

            Se borra codigo de cliente de customer_codes

            y en cascada el resto de campos vinculados

        */

        $comprobante4   = '';

        $mensaje        = '';

        $id             = Tools::getValue('id');

        $id_shop        = Tools::getValue('id_shop');

        $id_shop_group  = Tools::getValue('id_shop_group');



        $table          = _DB_PREFIX_.'cex_savedsenders';

        $sql            = 'SELECT * 

                            FROM '.$table.' 

                            WHERE id_customer_code ='.(int)$id;

        $remitentes     = Db::getInstance()->ExecuteS($sql);

        foreach ($remitentes as $remitente) {

            $table          = _DB_PREFIX_.'configuration';

            $sql            = 'DELETE 

                                FROM '.$table.' 

                                WHERE name = "CEX_REMITENTE_DEFECTO" 

                                    AND id_shop ='.(int)$id_shop.' 

                                    AND id_shop_group ='.(int)$id_shop_group.'

                                    AND value='.(int)$remitente['id_sender'];

            $comprobante4   = Db::getInstance()->Execute($sql);

        }



        $table              = _DB_PREFIX_.'cex_customer_codes';

        $sql                = 'DELETE 

                                FROM '.$table.' 

                                WHERE id ='.(int)$id;

        $comprobante        = Db::getInstance()->Execute($sql);



        $table              = _DB_PREFIX_.'cex_savedsenders';

        $sql                = 'DELETE 

                                FROM '.$table.' 

                                WHERE id_customer_code ='.(int)$id;

        $comprobante2       = Db::getInstance()->Execute($sql);



        $table              = _DB_PREFIX_.'cex_savedmodeships';

        $sql                = 'DELETE 

                                FROM '.$table.' 

                                WHERE id_customer_code ='.(int)$id;

        $comprobante3       = Db::getInstance()->Execute($sql);



        if ($comprobante && $comprobante2 && $comprobante3 && $comprobante4) {

            $mensaje = array(

                'type'      => 'success',

                'title'     => 'Borrar cliente',

                'mensaje'   => '',

            );

        } else {

            $mensaje = array(

                'type'      => 'error',

                'title'     => 'Borrar cliente',

                'mensaje'   => '',

            );

        }

        $retorno = array(

            'mensaje'               => $mensaje,

            'remitentes'            => $this->retornarRemitentes(),

            'codigos'               => $this->retornarCodigosCliente($id_shop, $id_shop_group),

            'selectCodCliente'      => $this->retornarSelectCodigosCliente($id_shop, $id_shop_group),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'selectDestinatarios'   => $this->retornarSelectDestinatario(),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

            'productos'             => $this->retornarProductosCex($id_shop, $id_shop_group),

            'selectTransportistas'  => $this->retornarMapeoTransportistas($id_shop, $id_shop_group),

        );

        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function retornarSelectRemitentes()

    {

        $table1             = _DB_PREFIX_.'cex_customer_codes';

        $table2             = _DB_PREFIX_.'cex_savedsenders';

        $id_shop            = Tools::getValue('id_shop');

        $id_shop_group      = Tools::getValue('id_shop_group');



        $sql                = "SELECT se.id_sender, se.name, se.address, se.postcode,

                                se.city,se.iso_code_pais, se.contact, se.phone, se.email,

                                se.from_hour,se.from_minute, se.to_hour,

                                se.to_minute, co.customer_code

                                FROM $table1 co 

                                    RIGHT JOIN $table2 se 

                                        ON co.id = se.id_customer_code

                                WHERE co.id_shop = ".(int)$id_shop." 

                                    AND co.id_shop_group =".(int)$id_shop_group;

        $results            = Db::getInstance()->ExecuteS($sql);

            

        return $results;

    }



    public function retornarSelectDestinatario()

    {

        $configuracion = getCustomerOptionsClave('MXPS_DEFAULTDELIVER');

        $retorno = '';



        if (strcmp($configuracion, 'FACTURACION') == 0) {

            $retorno = "  <option value='FACTURACION' selected >Facturacion</option>";

            $retorno .= "  <option value='ENVIO'>Envio</option>";

        } else {

            $retorno = "  <option value='FACTURACION'  >Facturacion</option>";

            $retorno .= "  <option value='ENVIO' selected>Envio</option>";

        }



        return $retorno;

    }



    public function retornarRemitentes()

    {

        $table1             = _DB_PREFIX_.'cex_customer_codes';

        $table2             = _DB_PREFIX_.'cex_savedsenders';

        $id_shop            = Tools::getValue('id_shop');

        $id_shop_group      = Tools::getValue('id_shop_group');



        $sql                = "SELECT se.id_sender, se.name, se.address, se.postcode,

                                se.city,se.iso_code_pais, se.contact, se.phone, se.email,

                                se.from_hour,se.from_minute, se.to_hour,

                                se.to_minute, co.customer_code

                                FROM $table1 co 

                                RIGHT JOIN $table2 se

                                    ON co.id = se.id_customer_code

                                WHERE co.id_shop = ".(int)$id_shop." 

                                    AND co.id_shop_group =".(int)$id_shop_group;

        $results            = Db::getInstance()->ExecuteS($sql);



        $retorno            = "<tbody>";



        foreach ($results as $registro) {

            $desde          = str_pad($registro['from_hour'], 2, '0', STR_PAD_LEFT).':'.str_pad($registro['from_minute'], 2, '0', STR_PAD_LEFT);

            $hasta          = str_pad($registro['to_hour'], 2, '0', STR_PAD_LEFT).':'.str_pad($registro['to_minute'], 2, '0', STR_PAD_LEFT);



            $linea = "<tr class='fila'>

            <td> 

            <a id='".$registro['id_sender']."' tabindex class='CEX-btn CEX-button-blue actualizarRemitente d-inline-block' onclick='pedirRemitente(this.id);'>

            <i class='fas fa-pencil-alt'></i>

            </a>

            </td>

            <td> 

            <a id='".$registro['id_sender']."' tabindex class='CEX-btn CEX-button-cancel borrarRemitente  d-inline-block' onclick='borrarRemitente(this.id);'>

            <i class='fas fa-times'></i>

            </a>            

            </td> 

            <td>".$registro['name']."</td>

            <td>".$registro['customer_code']."</td>

            <td>".$registro['address']."</td>

            <td>".$registro['postcode']."</td>

            <td>".$registro['city']."</td>

            <td>".$registro['iso_code_pais']."</td>

            <td>".$registro['contact']."</td>

            <td>".$registro['phone']."</td>

            <td>".$registro['email']."</td>

            <td>".$desde."</td>

            <td>".$hasta."</td>

            </tr>";



            $retorno    .= $linea;

        }



        $retorno        .= "</tbody>";



        return $retorno;

    }



    public function retornarRemitente()

    {

        $id                         = Tools::getValue('id');

        $table1                     = _DB_PREFIX_.'cex_customer_codes';

        $table2                     = _DB_PREFIX_.'cex_savedsenders';

        $sql                        = "SELECT se.id_sender, se.name, se.address, se.postcode,

                                        se.city,se.iso_code_pais, se.contact, se.phone, se.email,

                                        se.from_hour,se.from_minute, se.to_hour,

                                        se.to_minute, co.customer_code, se.id_customer_code

                                        FROM $table1 co 

                                        RIGHT JOIN $table2 se 

                                            ON co.id = se.id_customer_code

                                        WHERE se.id_sender = ".(int)$id;

        $remitente                  = Db::getInstance()->getRow($sql);



        $remitente['from_hour']     = str_pad($remitente['from_hour'], 2, '0', STR_PAD_LEFT);

        $remitente['from_minute']   = str_pad($remitente['from_minute'], 2, '0', STR_PAD_LEFT);

        $remitente['to_hour']       = str_pad($remitente['to_hour'], 2, '0', STR_PAD_LEFT);

        $remitente['to_minute']     = str_pad($remitente['to_minute'], 2, '0', STR_PAD_LEFT);



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($remitente);

    }



    public function retornarDestinatario()

    {

        $id                         = Tools::getValue('id');

        $idDeliveryOption           = Tools::getValue('idDeliveryOption');



        $retorno = array(

            'datosEnvio'            => $this->recuperarDatosEnvio($id, $idDeliveryOption)

        );



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function guardarRemitente()

    {

        $codigo_cliente         = Tools::getValue('codigo_cliente');

        $id_shop                = Tools::getValue('id_shop');

        $id_shop_group          = Tools::getValue('id_shop_group');

        $table                  = 'cex_savedsenders';

        $table_prefix           = _DB_PREFIX_."cex_savedsenders";



        $retorno                = '';



        $name                   = Tools::getValue('name');

        $address                = Tools::getValue('address');

        $postcode               = Tools::getValue('postcode');

        $city                   = Tools::getValue('city');

        $iso_code               = Tools::getValue('iso_code');

        $contact                = Tools::getValue('contact');

        $phone                  = Tools::getValue('phone');

        $email                  = Tools::getValue('email');

        $from_hour              = Tools::getValue('from_hour');

        $from_minute            = Tools::getValue('from_minute');

        $to_hour                = Tools::getValue('to_hour');

        $to_minute              = Tools::getValue('to_minute');

        $codigo_cliente         = Tools::getValue('codigo_cliente');



        $data = array(

            'name'              => pSQL($name),

            'address'           => pSQL($address),

            'postcode'          => pSQL($postcode),

            'city'              => pSQL($city),

            'iso_code_pais'     => pSQL($iso_code),

            'contact'           => pSQL($contact),

            'phone'             => pSQL($phone),

            'email'             => pSQL($email),

            'from_hour'         => pSQL($from_hour),

            'from_minute'       => pSQL($from_minute),

            'to_hour'           => pSQL($to_hour),

            'to_minute'         => pSQL($to_minute),

            'id_customer_code'  => pSQL($codigo_cliente),

        );



        $sql        = "SELECT count(*) 

                        FROM $table_prefix 

                        WHERE name = '".pSQL($name)."' AND address = '".pSQL($address)."' AND postcode = '".pSQL($postcode)."' 

                        AND city = '".pSQL($city)."' AND iso_code_pais = '".pSQL($iso_code)."' AND contact = '".pSQL($contact)."' 

                        AND phone = '".pSQL($phone)."' AND email = '".pSQL($email)."' AND from_hour = ".pSQL($from_hour)." 

                        AND from_minute = ".pSQL($from_minute)." AND to_hour = ".pSQL($to_hour)." AND to_minute = ".pSQL($to_minute)." 

                        AND id_customer_code = ".pSQL($codigo_cliente);

        $cuantos    = Db::getInstance()->getValue($sql);



        if ($cuantos == 0 || $cuantos == '0') {

            $resultado = Db::getInstance()->insert($table, $data, 'INSERT');

        }



        if (!isset($resultado)) {

            $mensaje= array(

                    'type'      => 'error',

                    'title'     => 'Remitente duplicado',

                    'mensaje'   => '',

                );

        } else {

            if ($resultado) {

                $mensaje= array(

                    'type'      => 'success',

                    'title'     => 'Crear remitente',

                    'mensaje'   => '',

                );

            } else {

                $mensaje= array(

                    'type'      => 'error',

                    'title'     => 'Crear remitente',

                    'mensaje'   => '',

                );

            }

        }



        $retorno = array(

            'mensaje'               => $mensaje,

            'remitentes'            => $this->retornarRemitentes(),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

        );

        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function actualizarRemitente()

    {

        $id_shop        = Tools::getValue('id_shop');

        $id_shop_group  = Tools::getValue('id_shop_group');

        $table          = _DB_PREFIX_.'cex_savedsenders';



        $id             = Tools::getValue('id');

        $name           = Tools::getValue('name');

        $address        = Tools::getValue('address');

        $postcode       = Tools::getValue('postcode');

        $city           = Tools::getValue('city');

        $iso_code       = Tools::getValue('iso_code');

        $contact        = Tools::getValue('contact');

        $phone          = Tools::getValue('phone');

        $email          = Tools::getValue('email');

        $from_hour      = Tools::getValue('from_hour');

        $to_hour        = Tools::getValue('to_hour');

        $from_minute    = Tools::getValue('from_minute');

        $to_minute      = Tools::getValue('to_minute');

        try {

            $sql                    = "UPDATE $table 

                                        SET name = '".pSQL($name)."',address = '".pSQL($address)."',postcode = '".pSQL($postcode)."',

                                        city = '".pSQL($city)."',iso_code_pais = '".pSQL($iso_code)."',contact = '".pSQL($contact)."',

                                        phone = '".pSQL($phone)."',email = '".pSQL($email)."',from_hour = ".(int)$from_hour.",

                                        from_minute = ".(int)$from_minute .",to_hour = ".(int)$to_hour.",to_minute = ".(int)$to_minute ." 

                                        WHERE id_sender = ".(int)$id."";

            $comprobante            = Db::getInstance()->Execute($sql);

            $comprobanteDuplicado   = false;

        } catch (Exception $e) {

            $comprobanteDuplicado   = true;

        }



        if (!$comprobanteDuplicado) {

            if ($comprobante) {

                $mensaje= array(

                    'type'      => 'success',

                    'title'     => 'Actualizar remitente',

                    'mensaje'   => '',

                );

            } else {

                $mensaje= array(

                    'type'      => 'error',

                    'title'     => 'Actualizar remitente',

                    'mensaje'   => '',

                );

            }

        } else {

            $mensaje= array(

                    'type'      => 'error',

                    'title'     => 'Remitente duplicado',

                    'mensaje'   => '',

                );

        }

        $retorno = array(

            'mensaje'               => $mensaje,

            'remitentes'            => $this->retornarRemitentes(),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

        );

        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function borrarRemitente()

    {

        $mensaje            = '';



        $id                 = Tools::getValue('id');

        $id_shop            = Tools::getValue('id_shop');

        $id_shop_group      = Tools::getValue('id_shop_group');

        $table              = _DB_PREFIX_.'cex_customer_codes';

        $sql                = 'SELECT id 

                                FROM '.$table.' 

                                WHERE id_shop ='.(int)$id_shop.' 

                                AND id_shop_group='.(int)$id_shop_group;

        $id_customer_code   = Db::getInstance()->getValue($sql);



        $table              = _DB_PREFIX_.'configuration';

        $sql                = 'SELECT value 

                                FROM '.$table.' 

                                WHERE name = "CEX_REMITENTE_DEFECTO" 

                                    AND id_shop = '.(int)$id_shop.' 

                                    AND id_shop_group = '.(int)$id_shop_group.'

                                    AND value = '.(int)$id;

        $comprobanteRemitenteDefecto = Db::getInstance()->getValue($sql);

        /*

            SI EL REMITENTE POR DEFECTO ES EL REMITENTE BORRADO SETEAMOS LOS PRODUCTOS

            Y LA RELACION DE LOS TRANSPORTISTAS

         */

        if ($comprobanteRemitenteDefecto) {

            $table          = _DB_PREFIX_.'configuration';

            $sql            = 'DELETE

                                FROM '.$table.' 

                                WHERE name = "CEX_REMITENTE_DEFECTO" 

                                    AND id_shop = '.(int)$id_shop.' 

                                    AND id_shop_group = '.(int)$id_shop_group.'

                                    AND value = '.(int)$id;

            $comprobante    = Db::getInstance()->Execute($sql);



            $table          = _DB_PREFIX_.'cex_savedmodeships';

            $sql            = 'UPDATE '.$table.' 

                                SET checked = 0, id_carrier = ";"

                                WHERE id_customer_code ='.(int)$id_customer_code;

            $comprobante    = Db::getInstance()->Execute($sql);

        }

        $table          = _DB_PREFIX_.'cex_savedsenders';

        $sql            = 'DELETE 

                            FROM '.$table.' 

                            WHERE id_sender ='.(int)$id;

        $comprobante    = Db::getInstance()->Execute($sql);



        /*

            COMPROBAMOS SOLO EL BORRADO DEL REMITENTE

            ES EL UNICO QUE SE DEBE HACER EL 100% DE LAS VECES

         */

        if ($comprobante) {

            $mensaje= array(

                'type'      => 'success',

                'title'     => 'Borrar remitente',

                'mensaje'   => '',

            );

        } else {

            $mensaje= array(

                'type'      => 'error',

                'title'     => 'Borrar remitente',

                'mensaje'   => '',

            );

        }

        $retorno = array(

            'mensaje'               => $mensaje,

            'remitentes'            => $this->retornarRemitentes(),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

            'productos'             => $this->retornarProductosCex($id_shop, $id_shop_group),

            'selectTransportistas'  => $this->retornarMapeoTransportistas($id_shop, $id_shop_group),

        );

        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function getUserConfig()

    {

        $table      = _DB_PREFIX_.'cex_customer_options';

        $sql        = "SELECT clave, valor 

                        FROM $table where clave NOT IN ('MXPS_PASSWD', 'MXPS_CRYPT')";



        $registros  = Db::getInstance()->ExecuteS($sql);



        if (sizeof($registros) == 0) {

            return null;

        }



        $retorno    = array();

        $ast='*****';

        $newObject= array();

        $newObject['clave']='MXPS_PASSWD';

        $newObject['valor']=$ast;

        array_push($registros, $newObject);            

        foreach ($registros as $result) {

            $clave  = $result['clave'];

            if ($clave=='MXPS_USER') {

                $result['valor']=substr(cexEncryptDecrypt('decrypt',$result['valor']),0,1).$ast;

            }

            $retorno[$clave] = $result['valor'];

        }

    

        $retorno['CEX_CRONINTERVAL']= Configuration::get('CEX_CRONINTERVAL');



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function actualizarCustomerOptionsInterna($campo,$val)

    {

        $table              = _DB_PREFIX_.'cex_customer_options';

        $valor              = $val;

        $sql                = "UPDATE $table 

                                SET valor = '".pSQL($valor)."' 

                                WHERE clave = '".pSQL($campo)."'";

        $comprobante        = Db::getInstance()->execute($sql);



        return $comprobante;

    }



    public function actualizarCustomerOptions($campo)

    {

        $table              = _DB_PREFIX_.'cex_customer_options';

        $valor              = Tools::getValue("$campo");

        $sql                = "UPDATE $table 

                                SET valor = '".pSQL($valor)."' 

                                WHERE clave = '".pSQL($campo)."'";

        $comprobante        = Db::getInstance()->execute($sql);



        return $comprobante;

    }



    public function guardarCredenciales()

    {        

        $sumatorio = 0;       

       

        if ($_POST['MXPS_USER'] != '' && $_POST['MXPS_PASSWD'] != '') { 

              

            foreach ($_POST as $key => $value) {

                if ($key != 'action') {

                    if ($key == 'MXPS_PASSWD'){                       

                        $_POST['MXPS_PASSWD']=cexEncryptDecrypt('encrypt',$_POST['MXPS_PASSWD']);                        

                    } else if ($key == 'MXPS_USER'){                        

                        $_POST['MXPS_USER']=cexEncryptDecrypt('encrypt',$_POST['MXPS_USER']);                        

                    }                    

                    $sumatorio+= $this->actualizarCustomerOptions($key);

                }

            }

            if ($sumatorio>=1) {

                $mensaje= array(

                    'type'      => 'success',

                    'title'     => 'Actualizar datos del usuario 1',

                    'mensaje'   => ''

                );

            } else {

                $mensaje= array(

                    'type'      => 'error',

                    'title'     => 'Actualizar datos del usuario 2',

                    'mensaje'   => ''

                );

            }            

        } else {

            $mensaje= array(

                    'type'      => 'error',

                    'title'     => 'Actualizar datos del usuario 3',

                    'mensaje'   => ''

                );

        }

         $retorno = array(

            'mensaje'       => $mensaje,

        );

        echo json_encode($retorno);

        exit;

    }



    public function guardarImagenLogo()

    {

        $MXPS_CHECKUPLOADFILE = $_POST['MXPS_CHECKUPLOADFILE'];

        $retorno = array(

            'mensaje' => '',

            'imagenLogo' => ''

        );

        if (strcmp($_POST['MXPS_CHECKUPLOADFILE'], 'true') == 0) {

            if (!empty($_FILES['MXPS_UPLOADFILE'])) {

                $this->eliminarLogo(true);

                if ($_FILES['MXPS_UPLOADFILE']['size'] >= 400000) {

                    $mensaje = array(

                        'type' => 'error',

                        'title' => 'Error logo',

                        'mensaje' => '',

                    );

                    $retorno['mensaje'] = $mensaje;

                } else {

                    switch ($_FILES['MXPS_UPLOADFILE']['type']) {

                        case 'image/jpeg':

                            $retorno = $this->guardarLogo("LogoImagen.jpeg");

                            break;

                        case 'image/png':

                            $retorno = $this->guardarLogo("LogoImagen.png");

                            break;

                        case 'image/jpg':

                            $retorno = $this->guardarLogo("LogoImagen.jpg");

                            break;

                        case 'image/gif':

                            $retorno = $this->guardarLogo("LogoImagen.gif");

                            break;

                        default:

                            $mensaje = array(

                                'type' => 'error',

                                'title' => 'Error logo Invalido',

                                'mensaje' => '',

                            );

                            $retorno['mensaje'] = $mensaje;

                            break;

                    }

                }

            } else {

                $mensaje = array(

                    'type' => 'error',

                    'title' => 'Error logo Obligatorio',

                    'mensaje' => '',

                );

                $retorno['mensaje'] = $mensaje;

            }

        } else {

            $retorno = $this->eliminarLogo(true);

        }



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function eliminarLogo($ajax = false){

        $this->actualizarCustomerOptionsInterna('MXPS_UPLOADFILE',' ');

        $this->actualizarCustomerOptionsInterna('MXPS_CHECKUPLOADFILE','false');



        $archivos = array("LogoImagen.gif","LogoImagen.png","LogoImagen.jpeg","LogoImagen.jpg");



        foreach ($archivos as $archivo) {

            $url = dirname(__FILE__)."/../../views/img/".$archivo;

            if(file_exists($url)){

                unlink($url);

            }

        }



        $mensaje= array(

            'type'      => 'error',

            'title'     => 'Error logo eliminado',

            'mensaje'   => '',

        );

        $retorno = array(

            'mensaje' => $mensaje,

            'imagenLogo' => ''

        );



        if($ajax === true){

            return $retorno;

        }



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

    }



    public function guardarLogo($fileName){

        $path2Move = dirname(__FILE__)."/../../views/img/".$fileName;

        $comprobante = move_uploaded_file($_FILES["MXPS_UPLOADFILE"]["tmp_name"], $path2Move);



        $path= Tools::getHttpHost(true).__PS_BASE_URI__."modules/correosexpress/views/img"."/".$fileName;



        $this->actualizarCustomerOptionsInterna("MXPS_UPLOADFILE",$path);

        $this->actualizarCustomerOptionsInterna("MXPS_CHECKUPLOADFILE",'true');



        $mensaje= array(

            'type'      => 'success',

            'title'     => 'Logo Guardado',

            'mensaje'   => '',

        );

        $retorno = array(

            'mensaje' => $mensaje,

            'imagenLogo' => $path

        );

        return $retorno;

    }



    public function guardarCustomerOptions()

    {

        $sumatorio          = 0;

        $usuarioValidate    = Tools::getValue('MXPS_USER');

        $updateCronValidate = Tools::getValue('MXPS_TRACKINGCEX');



        $id_shop            = Tools::getValue('id_shop');

        $id_shop_group      = Tools::getValue('id_shop_group');



        $sumatorio = 0;



        foreach ($_POST as $key => $value) {

            if ($key != 'action') {

                if ($key == 'CEX_CRONINTERVAL') {

                    Configuration::updateValue($key, $value, 0, 0, 0);

                } else {

                    $sumatorio += $this->actualizarCustomerOptions($key);

                }

            }

        }



        if (!empty($updateCronValidate)) {

            if ($sumatorio >= 1) {

                $mensaje = array(

                'type'      => 'success',

                'title'     => 'Actualizar cron',

                'mensaje'   => '',

                );

            } else {

                $mensaje = array(

                    'type'      => 'error',

                    'title'     => 'Actualizar cron',

                    'mensaje'   => '',

                );

            }

        }else{            

            if ($sumatorio >= 1) {

                $mensaje = array(

                        'type'      => 'success',

                        'title'     => 'Actualizar usuario',

                        'mensaje'   => '',

                    );

            } else {

                    $mensaje = array(

                    'type'      => 'error',

                    'title'     => 'Actualizar usuario',

                    'mensaje'   => '',

                    );

            }            

        }



        $retorno = array(

            'mensaje'       => $mensaje,

        );



        if (array_key_exists('MXPS_SHOW_DELETED_TRANSPORTS', $_POST)) {

            $retorno['selectTransportistas']  = $this->retornarMapeoTransportistas($id_shop, $id_shop_group);

        }



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');



        echo json_encode($retorno);

        exit;

    }



    public function retornarProductosCex($id_shop, $id_shop_group)

    {

        $table                  = _DB_PREFIX_.'configuration';

        $sql                    = "SELECT value 

                                    FROM $table 

                                    WHERE id_shop = ".(int)$id_shop." 

                                        AND id_shop_group=".(int)$id_shop_group." 

                                        AND name = 'CEX_REMITENTE_DEFECTO'";

        $id_remitente_defecto   = Db::getInstance()->getValue($sql);



        $table2             = _DB_PREFIX_.'cex_savedsenders';

        $sql                = "SELECT id_customer_code 

                                FROM $table2 

                                WHERE id_sender = ".(int)$id_remitente_defecto;

        $id_customer_code   = Db::getInstance()->getValue($sql);



        $table              = _DB_PREFIX_.'cex_savedmodeships';

        $sql                = "SELECT count(*) 

                                FROM $table

                                WHERE id_customer_code = ".(int)$id_customer_code;

        $cuantos            = Db::getInstance()->getValue($sql);



        if (empty($id_customer_code) || $cuantos == "0") {

            $sql    = "SELECT name, id_bc, 0 

                        FROM $table 

                        WHERE id_customer_code IS NULL AND id_bc not in ('44','201','202') ";

        } else {

            $sql    = "SELECT name, id_bc, checked

                        FROM $table 

                        WHERE id_bc not in ('44','201','202') AND id_customer_code =".(int)$id_customer_code

                        ;

        }



        $registros  = Db::getInstance()->ExecuteS($sql);





        return $registros;

    }



    public function guardarProductosCex()

    {

        $productos              = Tools::getValue('productos');

        $productos              = explode(';', $productos);

        $id_shop                = Tools::getValue('id_shop');

        $id_shop_group          = Tools::getValue('id_shop_group');

        

        $table                  = _DB_PREFIX_.'configuration';

        $sql                    = "SELECT value 

                                    FROM $table 

                                    WHERE id_shop = ".(int)$id_shop." 

                                        AND id_shop_group=".(int)$id_shop_group." 

                                        AND name = 'CEX_REMITENTE_DEFECTO'";

        $id_remitente_defecto   = Db::getInstance()->getValue($sql);

             

        if (empty($id_remitente_defecto)) {

            $mensaje = array(

                    'type'      => 'error',

                    'title'     => 'No remitente defecto',

                    'mensaje'   => '',

                );



            $retorno = array(

                'mensaje'               => $mensaje,

                'selectTransportistas'  => $this->retornarMapeoTransportistas($id_shop, $id_shop_group),

            );



            echo json_encode($retorno);

            return;

        }



        $table              = _DB_PREFIX_.'cex_savedsenders';

        $sql                = "SELECT id_customer_code 

                                FROM $table 

                                WHERE id_sender = ".(int)$id_remitente_defecto;

        $id_customer_code   = Db::getInstance()->getValue($sql);

        $where_checked      = '';

        $where_no_checked   = '';



        foreach ($productos as $producto) {

            $where_checked      .=  "id_bc = '".(int)$producto."' or ";

            $where_no_checked   .= "id_bc!= '".(int)$producto."' and ";

        }



        if ($where_checked != '') {

            $where_checked = Tools::substr($where_checked, 0, -3);

        }



        if ($where_no_checked != '') {

            $where_no_checked = Tools::substr($where_no_checked, 0, -4);

        }



        $table          = _DB_PREFIX_.'cex_savedmodeships';

        $sql            = "SELECT name, id_bc, checked, short_name

                            FROM $table 

                            WHERE id_customer_code = ".(int)$id_customer_code;

        $registros      = Db::getInstance()->ExecuteS($sql);

        /*

            Si hay registros para el codigo de cliente actualizamos los campos pertinentes

            Si no los hay los insertamos todos teniendo como referencial el id_customer_code null

            Y posteriormente los actualizamos siguiendo el proceso anterior

        */

        $update_check       = "";

        $update_no_checked  = "";

        if ($registros) {

            $update_check       = "UPDATE $table 

                                            SET checked = 1 

                                        WHERE (".$where_checked.") 

                                            AND id_customer_code = ".(int)$id_customer_code;

            $update_no_checked  = "UPDATE $table 

                                            SET checked = 0 

                                        WHERE (".$where_no_checked.") 

                                            AND id_customer_code = ".(int)$id_customer_code;

            Db::getInstance()->execute($update_check);

            Db::getInstance()->execute($update_no_checked);

        } else {

            $sql        = "SELECT name, id_bc, checked, short_name

                            FROM $table

                            WHERE id_customer_code IS NULL";

            $registros  = Db::getInstance()->ExecuteS($sql);



            foreach ($registros as $registro) {

                $sql    = "INSERT INTO $table (name , id_bc, id_customer_code, short_name)

                            VALUES ('".$registro['name']."', ".(int)$registro['id_bc'].", ".(int)$id_customer_code.", '".$registro['short_name']."')";

                Db::getInstance()->execute($sql);

            }



            $update_check       = "UPDATE $table 

                                        SET checked = 1 

                                        WHERE (".$where_checked.") 

                                            AND id_customer_code = ".(int)$id_customer_code;

            $update_no_checked  = "UPDATE $table 

                                        SET checked = 0 

                                        WHERE (".$where_no_checked.") 

                                            AND id_customer_code = ".(int)$id_customer_code;

            

            Db::getInstance()->execute($update_check);

            Db::getInstance()->execute($update_no_checked);

        }

        

        $mensaje = '';



        if ($update_check != "") {

            $mensaje = array(

                    'type'      => 'success',

                    'title'     => 'Guardar productos',

                    'mensaje'   => '',

                );

        } elseif (empty($id_customer_code)) {

            $mensaje = array(

            'type'      => 'error',

            'title'     => 'Guardar productos remitente',

            'mensaje'   => '',

            );

        } else {

            $mensaje = array(

                'type'      => 'error',

                'title'     => 'Guardar productos',

                'mensaje'   => '',

            );

        }

        $retorno = array(

            'mensaje'               => $mensaje,

            'selectTransportistas'  => $this->retornarMapeoTransportistas($id_shop, $id_shop_group),

        );



        echo json_encode($retorno);

    }



    public function retornarEstadosProductos()

    {

        $id_language    = Tools::getValue('id_language');

        $estados        = OrderState::getOrderStates($id_language);

        $retorno        = '';

        

        foreach ($estados as $estado) {

            $retorno    .= "<option value='".$estado['id_order_state']."'>".$this->l($estado['name'])."</option>";

        }



        return $retorno;

    }



    public function retornarSelectProductosActivosZonas($idCarrier, $id_shop, $id_shop_group)

    {

        $select             = '';

        $contenido          = '';



        $table1             = _DB_PREFIX_.'configuration';

        $table2             = _DB_PREFIX_.'cex_savedsenders';

        $sql                = "SELECT ss.id_customer_code 

                                FROM $table1 co

                                LEFT JOIN $table2 ss 

                                    ON ss.id_sender = co.value

                                WHERE  co.name = 'CEX_REMITENTE_DEFECTO'

                                    AND ((co.id_shop = ".(int)$id_shop." AND co.id_shop_group = ".(int)$id_shop_group.") 

                                    OR (co.id_shop IS NULL AND co.id_shop_group IS NULL))";

        $id_customer_code   = Db::getInstance()->getValue($sql);



        $table1             = _DB_PREFIX_.'cex_savedmodeships';

        $table2             = _DB_PREFIX_.'cex_customer_codes';

        $sql                = "SELECT  *

                                FROM $table1 sa 

                                LEFT JOIN $table2 cu

                                    ON sa.id_customer_code = cu.id

                                WHERE checked = '1' AND sa.id_customer_code = ".(int)$id_customer_code;

        $results            = Db::getInstance()->ExecuteS($sql);



        if (sizeof($results) == 0) {

            $select =" <select id='nombreProductos' name='$idCarrier' class='form-control' disabled>

                            <option value=' '>No hay productos CEX activos</option>

                       </select>";

        } else {

            $cabecera = "<select id='nombreProductos' name='$idCarrier' class='form-control'>";



            $contenido .= " <option value='0'>No corresponde a productos CEX</option>";



            foreach ($results as $result) {



                if (is_numeric(strpos($result['id_carrier'], ';'.$idCarrier.';'))) {

                    $contenido .= " <option value='".(int)$result['id_bc']."' selected >".$result['name']."</option>";

                } else {

                    $contenido .= " <option value='".(int)$result['id_bc']."' >".$result['name']."</option>";

                }



            }



            $footer = "</select>";

            $select = $cabecera.$contenido.$footer;

        }



        return $select;

    }



    public function retornarMapeoTransportistas($id_shop, $id_shop_group)

    {

        $outerHTML      = '';



        $id_language    = Tools::getValue('id_language');

        $carriers       = Carrier::getCarriers($id_language, true, true);

        $carriers2      = Carrier::getCarriers($id_language, true, false);

        $carriers3      = Carrier::getCarriers($id_language, true, false, false, null, 2);

        $carriers       = array_merge($carriers2, $carriers3, $carriers);

        $textoCarrier   = '';

        $aux            = '';

        

        $outerHTML      = '<div class="row my-4">';



        foreach ($carriers as $carrier) {

            $rowStart       = '<div class="col-12 col-xs-12 col-md-12 col-lg-12 py-0 my-1">';

            $textoCarrier   = $carrier['name'];



            if ($carrier['deleted'] == '1') {

                if (!$this->retornarCheckTransportistasBorrados()) {

                    $textoCarrier = '** '.$textoCarrier;

                } else {



                    continue;

                }

            }



            $aux = '<div id="nombreCarriersProductos" class="input-group my-0">

                        <div  id="nombreCarriers" class="input-group-prepend">

                            <span class="input-group-text">'.$textoCarrier.'</span>

                        </div>

                        '.$this->retornarSelectProductosActivosZonas($carrier["id_carrier"], $id_shop, $id_shop_group).'

                    </div>';

            $rowEnd = '</div>';

            $outerHTML .= $rowStart.$aux.$rowEnd;

            $aux = '';

        }



        return $outerHTML;

    }



    public function guardarMapeoTransportistas()

    {

        $formulario             = Tools::getValue('formulario');

        $id_shop                = Tools::getValue('id_shop');

        $id_shop_group          = Tools::getValue('id_shop_group');

        $comprobante            = 0;

        

        $table                  = _DB_PREFIX_.'configuration';

        $sql                    = "SELECT value 

                                    FROM $table 

                                    WHERE id_shop = ".(int)$id_shop." AND id_shop_group=".(int)$id_shop_group." 

                                        AND name = 'CEX_REMITENTE_DEFECTO'";

        $id_remitente_defecto   = Db::getInstance()->getValue($sql);



        $table                  = _DB_PREFIX_.'cex_savedsenders';

        $sql                    = "SELECT id_customer_code 

                                    FROM $table 

                                    WHERE id_sender = ".(int)$id_remitente_defecto;

        $id_customer_code       = Db::getInstance()->getValue($sql);



        $table                  = _DB_PREFIX_.'cex_savedmodeships';

        $sql                    = "SELECT * 

                                    FROM $table 

                                    WHERE id_customer_code =".(int)$id_customer_code;

        $productosCEX           = Db::getInstance()->ExecuteS($sql);



        foreach ($productosCEX as $producto) {

            $producto['id_carrier'] = ';';



            foreach ($formulario as $campo) {

                $valor_idbc = $campo['value'];

                $id_carrier = $campo['name'];



                if ($producto['id_bc'] == $valor_idbc) {

                    $producto['id_carrier'] .= $id_carrier.';';

                }

            }



            $table          = _DB_PREFIX_.'cex_savedmodeships';

            $sql            = "UPDATE $table 

                                SET id_carrier = '".pSQL($producto["id_carrier"])."' 

                                WHERE id_bc = '".(int)$producto['id_bc']."' 

                                    AND id_customer_code = ".(int)$id_customer_code;

            $comprobante    += Db::getInstance()->Execute($sql);

        }



        if ($comprobante >= 1) {

            $mensaje = array(

                'type'      => 'success',

                'title'     => 'Guardar transportistas',

                'mensaje'   => '',

            );

        } else {

            $mensaje = array(

                'type'      => 'error',

                'title'     => 'Guardar transportistas',

                'mensaje'   => '',

            );

        }

        $retorno = array(

            'mensaje'       => $mensaje,

        );



        echo json_encode($retorno);

    }



    public function retornarSelectMetodosPagoActivos()

    {

        $retorno = '';



        foreach (PaymentModule::getInstalledPaymentModules() as $payment) {

            $module = Module::getInstanceByName($payment['name']);



            if (Validate::isLoadedObject($module) && $module->active) {

                $retorno .=  "<option value='".$module->id."'>".$module->displayName."</option>";

            }

        }



        return $retorno;

    }



    public function comprobarIdPedidoNumShip($numcollect, $type)

    {

        $table      = _DB_PREFIX_.'cex_savedships';

        $sql        = "SELECT  count(*)

                        FROM $table

                        WHERE type= '".pSQL($type)."' 

                            AND numcollect= '".pSQL($numcollect)."' 

                            AND status='Grabado'

                            AND deleted_at is null";

        $numship    = Db::getInstance()->getValue($sql);



        if ($numship == 0 || $numship == '0') {

            return true;

        } else {

            return false;

        }

    }



    public function getInitUtilitiesForm()

    {

        $id_shop = Tools::getValue('id_shop');

        $retorno = array(

            'etiquetaDefecto'       => $this->retornarEtiqueta(),

            'multitienda'           => $this->esMultitienda(),

            'tiendas'               => $this->retornarTiendas(),

            'selectEstados'         => $this->retornarEstadosProductos(),

            'selectTransportistas'  => $this->retornarTransportistasCex($id_shop),

        );

        echo json_encode($retorno);

    }



    public function esMultitienda()

    {

        $table          = _DB_PREFIX_.'configuration';

        $sql            = "SELECT value 

                            FROM $table 

                            WHERE name = 'PS_MULTISHOP_FEATURE_ACTIVE'";

        $esMultitienda  = Db::getInstance()->getValue($sql);



        if ($esMultitienda && $esMultitienda=='1') {

            $esMultitienda = true;

        } else {

            $esMultitienda = false;

        }

        return $esMultitienda;

    }



    public function retornarTiendas()

    {

        $tiendas        = Shop::getShops();

        $retorno        = array();

        $literal        = $this->l('Tienda no seleccionada');

        $retorno[]      = array(

                            'id_shop'   => '',

                            'name'      => $literal

                        );

        foreach ($tiendas as $tienda) {

            $retorno[]  = array(

                            'id_shop'   => $tienda['id_shop'],

                            'name'      => $tienda['name']

                        );

        }

        return $retorno;

    }



    public function retornarRefenciasDia()

    {

        $fecha_explode = explode('-', Tools::getValue('fecha'));



        if (Tools::strlen($fecha_explode[0])!=4) {

            $fecha_explode  = explode('/', Tools::getValue('fecha'));

            $fecha          = $fecha_explode[2].'-'.$fecha_explode[1].'-'.$fecha_explode[0];

        } else {

            $fecha          = Tools::getValue('fecha');

        }



        $retorno            = array();



        $table              = _DB_PREFIX_.'cex_savedships';

        $sql                = "SELECT *

                                FROM $table

                                WHERE Date_format(created_at,'%Y-%m-%d') = '".pSQL($fecha)."'  

                                    AND type='Envio' AND deleted_at is null ";



        $results            = Db::getInstance()->ExecuteS($sql);



        foreach ($results as $result) {

            $aux = array(

                'idOrden'                   => $result['id_order'],

                'numCollect'                => $result['numcollect'],

                'numShip'                   => $result['numship'],

                'NombreDestinatario'        => $result['receiver_name'],

                'direccionDestino'          => $result['receiver_address'],

                'fechaGrabacion'            => $result['updated_at'],

                'nameShopOrden'             => $result['name_shop']

            );

            $retorno[] = $aux;

        }

        echo json_encode($retorno);

    }



    public function obtenerPedidosBusqueda()

    {

        $id_shop            = Tools::getValue('id_shop');

        $resumen            = $_POST['resumen'];

        $id_language        = Tools::getValue('id_language');

        $table1             = _DB_PREFIX_."configuration";

        $table2             = _DB_PREFIX_."cex_savedsenders";

        $sql                = "SELECT ss.id_customer_code 

                                FROM $table1 c

                                LEFT JOIN $table2 ss 

                                    ON ss.id_sender = c.value 

                                WHERE c.id_shop = ".(int)$id_shop." AND c.name ='CEX_REMITENTE_DEFECTO'";



        $id_customer_code   = Db::getInstance()->getValue($sql);



        if($id_customer_code == false){

            $remitenteDefecto = false;

        }else{

            $remitenteDefecto = true;

        }



        $opciones           = getCustomerOptions();

        $bultos             = retornarBultos();

        $fecha_desde        = explode('-', Tools::getValue('desde'));

        $fecha_hasta        = explode('-', Tools::getValue('hasta'));



        if (Tools::strlen($fecha_desde[0])!=4) {

            $fecha_desde    = explode('/', Tools::getValue('desde'));

            $fecha_hasta    = explode('/', Tools::getValue('hasta'));

            $desde          = $fecha_desde[2].'-'.$fecha_desde[1].'-'.$fecha_desde[0]." 00:00:00";

            $hasta          = $fecha_hasta[2].'-'.$fecha_hasta[1].'-'.$fecha_hasta[0]." 23:59:59";

        } else {

            $desde          = Tools::getValue('desde')." 00:00:00";

            $hasta          = Tools::getValue('hasta')." 23:59:59";

        }



        $retorno            = array();

        $table              = _DB_PREFIX_."cex_savedmodeships";

        $sql                = "SELECT name,id_carrier,id_bc FROM $table WHERE checked = '1' AND id_customer_code = ".(int)$id_customer_code;

        $carriers           = Db::getInstance()->ExecuteS($sql);

        $carrierIn          = '';

        

        foreach ($carriers as $carrier) {

            $carriersPrueba = explode(';', $carrier['id_carrier']);

            foreach ($carriersPrueba as $carrierPrueba) {

                if ($carrierPrueba != ';' && $carrierPrueba != '') {

                    $carrierIn  .=  $carrierPrueba.',';

                }

            }

        }

        $carrierIn          = str_replace(';', '', $carrierIn);

        $carrierIn          =  Tools::substr($carrierIn, 0, -1);

        $table1             = _DB_PREFIX_.'orders';

        $table2             = _DB_PREFIX_.'cex_savedships';

        $table3             = _DB_PREFIX_.'carrier';

        if(strcmp($resumen,'false')==0){

            $sql        = 'SELECT  o.id_order, o.id_customer, c.id_carrier, c.name,  o.current_state , IFNULL(numship,"") as numship, IFNULL(numcollect,"") as numcollect, s.updated_at, o.id_shop as idShopOrder

                        FROM '.$table3.'  c

                        RIGHT JOIN '.$table1.' o 

                            ON o.id_carrier = c.id_carrier

                            left JOIN 

                            (SELECT IFNULL(id_order,"") as id_order2, numship, numcollect, updated_at, created_at

                                    FROM '.$table2.' 

                                    WHERE type != "Recogida" AND deleted_at is null) s

                                ON o.id_order = s.id_order2 

                        WHERE o.date_add >= "'.pSQL($desde).'" AND o.date_add <= "'.pSQL($hasta).'"';

        }else{

            $fecha  = $fecha_desde[0].'-'.$fecha_desde[1].'-'.$fecha_desde[2];

            $sql    = 'SELECT  o.id_order, o.id_customer, c.id_carrier, c.name,  o.current_state , IFNULL(numship,"") as numship, IFNULL(numcollect,"") as numcollect, s.updated_at, o.id_shop as idShopOrder

                        FROM '.$table3.'  c

                        RIGHT JOIN '.$table1.' o 

                            ON o.id_carrier = c.id_carrier

                            left JOIN 

                            (SELECT IFNULL(id_order,"") as id_order2, numship, numcollect, updated_at, created_at

                                    FROM '.$table2.' 

                                    WHERE type != "Recogida" AND deleted_at is null) s

                                ON o.id_order = s.id_order2 

                                WHERE Date_format(s.created_at,"%Y-%m-%d") = "'.pSQL($fecha).'"';

        }





        $ordenes    = Db::getInstance()->ExecuteS($sql);



        if (!empty($ordenes)) {

            foreach ($ordenes as $orden) {

                $order      = new Order($orden['id_order']);

                $customer   = new Customer($orden['id_customer']);

                $numcollect = "";



                if (!empty($orden['numcollect'])) {

                    $numcollect = $orden['numcollect'];

                } else {

                    $numcollect = $orden['id_order'];

                }



                $idShop     = $orden['idShopOrder'];

                $nameShop   = getNameShopByIdShop($idShop);                



                $productoEnvio = $this->getProductcexByCarrier($orden['id_carrier'], $carriers);

                $oficina = $this->retornarDatosOficina($orden['id_order']);

                $aux = array(

                    'idOrden'       => $orden['id_order'],

                    'estado'        => $this->obtenerTextoStatus($order->current_state, $id_language),

                    'transportista' => $orden['name'],

                    'cliente'       => $customer->firstname.' '.$customer->lastname,

                    'fechaPedido'   => $order->date_add,

                    'fechaGrabacion'=> $orden['updated_at'],

                    'precio'        => $order->total_paid_tax_incl,

                   // 'oficina'       => $oficina['texto_oficina'],

                    'bultos'        => $bultos,

                    'productoSeleccionado' => $orden['name'].'-'.$productoEnvio['name'],

                    'numeroEnvio'   => $orden['numship'],

                    'numCollect'    => $numcollect,

                    'productoCex'   => $this->retornarSelectProductosEnvioOrden($productoEnvio['id_bc'], $carriers,$resumen),

                    'remitenteDefecto' => $remitenteDefecto,

                    'nameShopOrden'   => $nameShop

                );

                $retorno[] = $aux;

            }

        }else{

            $aux = array(

                'idOrden'           => "",

                'remitenteDefecto'  => $remitenteDefecto,

            );



            $retorno[] = $aux;

        }



        echo json_encode($retorno);

        exit;

    }



    private function getProductcexByCarrier($id_carrier, $array_productoscex){

        $bandera = false;

        $retorno = [

            'name' => '',

            'id_bc' => '',



        ];

        foreach($array_productoscex as $producto){

            $aux = explode(';',$producto['id_carrier']);

            $bandera = array_search($id_carrier, $aux);

            if($bandera){

                $retorno = [

                            'name' => $producto['name'],

                            'id_bc' => $producto['id_bc'],

                        ];

            }

        }

        return $retorno;







    }



    private function obtenerTextoStatus($idStatus, $id_language)

    {

        $estados = OrderState::getOrderStates($id_language);



        foreach ($estados as $estado) {

            $estado_orden = $estado['id_order_state'];



            if (strcmp($idStatus, $estado_orden)==0) {

                return $estado['name'];

            }

        }



        return '';

    }

    

    private function retornarEtiqueta()

    {        

        $results = getCustomerOptionsClave('MXPS_DEFAULTPDF');

        return $results;

    }



    private function retornarPaises($language)

    {

        $sql            = "SELECT pscl.name, psc.iso_code 

                            FROM "._DB_PREFIX_."country AS psc 

                                INNER JOIN "._DB_PREFIX_."country_lang AS pscl 

                                    ON psc.id_country = pscl.id_country 

                            WHERE psc.active='1' AND pscl.id_lang ='".(int)$language."'";

        $results        = Db::getInstance()->ExecuteS($sql);

        

        $cabecera       = "<select name='select_paises' class='form-control'>";

        $retorno        = '';



        foreach ($results as $row) {

            $retorno .= "<option value='".$row['iso_code']."' >".$row['name']."</option>";

        }



        $footer         = "</select>";

        $select         = $cabecera.$retorno.$footer;

        

        return $select;

    }



    private function retornarPaisOrden($id)

    {

        $order              = new Order($id);

        $delivery           = $order->id_address_delivery;

        $delivery_address   = new Address($delivery);

        $country_iso        = Country::getIsoById($delivery_address->id_country);



        return $country_iso;

    }



    private function retornarPaisElegido($language, $id)

    {

        $numcollect         = $id;

        $pais               = $this->retornarPaisOrden($numcollect);

        $retorno            = '';



        $sql                = "SELECT pscl.name, psc.iso_code 

                                FROM "._DB_PREFIX_."country AS psc 

                                INNER JOIN "._DB_PREFIX_."country_lang AS pscl 

                                    ON psc.id_country = pscl.id_country 

                                WHERE psc.active='1' AND pscl.id_lang ='".(int)$language."'";

        $results            = Db::getInstance()->ExecuteS($sql);



        foreach ($results as $row) {

            if (strcmp($pais, $row['iso_code'])==0) {

                $retorno = $row['iso_code'];

            }

        }

        return $retorno;

    }



    private function retornarDatosOficina($id)

    {

        $sql    = "SELECT po.id_order,ofd.codigo_oficina,ofd.texto_oficina 

                    FROM "._DB_PREFIX_."orders po 

                    INNER JOIN "._DB_PREFIX_."cex_officedeliverycorreo ofd 

                        ON (po.id_cart = ofd.id_cart) 

                    WHERE po.id_order = '".(int)$id."'";



        if ($row_data_ofi = Db::getInstance()->getRow($sql)) {

            $row_data_ofi['codigo_oficina'] = rellenarCeros($row_data_ofi['codigo_oficina'], 7);



            return $row_data_ofi;

        } else {

            return false;

        }

    }



    /**

     * @param $idOrder

     * @param $servideType

     * @return array|bool|object

     */

    private function retornarDatosProductoService($idOrder, $servideType = null)

    {

        $sql = "SELECT po.id_order, csdp.*

                FROM " . _DB_PREFIX_ . "orders po 

                INNER JOIN " . _DB_PREFIX_ . "cex_service_deliveryPoints csdp 

                    ON (po.id_cart = csdp.id_cart) 

                WHERE po.id_order = $idOrder";



        $data = Db::getInstance()->getRow($sql);

        $data['productType'] = $servideType;



        return $data;

    }



    public function retornarSelectProductosActivos($id, $id_shop, $id_shop_group)

    {

        $table1             = _DB_PREFIX_.'configuration';

        $table2             = _DB_PREFIX_.'cex_savedsenders';

        $sql                = "SELECT ss.id_customer_code 

                                FROM $table1 co

                                LEFT JOIN $table2 ss 

                                    ON ss.id_sender = co.value

                                WHERE  co.name = 'CEX_REMITENTE_DEFECTO'

                                    AND ((co.id_shop = ".(int)$id_shop." AND co.id_shop_group = ".(int)$id_shop_group.") 

                                    OR (co.id_shop IS NULL AND co.id_shop_group IS NULL))";

        $id_customer_code   = Db::getInstance()->getValue($sql);



        $table1             = _DB_PREFIX_.'cex_savedmodeships';

        $table2             = _DB_PREFIX_.'cex_customer_codes';



        $sql                = "SELECT * 

                                FROM $table1 sm 

                                LEFT JOIN $table2 cu

                                    ON sm.id_customer_code = cu.id

                                WHERE  sm.checked = '1'

                                    AND sm.id_customer_code =".(int)$id_customer_code;



        $results            = Db::getInstance()->ExecuteS($sql);

        $select             = '';

        $contenido          = '';

        $order              = new Order($id);

        $carrier_order      = $order->id_carrier;

        $carrier_order      = ';'.$carrier_order.';';



        if (sizeof($results) == 0) {

            $select         = " <select id='select_modalidad_envio'   name='select_modalidad_envio' class='form-control' disabled>

                                    <option value=' '>No hay productos CEX activos</option>

                                </select>";

        } else {

            $cabecera       = " <select id='select_modalidad_envio' name='select_modalidad_envio' class='form-control'>";

            $contenido      = '';

            $productosCEX   = $results;



            foreach ($productosCEX as $result) {

                if (is_numeric(strpos($result['id_carrier'], $carrier_order))) {

                    $contenido .= " <option value='".$result['id_bc']."' selected >".$result['name']."</option>";

                } else {

                    $contenido .= " <option value='".$result['id_bc']."' >".$result['name']."</option>";

                }

            }



            $footer         = "</select>";

            $select         = $cabecera.$contenido.$footer;

        }



        return $select;

    }



    public function retornarSelectProductosEnvioOrden($id_bc , $carriers, $resumen) {



        if(strcmp($resumen, 'true')==0){

            foreach ($carriers as $carrier) {

                if (!empty($id_bc) && is_numeric(strpos($carrier['id_bc'], $id_bc))) {

                    return $carrier['name'];

                }

            }

        }else{

                

            if (sizeof($carriers) == 0) {

                $select = " <select id='select_modalidad_envio'   name='select_modalidad_envio' class='form-control' disabled>

                                <option value=' '>No hay productos CEX activos</option>

                            </select>";

            } else {

                $cabecera = " <select id='select_modalidad_envio' name='select_modalidad_envio' class='form-control'>";

                $contenido = '';

                $contenido .= " <option value='0'>No corresponde a productos CEX</option>";



                foreach ($carriers as $carrier) {

                    if (!empty($id_bc) && is_numeric(strpos($carrier['id_bc'], $id_bc))) {

                        $contenido .= " <option value='".$carrier['id_bc']."' selected >".$carrier['name']."</option>";

                    } else {

                        $contenido .= " <option value='".$carrier['id_bc']."' >".$carrier['name']."</option>";

                    }

                }



                $footer         = "</select>";

                $select         = $cabecera.$contenido.$footer;

            }



        return $select;

        }



    }



    public function retornarPrecioPedido()

    {

        $id             = Tools::getValue('id');

        $order          = new Order($id);

        $datosOrden     = $order->getFields();

        echo $datosOrden['total_paid_tax_incl'];

    }



    protected function retornarMetodoEnvio($id)

    {

        $order          = new Order($id);

        $transpor       = $order->id_carrier;

        $id_shop        = $order->id_shop;

        $id_shop_group  = $order->id_shop_group;

        $id_shiping     = $transpor;



        $table1         = _DB_PREFIX_.'configuration';

        $table2         = _DB_PREFIX_.'cex_savedsenders';

        $sql            = "SELECT ss.id_customer_code 

                            FROM $table1 co

                            LEFT JOIN $table2 ss 

                                ON ss.id_sender = co.value

                            WHERE  co.name = 'CEX_REMITENTE_DEFECTO'

                                AND ((co.id_shop = ".(int)$id_shop." AND co.id_shop_group = ".(int)$id_shop_group.") 

                                OR (co.id_shop IS NULL AND co.id_shop_group IS NULL))";

        $id_customer_code = Db::getInstance()->getValue($sql);



        $tableName = _DB_PREFIX_ . 'cex_service_deliveryPoints';

        $sql = "SELECT service_type FROM $tableName WHERE id_cart = " . $order->id_cart;

        $serviceTypeFound = Db::getInstance()->getValue($sql);



        $result = false;



        if ($serviceTypeFound)

            $result = $this->serviceTypeNameToIDBC($serviceTypeFound);



        if (!$result) {

            $table1         = _DB_PREFIX_.'cex_savedmodeships';

            $table2         = _DB_PREFIX_.'cex_customer_codes';



            $sql = "SELECT id_bc 

                            FROM $table1 sa 

                            LEFT JOIN $table2 cu 

                                ON sa.id_customer_code = cu.id

                            WHERE id_carrier LIKE '%;" . pSQL($id_shiping) . ";%' 

                                AND cu.id =" . (int)$id_customer_code;

            $result = Db::getInstance()->getValue($sql);

        }

        

        return $result;

    }



    /**

     * @param $serviceType

     * @return int|null

     */

    private function serviceTypeNameToIDBC($serviceType) {

        $id_bc = null;



        switch ($serviceType) {



            case self::EOF_PRODUCT:

                $id_bc = self::EOF_IDBC;

                break;



            case self::CITYPAQ_PRODUCT:

                $id_bc = self::CITYPAQ_IDBC;

                break;



            case self::DISASHOP_PRODUCT:

                $id_bc = self::DISASHOP_IDBC;

                break;



            case self::MONDIAL_PRODUCT:

                $id_bc = self::MONDIAL_IDBC;

                break;

            

            case self::PTOCONV_PRODUCT:

                    $id_bc = self::PTOCONV_IDBC;

            break;    

        }



        return $id_bc;

    }



    public function comprobarRemitenteDefecto($id_shop, $id_shop_group, $id_sender)

    {

        /*

            COMPROBAMOS SI EXISTE REMITENTE DEFECTO

                SI => UPDATE

                NO => INSERT

         */

        $table          = _DB_PREFIX_.'configuration';

        $sql            = "SELECT value 

                            FROM $table 

                            WHERE name = 'CEX_REMITENTE_DEFECTO' AND id_shop = ".(int)$id_shop." 

                                AND id_shop_group = ".(int)$id_shop_group;

        $remitente      = Db::getInstance()->getValue($sql);



        if ($remitente) {

            $sql        = "UPDATE $table 

                            SET value = ".(int)$id_sender." , date_upd=NOW()

                            WHERE name = 'CEX_REMITENTE_DEFECTO' AND id_shop = ".(int)$id_shop." 

                                AND id_shop_group =".(int)$id_shop_group;

        } else {

            if ($id_sender != 0) {

                $sql    = "INSERT INTO $table (name, id_shop, id_shop_group, VALUE ,date_add, date_upd) VALUES ('CEX_REMITENTE_DEFECTO', ".(int)$id_shop.", ".(int)$id_shop_group.", ".(int)$id_sender.",NOW(),NOW())";

            } else {

                $sql    = "error";

            }

        }



        return $sql;

    }



    public function guardarRemitenteDefecto()

    {

        $id_shop            = Tools::getValue('id_shop');

        $id_shop_group      = Tools::getValue('id_shop_group');

        $id_sender          = Tools::getValue('id');



        $sql                = $this->comprobarRemitenteDefecto($id_shop, $id_shop_group, $id_sender);



        if ($sql == 'error') {

            $mensaje = array(

                'type'      => 'error',

                'title'     => 'Crear remitente defecto',

                'mensaje'   => 'No es posible actualizar el remitente defecto',

            );

        } else {

            if (Db::getInstance()->Execute($sql)) {

                $mensaje = array(

                    'type'      => 'success',

                    'title'     => 'Actualizar remitente defecto',

                    'mensaje'   => '',

                );

            } else {

                $mensaje = array(

                    'type'      => 'error',

                    'title'     => 'Crear remitente defecto',

                    'mensaje'   => 'No es posible actualizar el remitente defecto',

                );

            }

        }



        $retorno = array(

            'mensaje'               => $mensaje,

            'remitentes'            => $this->retornarRemitentes(),

            'codigos'               => $this->retornarCodigosCliente($id_shop, $id_shop_group),

            'selectCodCliente'      => $this->retornarSelectCodigosCliente($id_shop, $id_shop_group),

            'selectRemitentes'      => $this->retornarSelectRemitentes(),

            'datosRemitente'        => $this->recuperarRemitenteDefecto($id_shop, $id_shop_group),

            'productos'             => $this->retornarProductosCex($id_shop, $id_shop_group),

            'selectTransportistas'  => $this->retornarMapeoTransportistas($id_shop, $id_shop_group),

        );



        header('Access-Control-Allow-Origin: *');

        header('Content-Type:application/json');

        echo json_encode($retorno);

    }

    

    public function recuperarRemitenteDefecto($id_shop, $id_shop_group)

    {

        $table              = _DB_PREFIX_.'configuration';

        $sql                = "SELECT value 

                                FROM $table 

                                WHERE id_shop = ".(int)$id_shop." AND id_shop_group=".(int)$id_shop_group." 

                                    AND name = 'CEX_REMITENTE_DEFECTO'";

        $id_remitente_defecto = Db::getInstance()->getValue($sql);



        if (!isset($id_remitente_defecto) || empty($id_remitente_defecto)) {

            return '';

        }



        $bultos_defecto     = retornarBultos();        

        $kg_defecto         = getCustomerOptionsClave('MXPS_DEFAULTKG');



        $table              = _DB_PREFIX_.'cex_savedsenders';

        $sql                = "SELECT * 

                                FROM $table 

                                WHERE id_sender = ".(int)$id_remitente_defecto;

        $result             = Db::getInstance()->getRow($sql);

        $retorno = array(

            'name'                => $result['name'],

            'contact'             => $result['contact'],

            'address'             => $result['address'],

            'city'                => $result['city'],

            'postcode'            => $result['postcode'],

            'email'               => $result['email'],

            'phone'               => $result['phone'],

            'from_hour'           => str_pad($result['from_hour'], 2, '0', STR_PAD_LEFT),

            'from_minute'         => str_pad($result['from_minute'], 2, '0', STR_PAD_LEFT),

            'to_hour'             => str_pad($result['to_hour'], 2, '0', STR_PAD_LEFT),

            'to_minute'           => str_pad($result['to_minute'], 2, '0', STR_PAD_LEFT),

            'id_sender'           => $result['id_sender'],

            'id_customer_code'    => $result['id_customer_code'],

            'bultos_defecto'      => $bultos_defecto,

            'kg_defecto'          => $kg_defecto,

            'iso_code'            => $result['iso_code_pais'],

            'id_order_or_ref'     => getCustomerOptionsClave('MXPS_IDORREF')

        );



        return $retorno;

    }



    private function recuperarDatosEnvio($id, $idDeliveryOption = 'default')

    {

        $nota           = '';

        $order          = new Order($id);

        $datosOrden     = $order->getFields();

        $usuario        = new Customer($datosOrden['id_customer']);

        $mail = '';        

        try {            

            $datosUser      = $usuario->getFields();

            $mail           = $datosUser['email'];            

        } catch (Exception $e) {

            $mail = $usuario->email;

        }



        $mensaje        = Message::getMessagesByOrderId($id);

        if (count($mensaje)>0) {

            if ($mensaje[sizeof($mensaje)-1]['private'] == 0

                && strpos($mensaje[sizeof($mensaje)-1]['message'], "Ya puede hacer seguimiento de su pedido con referencia")=== false

                && $mensaje[sizeof($mensaje)-1]['id_customer']==$datosOrden['id_customer']) {

                $nota = $mensaje[sizeof($mensaje)-1]['message'];

            } else {

                $nota = '';

            }

        }



        $nota               = html_entity_decode($nota);

        $delivery_option    = getCustomerOptionsClave('MXPS_DEFAULTDELIVER');

        if(strcmp($idDeliveryOption, 'default') != 0){

            $delivery_option = $idDeliveryOption;

        }

        $address   = strcmp($delivery_option, 'FACTURACION') == 0 ? new Address($order->id_address_invoice) : new Address($order->id_address_delivery);

        $company   = $address->company;





        if ($company == '' || $company == null || $company == ' ') {

            $contact = $address->firstname.' '.$address->lastname;

        } else {

            $contact = $company;

        }



        $retorno = array(

            'first_name'        => trim($address->firstname),

            'last_name'         => trim($address->lastname),

            'company'           => trim($contact),

            'address'           => trim($address->address1),

            'address2'          => trim($address->address2),

            'city'              => trim($address->city),

            'postcode'          => trim($address->postcode),

            'country'           => trim($address->country),

            'telf'              => trim($address->phone),

            'movil'             => trim($address->phone_mobile),

            'email'             => trim($mail),

            'customer_message'  => Tools::substr($nota, 0, 70),

        );



        return $retorno;

    }



    private function retornarTransportistasCex($id_shop)

    {

        $retorno        = array();

        $id_language    = Tools::getValue('id_language');

        

        $table          = _DB_PREFIX_.'configuration';

        $sql            = "SELECT value 

                            FROM $table 

                            WHERE id_shop = ".(int)$id_shop." AND name = 'CEX_REMITENTE_DEFECTO'";

        $id_remitente_defecto = Db::getInstance()->getValue($sql);

        

        $table          = _DB_PREFIX_.'cex_savedsenders';

        $sql            = "SELECT id_customer_code 

                            FROM $table 

                            WHERE id_sender = ".(int)$id_remitente_defecto;

        $id_customer_code = Db::getInstance()->getValue($sql);



        $table          =_DB_PREFIX_.'cex_savedmodeships';

        $sql            = "SELECT id_carrier 

                            FROM $table 

                            WHERE id_carrier NOT LIKE ';' 

                                AND id_customer_code = ".(int)$id_customer_code;

        $metodos        = Db::getInstance()->ExecuteS($sql);



        $table2         = _DB_PREFIX_.'cex_customer_codes';

        $sql            = "SELECT count(*)

                            FROM $table sm LEFT JOIN $table2 cu

                                ON sm.id_customer_code = cu.id

                            WHERE  checked = '1'

                                AND sm.id_carrier NOT LIKE ''

                                AND sm.id_carrier NOT LIKE ';'

                                AND cu.id_shop =".(int)$id_shop;

        $cuantos        = Db::getInstance()->getValue($sql);



        if ($cuantos == 0) {

            $retorno[] = array(

                'id_bc' => $this->l('No configurado'),

                'nombre'=> $this->l('No hay métodos mapeados')

            );

        } else {

            foreach ($metodos as $metodo) {

                $id_metodo = explode(';', $metodo['id_carrier']);



                for ($i=1; $i < count($id_metodo)-1; $i++) {

                    $retorno[] = array(

                        'id_bc'     => $id_metodo[$i],

                        'nombre'    => $this->getTitleShippingMethodFromMethodId($id_language, $id_metodo[$i])

                    );

                }

            }

        }



        return $retorno;

    }



    public function retornarSavedshipsOrdenId()

    {

        $id         = Tools::getValue('id');

        $table      = _DB_PREFIX_.'cex_savedships';

        $tableHist  = _DB_PREFIX_.'cex_history';

        $sql        = "SELECT save.*,hist.fecha_recogida,hist.hora_recogida_desde,hist.hora_recogida_hasta

                       FROM $table as save

                       LEFT JOIN $tableHist as hist

                       ON save.numship=hist.numShip 

                       AND save.numcollect = hist.numCollect

                       AND (hist.type = 'Envio' OR hist.type = 'Recogida')



                       WHERE save.id_order = ".(int)$id." 

                           AND deleted_at IS NULL

                       ORDER BY save.created_at";



        $results    = Db::getInstance()->ExecuteS($sql);

        $row        ='';



        foreach ($results as $result) {

            if($result['fecha_recogida']=='0000-00-00'){

                $result['fecha_recogida']=null;

                $result['hora_recogida_desde']=null;

                $result['hora_recogida_hasta']=null;

            }

            if(strpos($result['numship'] , 'Automatic') === false)

                {

                    $enlace = '<div id="introjsIdentificador"><a href="https://s.correosexpress.com/c?n='.$result['numship'].'" target="blank">'.$result['numship'].'</a></div>';

                }else{

                    $enlace = $result['numship'];

                }





            $row    .= '<tr>';

            $row    .= '<td>

                            <span id="introjsCheckEnvios"><input type="checkbox" id="'.$result['numcollect'].'" value="'.$result['numcollect'].'" class="marcarPedidos form-control my-auto"></span>

                            <a hr.ef="https://s.correosexpress.com/c?n='.$result['numship'].'" target="blank">CorreosExpress</a>

                        </td>';

            $row    .= '<td>'.$result['date'].'</td>';

            $row    .= '<td>'.$result['numcollect'].'</td>';

            $row    .= '<td>'.$result['type'].'</td>';

            $row    .= '<td>'.$enlace.'</td>';



            $row    .= '<td>'.$result['collectfrom'].'</td>';

            $row    .= '<td>'.$result['fecha_recogida'].'</td>';

            $row    .= '<td>'.$result['hora_recogida_desde'].'</td>';

            $row    .= '<td>'.$result['hora_recogida_hasta'].'</td>';

            $row    .= '<td>'.$result['status'].'</td>';

            $row    .= '<td>

                        <span id="introjsIconoReimprimir"><a href="#" data-toggle="tooltip" data-placement="left" title="Reprint" class="ml-3" onclick="cex_generar_etiquetas_reimpresion('."'".$result['numcollect']."'".')"><i class="fa fa-print"></i></a></span>

                        <span id="introjsIconoBorrarEnvio"><a href="#" data-toggle="tooltip" data-placement="right" title="Delete" class="ml-3" onclick="borrarPeticionCex('."'".$result['numship']."', '".$result['numcollect']."'".')"><i class="fa fa-trash"></i></a></span>

            

                        </td>';



            /* con boton de modificar

            

            $row    .= '<td> <a href="#" class="ml-3" onclick="borrarPeticionCex('."'".$result['numship']."', '".$result['numcollect'].

            "'".')"><i class="fa fa-trash"></i></a>

            <a href="#" class="ml-3" onclick="modificarPeticionCex('."'".$result['numship']."', '".$result['numcollect'].

            "'".')"><i class="fa fa-pen"></i></a></td>';*/

            $row    .= '</tr>';

        }        

        echo json_encode($row);

    }



    private function getTitleShippingMethodFromMethodId($id_language, $flat_rate = '')

    {

        /*

        FiX transportistas creados por modulo.

            Array merge

            Array 1 = Transportistas normales

            Array 2 = Transportistas borrados

            Array 3 = Transportistas creados por módulos.

        */

        if (!empty($flat_rate)) {

            $carriers   = Carrier::getCarriers($id_language, true, true);

            $carriers2  = Carrier::getCarriers($id_language, true, false);

            $carriers3  = Carrier::getCarriers($id_language, true, false, false, null, 2);

            $carriers   = array_merge($carriers2, $carriers3, $carriers);



            foreach ($carriers as $carrier) {

                if (strcmp($flat_rate, $carrier['id_carrier'])==0) {

                    if ($carrier['deleted']==1) {

                        return "*".$carrier['name'];

                    }

                    return $carrier['name'];

                }

            }

        }



        return false;

    }



    public function sacarTransportistasOficina()

    {

        $id_shop        = Tools::getValue('id_shop');

        $id_shop_group  = Tools::getValue('id_shop_group');



        $table          = _DB_PREFIX_.'configuration';

        $sql            = "SELECT value 

                            FROM $table 

                            WHERE id_shop = ".(int)$id_shop." AND id_shop_group=".(int)$id_shop_group." 

                                AND name = 'CEX_REMITENTE_DEFECTO'";

        $id_remitente_defecto = Db::getInstance()->getValue($sql);



        $table          = _DB_PREFIX_.'cex_savedmodeships';

        $retorno        = array();



        $table          = _DB_PREFIX_.'cex_savedsenders';

        $sql            = "SELECT id_customer_code 

                            FROM $table 

                            WHERE id_sender = ".(int)$id_remitente_defecto;

        $id_customer_code = Db::getInstance()->getValue($sql);



        $id_cart        = Tools::getValue('cart');

        $cart           = new Cart($id_cart);

        $delivery_option= $cart->id_address_delivery;



        $table          = _DB_PREFIX_.'cex_savedmodeships';

        $sql            = "SELECT id_carrier 

                            FROM $table 

                            WHERE name = 'Entrega en Oficina' AND checked = '1' 

                                AND id_customer_code = ".$id_customer_code;

        $transportistas = Db::getInstance()->getRow($sql);

        $transportistas = Tools::substr($transportistas['id_carrier'], 1);

        $transportistas = Tools::substr($transportistas, 0, -1);

        $id_transportista= explode(';', $transportistas);



        for ($i = 0; $i < count($id_transportista); $i++) {

            $retorno[] = array(

                'id_bc'             => $id_transportista[$i],

                'delivery_option'   => $delivery_option,

            );

        }



        echo json_encode($retorno);

    }



    public function sacarProductoCheckOut()

    {

        $id_shop = Tools::getValue('id_shop');

        $id_shop_group = Tools::getValue('id_shop_group');

        $id_cart = Tools::getValue('cart');



        $table = _DB_PREFIX_ . 'configuration';

        $sql = "SELECT value 

                FROM $table 

                WHERE id_shop = " . (int)$id_shop . " 

                AND id_shop_group = " . (int)$id_shop_group . " 

                    AND name = 'CEX_REMITENTE_DEFECTO'";



        $id_remitente_defecto = Db::getInstance()->getValue($sql);



        $table = _DB_PREFIX_ . 'cex_savedsenders';

        $sql = "SELECT id_customer_code 

                FROM $table 

                WHERE id_sender = " . (int)$id_remitente_defecto;



        $id_customer_code = Db::getInstance()->getValue($sql);



        $id_cart = (int)Tools::getValue('cart');

        $cart = new Cart($id_cart);

        $delivery_option = $cart->id_address_delivery;



        $cityPaqName = self::CITYPAQ_PRODUCT;

        $mondialName = self::MONDIAL_PRODUCT;

        $disashopName = self::DISASHOP_PRODUCT;

        $eofName = self::EOF_PRODUCT;

        $PtoConv = self::PTOCONV_PRODUCT;

        $PckEcom = self::PCKECOM_PRODUCT;



        $table = _DB_PREFIX_ . 'cex_savedmodeships';

        $sql = "SELECT id_carrier, name, checked  

                FROM $table 

                WHERE (name = '$eofName' 

                           OR name = '$cityPaqName'

                           OR name = '$mondialName'

                           OR name = '$disashopName'

                           OR name = '$PtoConv'

                         --  Or name= '$PckEcom'

                    ) 

                  

                  AND id_customer_code = $id_customer_code";



        $transportistas = Db::getInstance()->executeS($sql);



        $retorno['enabled'] = [];

        $retorno['notValid'] = [];



        foreach ($transportistas as $transportistaRow) {

            preg_match_all('/\d+/', $transportistaRow['id_carrier'], $matches);

            $id_transportista = $matches[0];



            foreach ($id_transportista as $id_bc) {



                if ($transportistaRow['name'] === self::CITYPAQ_PRODUCT) {

                    $cart = new Cart($id_cart);

                    $cart_products = $cart->getProducts();

                    $storeId = (int)$cart->id_shop;



                    if (!$this->cartProductsMeetServiceRequirements($cart_products, $transportistaRow['name'], $storeId))

                        continue;



                }



                $retorno['enabled'][] = [

                    'id_bc' => $id_bc,

                    'delivery_option' => $delivery_option,

                    'name' => $transportistaRow['name'],

                    'checked' => (bool)$transportistaRow['checked']

                ];

            }

        }



        $namesToExclude = array_column($retorno['enabled'], 'name');

        $filteredArray = array_filter($transportistas, function($value) use ($namesToExclude) {

            return !in_array($value['name'], $namesToExclude) || $value["checked"] == false;

        });



        $retorno['notValid'] = array_values($filteredArray);



        echo json_encode($retorno);

    }



    /**

     * @param $cart_products

     * @param $serviceType

     * @param $storeId

     * @param $maxNumElementsInCart

     * @return bool

     */

    private function cartProductsMeetServiceRequirements($cart_products, $serviceType, $storeId, $maxNumElementsInCart = 1)

    {

        $db = Db::getInstance();

        $table = _DB_PREFIX_ . 'cex_service_products';

        $sql = "SELECT * 

                FROM $table 

                WHERE id_product = :id

                    AND id_store = $storeId

                    AND service_type = '$serviceType'

                    AND deleted_at IS NULL";



        $serviceTypeUpper = strtoupper($serviceType);

        $constant = "self::{$serviceTypeUpper}_DIMENSION_REQUIREMENTS";



        if (count($cart_products) <= $maxNumElementsInCart) {



            foreach ($cart_products as $product) {

                $sql = str_replace(':id', pSQL($product['id_product']), $sql);

                $productInCexServiceList = $db->executeS($sql);



                if ($productInCexServiceList) {



                    return true;

                }

            }



        }



        return false;

    }



    public function guardarOficinaOrden()

    {

        $table          = _DB_PREFIX_.'cex_officedeliverycorreo';

        $id_cart        = Tools::getValue('id_cart');

        $id_customer    = Tools::getValue('id_customer');

        $id_carrier     = Tools::getValue('id_carrier');

        $codigo_oficina = Tools::getValue('codigo_oficina');

        $texto_oficina  = Tools::getValue('texto_oficina');

        $alto=floatval(Tools::getValue('alto'));

        $largo=floatval(Tools::getValue('largo'));

        $ancho=floatval(Tools::getValue('ancho'));

        $response = [];



        $sql_count      = "SELECT  count(*) 

                            FROM $table 

                            WHERE id_cart=".(int)$id_cart."";

        $cuantos        = Db::getInstance()->Execute($sql_count);



        try {



            if ($cuantos != 0) {

                $sql_del = "DELETE 

                            FROM $table 

                            WHERE id_cart = " . (int)$id_cart . "";

                Db::getInstance()->Execute($sql_del);

            }



           



            if (!$id_cart){

                

                $id_order     = Tools::getValue('id_order');

                $sql_cart="select id_cart from cexPresta18.ps_orders where id_order=" .$id_order ."";

                $cart=Db::getInstance()->executeS($sql_cart);

                foreach($cart as $idCart){

                    $id_cart=$idCart['id_cart'];

                }

                 

            }



            $sql = "INSERT INTO $table (id_cart,id_carrier,id_customer,codigo_oficina,texto_oficina) 

                            VALUES (" . (int)$id_cart . "," . (int)$id_carrier . "," . (int)$id_customer . ",'". $codigo_oficina ."','" . pSQL($texto_oficina) . "')";

            Db::getInstance()->Execute($sql);



            $response = [

                'success' => true,

                'productInfo' => [

                    'alias' => $texto_oficina,

                    'code'   => $codigo_oficina,

                    'via' => [

                        'type'   => $texto_oficina,

                        'nombre' => $texto_oficina,

                        'numero' => $texto_oficina

                    ],

                ]

            ];



        } catch (Exception $e) {

            $response['error'] = $e->getMessage();

        }



        header('Content-Type:application/json');


      
        echo  json_encode($response);

        exit;

    }



    /**

     * @return void

     */

    public function guardarDeliveryPoint()

    {

        $codPunto = Tools::getValue('codPunto');

        $address = Tools::getValue('address');

        $nombrePunto = Tools::getValue('nombrePunto');

        $cpPunto = Tools::getValue('cpPunto');

        $poblacionPunto = Tools::getValue('poblacionPunto');

        $idOrder = Tools::getValue('idOrder');

        $serviceType = Tools::getValue('serviceType');

        $alto=floatval(Tools::getValue('alto'));

        $largo=floatval(Tools::getValue('largo'));

        $ancho=floatval(Tools::getValue('ancho'));



        $order = new Order($idOrder);

        $id_cart = $order->id_cart;



        $date = new DateTime();

        $tipoVia = $this->obtenerVia($address);

        $address = str_replace($tipoVia, '', $address);



        preg_match_all('!\d+\.*\d*!', $address, $numeroVia);



        if (array_key_exists(0, $numeroVia[0]))

            $numeroVia = $numeroVia[0][0];

        else

            $numeroVia = 'S/N';



        $serviceUpperName = strtoupper($serviceType);

        $serviceType = constant("self::" . $serviceUpperName . "_PRODUCT");



        $retorno = [];



        $table = _DB_PREFIX_ . 'cex_service_deliveryPoints';



        try {



            $sql = "UPDATE $table 

                        SET 

                            service_type = '$serviceType',

                            cod_punto = '$codPunto',

                            tipo_via_punto = '$tipoVia',

                            nombre_punto = '$nombrePunto',

                            nombre_via_punto = '$address',

                            numero_via_punto = '$numeroVia',

                            cp_punto = '$cpPunto',

                            poblacion_punto = '$poblacionPunto',

                            updated_at = '{$date->format('Y-m-d H:i:s')}'

                        WHERE id_cart = $id_cart";



            Db::getInstance()->Execute($sql);



            $retorno = [

                'success' => true,

                'codPunto' => $codPunto,

                'nombrePunto' => $nombrePunto,

                'address' => $address,

                'poblacionPunto' => $poblacionPunto,

                'cpPunto' => $cpPunto,

                'tipoVia' => $tipoVia,

                'numeroVia' => $numeroVia

            ];



        } catch (Exception $e) {



        }

        

        echo json_encode($retorno);

    }



    private function obtenerVia($address)

    {

        $result = 'CALLE';

        foreach (self::TIPO_VIA as $value) {

            if(str_contains($address, $value))                

                return $value;           

        }



        return $result;

    }



    public function guardarProductoOrden()

    {

        header('Content-Type:application/json');

        $id_cart = Tools::getValue('id_cart');

        $product = Tools::getValue('product');



      

        $alto=floatval(Tools::getValue('alto'));

        $largo=floatval(Tools::getValue('largo'));

        $ancho=floatval(Tools::getValue('ancho'));

        $productType = $product['type'];



        switch ($productType) {



            case self::CITYPAQ_PRODUCT:

            case self::DISASHOP_PRODUCT:

                $productCode = $product['code'];

                $productVia = $product['via'];

                $puntoName = $product['data']['alias'];



                if (array_key_exists('ptoConv', $product['data']))

                    $puntoName = $product['data']['ptoConv']['nombrePtoConv'];



                $response = $this->guardarServiceOrden(

                    $productCode,

                    $id_cart,

                    $puntoName,

                    $productVia['type'],

                    $productVia['name'],

                    $productVia['number'],

                    $product['poblacion'],

                    $product['cp'],

                    $product['type']

                );



                break;



            case self::MONDIAL_PRODUCT:



                break;

        }



        echo json_encode($response);

    }



    public function borrarProductoOrden()

    {

        header('Content-Type:application/json');

        $id_cart = Tools::getValue('id_cart');

        $response['success'] = false;



        $table = _DB_PREFIX_ . 'cex_service_deliveryPoints';

        $sql = "DELETE FROM $table WHERE id_cart = " . $id_cart ;



        $response['success'] =  $res = Db::getInstance()->Execute($sql);



        echo json_encode($response);

    }



    /**

     * @param $cod_delivery

     * @param $idCart

     * @param $nombrePunto

     * @param $tipoVia

     * @param $nombreVia

     * @param $numeroVia

     * @param $poblacion

     * @param $cp

     * @param $serviceType

     * @return array|false[]

     */

    private function guardarServiceOrden($cod_delivery, $idCart, $nombrePunto, $tipoVia, $nombreVia, $numeroVia, $poblacion, $cp, $serviceType)

    {

        $response = [

            'success' => false,

        ];

        $table = _DB_PREFIX_ . 'cex_service_deliveryPoints';



        try {



            $date = new DateTime();



            $sql = "INSERT INTO $table (id_cart, service_type, cod_punto, nombre_punto, tipo_via_punto, nombre_via_punto, numero_via_punto, poblacion_punto, cp_punto, created_at, updated_at, deleted_at) VALUES 

                            ($idCart, '$serviceType', '$cod_delivery', '$nombrePunto', '$tipoVia', '$nombreVia', '$numeroVia', '$poblacion', '$cp', '{$date->format('Y-m-d H:i:s')}', '{$date->format('Y-m-d H:i:s')}', null)

                    ON DUPLICATE KEY UPDATE updated_at = '{$date->format('Y-m-d H:i:s')}', cod_punto = '$cod_delivery', tipo_via_punto = '$tipoVia', nombre_via_punto = '$nombreVia', numero_via_punto = '$numeroVia', poblacion_punto = '$poblacion', cp_punto = '$cp', nombre_punto = '$nombrePunto', service_type = '$serviceType'";



            $res = Db::getInstance()->Execute($sql);



            $response = [

                'success' => true,

                'productInfo' => [

                    'alias' => $nombrePunto,

                    'code' => $cod_delivery,

                    'via' => [

                        'type'   => $tipoVia,

                        'nombre' => $nombreVia,

                        'numero' => $numeroVia

                    ],

                ]

            ];



        } catch (Exception $e) {

            $response['error'] = $e->getMessage();

        }



        return $response;

    }



    public function cexFormPedido(){                

        include_once(dirname(__FILE__).'/AdminRestController.php');

        $controller = new AdminRestController();

        $controller->cexFormPedidoRest();        

    }





    public function cexFormPedidoBorrar(){

        include_once(dirname(__FILE__).'/AdminRestController.php');

        $controller = new AdminRestController();

        $retorno = $controller->gestionarBorradoPedido();

        echo json_encode($retorno);

    }



    public function cexFormPedidoModificar(){

        include_once(dirname(__FILE__).'/AdminRestController.php');

        $controller = new AdminRestController();

        $retorno = $controller->gestionarModificacionPedido();

        echo json_encode($retorno);

    }





    public function cexFormPedidos(){

        include_once(dirname(__FILE__).'/AdminRestController.php');

        $controller = new AdminRestController();

        $controller->cexFormPedidosRest();      

    }

    

    public function getDeliveryMethodByCarrier($id_carrier){



        $table              = _DB_PREFIX_.'cex_savedmodeships';

        $sql                = "SELECT name,id_carrier  FROM $table WHERE id_carrier LIKE '%;$id_carrier;%'";    

        $valor              = Db::getInstance()->getValue($sql);

        return $valor;

    }



    public function cex_get_shipping_data_by_order($id_orden){

        

       

        $nombreTabla  = _DB_PREFIX_.'';

        $nombreTabla2 = _DB_PREFIX_.'';        

        $sql          = "SELECT *

                         FROM $nombreTabla meta 

                         LEFT JOIN $nombreTabla2 items

                         ON meta.order_item_id = items.order_item_id

                         WHERE items.order_id = $id_orden

                         AND items.order_item_type='shipping'";

        $shipping_item_data = Db::getInstance()->getValue($sql);    

        

        $respuesta = array();



        $respuesta['name']=$shipping_item_data[0]->order_item_name;

        $respuesta['method_title']=$shipping_item_data[0]->order_item_name;

        foreach ($shipping_item_data as $key) {

            if(strcmp("instance_id", $key->meta_key)==0){

                $respuesta['instance_id']=$key->meta_value;

            }



            if(strcmp("method_id", $key->meta_key)==0){

                $respuesta['method_id']=$key->meta_value;

            }

        }



        if (strcmp("", $respuesta['method_id'])==0){

            $respuesta['method_id']=99;

        }

        if (strcmp("", $respuesta['instance_id'])==0){

            $respuesta['instance_id']=99;

        }

        $respuesta['order_id']=$id_orden;       



        return $respuesta;

    }



    public function BorrarCarpetaLog(){

        $dirPath = dirname(__FILE__,3).'/log/';

        $lleno = glob($dirPath.'/*');

        $comprobante =false;

        $mensaje = array();

        if(count($lleno) == 0){

            $comprobante = rmdir($dirPath);

        }else{

            foreach($lleno as $archivo){

                $comprobante = unlink($archivo);

            }

            $comprobante = rmdir($dirPath);

        }



        if($comprobante){

            $mensaje= array(

                    'type'      => 'success',

                    'title'     => 'Delete Folder',

                    'mensaje'   => 'Folder deleted properly'

                );

        }else{

           $mensaje= array(

                    'type'      => 'error',

                    'title'     => 'Delete Folder',

                    'mensaje'   => 'Something wrong has happened. Check /modules/correosexpress folder'

                ); 

        }

        $retorno = array(

            'mensaje'       => $mensaje,

        );

        echo json_encode($retorno);

        exit;



    }





    public function generarLogBBDD(){

        $fileName = $_POST['nombre'];

        $retorno ='';



        switch($fileName){

            case 'history':

                $retorno = $this->generarSoporteBaseDatosHistory($fileName);

                break;

            case 'savedships':

                $retorno = $this->generarSoporteBaseDatosSavedShips($fileName);

                break;            

            case 'migrations':

                $retorno = $this->generarSoporteBaseDatosMigrations($fileName);

                break;

        }

        echo $retorno;

        exit();       

    }



    public function generarSoporteBaseDatosMigrations($fileName){

        $table          = _DB_PREFIX_.'cex_'.$fileName;

        $limit          = 25;

        $query          = "SELECT * FROM " . $table . " ORDER BY id DESC ";





        $migrations     = Db::getInstance()->ExecuteS($query);

        $result         = '';  

        foreach($migrations as $migration){

            $result.= "ID MIGRACION: ".$migration["id"]."\n";

            $result.= "\tNOMBRE MIGRACION: ".$migration["metodoEjecutado"]."\n";

            $result.= "\tFECHA CREACIÓN: ".$migration["created_at"]."\n";

            $result.= "________________________________________________________________________________________________________________________________\n\n";

        }   

        return $result;        



    }



    public function generarSoporteBaseDatosSavedShips($fileName){

        $table          = _DB_PREFIX_.'cex_'.$fileName;

        $limit          = 25;

        $query          = "SELECT * FROM " . $table . " ORDER BY id_ship DESC LIMIT ". $limit;

        $savedships     = Db::getInstance()->ExecuteS($query);

        $result         = '';  



        foreach($savedships as $savedship){

            $result.= "ID ENVIO: ".$savedship["id_ship"]."\n";

            $result.= "\tID ORDEN: ".$savedship["id_order"]."\n";

            $result.= "\tREFERENCIA ENVÍO: ".$savedship["numcollect"]."\n";

            $result.= "\tTIPO:  ".$savedship["type"]."\n";

            $result.= "\tNÚMERO DE ENVÍO:  ".$savedship["numship"]."\n";

            $result.= "\tID REMITENTE:  ".$savedship["id_sender"]."\n";

            $result.= "\tREMITENTE:  ".$savedship["collectfrom"]."\n";

            $result.= "\tCÓDIGO POSTAL:  ".$savedship["postalcode"]."\n";

            $result.= "\tPESO: ".$savedship["kg"]."\n";

            $result.= "\tBULTOS:  ".$savedship["package"]."\n";

            $result.= "\tCONTRARREEMBOLSO:  ".$savedship["payback_val"]."\n";

            $result.= "\tVALOR ASEGURADO:  ".$savedship["insured_value"]."\n";

            $result.= "\tCODIGO PRODUCTO:  ".$savedship["id_bc"]."\n";

            $result.= "\tNOMBRE PRODUCTO:  ".$savedship["mode_ship_name"]."\n";

            $result.= "\tESTADO:  ".$savedship["status"]."\n";

            $result.= "\tISO PAIS:  ".$savedship["iso_code"]."\n";

            $result.= "\tDEVOLUCIÓN ??:  ".$savedship["devolution"]."\n";

            $result.= "\tENTREGA SABADO ??:  ".$savedship["deliver_sat"]."\n";

            $result.= "\tDESTINATARIO:  ".$savedship["receiver_name"]."\n";

            $result.= "\tCÓDIGO POSTAL DESTINO:  ".$savedship["receiver_postcode"]."\n";

            $result.= "\tCÓDIGO CLIENTE:  ".$savedship["codigo_cliente"]."\n";

            $result.= "\tOFICINA CORREOS:  ".$savedship["oficina_entrega"]."\n";

            $result.= "\tESTADO DEL ENVÍO:  ".$savedship["WS_ESTADO_TRACKING"]."\n";

            $result.= "\tID TIENDA:  ".$savedship["id_shop"]."\n";

            $result.= "\tNOMBRE TIENDA:  ".$savedship["name_shop"]."\n";

            $result.= "\tCÓDIGO AT PORTUGAL:  ".$savedship["at_portugal"]."\n";

            $result.= "\tFECHA DE GRABACIÓN:  ".$savedship["created_at"]."\n";

            $result.= "\tBORRADO:  ".$savedship["deleted_at"]."\n";

            $result.= "________________________________________________________________________________________________________________________________\n\n";

        }           

        return $result;

    } 



    public function generarSoporteBaseDatosHistory($fileName)

    {

        $table      = _DB_PREFIX_.'cex_'.$fileName;

        $limit      = 25;

        $query      = "SELECT * FROM " . $table . " ORDER BY id DESC LIMIT ". $limit;

        

        $historico  = Db::getInstance()->ExecuteS($query);

        $result     = '';  

        foreach ($historico as $his) {

            $result.= "ID HISTÓRICO: ".$his["id"]."\n";

            $result.= "\tID ORDEN: ".$his["numCollect"]."\n";

            $result.= "\tTIPO:  ".$his["type"]."\n";

            $result.= "\tNÚMERO DE ENVÍO:  ".$his["numShip"]."\n";

            $result.= "\tRESULTADO:  ".$his["resultado"]."\n";

            $result.= "\tMENSAJE ERROR WS:  ".$his["mensajeRetorno"]."\n";

            $result.= "\tCÓDIGO DE RETORNO:  ".$his["codigoRetorno"]."\n";

            $result.= "\tPETICIÓN DE ENVÍO: \n\t\t ".$his["envioWS"]."\n";

            $result.= "\tRESPUESTA WS: \n\t\t ".$his["respuestaWS"]."\n";

            $result.= "\tFECHA DE GRABACIÓN:  ".$his["fecha"]."\n";

            $result.= "\tFECHA RECOGIDA:  ".$his["fecha_recogida"]."\n";

            $result.= "\tHORA RECOGIDA DESDE:  ".$his["hora_recogida_desde"]."\n";

            $result.= "\tHORA RECOGIDA HASTA:  ".$his["hora_recogida_hasta"]."\n";

            $result.= "\tCÓDIGO PRODUCTO WS:  ".$his["id_bc_ws"]."\n";

            $result.= "\tNOMBRE PRODUCTO WS:  ".$his["mode_ship_name_ws"]."\n\n";

            $result.= "________________________________________________________________________________________________________________________________\n\n";

           

        }

        return $result;

    }



    public function cex_generar_informe_cron()

    {        

        $table1 =_DB_PREFIX_.'cex_envios_cron';        

        $nombreArchivo = $_POST['nombre'];

        $retorno ='';

        $query = "SELECT id_envio_cron as id 

                    FROM $table1 e

                    WHERE e.deleted_at is null";            

        $listaIds = Db::getInstance()->ExecuteS($query);



        switch($nombreArchivo){

            case 'log_cron':

                $retorno = $this->generarLogCron($listaIds);

            break;

            case 'peticion':

                $retorno = $this->generarLogPeticionCron($listaIds);

            break;

            case 'respuesta':

                $retorno = $this->generarLogRespuestaCron($listaIds);

            break;

            default:

            break;



        }   

        echo $retorno;

        exit();

    }    



    public function generarLogCron($listaIds)

    {    

        $respuesta  = "";

        $table1     = _DB_PREFIX_.'cex_envios_cron';

        $table2     = _DB_PREFIX_.'cex_respuesta_cron';

        $table3     = _DB_PREFIX_.'cex_savedships';



        foreach($listaIds as $id){

            $id     = $id['id'];            

            $sql = "SELECT *

                        FROM $table1 e

                        RIGHT JOIN  $table2 res

                        ON e.id_envio_cron = res.id_envio_cron

                        RIGHT JOIN  $table3 sav

                        ON res.nEnvioCliente = sav.numship

                        WHERE e.deleted_at is null

                        AND e.id_envio_cron = $id

                        AND sav.type='Envio'";

            $data   = Db::getInstance()->ExecuteS($sql);



            foreach($data as $item){

                $respuesta .= "\n\n ORDEN: ". $item['id_ship'];

                $respuesta .= "\n CÓDIGO DE CLIENTE: ". $item['codCliente']."\n";

                $respuesta .= "\t- Fecha de ejecución del cron -> ".$item['created_at']."\n";

                $respuesta .= "\t- Referencia -> ".$item['numcollect']."\n";

                $respuesta .= "\t- Código de estado antes del Cron -> ".$item['estadoAntiguo']." con estado -> ".$item['status']."\n";

                $respuesta .= "\t- Estado Actual en WS -> ".$item['codigoEstado']." .con el estado -> ".$item['descripcionEstado']."\n";

            }        

        }

        $respuesta .= "\n\n\t\t\tFIN DE EJECUCIÓN DEL CRON";

        return $respuesta;

    }



    public function generarLogPeticionCron($listaIds)

    {    

        $respuesta  = "";

        $table1     = _DB_PREFIX_.'cex_envios_cron';

        $table2     = _DB_PREFIX_.'cex_respuesta_cron';

        $table3     = _DB_PREFIX_.'cex_savedships';

        $respuesta .= "######################################################################################################\n";



        foreach($listaIds as $id){

            $id  = $id['id'];

            $sql = "SELECT *

                    FROM $table1 e

                    RIGHT JOIN  $table2 res

                    ON e.id_envio_cron = res.id_envio_cron

                    RIGHT JOIN  $table3 sav

                    ON res.nEnvioCliente = sav.numship

                    WHERE e.deleted_at is null

                    AND e.id_envio_cron = $id

                    AND sav.type='Envio'";

            $data = Db::getInstance()->ExecuteS($sql);

            

            $respuesta .="\n ********************CÓDIGO DE CLIENTE: ". $data[0]['codCliente']."\n";

            $respuesta .="\n ********************PETICIÓN DE ENVÍO: \n\t". $data[0]['peticion_envio']."\n";

            foreach($data as $item){

                $respuesta .="\n\n\t ORDEN: ". $item['id_ship'];

                $respuesta .= "\t- Fecha de ejecución del cron -> ".$item['created_at']."\n";

                $respuesta .= "\t- Referencia -> ".$item['numcollect']."\n";

                $respuesta .= "\t- Número de envío -> ".$item['nEnvioCliente']."\n";

            }       

            $respuesta .= "\n######################################################################################################\n";

         

        }

        return $respuesta;

    }



    public function generarLogRespuestaCron($listaIds)

    {    

        $respuesta  = "";

        $table1     = _DB_PREFIX_.'cex_envios_cron';        



        foreach($listaIds as $id){

            $id = $id['id'];            



            $sql = "SELECT *

                    FROM $table1 e                       

                    WHERE e.deleted_at is null

                    AND e.id_envio_cron = $id";

            $data = Db::getInstance()->ExecuteS($sql);

            $aux = $data[0];



            $respuesta .="\n ********************CÓDIGO DE CLIENTE: ". $data[0]['codCliente']."\n";

            $respuesta .="\n ********************RESPUESTA DEL WS:\n".print_r(json_decode($aux['respuesta_envio']), true)."\n";

            $respuesta .= "\n######################################################################################################\n";     

        }

        return $respuesta;

    }



    /**

     * @return void

     */

    public function getProductosFromStore() {

        $productsList = [];

        $serviceType = Tools::getValue('type');

        $storeId = Tools::getValue('storeId');

        $products = Product::getProducts((int) $this->context->language->id, 0, 0, 'id_product', 'ASC', false, true);



        $table = _DB_PREFIX_ . 'cex_service_products';

        $sql = "SELECT id_product 

                FROM $table 

                WHERE id_store = $storeId 

                    AND service_type = '$serviceType'

                    AND deleted_at IS NULL

                ORDER BY 1 ASC";



        $productsInCityPaqList = Db::getInstance()->ExecuteS($sql);

        $productsId = [];



        foreach ($productsInCityPaqList as $item) {

            $productsId[] = $item['id_product'];

        }



        foreach ($products as $product) {



            if ($product['active'] && !in_array($product['id_product'], $productsId)) {

                $productToList = [

                    'name' => str_replace("'", "`", $product['name']),

                    'description' => str_replace("'", "`", $product['description']),

                    'description_short' => str_replace("'", "`", $product['description_short']),

                    'depth' => $product['depth'],

                    'height' => $product['height'],

                    'width' => $product['width'],

                    'weight' => $product['weight'],

                    'id_product' => $product['id_product'],

                    'id_shop' => $product['id_shop'],

                    'isbn' => $product['isbn'],

                    'active' => $product['active']

                ];



                $productsList[] = $productToList;

            }



        }



        header('Content-Type:application/json');



        echo json_encode([

            'products' => $productsList

        ]);

        exit;

    }



    /**

     * @return void

     */

    public function getProductosFromService() {

        $serviceType = Tools::getValue('type');

        $productsInList = [];

        $storeId = Tools::getValue('storeId');

        $table = _DB_PREFIX_ . 'cex_service_products';



        $sql = "SELECT * 

                        FROM $table 

                        WHERE id_store = $storeId 

                            AND service_type = '$serviceType'

                            AND deleted_at IS NULL

                        ORDER BY 1 ASC";



        $products = Db::getInstance()->ExecuteS($sql);



        foreach ($products as $product) {

            $productObj = new Product($product['id_product']);

            $productObj->id_product = $product['id_product'];



            if (Validate::isLoadedObject($productObj)) {

                $productObj->width = $product['ancho'];

                $productObj->height = $product['alto'];

                $productObj->depth = $product['largo'];

                $productObj->weight = $product['peso'];



                $productToList = [

                    'name' => str_replace("'", "`", $productObj->name),

                    'description' => str_replace("'", "`", $productObj->description),

                    'description_short' => str_replace("'", "`", $productObj->description_short),

                    'depth' => $productObj->depth,

                    'height' => $productObj->height,

                    'width' => $productObj->width,

                    'weight' => $productObj->weight,

                    'id_product' => $productObj->id_product,

                    'id_shop' => $productObj->id_shop_default,

                    'isbn' => $productObj->isbn,

                    'active' => $productObj->active

                ];



                $productsInList[] = $productToList;

            }



        }



        header('Content-Type:application/json');



        echo json_encode([

            'products' => $productsInList

        ]);



        exit;

    }



    /**

     * @return void

     */

    public function addProductToServiceList() {

        $list = Tools::getValue('list');



        if (!$list)

            $list = [Tools::getValue('productId')];

        else

            $list = json_decode($list, true);



        $serviceType = Tools::getValue('type');

        $storeId = Tools::getValue('storeId');

        $response = [

            'success' => false,

            'message' => ''

        ];



        foreach ($list as $productId) {

            $product = new Product($productId);



            if (Validate::isLoadedObject($product)) {

                $serviceTypeUpper = strtoupper($serviceType);

                $constant = "self::{$serviceTypeUpper}_DIMENSION_REQUIREMENTS";



                $date = new DateTime();

                $width = ($product->width > 0.0) ? 'null' : constant($constant)['width'];

                $height = ($product->height > 0.0) ? 'null' : constant($constant)['height'];

                $depth = ($product->depth > 0.0) ? 'null' : constant($constant)['depth'];

                $weight = ($product->weight > 0.0) ? 'null' : constant($constant)['weight'];



                $name = str_replace("'", "`", $product->name[1]);



                $table = _DB_PREFIX_ . 'cex_service_products';

                $sql = "INSERT INTO $table (id_product, product_name, alto, ancho, largo, peso, service_type, created_at, updated_at, deleted_at, id_store) VALUES 

                            ({$product->id}, '$name', $width, $height, $depth, $weight, '$serviceType', '{$date->format('Y-m-d H:i:s')}', 

                             '{$date->format('Y-m-d H:i:s')}', null, $storeId)

                        ON DUPLICATE KEY UPDATE updated_at = '{$date->format('Y-m-d H:i:s')}', deleted_at = null";



                $saved = Db::getInstance()->Execute($sql);



                if ($saved) {

                    $response['success'] = true;

                    $response['message'] = 'Guardado/s';

                }



            } else {

                $response['message'] = 'Product not found with id: ' . $productId;

            }

        }



        header('Content-Type:application/json');



        echo json_encode($response);

        exit;

    }



    /**

     * @return void

     */

    public function deleteProductFromServiceList() {

        $list = Tools::getValue('list');



        if (!$list)

            $list = [Tools::getValue('productId')];

        else

            $list = json_decode($list, true);



        $serviceType = Tools::getValue('type');

        $storeId = Tools::getValue('storeId');

        $response = [

            'success' => false,

            'message' => ''

        ];



        foreach ($list as $productId) {

            $product = new Product($productId);



            if (Validate::isLoadedObject($product)) {

                $date = new DateTime();

                $table = _DB_PREFIX_ . 'cex_service_products';



                $sql = "UPDATE $table 

                        SET deleted_at = '{$date->format('Y-m-d H:i:s')}'

                        WHERE id_product = {$product->id}

                            AND id_store = $storeId

                            AND service_type = '$serviceType'

                            AND deleted_at IS NULL";



                $deleted = Db::getInstance()->Execute($sql);



                if ($deleted) {

                    $response['success'] = true;

                    $response['message'] = 'Borrado/s';

                }



            } else {

                $response['message'] = 'Product not found';

            }

        }



        header('Content-Type:application/json');



        echo json_encode($response);

        exit;

    }



    public function modifyStoreProduct() {

        $productDimensions = Tools::getValue('productDimension');

        $serviceType = Tools::getValue('type');

        $storeId = Tools::getValue('storeId');



        $productId = ($productDimensions['id'] != '') ? $productDimensions['id'] : 'null';

        $width = ($productDimensions['width'] != '') ? $productDimensions['width'] : 'null';

        $height = ($productDimensions['height'] != '') ? $productDimensions['height'] : 'null';

        $depth = ($productDimensions['depth'] != '') ? $productDimensions['depth'] : 'null';

        $weight = ($productDimensions['weight'] != '') ? $productDimensions['weight'] : 'null';



        $response = [

            'success' => false,

            'message' => ''

        ];



        $product = new Product($productId);



        if (Validate::isLoadedObject($product)) {

            $date = new DateTime();

            $table = _DB_PREFIX_ . 'cex_service_products';



            $sql = "UPDATE $table 

                    SET updated_at = '{$date->format('Y-m-d H:i:s')}', 

                        ancho = " . number_format($width, 2, '.', '') . ", 

                        alto = " . number_format($height, 2, '.', '') . ", 

                        largo = " .number_format($depth, 2, '.', '') . ", 

                        peso = " . number_format($weight, 2, '.', '') . "

                    WHERE id_product = {$product->id}

                        AND id_store = $storeId

                        AND service_type = '$serviceType'

                        AND deleted_at IS NULL";



            $updated = Db::getInstance()->Execute($sql);



            $response = [

                'success' => true,

                'message' => $product->name[1]

            ];



        } else {

            $response['message'] = 'Product not found';

        }



        header('Content-Type:application/json');



        echo json_encode($response);

        exit;

    }



    function cex_insertar_price_ship (){

 



        $precioDisa=Tools::getValue('disa');

        $precioCity=Tools::getValue('city');

        $precioeof=Tools::getValue('eof');



  



      

        $table = _DB_PREFIX_ . 'cex_savedmodeships';

 

      

         

         $sqlD="UPDATE $table SET price = $precioDisa WHERE name = 'Disashop'";

         $sqlC="UPDATE $table SET price = $precioCity WHERE name = 'CityPaq'";

         $sqlE="UPDATE $table SET price = $precioeof WHERE name = 'Entrega en Oficina'";





        Db::getInstance()->Execute($sqlD);

        Db::getInstance()->Execute($sqlC);

        Db::getInstance()->Execute($sqlE);



    }



    public function cex_recoger_price_ship (){





        $eofName = self::EOF_PRODUCT;

	    $cityPaqName = self::CITYPAQ_PRODUCT;

	    $disashopName = self::DISASHOP_PRODUCT;

	    $mondialName = self::MONDIAL_PRODUCT;



        $table = _DB_PREFIX_ . 'cex_savedmodeships';

        $sql = "SELECT  name, price

				FROM $table WHERE (name = '$eofName' 

                        OR name = '$cityPaqName'

		                OR name = '$mondialName'

		                OR name = '$disashopName'

                        )";

	    $price   =   Db::getInstance()->ExecuteS($sql);



        $valores="{";

        foreach ($price as $prices) {



            $list_cost = [

                "name" => $prices['name'],

                "price" => $prices['price']

            ];



            $valores.="'".$list_cost['name']."':".$list_cost['price'].",";



        }

        $valores=rtrim($valores,",")."}";



  



      die($valores);



      





    }

    public function cex_sacar_preciotransportistas(){

  



	    $table1  = _DB_PREFIX_ . 'cex_savedmodeships';



		$sql = "SELECT  name, price

				FROM $table1 

				WHERE price is not null

				";



        $price= $price   =   Db::getInstance()->ExecuteS($sql);

                  

        $precios="{";

         foreach ($price as $prices) {



            $list_cost = [

                "name" => $prices['name'],

                "price" => $prices['price']

            ];



            $precios.="'".$list_cost['name']."':".$list_cost['price'].",";



        }

        $precios=rtrim($precios,",")."}";





        die($precios);

       

    }



    public function cex_productos_cart(){



        $carriers = Carrier::getCarriers($this->context->language->id, true, false, false, null, Carrier::ALL_CARRIERS);



 //ESTO ES VALIDO

       /* for ($i = 0; $i < count($carriers); $i++) {

            if($carriers[$i]["name"]=="Paq. Punto" || $carriers[$i]["name"]=="Pack Ecommerce"){

                 $metodo[$i]=$carriers[$i]["id_carrier"];

            }  

        }*/

//FIN ESTO ES VALIDO
$table  = _DB_PREFIX_ . 'cex_savedmodeships';


 $sql2="SELECT name as name,replace(id_carrier,';','') as id_carrier FROM $table WHERE name in ('Paq. Punto','Paq E-commerce') and id_customer_code='1'";

        //COMPROBAR SI SIENDO DISTITNTOS IDS FUNCIONA TB CORRECTAMENTE


$transportistas = Db::getInstance()->executeS($sql2);



     for ($i = 0; $i < count($transportistas); $i++) {

         //   if($transportistas[$i]["name"]=="Paq. Punto" || $transportistas[$i]["name"]=="Paq E-commerce"){
           

            $metodo[$i]=$transportistas[$i]["name"];

                 $metodo[$i]=$transportistas[$i]["id_carrier"];



                 $listado[$i]=  [

                    "name" =>  $transportistas[$i]["name"],

                    "id" =>  $transportistas[$i]["id_carrier"]

                ];


            }  


      //  }


        $width=0.0;

        $height=0.0;

        $depth=0.0;

        $weight=0.0;



       $id_cart        = Tools::getValue('id_cart');

    

       $tableCart  = _DB_PREFIX_ . 'cart_product';

       $tableProduct  = _DB_PREFIX_ . 'product';



      // $sql="SELECT p.width,p.height,p.depth,p.weight,sum(cp.quantity) as quant from $tableCart cp, $tableProduct p where cp.id_product=p.id_product and cp.id_cart='$id_cart'";
 $sql="SELECT cp.quantity,p.width,p.height,p.depth,p.weight from $tableCart cp, $tableProduct p where cp.id_product=p.id_product and cp.id_cart='$id_cart'";


      $results= Db::getInstance()->ExecuteS($sql);


   

     

foreach ($results as $item){

 

    if(($item["width"] == "0.000000") || ($item["height"] == "0.000000") || ($item["depth"] == "0.000000") /*|| ($item["quant"] > "1") */|| ($item["weight"] > "15")){



        $response = [

            'success' => false,

            'message' => "Valores a 0",

            'metodo' => json_encode($listado)

        ];

   break;


    }else{



        $width+=$item["width"] * $item["quantity"];

        $height+=$item["height"] * $item["quantity"];

        $depth+=$item["depth"] * $item["quantity"];

        $weight+=$item["weight"] * $item["quantity"];


        $tabla= _DB_PREFIX_ . "configuration";

        $sql = "SELECT value FROM ". $tabla ." WHERE name = 'PS_DIMENSION_UNIT'" ;

        $dimension_units = Db::getInstance()->getvalue($sql);



        switch ($dimension_units){

            case "in":

                //39,37 metros

                $altocv=$height/39.37;

                $anchocv=$width/39.37;

                $largocv=$depth/39.37;

                

            break;

            case "m":



                $altocv=$height;

                $anchocv=$width;

                $largocv=$depth;

                

            break;    

            case "cm":



                $altocv=$height/100;

                $anchocv=$width/100;

                $largocv=$depth/100;

                

            break; 

            case "mm":

               //0.001 metros

               $altocv=$height/1000;

               $anchocv=$width/1000;

               $largocv=$depth/1000;

            break; 

            case "yd":

               //0.941 metros



               $altocv=$height/0.941;

               $anchocv=$width/0.941;

               $largocv=$depth/0.941;

            break; 



        }

        $tabla2= _DB_PREFIX_ . "configuration";

        $sql2 = "SELECT value FROM ". $tabla2 ." WHERE name = 'PS_WEIGHT_UNIT'" ;

        $dimension_weight = Db::getInstance()->getvalue($sql2);


            switch ($dimension_weight){

            case "kg":
                //no hacemos nada ya que se recoge en Kg
                $pesoconv=$weight;
            break;
            case "g":
                $pesoconv= $weight / 1000;
            break;
            case "lbs":
               $pesoconv=$weight / 2.205;
            break;
            case "oz":
               $pesoconv= $weight / 35.274;

            break;

        }

   
       
        if (($altocv > "1.50") || ($pesoconv > "15")){

            $response = [

                'success' => false,
    
                'message' => "Valores a 0",
    
                'metodo' => json_encode($listado)
    
            ];

        }else{

        


        $response = [

            "success" => "true",

            "width" =>  "$anchocv",

            "height" => "$altocv",

            "depth" => "$largocv",

            "weight" => "$weight",
            
            'metodo' => json_encode($listado)

        ];

    }

    }

}





      echo json_encode($response) ;

      die;

    

    



}







public function cex_product_dimensions_order($id_order){

  



    $width=0.0;

    $height=0.0;

    $depth=0.0;





   $tableCart  = _DB_PREFIX_ . 'order_detail';

   $tableProduct  = _DB_PREFIX_ . 'product';



   $sql="SELECT ps_product.width,ps_product.height,ps_product.depth,ps_product.weight from $tableCart, $tableProduct where ps_order_detail.product_id=ps_product.id_product and id_order='$id_order'";



  $results= Db::getInstance()->ExecuteS($sql);





foreach ($results as $item){





    $width+=$item["width"];

    $height+=$item["height"];

    $depth+=$item["depth"];



}



$response = [

    "success" => "true",

    "width" =>  "$width",

    "height" => "$height",

    "depth" => "$depth"

];





  echo json_encode($response) ;

  die;



}



public function cex_ip_module(){



    $ip = isset($_SERVER["HTTP_X_FORWARDED_FOR"])?$_SERVER["HTTP_X_FORWARDED_FOR"]:$_SERVER["REMOTE_ADDR"];

    $dominio = $_SERVER["HTTP_HOST"];



 



        $public_ip = file_get_contents('https://api.ipify.org');



        //falta ippublica



        echo "IP1: " . $ip;

        echo("<br>");

        echo "IP2: " . $public_ip;



        





}



}

