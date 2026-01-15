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

{if $comprobante}
	<div class="info-order box">
	<h3>{$header1|escape:'htmlall':'UTF-8'}</h3>		
		<p>
			<strong class="dark">{$labelDireccion|escape:'htmlall':'UTF-8'}</strong>
			{$direccionOficina|escape:'htmlall':'UTF-8'}
		</p>
	</div>
{/if}

<div class="info-order box">
<h3>{$header2|escape:'htmlall':'UTF-8'}</h3>		
	<p>
		<strong class="dark">{$labelEnvio|escape:'javascript':'UTF-8'}</strong>
		{$envio|escape:'htmlall':'UTF-8'}</p>
	<p>
		<strong class="dark">{$url|escape:'javascript':'UTF-8'}</strong>
		<span class="color-myaccount">
			<a href="https://s.correosexpress.com/c?n={$numEnvio|escape:'htmlall':'UTF-8'}" target="_blank" >
				{$label_seguimiento|escape:'htmlall':'UTF-8'}
			</a>
		</span>
	</p>
</div>