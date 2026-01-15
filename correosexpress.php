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

 * @author    CorreosExpress/Departamento de integracion y desarrollo

 * @copyright 2015-2022 Correos Express - Grupo Correos

 * @license   LICENSE.txt

 * @email integracion.clientes@correosexpress.com

 */



include_once(dirname(__FILE__) . "/lib/migrations.php");

include_once(dirname(__FILE__) . "/lib/seeding.php");

include_once(dirname(__FILE__) . "/lib/helpers.php");



if (!defined('_PS_VERSION_')) {

    exit;

}



class CorreosExpress extends Module

{

    /**

     * @var false|string

     */

    private $_html = '';



    public function __construct()

    {

        $ps_version = explode(".", _PS_VERSION_);

        $this->name = 'correosexpress';

        $this->tab = 'shipping_logistics';

        $this->module_key = '89988ff998d0307e6bc540de73d3e00f';

        $this->version = '5.5.2';



        if ($ps_version[1] == '6') {

            $this->ps_versions_compliancy = array('min' => '1.6', 'max' => _PS_VERSION_);

        }

        if ($ps_version[1] == '7') {

            $this->ps_versions_compliancy = array('min' => '1.7', 'max' => _PS_VERSION_);

        }



        $this->author = 'IT Department';

        $this->bootstrap = true;

        $this->displayName = $this->l('CorreosExpress - Shipping Management - Tags');

        $this->description = $this->l('Module for the management of shipments and synchronization with CorreosExpress, massive recording of shipments, Multi center version.');

        $this->confirmUninstall = $this->l('Are you sure you want to uninstall the CorreosExpress module?');

        parent::__construct();

    }



    public function install()

    {

        if (parent::install()) {

            try {

                cex_migracion0();



                if (uninstallMo()) {

                    $this->unistallHooksMo();

                    registrarEjecucionMigracion("INSTALL unistallMo OK");

                }

            } catch (Exception $e) {

                registrarEjecucionMigracion("INSTALL unistallMo Failed");

            }



            install_db(0);

            $this->createTokenCEX();

            $this->createStatusCEX();

            installTab();

            multiLanguageTab();

            $this->addHooks();



            return true;

        }



        return false;

    }



    public function reset()

    {

        if (parent::uninstall()) {

            uninstallMo();

            $this->unistallHooksMo();



            cex_uninstall();

            $this->deleteCexToken();

            $this->deleteStatusCEX();

            uninstallTab();



            $ps_version = explode(".", _PS_VERSION_);



            if ($ps_version[1] == '6') {

                $this->unregisterHook('adminOrder');

                $this->unregisterHook('displayCarrierList');

                $this->unregisterHook('orderDetailDisplayed');

                $this->unregisterHook('displayHeader');

                $this->unregisterHook('displayProductAdditionalInfo');

                $this->unregisterHook('displayBackOfficeHeader');

            }



            if ($ps_version[1] == '7' || $ps_version[0] == '8') {

                $this->unregisterHook('displayProductAdditionalInfo');

                $this->unregisterHook('displayAdminOrder');

                $this->unregisterHook('displayAfterCarrier');

                $this->unregisterHook('displayBeforeCarrier');

                $this->unregisterHook('displayHeader');

                $this->unregisterHook('displayBackOfficeHeader');

            }

        }



        if (parent::install()) {

            try {

                cex_migracion0();

                if (uninstallMo()) {

                    $this->unistallHooksMo();

                    registrarEjecucionMigracion("INSTALL unistallMo OK");

                }

            } catch (Exception $e) {

                registrarEjecucionMigracion("INSTALL unistallMo Failed");

            }



            install_db(0);

            $this->createTokenCEX();

            $this->createStatusCEX();

            installTab();

            multiLanguageTab();

            $this->addHooks();

        }

    }



    public function unistallHooksMo()

    {

        try {

            if (!$this->unregisterHook('displayPaymentTop')

                || !$this->unregisterHook('displayOrderDetail')

                || !$this->unregisterHook('displayCarrierList')

                || !$this->unregisterHook('displayAdminOrder')

                || !$this->unregisterHook('extraCarrier')

                || !$this->unregisterHook('paymentTop')) {

                return false;

            } else {

                return true;

            }

        } catch (Exception $e) {

        }

    }



    public function addHooks()

    {

        $ps_version = explode(".", _PS_VERSION_);



        if ($ps_version[1] == '6') {

            $this->registerHook('adminOrder');

            $this->registerHook('displayCarrierList');

            $this->registerHook('orderDetailDisplayed');

            $this->registerHook('displayHeader');

            $this->registerHook('displayProductAdditionalInfo');

            $this->registerHook('displayBackOfficeHeader');

        }



        if ($ps_version[1] == '7' || $ps_version[0] == '8') { 

            $this->registerHook('displayProductAdditionalInfo');

            $this->registerHook('displayAdminOrder');

            $this->registerHook('displayAfterCarrier');

            $this->registerHook('displayBeforeCarrier');

            $this->registerHook('displayHeader');

            $this->registerHook('displayBackOfficeHeader');

        }

    }



    public function hookDisplayBackOfficeHeader()

    {

        $this->context->controller->addCSS(_PS_MODULE_DIR_ . $this->name . '/views/css/correosexpress-menu.css');

    }



    private function createTokenCEX()

    {

        $token = uniqid(rand(), true);

        Configuration::updateValue('CEX_TOKEN', $token, 0, 0, 0);

        $fecha = date("Y-m-d H:i:s");

        Configuration::updateValue('CEX_CRON', $fecha, 0, 0, 0);

    }



    private function createStatusCEX()

    {

        $nombreMigracion = "crearIfNotExistsEstadosCex";

        if (comporbarSiExistenEstadosCex() || comprobarEjecucionMigracion($nombreMigracion)) {

            return true;

        }



        $OrderState = new OrderState();

        $OrderState->color = '#f8dbec';

        $OrderState->name = array();

        $languages = Language::getLanguages(false);



        foreach ($languages as $language) {

            $OrderState->name[$language['id_lang']] = $this->l('En curso CEX');

        }

        $OrderState->add();



        $OrderState = new OrderState();

        $OrderState->color = '#f8dbec';

        $OrderState->name = array();

        $languages = Language::getLanguages(false);



        foreach ($languages as $language) {

            $OrderState->name[$language['id_lang']] = $this->l('Anulado CEX');

        }

        $OrderState->add();



        $OrderState = new OrderState();

        $OrderState->color = '#f8dbec';

        $OrderState->name = array();

        $languages = Language::getLanguages(false);



        foreach ($languages as $language) {

            $OrderState->name[$language['id_lang']] = $this->l('Devuelto CEX');

        }

        $OrderState->add();



        $OrderState = new OrderState();

        $OrderState->color = '#f8dbec';

        $OrderState->name = array();

        $languages = Language::getLanguages(false);



        foreach ($languages as $language) {

            $OrderState->name[$language['id_lang']] = $this->l('Entregado CEX');

        }

        $OrderState->add();



        try {

            if (registrarEjecucionMigracion("crearIfNotExistsEstadosCex")) {

                return true;

            } else {

                return false;

            }

        } catch (Exception $e) {

        }

    }



    public function uninstall()

    {

        if (parent::uninstall()) {

            uninstallMo();

            $this->unistallHooksMo();



            cex_uninstall();

            $this->deleteCexToken();

            $this->deleteStatusCEX();

            uninstallTab();



            $ps_version = explode(".", _PS_VERSION_);



            if ($ps_version[1] == '6') {

                $this->unregisterHook('adminOrder');

                $this->unregisterHook('displayCarrierList');

                $this->unregisterHook('orderDetailDisplayed');

                $this->unregisterHook('displayHeader');

                $this->unregisterHook('displayProductAdditionalInfo');

                $this->unregisterHook('displayBackOfficeHeader');

            }



            if ($ps_version[1] == '7') {

                $this->unregisterHook('displayProductAdditionalInfo');

                $this->unregisterHook('displayAdminOrder');

                $this->unregisterHook('displayAfterCarrier');

                $this->unregisterHook('displayBeforeCarrier');

                $this->unregisterHook('displayHeader');

                $this->unregisterHook('displayBackOfficeHeader');

            }



            return true;

        }



        return false;

    }



    private function deleteCexToken()

    {

        Configuration::deleteByName('CEX_TOKEN');

        Configuration::deleteByName('CEX_REMITENTE_DEFECTO');

        Configuration::deleteByName('CEX_CRON');

        Configuration::deleteByName('CEX_CRONINTERVAL');

        Configuration::deleteByName('CEX_CRON_START');

        Configuration::deleteByName('CEX_TOKEN_USER');

    }



    private function deleteStatusCEX()

    {

        $order = new OrderState();

        $estados = $order->getOrderStates(1);



        foreach ($estados as $estado) {

            if (strrpos($estado['name'], ' CEX') != null) {

                $orderState = new OrderState($estado['id_order_state']);

                $orderState->module_name = 'correos_express';

                $orderState->hidden = 1;

                $orderState->save();

            }

        }

    }



    public function getContent()

    {

        $token = Tools::getAdminToken('AdminInicio');



        $log = Tools::getAdminUrl() . "/modules/correosexpress/log/log_cron_function.txt";

        $this->context->smarty->assign('log', $log);

        $errores = Tools::getAdminUrl() . "/modules/correosexpress/log/log_ordenes.txt";

        $this->context->smarty->assign('errores', $errores);

        $peticion = Tools::getAdminUrl() . "/modules/correosexpress/log/log_rest.txt";

        $this->context->smarty->assign('peticion', $peticion);





        $this->context->controller->addCSS($this->_path . 'lib/pnotify.custom.min.css', 'all');

        $this->context->controller->addJS($this->_path . 'lib/pnotify.custom.min.js');





        $this->context->smarty->assign('id_language', $this->context->language->id);

        $this->context->smarty->assign('cex_token', $token);

        $this->context->smarty->assign('baseUrl', getURLForms());

        $this->context->smarty->assign('id_shop', $this->context->shop->id);

        $this->context->smarty->assign('id_shop_group', $this->context->shop->id_shop_group);

        $this->context->smarty->assign('id_employee', $this->context->employee->id);



        $urlEntrada = 'http://' . $_SERVER['HTTP_HOST'] . $_SERVER['PHP_SELF'];

        $this->context->smarty->assign('urlEntrada', $urlEntrada);





        return $this->display(__FILE__, 'configure.tpl');

    }



    private function initContext()

    {

        if (class_exists('Context')) {

            $this->context = Context::getContext();

        } else {

            $this->smarty;

            $this->cookie;

            $this->context = new StdClass();

        }

    }



    public function hookHeader()

    {

        return $this->hookDisplayHeader();

    }



    public function hookDisplayHeader()

    {

        $ps_version = explode(".", _PS_VERSION_);

        $token = Tools::getAdminToken('AdminInicio');



        $this->context->controller->addJS($this->_path . 'views/js/textareaCounter.js');

        $this->context->smarty->assign('cex_token', $token);

        $this->context->smarty->assign('baseUrl', getURLForms());



        if ($ps_version[1] == '6') {

            $this->_html = $this->display(__FILE__, 'cex_auxiliar_js.tpl');

        }



        if ($ps_version[1] == '7') {

            $this->_html = $this->display(__FILE__, 'cex_auxiliar_js_17.tpl');

        }



        return $this->_html;

    }



    public function hookDisplayAdminOrder($params)

    {

        $order = new Order($params['id_order']);        

        $token = Tools::getAdminToken('AdminInicio');

        $ps_version = explode(".", _PS_VERSION_);

        $this->initContext();

        $this->context->controller->addCSS($this->_path . 'lib/pnotify.custom.min.css', 'all');

        $this->context->controller->addJS($this->_path . 'lib/pnotify.custom.min.js');

        $this->context->smarty->assign('cex_token', $token);

        $this->context->smarty->assign('id_shop_order', $order->id_shop);

        $this->context->smarty->assign('id_shop', $order->id_shop);

        $this->context->smarty->assign('id_shop_group', $order->id_shop_group);

        $this->context->smarty->assign('id_language', $this->context->language->id);

        $this->context->smarty->assign('baseUrl', getURLForms());

        $this->context->smarty->assign('id_employee', $this->context->employee->id);

        $literal = $this->retornarRemitenteDefecto($order->id_shop) ? $this->l('Orden no gestionada con Correos Express, puedes asignar transportista para la tienda ') : 

                                                                      $this->l('Debe configurar un remitente por defecto, ¿Desea configurarlo ahora?');       

        $this->context->smarty->assign('literal', $literal);

        $this->context->smarty->assign('mostrarHistorico', $this->existeHistorico($params['id_order']));

        $this->context->smarty->assign('id_order', $params['id_order']);

        $this->context->smarty->assign('referencia', $order->reference);



        if ($this->retornarMetodoEnvio($params['id_order'])) {



            if ($ps_version[0] == '8' ||  ($ps_version[1] == 7 && $ps_version[2] >= 7 && $ps_version[3] >= 0)) {

                $this->_html = $this->display(__FILE__, 'template_order177.tpl');

                $this->_html .= $this->display(__FILE__, 'template_history177.tpl');

            }else {

                $this->_html = $this->display(__FILE__, 'template_order.tpl');

                $this->_html .= $this->display(__FILE__, 'template_history.tpl');

            }



        } else {

            return $this->_html = $this->display(__FILE__, 'template_no_order.tpl');            

        }



        return $this->_html;     

    }



    public function existeHistorico($id_order)

    {



        $table = _DB_PREFIX_ . 'cex_savedships';

        $sqlOffice = "SELECT id_order FROM $table 

                                    WHERE id_order = $id_order

                                    AND deleted_at is NULL";

        $existeHistorico = Db::getInstance()->getValue($sqlOffice);



        if (!empty($existeHistorico)) {

            $comprobante = true;

        } else {

            $comprobante = false;

        }



        return $comprobante;

    }



    public function hookAdminOrder($params)

    {

        $order = new Order($params['id_order']);

        $this->initContext();   

        $token = Tools::getAdminToken('AdminInicio');



        $this->context->controller->addCSS($this->_path . 'lib/pnotify.custom.min.css', 'all');

        $this->context->controller->addJS($this->_path . 'lib/pnotify.custom.min.js');



        $this->context->smarty->assign('cex_token', $token);

        $this->context->smarty->assign('id_shop_order', $order->id_shop);

        $this->context->smarty->assign('id_shop', $order->id_shop);

        $this->context->smarty->assign('id_shop_group', $order->id_shop_group);

        $this->context->smarty->assign('id_language', $this->context->language->id);

        $this->context->smarty->assign('baseUrl', getURLForms());

        $this->context->smarty->assign('id_employee', $this->context->employee->id);

        $this->context->smarty->assign('mostrarHistorico',  $this->existeHistorico($params['id_order']));

        $this->context->smarty->assign('literal', $this->l('Orden no gestionada con Correos Express, puedes asignar transportista para la tienda '));



        if ($this->retornarMetodoEnvio($params['id_order'])) {            

            $this->_html = $this->display(__FILE__, 'template_order.tpl');

            $this->_html .= $this->display(__FILE__, 'template_history.tpl');

        }else {

            $this->_html = $this->display(__FILE__, 'template_no_order.tpl');

            

        }

        return $this->_html;

    }



    private function comprobarEntregaOficinaEnTienda($id_shop)

    {

        $table_customer = _DB_PREFIX_ . 'cex_customer_codes';

        $table_savedmode = _DB_PREFIX_ . 'cex_savedmodeships';



        $sql = "SELECT COUNT(id_bc)

                        FROM $table_customer cu

                        LEFT JOIN $table_savedmode sav

                        ON cu.id = sav.id_customer_code

                        WHERE sav.id_bc = '44'

                        AND cu.id_shop = " . (int)$id_shop . "

                        AND sav.checked = 1";

        $numship = Db::getInstance()->getValue($sql);

        if ($numship == 0 || $numship == '0') {

            return false;

        } else {

            return true;

        }

    }





    public function hookDisplayCarrierList()

    {

        if ($this->comprobarEntregaOficinaEnTienda($this->context->shop->id)) {

            $token_user = Configuration::get('CEX_TOKEN_USER');

            $id_cart = $this->context->cookie->id_cart;

            $id_carrier = $this->context->cart->id_carrier;

            $id_customer = $this->context->cart->id_customer;



            $this->context->smarty->assign('cex_token_user', $token_user);

            $this->context->smarty->assign('id_shop', $this->context->shop->id);

            $this->context->smarty->assign('id_shop_group', $this->context->shop->id_shop_group);

            $this->context->smarty->assign('id_cart', $id_cart);

            $this->context->smarty->assign('id_carrier', $id_carrier);

            $this->context->smarty->assign('id_customer', $id_customer);

            $this->context->smarty->assign('baseUrl', getURLForms());

            $this->context->smarty->assign('baseWeb', Tools::getAdminUrl());

            $this->_html = $this->display(__FILE__, 'base_producto.tpl');

            return $this->_html;

        } else {

            return "";

        }



    }



    public function hookDisplayAfterCarrier()

    {

        $ps_version = explode(".", _PS_VERSION_);



        $token_user = Configuration::get('CEX_TOKEN_USER');

        $id_cart = $this->context->cookie->id_cart;

        $id_carrier = $this->context->cart->id_carrier;

        $id_customer = $this->context->cart->id_customer;



        $this->context->smarty->assign('cex_token_user', $token_user);

        $this->context->smarty->assign('id_shop', $this->context->shop->id);

        $this->context->smarty->assign('id_shop_group', $this->context->shop->id_shop_group);

        $this->context->smarty->assign('id_cart', $id_cart);

        $this->context->smarty->assign('id_carrier', $id_carrier);

        $this->context->smarty->assign('id_customer', $id_customer);

        $this->context->smarty->assign('baseUrl', getURLForms());

        $this->context->smarty->assign('baseWeb', Tools::getAdminUrl());





        if ($ps_version[0] == '8' || ($ps_version[1] == 7 && $ps_version[2] >= 7)) {



            if (Module::isInstalled('onepagecheckoutps') && Module::isEnabled('onepagecheckoutps')) {

                $this->_html = $this->display(__FILE__, 'base_productos_177opc.tpl');

            } else {

                $this->_html = $this->display(__FILE__, 'base_productos_177.tpl');

            }



        } else {



            if (Module::isInstalled('onepagecheckoutps') && Module::isEnabled('onepagecheckoutps')) {

                $this->_html = $this->display(__FILE__, 'base_productos_177opc.tpl');

            } else {

                $this->_html = $this->display(__FILE__, 'base_productos_177.tpl');

            }



        }



        return $this->_html;



    }



    public function hookDisplayOrderDetail($params)

    {

        $id_order = Tools::getValue('id_order');

        $envio = $this->retornarMetodoEnvio($id_order);



        if ($envio != null) {

            $table = _DB_PREFIX_ . 'cex_officedeliverycorreo';

            $id_cart = $params['order']->id_cart;

            $id_customer = $params['order']->id_customer;

            $id_carrier = $params['order']->id_carrier;

            $header1 = $this->l('Servicio de entrega en OFICINAS DE CORREOS');

            $labelDireccion = $this->l('Dirección :');

            $direccionOficina = "";



            $sqlOffice = "SELECT texto_oficina FROM $table 

                                        WHERE id_customer = " . (int)$id_customer . " AND id_carrier = " . (int)$id_carrier . " AND id_cart = " . (int)$id_cart . "";

            $direccionOficina = Db::getInstance()->getValue($sqlOffice);



            if (!empty($direccionOficina)) {

                $comprobante = true;

            } else {

                $comprobante = false;

            }



            $header2 = $this->l('Direccion de seguimiento');

            $labelEnvio = $this->l('Tipo de envio :');

            $url = $this->l('URL :');

            $label_seguimiento = $this->l('Enlace de seguimiento Correos Express');



            $table = _DB_PREFIX_ . 'cex_savedships';

            $sqlNumEnvio = "SELECT numship FROM $table WHERE id_order =" . (int)$id_order . " AND numship != 'Automatico' AND numship != 'Automatica' ORDER BY id_ship DESC LIMIT 1";

            $numEnvio = Db::getInstance()->ExecuteS($sqlNumEnvio);



            if (empty($numEnvio)) {

                $label_seguimiento = $this->l('El seguimiento aun no esta disponible');

                $numEnvio = '';

            } else {

                $numEnvio = $numEnvio[0]['numship'];

            }



            $table = _DB_PREFIX_ . 'cex_savedmodeships';

            $sqlProductoCex = "SELECT name FROM $table WHERE id_bc = " . (int)($envio) . "";

            $envio = Db::getInstance()->getValue($sqlProductoCex);



            $this->context->smarty->assign(

                array(

                    'header1' => $header1,

                    'labelDireccion' => $labelDireccion,

                    'direccionOficina' => $direccionOficina,

                    'comprobante' => $comprobante,

                    'header2' => $header2,

                    'labelEnvio' => $labelEnvio,

                    'url' => $url,

                    'label_seguimiento' => $label_seguimiento,

                    'numEnvio' => $numEnvio,

                    'envio' => $envio,

                )

            );



            $this->_html = $this->display(__FILE__, 'template_order_details_seguimiento.tpl');



            return $this->_html;

        }

    }



    public function retornarMetodoEnvio($id)

    {

        $order = new Order($id);

        $transpor = $order->id_carrier;

        $id_shop = $order->id_shop;

        $id_shop_group = $order->id_shop_group;



        $table = _DB_PREFIX_ . 'configuration';

        $sql = "SELECT value FROM $table 

                                WHERE id_shop_group = $id_shop_group 

                                AND id_shop = $id_shop

                                AND name = 'CEX_REMITENTE_DEFECTO'";

        $id_sender = Db::getInstance()->getValue($sql);



        $table = _DB_PREFIX_ . 'cex_savedsenders';

        $sql = "SELECT id_customer_code FROM $table 

                                WHERE  id_sender = " . (int)$id_sender;

        $id_customer_code = Db::getInstance()->getValue($sql);

        $id_shiping = $transpor;



        $table = _DB_PREFIX_ . 'cex_savedmodeships';

        $sql = "SELECT id_bc FROM $table 

                                WHERE id_carrier 

                                LIKE '%;" . pSQL($id_shiping) . ";%' AND id_customer_code = " . (int)$id_customer_code;

        $result = Db::getInstance()->getValue($sql);



        return $result;

    }



    public function retornarRemitenteDefecto($id_shop)

    {

        $table1 = _DB_PREFIX_ . "configuration";

        $table2 = _DB_PREFIX_ . "cex_savedsenders";



        $sql = "SELECT ss.id_customer_code

                                FROM $table1 c

                                LEFT JOIN $table2 ss

                                    ON ss.id_sender = c.value

                                WHERE c.id_shop = " . (int)$id_shop . " AND c.name ='CEX_REMITENTE_DEFECTO'";

        $id_customer_code = Db::getInstance()->getValue($sql);



        return $id_customer_code;

    }



}

