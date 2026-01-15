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

include_once(dirname(__FILE__)."\..\lib\migrations.php");
include_once(dirname(__FILE__)."\..\lib\helpers.php");

function upgrade_module_2_3_2($module)
{
    //file_put_contents("log_upgrade_module_2_3_2.txt", "upgrade_module_2_3_2".PHP_EOL);
    install_db(0);
    
    return true;
}
