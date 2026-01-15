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

include_once(dirname(__FILE__).'/../../config/config.inc.php');
include_once(dirname(__FILE__).'/../../init.php');

include_once(dirname(__FILE__)."/lib/class_cron.php");

try {
    $cron = new CexCron();
    $cron->cron_function();
} catch (Exception $e) {
    die('Excepción capturada: '.  $e->getMessage(). "\n");
}