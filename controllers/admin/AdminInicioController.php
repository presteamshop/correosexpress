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

include_once(dirname(__FILE__)."/../../lib/helpers.php");

if (!defined('_PS_VERSION_')) {
    exit;
}

class AdminInicioController extends ModuleAdminController
{
    public function __construct()
    {
        $this->module       = 'correosexpress';
        $this->lang         = true;
        $this->context      = Context::getContext();
        $this->bootstrap    = true;
        parent::__construct();
    }
    public function initContent()
    {
        $this->show_toolbar = true;
        $this->display      = 'view';
        $this->meta_title   = $this->l('Inicio');
        parent::initContent();
    }

    public function initToolBar()
    {
        return true;
    }

    public function initToolBarTitle()
    {
        $this->toolbar_title = $this->l('Inicio');
    }
    
    public function renderView()
    {
        $token = Tools::getAdminToken('AdminInicio');

        $this->context->controller->addCSS(dirname(__FILE__).'/../../lib/pnotify.custom.min.css', 'all');
        $this->context->controller->addJS(dirname(__FILE__).'/../../lib/pnotify.custom.min.js');

        $this->context->smarty->assign('id_language', $this->context->language->id);
        $this->context->smarty->assign('id_employee', $this->context->employee->id);
        $this->context->smarty->assign('cex_token', $token);
        $this->context->smarty->assign('id_shop', $this->context->shop->id);
        $this->context->smarty->assign('id_shop_group', $this->context->shop->id_shop_group);
        $this->context->smarty->assign('baseUrl', getURLForms());

        $urlEntrada = 'http://'.$_SERVER['HTTP_HOST'].$_SERVER['PHP_SELF'];
        $this->context->smarty->assign('urlEntrada', $urlEntrada);
        
        return $this->context->smarty->fetch(dirname(__FILE__).'/../../views/templates/hook/formulario_inicial.tpl');
    }
}
