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

function upgrade_module_2_0_0($module)
{
    //  file_put_contents("log_upgrade_module_2_0_0.txt", "upgrade_module_2_0_0".PHP_EOL);
    try {
        cex_migracion0();
    } catch (Exception $e) {
    }
    
    try {
        if (uninstallMo()) {
            registrarEjecucionMigracion("UPGRADE unistallMo OK");
        }
    } catch (Exception $e) {
        registrarEjecucionMigracion("UPGRADE unistallMo Failed");
    }

    install_db(0);
    installTab();
    
    return true;
}