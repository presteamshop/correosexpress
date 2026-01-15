{**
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
 *}

<div class="panel col-md-12">
    <div class="panel-heading"> {l s='Historico CEX' mod='correosexpress'}</div>
    <p> El pedido que esta revisando, no corresponde a la tienda que tiene seleccionada.</p>
    <br>
    <p>Usted esta en la tienda :{$tienda_actual|escape:'javascript':'UTF-8'}</p>
    <br>
    <p>El pedido con id:{$id_order|escape:'javascript':'UTF-8'}. Corresponde a la tienda:{$nombre_tienda_order|escape:'javascript':'UTF-8'}</p>
</div>