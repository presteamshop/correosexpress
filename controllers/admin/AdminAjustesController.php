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

class AdminAjustesController extends ModuleAdminController
{
    public function __construct()
    {
        $this->module       = 'correosexpress';
        $this->lang         = true;
        $this->bootstrap    = true;
        parent::__construct();
    }
}
