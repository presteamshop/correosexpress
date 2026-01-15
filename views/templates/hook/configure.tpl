{**
* NOTICE OF LICENSE
*
* This file is licenced under the Software License Agreement.
* With the purchase or the installation of the software in your application
* you accept the licence agreement.
*
* You must not modify, adapt or create derivative works of this source code
*
* @author CorreosExpress/Departamento de integracion y desarrollo
* @copyright 2015-2022 Correos Express - Grupo Correos
* @license LICENSE.txt
* @email integracion.clientes@correosexpress.com
*}
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css"
      integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous"
      xmlns="http://www.w3.org/1999/html">
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVm.Yl" crossorigin="anonymous"></script>
<!-- IE Edge Meta Tag -->
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<!-- Viewport -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="../modules/correosexpress/views/css/bootstrap.min.css" rel="stylesheet">
<link href="../modules/correosexpress/views/css/bootstrap-theme.css" rel="stylesheet">
<link href="../modules/correosexpress/views/css/fontawesome.min.css" rel="stylesheet">
<link href="../modules/correosexpress/views/css/introjs.css" rel="stylesheet">
<link href="../modules/correosexpress/views/css/introjs_modern_theme.css" rel="stylesheet">
<link href="../modules/correosexpress/views/css/pnotify.custom.min.css" rel="stylesheet">
<link href="../modules/correosexpress/views/css/correosexpress.css" rel="stylesheet">
<div id="CEX" class="CEX-panel">
    <div id="configuracion" class="CEX-container container pt-5 px-3 pr-sm-5">
        <div class="row">
            <div class="col-12 col-md-12 col-lg-12">
                <div id="CEX-cabecera" class="row mb-4 mb-sm-1 d-flex align-items-center">
                    <!--Inicio Cabecera menu opciones-->
                    <div class="col-6 col-sm-6 my-auto">
                        <h2 id="step1" class="CEX-text-blue my-0">
                            {l s='Configuración' mod='correosexpress'}</h2>                        
                    </div>
                    <div class="col-6 col-sm-6 text-right my-0">
                        <img class="img-fluid w-50" src="../modules/correosexpress/views/img/logo-correosexpress-nuevo.png">
                    </div>
                </div>
                <div class="row mb-5 d-flex align-items-center">
                    <div class="col-12 col-sm-12">
                        <div id="CEX-manualInteractivo" class="CEX-manual">
                            <fieldset class="rounded CEX-background-white border CEX-border-blue px-3">
                                <legend class="p-2 ml-2 CEX-background-blue CEX-text-white rounded w-auto border CEX-border-primary mb-3">
                                    {l s=' Manual interactivo ' mod='correosexpress'}
                                </legend>
                                <div id="contenidoManual" class="form-group mb-3 w-auto row">
                                    <div class="col-lg-6 d-flex">
                                        <input id="toggleIntroJS" checked type="checkbox" class="form-control mt-1 my-auto" onchange="checkIntroJS();">
                                        <label for="toggleIntroJS" class="m-0 my-auto mr-1 mr-sm-5 CEX-text-blue">{l s='Activar / Desactivar' mod='correosexpress'}</label>
                                        <button id="manualInteractivo" class="px-2 CEX-btn btn-large CEX-button-info my-auto" href="javascript:void(0)" onclick="introConfiguracionTPL();">
                                            {l s='Mostrar Manual interactivo' mod='correosexpress'}
                                        </button>
                                    </div>
                                    <div id="parteDerechaManual" class="col-lg-6">
                                        <a id="quickSupport" class="px-2 CEX-btn btn-large CEX-button-info my-auto" style="float:right" href="https://get.teamviewer.com/6mxd5fj" target="_blank"> {l s='Soporte Rápido' mod='correosexpress'}</a>
                                    </div>                                    
                                </div>
                            </fieldset>
                        </div>
                        <div id="CEX-manualCodigoCliente" class="CEX-manual d-none">
                            <fieldset class="rounded CEX-background-white border-0 px-3">
                                <legend class="p-2 ml-2 CEX-background-blue CEX-text-white rounded w-auto border CEX-border-primary mb-3">
                                    {l s='Manual Edición Código Cliente' mod='correosexpress'}
                                </legend>
                                <div id="contenidoManual" class="form-group mb-3 w-auto d-flex">
                                    <input id="toggleCodigoClienteJS" checked type="checkbox" class="form-control mt-1 my-auto" onchange="checkEdicionCodigoClienteJS();">
                                    <label for="toggleCodigoClienteJS" class="m-0 my-auto mr-5 CEX-text-blue">{l s='Activar / Desactivar' mod='correosexpress'}</label>
                                    <button id="manualCodigoCliente" class="CEX-btn btn-large CEX-button-grey my-auto" href="javascript:void(0)" onclick="buttonIntroEdicionCodigoCliente();">
                                        {l s='Manual interactivo Cliente' mod='correosexpress'}
                                    </button>
                                </div>
                            </fieldset>
                        </div>
                        <div id="CEX-manualRemitente" class="CEX-manual d-none">
                            <fieldset class="rounded CEX-background-white border-0 px-3">
                                <legend class="p-2 ml-2 CEX-background-blue CEX-text-white rounded w-auto border CEX-border-primary mb-3">
                                    {l s='Manual Edición Remitente' mod='correosexpress'}
                                </legend>
                                <div id="contenidoManual" class="form-group mb-3 w-auto d-flex">
                                    <input id="toggleRemitenteJS" checked type="checkbox" class="form-control mt-1 my-auto" onchange="checkEdicionRemitenteJS();">
                                    <label for="toggleRemitenteJS" class="m-0 my-auto mr-2 mr-sm-5 CEX-text-blue">{l s='Activar / Desactivar' mod='correosexpress'}</label>
                                    <button id="manualRemitente" class="CEX-btn btn-large CEX-button-info my-auto" href="javascript:void(0)" onclick="buttonIntroEdicionRemitente();">
                                        {l s='Manual interactivo Remitente' mod='correosexpress'}
                                    </button>
                                </div>
                            </fieldset>
                        </div>
                    </div>
                    <!--Fin cabecera menu opciones-->
                </div>
            </div>
        </div>
    </div>
    <div id="ajustes" class="CEX-container container mt-1 pr-sm-5">
        <div class="row mt-1">
            <div class="col-12 col-md-12 col-lg-12 CEX-paneles" id="CEX-paneles">
                <!--Contenedor de codigos de cliente-->
                <div class="accordion CEX-panel CEX-panel-primary">
                    <div class="card m-0 p-0 w-100 mw-100 border-0">
                        <div class="card-header m-0 p-0 CEX-panel-heading" id="step2">
                            <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse" data-target="#panel_codigo_cliente" aria-expanded="true" aria-controls="panel_codigo_cliente" onclick="animacionBoton('#panel_codigo_cliente');">
                                {l s='GESTIONAR CÓDIGOS DE CLIENTE' mod='correosexpress'}
                                <span id="Cex-arrow" class="float-right clickable"><i class="fas fa-chevron-down"></i></span>
                            </a>
                            <span id="iconCodigoCliente" class="CEX-iconoInfo" title="Hacer click para ver el manual de esta sección"><i class="fas fa-info-circle" onclick="checkIntroCodigoCliente('#panel_codigo_cliente');"></i></span>
                        </div>
                        <div id="panel_codigo_cliente" class="collapse" aria-labelledby="panel_codigo_cliente" data-parent="">
                            <div class="card-body border">
                                <div class="container">
                                    <div class="row">
                                        <div class="col-12 col-lg-5">
                                            <div class="input-group mb-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">{l s='Código cliente' mod='correosexpress'}</span>
                                                </div>
                                                <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="customer_code" maxlength="9" minlength="9" name='customer_code' onchange='calcularCodigoCustomer();' placeholder="{l s='Código cliente' mod='correosexpress'}" autocomplete="off">
                                                <input class="form-control rounded-left-0 rounded-right m-0" type="hidden" id="code_demand" name='code_demand'>
                                            </div>
                                            <button id="guardar_cod_cliente" class="CEX-btn CEX-button-yellow mx-auto my-3" onclick='guardarCodigoCliente();'>
                                                {l s='Añadir códigos' mod='correosexpress'}
                                            </button>
                                        </div>
                                        <div class="col-12 col-lg-7">
                                            <div class="row">
                                                <div id="saved_codes" class="col-12 d-none CEX-border-blue rounded p-0 overflow-hidden">
                                                    <table cellspacing="0" cellpadding="0" class="table table-striped m-0">
                                                    </table>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="accordion CEX-panel CEX-panel-primary">
                    <div class="card m-0 p-0 w-100 mw-100 border-0">
                        <div class="card-header m-0 p-0 CEX-panel-heading" id="step3">
                            <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse" data-target="#panel_remitentes" aria-expanded="true" aria-controls="panel_remitentes" onclick="animacionBoton('#panel_remitentes');">
                                {l s='REMITENTES' mod='correosexpress'}
                                <span id="Cex-arrow" class="float-right clickable"><i class="fas fa-chevron-down"></i></span>
                            </a>
                            <span id="iconRemitente" class="CEX-iconoInfo" title="Hacer click para ver el manual de esta sección"><i class="fas fa-info-circle" onclick="checkIntroRemitente();"></i></span>
                        </div>
                        <div id="panel_remitentes" class="collapse" aria-labelledby="panel_remitentes" data-parent="">
                            <div class="card-body border p-0 pb-3">
                                <div class="container-fluid">
                                    <div class="row">
                                        <form id="formCrearRemt" class="w-100" onsubmit="return false">
                                            <div class="row CEX-background-white px-1 py-4 mb-3 mt-0 rounded-0">
                                                <div class="col-8 offset-lg-2">
                                                    <div id="div_codigo_cliente" class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='Código cliente' mod='correosexpress'}</span>
                                                        </div>
                                                        <select id="codigo_cliente" name="codigo_cliente" class="form-control rounded-left-0 rounded-right m-0" required></select>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row" id="datosRemitente">
                                                <div class="col-12 col-sm-6 col-md-6 col-lg-6"> 
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='Nombre remitente' mod='correosexpress'}</span>
                                                        </div>
                                                        <input id="name_sender" name="name_sender" class="form-control rounded-left-0 rounded-right m-0" type="text" placeholder="{l s='Nombre remitente' mod='correosexpress'}" required>
                                                    </div>
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='Persona contacto' mod='correosexpress'}</span>
                                                        </div>
                                                        <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="contact_sender" name="contact_sender" placeholder="{l s='Persona contacto' mod='correosexpress'}" required>
                                                    </div>
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='Dirección recogida' mod='correosexpress'}</span>
                                                        </div>
                                                        <input id="address_sender" name="address_sender" class="form-control rounded-left-0 rounded-right m-0" type="text" placeholder="{l s='Dirección recogida' mod='correosexpress'}" required>
                                                    </div>
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='Población' mod='correosexpress'}</span>
                                                        </div>
                                                        <input id="city_sender" name="city_sender" class="form-control rounded-left-0 rounded-right m-0" type="text" placeholder="{l s='Población' mod='correosexpress'}" required>
                                                    </div>
                                                </div>
                                                <div class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='Código Postal' mod='correosexpress'}</span>
                                                        </div>
                                                        <input id="postcode_sender" name="postcode_sender" class="form-control rounded-left-0 rounded-right m-0" pattern="\d*" placeholder="{l s='Código Postal' mod='correosexpress'}" maxlength="8" type="text" required>
                                                    </div>
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='País' mod='correosexpress'}</span>
                                                        </div>
                                                        <select id="country_sender" name="country_sender" class="form-control rounded-left-0 rounded-right m-0" required>
                                                            <option value="ES">{l s='España' mod='correosexpress'}
                                                            </option>
                                                            <option value="PT">
                                                                {l s='Portugal' mod='correosexpress'}
                                                            </option>
                                                        </select>
                                                    </div>
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='Teléfono' mod='correosexpress'}</span>
                                                        </div>
                                                        <input id="phone_sender" name="phone_sender" class="form-control rounded-left-0 rounded-right m-0" type="tel" pattern="\d*" maxlength="9" minlength="9" placeholder="{l s='Teléfono' mod='correosexpress'}" required>
                                                    </div>
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">{l s='Correo electrónico' mod='correosexpress'}</span>
                                                        </div>
                                                        <input id="email_sender" name="email_sender" class="form-control rounded-left-0 rounded-right m-0" type="email" placeholder="{l s='Correo electrónico' mod='correosexpress'}" required>
                                                    </div>
                                                    <div id="guardarRemitenteMsn" class="col-12 col-sm-12 col-md-12 col-lg-12 d-none text-center  mb-3">
                                                        <span class="text-danger">
                                                            {l s='Para guardar los datos del remitente, primero hay que a&ntilde;adir un código de cliente.' mod='correosexpress'}
                                                        </span>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="bloqueHoraDesdeHasta" class="row">
                                                <div id="introHoraDesde" class="col-12 col-sm-6 col-lg-3 offset-lg-3 mb-3 mb-md-0">
                                                    <div class="col-12 CEX-border-blue rounded p-0 overflow-hidden">
                                                        <div class="row-fluid CEX-background-blue CEX-text-white p-1 d-flex align-items-center">
                                                        {l s='Desde' mod='correosexpress'}</div>
                                                        <div class="panel-body py-3">
                                                            <div class="container-fluid">
                                                                <div class="row">
                                                                    <div class="col-6">
                                                                        <label for="fromHH_sender" class="control-label d-block">{l s='Hora' mod='correosexpress'}</label>
                                                                        <input type="number" class="form-control" id="fromHH_sender" placeholder="0" value="" size="2" name="fromHH_sender" min=0 max=24 required>
                                                                    </div>
                                                                    <div class="col-6">
                                                                        <label for="fromMM_sender" class="control-label d-block">{l s='Minutos' mod='correosexpress'}</label>
                                                                        <input type="number" class="form-control" id="fromMM_sender" placeholder="0" value="0" size="2" name="fromMM_sender" min=0 max=60>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div id="introHoraHasta" class="col-12 col-sm-6 col-md-6 col-lg-3">
                                                    <div class="col-12 CEX-border-blue rounded p-0 overflow-hidden">
                                                        <div class="row-fluid CEX-background-blue CEX-text-white p-1 d-flex align-items-center">
                                                        {l s='Hasta' mod='correosexpress'}</div>
                                                        <div class="panel-body py-3">
                                                            <div class="container-fluid">
                                                                <div class="row">
                                                                    <div class="col-6">
                                                                        <label for="toHH_sender" class="control-label d-block">{l s='Hora' mod='correosexpress'}</label>
                                                                        <input type="number" class="form-control rounded-right" id="toHH_sender" placeholder="0" value="" size="2" name="toHH_sender" min=0 max=24 required>
                                                                    </div>
                                                                    <div class="col-6">
                                                                        <label for="toMM_sender" class="control-label d-block">{l s='Minutos' mod='correosexpress'}</label>
                                                                        <input type="number" class="form-control rounded-right" id="toMM_sender" placeholder="0" value="0" size="2" name="toMM_sender" min=0 max=60>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div> 
                                            <div class="row mt-3 mb-5">
                                                <div class="col-6 text-right">
                                                    <button id="guardarRemitente" data-toggle="tooltip" data-placement="top" title="{l s='Necesitas tener códigos de remitente' mod='correosexpress'}" name="guardarRemitente" class="CEX-btn CEX-button-success py-2 px-5" onclick="crearRemitente(event);">
                                                        {l s='Guardar' mod='correosexpress'}
                                                    </button>
                                                </div>
                                                <div class="col-6 ">
                                                    <button id="cancelar" type="reset" class="CEX-btn CEX-button-cancel px-5 py-2">
                                                        {l s='Cancelar' mod='correosexpress'}
                                                    </button>
                                                </div>
                                            </div>
                                        </form>
                                    </div>
                                    <div class="row"> 
                                        <div class="col-12 col-lg-12 my-3">
                                            <div id="tableSavedSenders" class="p-0 rounded table-responsive CEX-overflow-y-hidden">
                                                <table cellspacing="0" cellpadding="0" id="savedsenders" class="table table-striped m-0">
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row CEX-background-white pt-3 pb-2">
                                        <div class="col-12 col-md-6 col-lg-6 offset-lg-2">
                                            <div class="input-group my-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">{l s='Remitente por defecto' mod='correosexpress'}</span>
                                                </div>
                                                <select name="CEX_REMITENTE_DEFECTO" id="CEX_REMITENTE_DEFECTO" class="form-control rounded-left-0 rounded-right m-0" required>
                                                    <option value="" disabled="disabled">
                                                        {l s='No hay remitentes dados de alta' mod='correosexpress'}
                                                    </option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-12 col-md-4 col-lg-4">
                                            <div class="input-group my-3">
                                                <button id="guardarRemitenteDefecto" class="CEX-btn CEX-button-yellow d-block" onclick="guardarRemitenteDefecto();">
                                                    {l s='Guardar Remitente por defecto' mod='correosexpress'}
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="accordion CEX-panel CEX-panel-primary">
                    <div class="card m-0 p-0 w-100 mw-100 border-0">
                        <div class="card-header m-0 p-0 CEX-panel-heading" id="step4">
                            <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse" data-target="#panel_usuario" aria-expanded="true" aria-controls="panel_usuario" onclick="animacionBoton('#panel_usuario');">
                                {l s='CONFIGURACIÓN DE USUARIO' mod='correosexpress'}
                                <span id="Cex-arrow" class="float-right clickable"><i class="fas fa-chevron-down"></i></span>
                            </a>
                            <span id="iconConfiguracionUsuario" class="CEX-iconoInfo" title="Hacer click para ver el manual de esta sección"><i class="fas fa-info-circle" onclick="checkIntroConfiguracionUsuario();"></i></span>
                        </div>
                        <div id="panel_usuario" class="collapse" aria-labelledby="panel_usuario" data-parent="">
                            <div class="card-body border p-0 pt-3">
                                <div class="container-fluid">
                                    <div class="row" id="stepUser0">
                                        <div id="stepUser1" class="col-12 col-sm-3 col-md-3 col-lg-3">
                                            <div class="input-group my-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">{l s='Usuario' mod='correosexpress'}</span>
                                                </div>
                                                <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="MXPS_USER" name="MXPS_USER" placeholder="{l s='Usuario' mod='correosexpress'}" required>
                                            </div>
                                        </div>
                                        <div id="stepUser2" class="col-12 col-sm-6 col-md-4 col-lg-3">
                                            <div class="input-group my-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">{l s='Password' mod='correosexpress'}</span>
                                                </div>
                                                <input class="form-control rounded-left-0 rounded-right m-0" type="password" id="MXPS_PASSWD" name="MXPS_PASSWD" placeholder="{l s='Password' mod='correosexpress'}" required>
                                            </div>
                                        </div>
                                        <div id="stepUser21" class="col-6 col-sm-6 col-md-6 col-lg-4 mt-3 d-none">
                                            <h6 id="cex_account_title"></h6>
                                            <span id="cex_username" class="d-inline-block"></span> / <span id="cex_passw" class="d-inline-block"></span>
                                        </div>
                                        <div class="col-12 col-sm-3 col-md-3 col-lg-3">
                                            <button class="btn CEX-button-success my-3" id="guardarCredenciales" onclick="guardarCredenciales();">{l s='Guardar credenciales' mod='correosexpress'}
                                            </button>
                                            <button class="btn CEX-button-success my-3 d-none" id="editarCredenciales" onclick="editarCredenciales();">{l s='Editar Credenciales' mod='correosexpress'}
                                            </button>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-12 col-sm-12 col-md-12 col-lg-12 CEX-background-white p-3 my-3 rounded-0 d-none" id="mostrarUrl">
                                            <div class="input-group my-3">
                                                <div class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">
                                                            WebService </span>
                                                    </div>
                                                    <select name="MXPS_DEFAULTWS" id="MXPS_DEFAULTWS" class="form-control rounded-left-0 rounded-right m-0 col-lg-3" onchange="mostrarUrlWebService()">
                                                        <option value="SOAP" selected="">SOAP</option>
                                                        <option value="REST" selected="">REST</option>
                                                    </select>
                                                </div>
                                            </div>
                                            <div id="mostrarSoap">
                                                <div id="stepUser3" class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">{l s='URL Web Service (envío)' mod='correosexpress'}</span>
                                                    </div>
                                                    <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="MXPS_WSURL" name="MXPS_WSURL" value="" placeholder="{l s='URL Web Service (envío)' mod='correosexpress'}" required>
                                                </div>
                                                <div id="stepUser4" class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">{l s='URL Web Service (recogida)' mod='correosexpress'}</span>
                                                    </div>
                                                    <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="MXPS_WSURLREC" name="MXPS_WSURLREC" value="" placeholder="{l s='URL Web Service (recogida)' mod='correosexpress'}" required>
                                                </div>
                                                <div id="stepUser5" class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">{l s='URL Web Service (seguimiento)' mod='correosexpress'}</span>
                                                    </div>
                                                    <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="MXPS_WSURLSEG" name="MXPS_WSURLSEG" value="" placeholder="{l s='URL Web Service (seguimiento)' mod='correosexpress'}" required>
                                                </div>
                                            </div>
                                            <div id="mostrarRest">
                                                <div id="stepUser3_rest" class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">URL Web Service (envío)</span>
                                                    </div>
                                                    <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="MXPS_WSURL_REST" name="MXPS_WSUR_RESTL" value="" placeholder="URL Web Service (envío)" required="">
                                                </div>
                                                <div id="stepUser4_rest" class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">URL Web Service (recogida)</span>
                                                    </div>
                                                    <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="MXPS_WSURLREC_REST" name="MXPS_WSURLREC_REST" value="" placeholder="URL Web Service (recogida)" required="">
                                                </div>
                                                <div id="stepUser5_rest" class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">URL Web Service (seguimiento)</span>
                                                    </div>
                                                    <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="MXPS_WSURLSEG_REST" name="MXPS_WSURLSEG_REST" value="" placeholder="URL Web Service (seguimiento)" required="">
                                                </div>
                                            </div>
                                        </div>
                                        <div id="stepUser6" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                            <div class="input-group my-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">{l s='Bultos por defecto' mod='correosexpress'}</span>
                                                </div>
                                                <input class="form-control rounded-left-0 rounded-right m-0" type="number" min="1" id="MXPS_DEFAULTBUL" name="MXPS_DEFAULTBUL" placeholder="{l s='Número de bultos por defecto' mod='correosexpress'}" required>
                                            </div>
                                        </div>
                                        <div id="stepUser7" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                            <div class="input-group my-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">{l s='Tipo de etiqueta por defecto' mod='correosexpress'}</span>
                                                </div>
                                                <select name="MXPS_DEFAULTPDF" id="MXPS_DEFAULTPDF" class="form-control rounded-left-0 rounded-right m-0" required>
                                                    <option value="1">{l s='Adhesiva' mod='correosexpress'}
                                                    </option>
                                                    <option value="2">{l s='Medio Folio' mod='correosexpress'}
                                                    </option>
                                                    <option value="3">
                                                        {l s='Térmica' mod='correosexpress'}
                                                    </option>
                                                </select>
                                            </div>
                                        </div>
                                            <div id="stepUser8" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                <div class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text">{l s='Datos de envío para la etiqueta' mod='correosexpress'}</span>
                                                    </div>
                                                    <select name="MXPS_DEFAULTDELIVER" id="MXPS_DEFAULTDELIVER"
                                                        class="form-control rounded-left-0 rounded-right m-0" required>
                                                        <option value="ENVIO">
                                                            {l s='ENVIO' mod='correosexpress'}
                                                        </option>
                                                        <option value="FACTURACION">
                                                            {l s='FACTURACION' mod='correosexpress'}
                                                        </option>
                                                    </select>
                                                </div>
                                            </div>
                                        <div id="stepUser9" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                            <div class="input-group my-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">{l s='Método de pago contrareembolso' mod='correosexpress'}</span>
                                                </div>
                                                <select name="MXPS_DEFAULTPAYBACK" id="MXPS_DEFAULTPAYBACK" class="form-control rounded-left-0 rounded-right m-0">
                                                    <option value="ninguno">{l s='Ninguno' mod='correosexpress'}
                                                    </option>
                                                    <option value="ps_checkpayment">
                                                        {l s='Pagos por cheque' mod='correosexpress'}</option>
                                                    <option value="ps_wirepayment">
                                                        {l s='Pagos por transferencia bancaria' mod='correosexpress'}
                                                    </option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row CEX-background-white px-0 my-3 rounded-0">
                                        <div class="col-12">
                                            <div id="stepUserLog" class="row">
                                                <div class="col-12">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text"><input type="checkbox" class="form-control m-0 before" name="MXPS_CHECK_LOG" id="MXPS_CHECK_LOG"></span>
                                                        </div>
                                                        <input readonly type="text"
                                                               class="form-control rounded-left-0 rounded-right m-0"
                                                               aria-label="{l s='Activar la generación de archivos de log' mod='correosexpress'}"
                                                               value="{l s='Activar la generación de archivos de log' mod='correosexpress'}">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div id="stepUserLog" class="row">
                                                <div class="col-12">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text"><input type="checkbox" class="form-control m-0 before" name="MXPS_IDORREF" id="MXPS_IDORREF"></span>
                                                        </div>
                                                        <input readonly type="text"
                                                               class="form-control rounded-left-0 rounded-right m-0"
                                                               aria-label="{l s='Añadir la referencia del pedido a la etiqueta en lugar del Id' mod='correosexpress'}"
                                                               value="{l s='Añadir la referencia del pedido a la etiqueta en lugar del Id'}">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div id="stepUser10" class="row">
                                                <div class="col-12">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text"><input type="checkbox" class="form-control m-0" name="MXPS_ENABLESHIPPINGTRACK" id="MXPS_ENABLESHIPPINGTRACK"></span>
                                                        </div>
                                                        <input readonly type="text" class="form-control rounded-left-0 rounded-right m-0" aria-label="Activar enlace de seguimiento en el historial de compras del cliente" value="{l s='Activar enlace de seguimiento en el historial de compras del cliente' mod='correosexpress'}">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="stepUser11" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                            <div class="input-group my-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">
                                                        <input type="checkbox" class="form-control m-0" name="MXPS_LABELSENDER" id="MXPS_LABELSENDER" onclick="mostrarRemitenteAlternativo();">
                                                    </span>
                                                </div>
                                                <input readonly type="text" class="form-control rounded-left-0 rounded-right m-0" aria-label="Texto alternativo del remitente" value="{l s='Texto alternativo del remitente' mod='correosexpress'}">
                                            </div>
                                        </div>
                                        <div class="col-12 col-sm-6 col-md-6 col-lg-6" id="remitenteAlt">
                                            <div class="input-group my-3">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">{l s='Texto alternativo del remitente' mod='correosexpress'}
                                                    </span>
                                                </div>
                                                <input class="form-control rounded-left-0 rounded-right m-0" type="text" id="MXPS_LABELSENDER_TEXT" name="MXPS_LABELSENDER_TEXT" value="" step="0.01">
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div class="row">
                                                <div id="stepUser12" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text" id="MXPS_DEFAULTKG_SPAN">
                                                                <input type="checkbox" name="MXPS_ENABLEWEIGHT" id="MXPS_ENABLEWEIGHT" class="form-control m-0" onclick="mostrarPesoDefecto();">
                                                            </span>
                                                        </div>
                                                        <input readonly type="text" class="form-control rounded-left-0 rounded-right m-0" aria-label="{l s='Activar peso por defecto' mod='correosexpress'}" value="{l s='Activar peso por defecto' mod='correosexpress'}">
                                                    </div>
                                                </div>
                                                <div id="pesodefecto" class="col-12 col-sm-6 col-md-6 col-lg-6 d-none">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span id="unidadMedida" class="input-group-text">{l s='Peso por defecto' mod='correosexpress'}
                                                                <span></span>
                                                            </span>
                                                        </div>
                                                        <input class="form-control rounded-left-0 rounded-right m-0" type="number" id="MXPS_DEFAULTKG" name='MXPS_DEFAULTKG' value="" step="0.01">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div class="row">
                                                <div id="stepUser14" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text" id="MXPS_NODATAPROTECTION_SPAN">
                                                                <i class="fas fa-info-circle" data-toogle="tooltip" title="{l s='Información legal pertinente a mostrar' mod='correosexpress'}"></i>
                                                                <input type="checkbox" name="MXPS_NODATAPROTECTION" id="MXPS_NODATAPROTECTION" class="form-control m-0 ml-1" onchange="mostrarProteccionDatos();">
                                                            </span>
                                                        </div>
                                                        <input readonly type="text" class="form-control rounded-left-0 rounded-right m-0" aria-label="{l s='Acepto alterar la referencia de los productos en los envios.' mod='correosexpress'}" value="{l s='Acepto alterar la referencia de los productos en los envios' mod='correosexpress'}">
                                                    </div>
                                                </div>
                                                <div id="proteccionDatos" class="col-12 col-sm-6 col-md-6 col-lg-6 d-none">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text">
                                                                {l s='Datos a mostrar en etiqueta' mod='correosexpress'}
                                                            </span>
                                                        </div>
                                                        <select name="MXPS_DATAPROTECTIONVALUE" id="MXPS_DATAPROTECTIONVALUE" class="form-control rounded-left-0 rounded-right m-0">
                                                            <option value="1">{l s='ID' mod='correosexpress'}</option>
                                                            <option value="2">{l s='NOMBRE' mod='correosexpress'}</option>
                                                            <option value="3">{l s='SKU' mod='correosexpress'}</option>
                                                            <option value="4">{l s='VACÍO' mod='correosexpress'}</option>

                                                        </select>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <div class="row">
                                                <div id="stepUser13" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                    <div class="input-group my-3">
                                                        <div class="input-group-prepend">
                                                            <span class="input-group-text" id="MXPS__SPAN">
                                                                <input type="checkbox" name="MXPS_CHECKUPLOADFILE" id="MXPS_CHECKUPLOADFILE" class="form-control m-0"">
                                                            </span>
                                                        </div>
                                                        <input readonly type="text" class="form-control rounded-left-0 rounded-right m-0" aria-label="{l s='Cambiar Logo de las Etiquetas' mod='correosexpress'}" value="{l s='Cambiar Logo de las Etiquetas' mod='correosexpress'}">
                                                    </div>
                                                </div>
                                                <div id="mostrarLogo" class="col-12 col-sm-6 col-md-6 col-lg-6 mb-3 d-none">
                                                    <div class="input-group my-3">
                                                        <div>
                                                            <div class="d-none">
                                                                <input type="file" id="MXPS_UPLOADFILE" name="MXPS_UPLOADFILE" class="CEX-file-input">
                                                            </div>
                                                        </div>
                                                        <div id="mostrarImagenLogo" class="d-none">
                                                            <div class="input-group">
                                                                <div class="input-group-prepend" id="divImagenLogo">
                                                                    <img class="img-logo w-50" id="imagenLogoEtiqueta" src="">
                                                                    <div class="row d-block">
                                                                        <div class="col">
                                                                            <i class="fas fa-file-upload fa-2x ml-3 mt-2 CEX-text-blue" data-toogle="tooltip" title="{l s='Cambiar Imagen' mod='correosexpress'}" onclick="abrirBuscarImagen();"></i>
                                                                        </div>
                                                                        <div class="col">
                                                                            <i class="fas fa-trash-alt fa-2x ml-3 mt-2 text-danger" data-toogle="tooltip" title="{l s='Eliminar Imagen' mod='correosexpress'}" onclick="eliminarImagen();"></i>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>       
                                        </div>  
                                    </div>
                                    <div class="row mt-5 mb-3">
                                        <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                                            <button id="guardarDatosCliente" class="CEX-btn CEX-button-yellow" onclick="guardarDatosUser();">
                                                {l s='Guardar datos de cliente' mod='correosexpress'}
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="accordion CEX-panel CEX-panel-primary">
                    <div class="card m-0 p-0 w-100 mw-100 border-0">
                        <div class="card-header m-0 p-0 CEX-panel-heading" id="step5">
                            <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse" data-target="#panel_metodos_cron" aria-expanded="true" aria-controls="panel_metodos_cron" onclick="animacionBoton('#panel_metodos_cron');">
                                {l s='OPCIONES CRON' mod='correosexpress'}
                                <span id="Cex-arrow" class="float-right clickable"><i class="fas fa-chevron-down"></i></span>
                            </a>
                            <span id="iconCron" class="CEX-iconoInfo" title="Hacer click para ver el manual de esta sección"><i class="fas fa-info-circle" onclick="checkIntroOpcionesCron();"></i></span>
                        </div>
                        <div id="panel_metodos_cron" class="collapse" aria-labelledby="panel_metodos_cron" data-parent="">
                            <div class="card-body border p-0 pt-3">
                                <div class="container-fluid">
                                    <form id="formDatosCron" class="w-100">
                                        <div class="row">
                                            <div class="col-12 col-sm-12 col-md-12 col-lg-12" id="IntroJS_MXPS_SAVEDSTATUS">
                                                <div class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text" id="MXPS_SAVEDSTATUS_SPAN">
                                                            <input type="checkbox" name="MXPS_SAVEDSTATUS" id="MXPS_SAVEDSTATUS" class="form-control m-0" onclick="mostrarEstadoGrabacion();">
                                                        </span>
                                                    </div>
                                                    <input readonly type="text" class="form-control rounded-left-0 rounded-right m-0" aria-label="{l s='Activar cambio de estado de la orden tras grabación' mod='correosexpress'}" value="{l s='Activar cambio de estado de la orden tras grabación' mod='correosexpress'}">
                                                </div>
                                            </div>
                                        </div>
                                        <div id="estado_grabacion" class="row d-none">
                                            <div class="col-12 col-sm-12 col-md-12 col-lg-12 CEX-background-white p-3 my-1 rounded-0">
                                                <div class="input-group">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text rounded-left">
                                                            {l s='Estado del pedido tras la grabación' mod='correosexpress'}
                                                        </span>
                                                    </div>
                                                    <select name="MXPS_RECORDSTATUS" id="MXPS_RECORDSTATUS" class="form-control rounded-left-0 rounded-right m-0" required>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-12 col-sm-12 col-md-12 col-lg-12" id="IntroJS_MXPS_TRACKINGCEX">
                                                <div class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text" id="MXPS_TRACKINGCEX_SPAN">
                                                            <i id="info1" class="fas fa-info-circle" data-toogle="tooltip"></i>
                                                            <input type="checkbox" name="MXPS_TRACKINGCEX" id="MXPS_TRACKINGCEX" class="form-control m-0 ml-1" onchange="activarCambioEstado();">
                                                        </span>
                                                    </div>
                                                    <input readonly type="text" class="form-control rounded-left-0 rounded-right m-0" aria-label="Activar tracking automático" value="{l s='Activar tracking automático' mod='correosexpress'}">
                                                </div>
                                            </div>
                                            <div class="col-12 col-sm-12 col-md-12 col-lg-12" id="IntroJS_MXPS_CHANGESTATUS_SPAN">
                                                <div class="input-group my-3 pl-4">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text" id="MXPS_CHANGESTATUS_SPAN">
                                                            <i id="info2" class="fas fa-info-circle" data-toogle="tooltip"></i>
                                                            <input type="checkbox" name="MXPS_CHANGESTATUS" onclick="mostrarEstadosCron();" class="form-control m-0 ml-1" id="MXPS_CHANGESTATUS">
                                                        </span>
                                                    </div>
                                                    <input readonly type="text" class="form-control rounded-left-0 rounded-right m-0" aria-label="Activar cambio de estado de la orden" value="{l s='Activar cambio de estado de la orden' mod='correosexpress'}">
                                                </div>
                                            </div>
                                        </div>
                                        <div id="estados_cron" class="row jumbotron CEX-background-white p-4 my-3 rounded-0 d-none">
                                            <div class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                <div class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text rounded-left">
                                                            {l s='Estado en curso' mod='correosexpress'}
                                                        </span>
                                                    </div>
                                                    <select name="MXPS_SENDINGSTATUS" id="MXPS_SENDINGSTATUS" class="form-control rounded-left-0 rounded-right m-0" required>
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                <div class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text rounded-left">
                                                            {l s='Estado Entregado' mod='correosexpress'}
                                                        </span>
                                                    </div>
                                                    <select name="MXPS_DELIVEREDSTATUS" id="MXPS_DELIVEREDSTATUS" class="form-control rounded-left-0 rounded-right m-0" required>
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                <div class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text rounded-left">
                                                            {l s='Estado Anulado' mod='correosexpress'}
                                                        </span>
                                                    </div>
                                                    <select name="MXPS_CANCELEDSTATUS" id="MXPS_CANCELEDSTATUS" class="form-control rounded-left-0 rounded-right m-0" required>
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="col-12 col-sm-6 col-md-6 col-lg-6">
                                                <div class="input-group my-3">
                                                    <div class="input-group-prepend">
                                                        <span class="input-group-text rounded-left">
                                                            {l s='Estado Devuelto' mod='correosexpress'}
                                                        </span>
                                                    </div>
                                                    <select name="MXPS_RETURNEDSTATUS" id="MXPS_RETURNEDSTATUS" class="form-control rounded-left-0 rounded-right m-0" required>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mt-5 mb-3">
                                            <div class="col-6">
                                                <div class="col-12 col-sm-12 col-md-12 col-lg-12 d-flex">
                                                    <label class="font-size16 mb-1 mr-2">{l s='Tiempo de actualización de estados' mod='correosexpress'}</label>
                                                    <input type="range" name="CEX_CRONINTERVAL" id="CEX_CRONINTERVAL" class="w-10 mx-2" max="8" min="2" onchange="horasIntervalo()">
                                                    <span class="w-10 font-size16 mb-1 mr-2" id="CEX_CRONINTERVAL_TEXT"></span>
                                                </div>
                                                <div class="col-12 col-sm-12 col-md-12 col-lg-12 d-flex">
                                                    <small>{l s='El tiempo seleccionado determina con qué frecuencia se actualizan los estados de los pedidos.' mod='correosexpress'} </small>
                                                </div>
                                            </div>
                                            <div id="botonesLogCron" class="col-12 col-md-2 mt-3">
                                                <label class="font-size16 d-block">{l s='Descarga de informes:' mod='correosexpress'}</label>
                                                <a id="generarArchivoLogCron" name="generarArchivoLogCron" class="px-2 CEX-btn btn-large CEX-button-info my-2 d-block" onclick="generarArchivoCron(event, 'log_cron');">
                                                {l s='Cron' mod='correosexpress'}
                                                </a>
                                                <a id="generarArchivoCronPeticion" name="generarArchivoCronPeticion" class="px-2 CEX-btn btn-large CEX-button-info my-2 d-block" onclick="generarArchivoCron(event, 'peticion');">
                                                {l s='Ordenes' mod='correosexpress'}
                                                </a>
                                                <a id="generarArchivoCronRespuesta" name="generarArchivoCronRespuesta" class="px-2 CEX-btn btn-large CEX-button-info my-2 d-block" onclick="generarArchivoCron(event, 'respuesta');">
                                                {l s='RespuestaWS' mod='correosexpress'}
                                                </a>                                                
                                            </div>
                                        </div>
                                        <div class="row mt-5 mb-3">
                                            <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                                                <button id="guardarDatosCron" data-toggle="tooltip" data-placement="top" name="guardarDatosCron" class="CEX-btn CEX-button-yellow" onclick="guardarValidarDatosCron(event);">
                                                    {l s='Guardar configuración Cron' mod='correosexpress'}
                                                </button>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="accordion CEX-panel CEX-panel-primary">
                    <div class="card m-0 p-0 w-100 mw-100 border-0">
                        <div class="card-header m-0 p-0 CEX-panel-heading" id="step6">
                            <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse" data-target="#panel_productos_cex" aria-expanded="true" aria-controls="panel_productos_cex" onclick="animacionBoton('#panel_productos_cex');">
                                {l s='PRODUCTOS CEX' mod='correosexpress'}
                                <span id="Cex-arrow" class="float-right clickable"><i class="fas fa-chevron-down"></i></span>
                            </a>
                            <span id="iconProductos" class="CEX-iconoInfo" title="Hacer click para ver el manual de esta sección"><i class="fas fa-info-circle" onclick="checkIntroProductosCEX();"></i></span>
                        </div>
                        <div id="panel_productos_cex" class="collapse" aria-labelledby="panel_productos_cex" data-parent="">
                            <div class="card-body border">
                                <div class="container-fluid my-3">
                                    <div class="row">

                                        <div class="col">
                                            <div class="form-group" id="productos_cex"></div>
                                        </div>

                                    </div>
                                    <div class="row mt-5 mb-3">
                                        <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                                            <button id="guardarProductosCex" class="CEX-btn CEX-button-yellow" onclick="guardarProductosCex();">
                                                {l s='Guardar productos' mod='correosexpress'}
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="accordion CEX-panel CEX-panel-primary d-none">
                    <div class="card m-0 p-0 w-100 mw-100 border-0">
                        <div class="card-header m-0 p-0 CEX-panel-heading" id="step10">
                            <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse" data-target="#panel_cityPaq" aria-expanded="true" aria-controls="panel_cityPaq" onclick="animacionBoton('#panel_cityPaq');">
                                {l s='CITYPAQ' mod='correosexpress'}
                                <span id="Cex-arrow" class="float-right clickable"><i class="fas fa-chevron-down"></i></span>
                            </a>
                            <span id="iconProductos" class="CEX-iconoInfo" title="Hacer click para ver el manual de esta sección"><i class="fas fa-info-circle" onclick="checkIntroProductosCEX();"></i></span>
                        </div>
                        <div id="panel_cityPaq" class="collapse" aria-labelledby="panel_cityPaq" data-parent="">
                            <div class="card-body border">
                                <div class="container-fluid my-3">
                                    <div class="row">
                                        <div class="col-4">
                                            <h2>{l s='Productos' mod='correosexpress'}</h2>
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">
                                                        <i class="fas fa-search"></i>
                                                    </span>
                                                </div>
                                                <input type="text" class="form-control" id="searchProductInList" placeholder="{l s='Buscar productos' mod='correosexpress'}">
                                            </div>
                                            <br>
                                            <ul id="storeProductList" class="connectedSortable rounded">

                                            </ul>
                                            <div>
                                                <p class="text-center text-success productsActionButton addAllProducts" data-type="CityPaq" id="addAllProducts"><i class="fas fa-chevron-right"></i><i class="fas fa-chevron-right"></i></p>
                                            </div>
                                        </div>
                                        <div class="col-4">
                                            <h2>{l s='Productos Escogidos' mod='correosexpress'}</h2>
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text">
                                                        <i class="fas fa-search"></i>
                                                    </span>
                                                </div>
                                                <input type="text" class="form-control" id="searchProductInCityPaq" placeholder="{l s='Buscar productos' mod='correosexpress'}">
                                            </div>
                                            <br>
                                            <ul id="cityPaqProductList" class="connectedSortable rounded">

                                            </ul>
                                            <div>
                                                <p class="text-center text-danger productsActionButton deleteAllProducts" data-type="CityPaq" id="deleteAllProducts"><i class="fas fa-chevron-left"></i><i class="fas fa-chevron-left"></i></p>
                                            </div>
                                        </div>
                                        <div class="col-4 d-none">
                                            <h2>{l s='Configuracion del producto' mod='correosexpress'}: <span id="productName"></span></h2>
                                            <form class="cityPaqForm">

                                                <div class="col-auto">
                                                    <label class="sr-only" for="alturaProducto">{l s='Alto' mod='correosexpress'}</label>
                                                    <div class="input-group mb-2">
                                                        <div class="input-group-prepend">
                                                            <div class="input-group-text init">{l s='Alto' mod='correosexpress'}</div>
                                                        </div>
                                                        <input type="number" class="form-control" id="alturaProducto" placeholder="metros">
                                                        <div class="input-group-prepend">
                                                            <div class="input-group-text">{l s='Metros' mod='correosexpress'}</div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="col-auto">
                                                    <label class="sr-only" for="anchuraProducto">{l s='Ancho' mod='correosexpress'}</label>
                                                    <div class="input-group mb-2">
                                                        <div class="input-group-prepend">
                                                            <div class="input-group-text init">{l s='Ancho' mod='correosexpress'}</div>
                                                        </div>
                                                        <input type="number" class="form-control" id="anchuraProducto" placeholder="metros">
                                                        <div class="input-group-prepend">
                                                            <div class="input-group-text">{l s='Metros' mod='correosexpress'}</div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="col-auto">
                                                    <label class="sr-only" for="largoProducto">{l s='Largo' mod='correosexpress'}</label>
                                                    <div class="input-group mb-2">
                                                        <div class="input-group-prepend">
                                                            <div class="input-group-text init">{l s='Largo' mod='correosexpress'}</div>
                                                        </div>
                                                        <input type="number" class="form-control" id="largoProducto" placeholder="metros">
                                                        <div class="input-group-prepend">
                                                            <div class="input-group-text">{l s='Metros' mod='correosexpress'}</div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="col-auto">
                                                    <label class="sr-only" for="pesoProducto">{l s='Peso' mod='correosexpress'}</label>
                                                    <div class="input-group mb-2">
                                                        <div class="input-group-prepend">
                                                            <div class="input-group-text init">{l s='Peso' mod='correosexpress'}</div>
                                                        </div>
                                                        <input type="number" class="form-control" id="pesoProducto" placeholder="Kg">
                                                        <div class="input-group-prepend">
                                                            <div class="input-group-text">{l s='Kg' mod='correosexpress'}</div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <br>

                                                <input type="hidden" name="productId" id="idProductoCityPaq">
                                                <button id="saveProductDimensity" type="submit" class="CEX-btn CEX-button-yellow">{l s='Guardar configuracion del producto' mod='correosexpress'}</button>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="accordion CEX-panel CEX-panel-primary">
                    <div class="card m-0 p-0 w-100 mw-100 border-0">
                        <div class="card-header m-0 p-0 CEX-panel-heading" id="step7">
                            <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse" data-target="#panel_relacion_trans" aria-expanded="true" aria-controls="panel_relacion_trans" onclick="animacionBoton('#panel_relacion_trans');">
                                {l s='RELACIONAR ZONAS DE ENVÍO Y TRANSPORTISTAS' mod='correosexpress'}
                                <span id="Cex-arrow" class="float-right clickable"><i class="fas fa-chevron-down"></i></span>
                            </a>
                            <span id="iconRelacionTransportistas" class="CEX-iconoInfo" title="{l s='Hacer click para ver el manual de esta sección' mod='correosexpress'}"><i class="fas fa-info-circle" onclick="checkIntroZonasTransportistas();"></i></span>
                        </div>
                        <div id="panel_relacion_trans" class="collapse" aria-labelledby="panel_relacion_trans" data-parent="">
                            <div class="card-body border p-0">
                                <div class="container-fluid mb-3">
                                    <div class="row CEX-background-gris-normal p-3 mt-0">
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12">
                                            <p class="mb-1">{l s='Los transportistas con ** son transportistas que no se encuentran en activo.' mod='correosexpress'}</p>
                                            <p class="mb-0">{l s='Se recomienda configurarlos por retrocompatibildad.' mod='correosexpress'}</p>
                                            <input id="MXPS_SHOW_DELETED_TRANSPORTS" type="checkbox" class="form-control mt-2 my-auto" onchange="guardarCheckTransportistas()">
                                            <label for="toggleCarriers" class="mt-3 m-0 my-auto mr-1 mr-sm-5 CEX-text-blue">{l s='Mostrar todos los Transportistas' mod='correosexpress'}</label>
                                        </div>
                                    </div>
                                    <form id="transportistas">
                                    </form>
                                    <div class="row mt-2 mb-3">
                                        <div class="col-12 col-sm-12 col-md-12 col-lg-12">
                                            <button id="guardarTransportistas" class="CEX-btn CEX-button-yellow" onclick='mapearTransportistas();'>
                                                {l s='Guardar relaciones de transportistas' mod='correosexpress'}
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div id="CEX-loading" class="modal d-none"></div>
                </div>
                <div id="acordeonSoporte" class="accordion CEX-panel CEX-panel-primary">
                    <div class="card m-0 p-0 w-100 mw-100 border-0">
                        <div class="card-header m-0 p-0 CEX-panel-heading" id="step8">
                            <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse"
                               data-target="#panel_soporte" aria-expanded="true"
                               aria-controls="panel_soporte" onclick="animacionBoton('#panel_soporte')">
                                {l s='SOPORTE' mod='correosexpress'}
                                <span id="Cex-arrow" class="float-right clickable"><i
                                            class="fas fa-chevron-down"></i></span>
                            </a>
                            <span id="iconSoporte" class="CEX-iconoInfo"
                                  title={l s='Hacer click para ver el manual de esta sección' mod='correosexpress'}><i
                                        class="fas fa-info-circle" onclick="checkIntroSoporte()"></i></span>
                        </div>
                        <div id="panel_soporte" class="collapse" aria-labelledby="panel_soporte"
                             data-parent="">
                            <div class="card-body p-0">
                                <div class="container-fluid mb-3">
                                    <div class="row mt-5 mb-3">                                        
                                        <div id="buttonHistorico"  class="col-lg-6">
                                            <label class="font-size16 d-block">{l s='Descarga de informes de las bases de datos:' mod='correosexpress'}</label>
                                            <div class="form-group my-2 d-flex">
                                                <select class="form-control rounded-left-0 rounded-right m-0" style="width: 30%;" id="datos_tablas" name="datos_tablas" required>
                                                    <option value="savedships">{l s='Savedships' mod='correosexpress'}</option>
                                                    <option value="history">{l s='History' mod='correosexpress'}</option>
                                                    <option value="migrations">{l s='Migrations' mod='correosexpress'}</option>
                                                </select>
                                                <button id="buttonBBDD" class="px-2 CEX-btn btn-large CEX-button-info my-auto d-block" style="margin-left: 22px;" onclick="generarLogBBDD()" download>
                                                    {l s='Descargar' mod='correosexpress'}
                                                </button>
                                            </div>
                                            <a id="descargaBBDD" href="" download d-none></a>
                                        </div>
                                        <div id="IpHistorico"  class="col-lg-6">
                                        <h4>Histórico de IP</h4>
                                        <div id="ipServidor"></div>
                                        </div>
                                        <div id="shb_cex" class="col-6 d-none">
                                            <button id="ejecutarUpdateButton" name="ejecutarUpdateButton" onclick="ejecutarUpdate();" class="px-2 CEX-btn btn-large CEX-button-info my-auto">Update</button>
                                            <button id="btnEjecutarCron" class="px-2 CEX-btn btn-large CEX-button-info my-auto" onclick="ejecutarCron()">CRON</button>
                                            <button id="btnBorrarCarpetaLog" class="px-2 CEX-btn btn-large CEX-button-info my-auto" onclick="BorrarCarpetaLog()">Delete Log Folder</button>
                                            <button id="addWsTracking" class="px-2 CEX-btn btn-large CEX-button-info my-auto" onclick="addWsTracking()">Add WSTracking</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!--INICIO AQUI
                    <div id="acordeonTarifas" class="accordion CEX-panel CEX-panel-primary">
                        <div class="card m-0 p-0 w-100 mw-100 border-0">
                            <div class="card-header m-0 p-0 CEX-panel-heading" id="step8">
                                <a class="mb-0 CEX-text-white p-2 d-block" data-toggle="collapse"
                                   data-target="#panel_tarifas" aria-expanded="true"
                                   aria-controls="panel_tarifas" onclick="animacionBoton('#panel_tarifas');">
									{l s='TARIFAS' mod='correosexpress'}
                                    <span id="Cex-arrow" class="float-right clickable"><i
                                                class="fas fa-chevron-down"></i></span>
                                </a>
                                <span id="iconSoporte" class="CEX-iconoInfo"
                                      title="<?php esc_html_e( 'Hacer click para ver el manual de esta sección', 'cex_pluggin' ); ?>"><i
                                            class="fas fa-info-circle" onclick="checkIntroSoporte();"></i></span>
                            </div>

                            <div id="panel_tarifas" class="collapse" aria-labelledby="panel_tarifas" data-parent="">

                                <div class="card-body border p-0">
                                    <div class="container-fluid mb-3">
                                        <div class=" mt-5 mb-3">
                                            

                                    <label>Disashop: </label> </label><input type="text" value="3" id="price-disashop">
                                    <br>
                                    <label>CityPaq: </label> <input type="text" value="4" id="price-citypaq">
                                    <br>
                                    <label>Entrega a Oficina: </label> <input type="text" value="5" id="price-Oficina">
                                    <br>  
                                    <button id="btnInsertPrice"
                                                        class="CEX-btn CEX-button-yellow"
                                                        onclick="InsertPriceDelivery()">Guardar
                                                </button>              
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
            </div>
        </div>
    </div>
    <!--VENTANAS MODALES -->
    <!-- Trigger the modal with a button -->
    <button type="button" data-toggle="modal" data-target="#modal_codigo_cliente" id="modal2" class="d-none"></button>
    <!-- Modal -->
    <div id="modal_codigo_client" class="CEX-container container  mt-1 mb-3 pr-5 d-none" role="dialog">
        <div class="row">
            <div class="CEX-background-white CEX-text-blue p-3 rounded col-12">
                <div class="modal-header border-0">
                    <h4 class="modal-title text-center CEX-text-blue">
                        {l s='Actualizar código de cliente' mod='correosexpress'}
                    </h4>
                </div>
                <div class="modal-body pb-0">
                    <input type="hidden" name="id_cod_cliente_modal" id="id_cod_cliente_modal">
                    <input type="hidden" name="code_demand_modal" id="code_demand_modal">
                    <div class="input-group">
                        <div class="input-group-prepend">
                            <span class="input-group-text rounded-left">
                                {l s='Código Cliente' mod='correosexpress'}</span>
                        </div>
                        <input class="form-control rounded-left-0 rounded-right m-0" type="text" maxlength="9" minlength="9" id="codigo_cliente_modal" name="codigo_cliente_modal">
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="button" id="guardar_modal_codigo" class="CEX-btn CEX-button-success" onclick="actualizarCodigoCliente();">
                        {l s='Guardar' mod='correosexpress'}</button>
                    <button type="button" id="cerrar_modal_codigo" name="cerrar_modal_codigo" class="CEX-btn CEX-button-red" onclick="borrarModalCodigoCliente();">{l s='Cerrar' mod='correosexpress'}</button>
                </div>
            </div>
        </div>
    </div>
    <!-- Trigger the modal with a button -->
    <button type="button" data-toggle="modal" data-target="#remitente" id="modal" class="d-none"></button>
    <!-- Modal -->
    <div id="remitente" class="CEX-container CEX-paneles container  mt-1 mb-3 pr-5 d-none" role="dialog">
        <div class="row">
            <div class="CEX-background-white CEX-text-blue p-3 rounded col-12">
                <!-- Modal content-->
                <div class="modal-header border-0">
                    <h4 class="modal-title text-center CEX-text-blue">
                        {l s='Actualizar remitente' mod='correosexpress'}
                    </h4>
                </div>
                <div class="modal-body">
                    <form id="formUpdateRemt" onsubmit="return false">
                        <div class="container-fluid">
                            <div class="row">
                                <div class="col-12 col-sm-6 col-md-6 col-lg-6">
                                    <div class="input-group my-3">
                                        <input type="hidden" name="id_modal" id="id_modal">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='Código cliente' mod='correosexpress'}</span>
                                        </div>
                                        <input disabled type="text" class="form-control rounded-left-0 rounded-right m-0" id="remitente_codigo_cliente_modal" name="remitente_codigo_cliente_modal" required>
                                    </div>
                                    <div class="input-group my-3">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='Nombre remitente' mod='correosexpress'}</span>
                                        </div>
                                        <input type="text" class="form-control rounded-left-0 rounded-right m-0" id="name_sender_modal" name="name_sender_modal" placeholder="{l s='Nombre remitente' mod='correosexpress'}" required>
                                    </div>
                                    <div class="input-group my-3">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='Persona contacto' mod='correosexpress'}</span>
                                        </div>
                                        <input type="text" class="form-control rounded-left-0 rounded-right m-0" id="contact_sender_modal" name="contact_sender_modal" placeholder="{l s='Persona contacto' mod='correosexpress'}" required>
                                    </div>
                                    <div class="input-group my-3">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='Dirección recogida' mod='correosexpress'}</span>
                                        </div>
                                        <input type="text" class="form-control rounded-left-0 rounded-right m-0" id="address_sender_modal" name="address_sender_modal" placeholder="{l s='Dirección recogida' mod='correosexpress'}" required>
                                    </div>
                                    <div class="input-group my-3">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='Población' mod='correosexpress'}</span>
                                        </div>
                                        <input type="text" class="form-control rounded-left-0 rounded-right m-0" id="city_sender_modal" name="city_sender_modal" placeholder="{l s='Población' mod='correosexpress'}" required>
                                    </div>
                                    <div class="input-group my-3">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='Código Postal' mod='correosexpress'}</span>
                                        </div>
                                        <input type="text" class="form-control rounded-left-0 rounded-right m-0" id="postcode_sender_modal" name="postcode_sender_modal" pattern="\d*" placeholder="{l s='Código Postal' mod='correosexpress'}" maxlength="8" required>
                                    </div>
                                </div>
                                <div class="col-12 col-sm-6 col-md-6 col-lg-6">
                                    <div class="input-group my-3">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='País' mod='correosexpress'}</span>
                                        </div>
                                        <select class="form-control rounded-left-0 rounded-right m-0" id="country_sender_modal" name="country_sender_modal" required>
                                            <option value="ES">{l s='España' mod='correosexpress'}</option>
                                            <option value="PT">{l s='Portugal' mod='correosexpress'}</option>
                                        </select>
                                    </div>
                                    <div class="input-group my-3">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='Teléfono' mod='correosexpress'}</span>
                                        </div>
                                        <input type="tel" class="form-control rounded-left-0 rounded-right m-0" id="phone_sender_modal" name="phone_sender_modal" pattern="\d*" minlength="9" maxlength="9" placeholder="{l s='Teléfono' mod='correosexpress'}" required>
                                    </div>
                                    <div class="input-group my-3">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text rounded-left">{l s='Correo electrónico' mod='correosexpress'}</span>
                                        </div>
                                        <input type="email" class="form-control rounded-left-0 rounded-right m-0" id="email_sender_modal" name="email_sender_modal" placeholder="{l s='Correo electrónico' mod='correosexpress'}" required>
                                    </div>
                                    <div id="EdicionHoras" class="row">
                                        <div id="EdicionHoraDesde" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                            <div class="CEX-panel CEX-panel-primary">
                                                <div class="CEX-panel-heading">
                                                    {l s='Desde' mod='correosexpress'}</div>
                                                <div class="panel-body py-3">
                                                    <div class="container-fluid">
                                                        <div class="row">
                                                            <div class="col-6">
                                                                <label for="fromHH_sender" class="control-label d-block">{l s='Hora' mod='correosexpress'}</label>
                                                                <input type="number" class="form-control" id="fromHH_sender_modal" placeholder="0" value="" size="2" name="fromHH_sender_modal" min="0" max="24" required>
                                                            </div>
                                                            <div class="col-6">
                                                                <label for="fromMM_sender" class="control-label d-block">{l s='Minutos' mod='correosexpress'}</label>
                                                                <input type="number" class="form-control" id="fromMM_sender_modal" placeholder="0" value="0" size="2" name="fromMM_sender_modal" min="0" max="60">
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="EdicionHoraHasta" class="col-12 col-sm-6 col-md-6 col-lg-6">
                                            <div class="CEX-panel CEX-panel-primary">
                                                <div class="CEX-panel-heading">
                                                    {l s='Hasta' mod='correosexpress'}</div>
                                                <div class="panel-body py-3">
                                                    <div class="container-fluid">
                                                        <div class="row">
                                                            <div class="col-6">
                                                                <label for="toHH_sender" class="control-label d-block">{l s='Hora' mod='correosexpress'}</label>
                                                                <input type="number" class="form-control" id="toHH_sender_modal" placeholder="0" value="" size="2" name="toHH_sender_modal" min="0" max="24" required>
                                                            </div>
                                                            <div class="col-6">
                                                                <label for="toMM_sender" class="control-label d-block">{l s='Minutos' mod='correosexpress'}</label>
                                                                <input type="number" class="form-control" id="toMM_sender_modal" placeholder="0" value="0" size="2" name="toMM_sender_modal" min="0" max="60">
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
                <div class="modal-footer border-0 text-center">
                    <button type="button" id="guardar_modal_remitente" class="CEX-btn CEX-button-success" onclick='actualizarRemitente();'>{l s='Guardar' mod='correosexpress'} </button>
                    <button type="button" id="cerrar_modal_remitente" class="CEX-btn CEX-button-red" onclick="borrarModalRemitente();" data-dismiss="modal">{l s='Cerrar' mod='correosexpress'}</button>
                </div>
            </div>
        </div>
    </div>
</div>

 <a id="log_cron" download="log_cron.pdf" class="d-none" href=""></a>

<!-- JAVASCRIPT -->
<script src="../modules/correosexpress/views/js/popper.min.js"></script>
<script src="../modules/correosexpress/views/js/bootstrap.min.js"></script>
<script src="../modules/correosexpress/views/js/pnotify.custom.min.js"></script>
<script src="../modules/correosexpress/views/js/gijgo.min.js"></script>
<script src="../modules/correosexpress/views/js/messages/messages.es-es.js"></script>
<!-- Intro.js -->
<script type="text/javascript" src="../modules/correosexpress/views/js/intro.js"></script>
<script type="text/javascript" src="../modules/correosexpress/views/js/introJS-configure.js"></script>
<script type="text/javascript" src="https://cdn.datatables.net/v/ju-1.12.1/jszip-2.5.0/dt-1.10.18/af-2.3.3/b-1.5.6/b-colvis-1.5.6/b-flash-1.5.6/b-html5-1.5.6/b-print-1.5.6/cr-1.5.0/fc-3.2.5/fh-3.1.4/kt-2.5.0/r-2.2.2/rg-1.1.0/rr-1.2.4/sc-2.0.0/sl-1.3.0/datatables.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.66/pdfmake.min.js" integrity="sha512-uO6vGk8coV9uDaoMwYUTVO2nQ3XS4MVePe6qVif3PkiYRZ2y+707M4HOdaYPF0jqxhgNenarJ/1RlfRTs37SeA==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<script type="text/javascript">

var step1 = "{l s='Este es la sección de configuración para módulo de correos express. Es la parte mas importante de nuestro módulo y su correcto funcionamiento depende de ella.' mod='correosexpress'}";
var step2 = "{l s='Gestión de código de cliente, un código activo por tienda. El código de cliente activo se determina mediante el “Remitente por defecto” de cada tienda.' mod='correosexpress'}";
var step3 = "{l s='Gestión de remitentes, podrás tener todos los que quieras. Cada tienda tendrá solo uno activo, que se determinará con el “Remitente por defecto”.' mod='correosexpress'}";
var step4 = "{l s='Configuración de usuario, única para todas las tiendas.' mod='correosexpress'}";
var step5 = "{l s='Este apartado nos permitirá configurar los cambios de estado automáticos para nuestros pedidos, único para todas las tiendas.' mod='correosexpress'}";
var step6 = "{l s='Listado de los productos que tiene a su disposición Correos Express. Una selección de productos por tienda.' mod='correosexpress'}";
var step7 = "{l s='Apartado en el que vincularemos los transportistas con nuestros productos. Solo apareceran los transportistas vinculados a la tienda en curso.' mod='correosexpress'}";
var step8 = "{l s='Apartado de soporte para la descarga de informes de utilidad.' mod='correosexpress'}";

var stepUser1 = "{l s='Apartado en el que guardamos las credenciales facilitadas por Correos Express. En caso de no disponer de él, pongase en contacto con Correos Express.' mod='correosexpress'}";

var mostrarUrl = "{l s='URLs de los webs services(REST Y SOAP).' mod='correosexpress'}";
var stepUser6 = "{l s='Cantidad de bultos predeterminados para cada envío, este valor podrá ser modificado más adelante en el detalle del pedido.' mod='correosexpress'}";
var stepUser7 = "{l s='A elegir entre: Adhesiva, medio folio y térmica.' mod='correosexpress'}";

var stepUser9 = "{l s='Seleccione el método de pago contra reembolso en caso de que se utilice esta modalidad en caso contrario seleccione “Ninguno”.' mod='correosexpress'}";
var stepUser10 = "{l s='Esta opción permite activar el enlace de seguimiento, en la sección pedidos.' mod='correosexpress'}";
var stepUser11 = "{l s='Si marca esta opción, las etiquetas se generarán sin remitente.' mod='correosexpress'}";
var stepUser12 = "{l s='Cantidad de kilos predeterminados para cada envío, este valor podrá ser modificado más adelante en el detalle del pedido.' mod='correosexpress'}";
var stepUser13 = "{l s='Botón para cambiar el logo en las etiquetas.' mod='correosexpress'}";
var stepUser14 = "{l s='Datos a mostrar en la etiqueta.' mod='correosexpress'}";
var guardarDatosCliente = "{l s='Botón para guardar nuestra configuración de usuario.' mod='correosexpress'}";
var stepUserLog = "{l s='Si selecciona esta opción, se generarán los archivos de log del cron y se añadirá una pestaña de soporte.' mod='correosexpress'}";

var customer_code = "{l s='Codigo entregado por Correos Express, consta de 9 dígitos. En caso de no disponer de él, pongase en contacto con Correos Express.' mod='correosexpress'}";
var saved_codes = "{l s='Tabla en la que se nos muestran nuestros codigos de cliente, asi como los botones de borrado y modificación del mismo.' mod='correosexpress'}";
var guardar_cod_cliente = "{l s='Desde aquí guardaremos nuestro código de cliente.' mod='correosexpress'}";

var CEX_REMITENTE_DEFECTO = "{l s='Selección del remitente por defecto, irá asociado a la tienda en la que se encuentre y solo a ella. Este será el remitente que utilizará la tienda en los pedidos. Es un campo obligatorio.' mod='correosexpress'}";
var literalGuardarRemitenteDefecto = "{l s='Botón mediante el que guardaremos nuestro remitente por defecto.' mod='correosexpress'}";
var div_codigo_cliente = "{l s='Código de cliente que se asociará al remitente, no se puede cambiar de código asociado una vez se genere el remitente.' mod='correosexpress'}";
var introHoraDesde = "{l s='Hora desde la que esta disponible para la recogida.' mod='correosexpress'}";
var datosRemitente = "{l s='Datos del remitente.' mod='correosexpress'}";
var introHoraHasta = "{l s='Hora hasta la que esta disponible para la recogida.' mod='correosexpress'}";
var bloqueHoraDesdeHasta = "{l s='Debe haber un mínimo de dos horas de diferencia.' mod='correosexpress'}";
var guardarRemitente = "{l s='Botón desde el que guardaremos el remitente creado.' mod='correosexpress'}";
var cancelar = "{l s='Reiniciaremos el formulario.' mod='correosexpress'}";
var savedsenders = "{l s='Tabla que muestra todos los remitentes creados para la tienda en curso.' mod='correosexpress'}";

var panel_productos_cex = "{l s='Listado de los productos que tiene a su disposición Correos Express. Marque únicamente los productos pactados con su comercial. Si se selecciona algún producto no contratado, se producirá un error al grabar el envío.' mod='correosexpress'}";
var literalGuardarProductosCex = "{l s='Guardaremos los productos seleccionados, para posteriormente asignarlos a los transportistas.' mod='correosexpress'}";

var panel_relacion_trans = "{l s='En este formulario se relacionan los transportistas con los productos de Correos Express contratados.' mod='correosexpress'}";
var nombreProductos = "{l s='Listado de productos seleccionados en la sección “Productos Cex”.' mod='correosexpress'}";
var nombreCarriers = "{l s='Los transportistas/métodos de envío son aquellos configurados en la sección “Tranporte” de Prestashop. Se debería crear un transportista para cada producto contratado, ya que un transportista solo puede tener asignado un producto.' mod='correosexpress'}";
var nombreCarriersProductos = "{l s='La relación entre ambos es 1:1, es decir un transportista esta asociado a un producto. Si se cambia el producto asociado a un transportista, se modificará todo el histórico de pedidos relacionado con él.' mod='correosexpress'}";
var guardarTransportistas = "{l s='Guardaremos la configuración de transportistas para utilizarlos en nuestra tienda.' mod='correosexpress'}";

var introPanelCron = "{l s='En este formulario nos encargamos de configurar el CRON el cual se encarga de modificar el estado del pedido automáticamente cuando se cumplan las condiciones dadas.' mod='correosexpress'}";
var MXPS_SAVEDSTATUS = "{l s='Al activar esta opción, el pedido cambiará al estado seleccionado tras la grabación y obtención del número de envio.' mod='correosexpress'}";
var MXPS_TRACKINGCEX = "{l s='Al activar el tracking automático de pedidos, la tienda consultará de forma periódica en que estado se encuentra el pedido y lo mostrará en la tabla de histórico en la administración de las ordenes.' mod='correosexpress'}";
var MXPS_CHANGESTATUS_SPAN = "{l s='Si se activa, actualizará el estado de la orden en función del CRON y la selección de estados realizada.' mod='correosexpress'}";
var literalGuardarDatosCron = "{l s='Guardaremos la configuración de nuestro Cron.' mod='correosexpress'}";
var descargarArchivoCron = "{l s=' Descargar el log de la última ejecución del cron.' mod='correosexpress'}";
var descargarArchivoPeticion = "{l s='Descargar el log de la última petición al WS.' mod='correosexpress'}";
var descargarArchivoRespuesta = "{l s='Descargar el log de la última respuesta del WS.' mod='correosexpress'}";

var customer_code_modal =
    "{l s='Codigo entregado por Correos Express, consta de 9 d&iacute;gitos. En caso de no disponer de &eacute;l, pongase en contacto con Correos Express.' mod='correosexpress'}";
var guardar_cod_cliente_modal =
    "{l s='Desde aqu&iacute; guardaremos nuestro c&oacute;digo de cliente.' mod='correosexpress'}";
var cerrar_cod_cliente_modal =
    "{l s='Desde aqu&iacute; cerraremos la edici&oacute;n de nuestro c&oacute;digo de cliente, sin guardar.' mod='correosexpress'}";

var remitente_codigo_cliente_modal =
    "{l s='C&oacute;digo de cliente que se asociar&aacute; al remitente, no se puede cambiar de c&oacute;digo asociado una vez se genere el remitente.' mod='correosexpress'}";
var EdicionHoraDesde =
    "{l s='Hora desde la que est&aacute; disponible para la recogida.' mod='correosexpress'}";
var EdicionHoraHasta =
    "{l s='Hora hasta la que est&aacute; disponible para la recogida.' mod='correosexpress'}";
var EdicionHoras = "{l s='Debe haber un m&iacute;nimo de dos horas de diferencia.' mod='correosexpress'}";
var guardar_modal_remitente =
    "{l s='Bot&oacute;n desde el que guardaremos los cambios del remitente.' mod='correosexpress'}";
var cerrar_modal_remitente = "{l s='Cerrar el formulario, sin guardar.' mod='correosexpress'}";

var titleErrorActualizarCliente = "{l s='Código de cliente invalido' mod='correosexpress'}";
var textErrorActualizarCliente = "{l s='El código de cliente debe tener 9 digitos' mod='correosexpress'}";

var titleErrorTamañoImagen = "{l s='Imagen logo demasiado grande' mod='correosexpress'}";
var textErrorTamañoImagen = "{l s='El logo es demasiado grande, debe ser menor de 400 kB' mod='correosexpress'}";

var guardarProd = "{l s='Guardar Producto' mod='correosexpress'}";
var unProducto = "{l s='Debe seleccionar algún producto para continuar' mod='correosexpress'}";
var guardarTransport = "{l s='Guardar Transportistas' mod='correosexpress'}";
var unTransport = "{l s='Debe seleccionar algún producto para configurar los transportistas' mod='correosexpress'}";

var titleErrorActualizar = "{l s='Actualizar configuración de usuario' mod='correosexpress'}";
var textErrorFormato = "{l s='Formato Inválido (JPG/PNG)' mod='correosexpress'}";
var textErrorArchivo = "{l s='Es obligatorio subir un archivo' mod='correosexpress'}";

var panel_soporte = "{l s='En esta sección se pueden descargar los informes para el soporte con Corres Express.' mod='correosexpress'}";
var buttonHistorico = "{l s='Descarga los últimos registros de la base de datos histórico, saveships y migrations con la información de las últimas peticiones y respuestas del WS.' mod='correosexpress'}";

var CITY_PAQ_ID_BC = '201';
var CITYPAQ = 'CityPaq';
var MONDIAL = 'Mondial';
var MONDIAL_ID_BC = '203';
var DISASHOP = 'Disashop';
var DISASHOP_ID_BC = '202';
var IEXP_ID_BC = '26';
var PAQ14_ID_BC = '62';
var PAQ24_ID_BC = '63';
var PAQEMP14_ID_BC = '92';
var EPAQ24_ID_BC = '93';

const CITYPAQ_RESTRICTIONS = [
    '61',
    PAQ14_ID_BC,
    PAQ24_ID_BC,
    '66',
    '67',
    '68',
    '69',
    '73',
    '76',
    '91',
    '90',
    PAQEMP14_ID_BC,
    EPAQ24_ID_BC,
    '27',
    '44',
    '55',
    IEXP_ID_BC,
    '46',
    '79'
];

const DISASHOP_RESTRICTIONS = [
    PAQ14_ID_BC,
    IEXP_ID_BC,
    PAQ24_ID_BC,
    PAQEMP14_ID_BC,
    EPAQ24_ID_BC
];

const MONDIAL_RESTRICTIONS = [
    PAQ24_ID_BC,
];

(jQuery)(document).ready(function($) {
    (jQuery)("body").css('overflow-y', 'scroll');
     recogerPriceDelivery();
    inicializarForms();
    inicializarDatosCron();
    adaptarMultiSite();
    ipHistoryModule();
});

function show(){
    (jQuery)("#shb_cex").toggleClass('d-none');
}

function ejecutarCron() {
    (jQuery).ajax({
        type: "POST",
        url: '{$baseUrl|escape:"javascript":"UTF - 8"}',
        data: {
            'action': 'ejecutarCron',
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
        },
        success: function(msg) {
            console.log(msg);
        },
        error: function(msg) {
            console.log(msg);
        }
    });
}

function addWsTracking(){
     PNotify.prototype.options.styling = "bootstrap3";
    new PNotify({
        title: "{l s='Confirma la operación' mod='correosexpress'}",
        text: "{l s='Se va añadirá un nuevo campo en la BDD. ¿Está seguro de realizar esta operación?' mod='correosexpress'}",
        icon: 'glyphicon glyphicon-question-sign',
        stack: myStack,
        hide: false,
        confirm: {
            confirm: true
        },
        buttons: {
            closer: false,
            sticker: false
        }
    }).get().on('pnotify.confirm', function() {
        (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'addWsTracking',
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
        },
        success: function(msg) {
            console.log(msg);
        },
        error: function(msg) {
            console.log(msg);
        }
    });

    }).on('pnotify.cancel', function() {

    });
}


function ejecutarUpdate() {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'ejecutarUpdateDB',
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            console.log(msg);
        },
        error: function(msg) {
            console.log(msg);
        }
    });
}

function comprobarEstadosyConfiguracion() {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'comprobarEstadosyConfiguracion',
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
        },
        success: function(msg) {
            console.log(msg);
        },
        error: function(msg) {
            console.log(msg);
        }
    });
}

function horasIntervalo() {
    var litHoras = "{l s='horas' mod='correosexpress'}";
    var valor = (jQuery)('#CEX_CRONINTERVAL').val();
    switch (valor) {
        case '2':
            (jQuery)('#CEX_CRONINTERVAL_TEXT').html("2 " + litHoras);
            break;
        case '3':
            (jQuery)('#CEX_CRONINTERVAL_TEXT').html("3 " + litHoras);
            break;
        case '4':
            (jQuery)('#CEX_CRONINTERVAL_TEXT').html("4 " + litHoras);
            break;
        case '5':
            (jQuery)('#CEX_CRONINTERVAL_TEXT').html("5 " + litHoras);
            break;
        case '6':
            (jQuery)('#CEX_CRONINTERVAL_TEXT').html("6 " + litHoras);
            break;
        case '7':
            (jQuery)('#CEX_CRONINTERVAL_TEXT').html("7 " + litHoras);
            break;
        case '8':
            (jQuery)('#CEX_CRONINTERVAL_TEXT').html("8 " + litHoras);
            break;
    }
}

function sendForm(event) {
    event.preventDefault();
    PNotify.prototype.options.styling = "bootstrap3";
    new PNotify({
        title: "{l s='Confirma la operación' mod='correosexpress'}",
        text: "{l s='¿Estas seguro querer que le visite un comercial?' mod='correosexpress'}",
        icon: 'glyphicon glyphicon-question-sign',
        stack: myStack,
        hide: false,
        confirm: {
            confirm: true
        },
        buttons: {
            closer: false,
            sticker: false
        }
    }).get().on('pnotify.confirm', function() {
        (jQuery).ajax({
            type: "POST",
            url: 'https://webto.salesforce.com/servlet/servlet.WebToLead?encoding=UTF-8',
            crossDomain: true,
            dataType: "jsonp",
            data: {
                'company': (jQuery)('#compania').val(),
                'first_name': (jQuery)('#nombre').val(),
                'last_name': (jQuery)('#apellido').val(),
                'phone': (jQuery)('#telefono').val(),
                'email': (jQuery)('#correoelectronico').val(),
                '00Nb00000040JtK': (jQuery)('#observaciones').val(),
                'lead_source': (jQuery)('#lead_source').val(),
                '00Nb00000040KMY': (jQuery)('#00Nb00000040KMY').val(),
                'URL': "{$urlEntrada|escape:'javascript':'UTF - 8'}",
                'oid': (jQuery)('#oid').val(),
            },
            success: function(msg) {

                if (msg.readyState == 4 && msg.status == 200) {
                    alert("{l s='LA PETICIÓN HA SIDO CURSADA' mod='correosexpress'}");
                } else {
                    alert("{l s='EN ESTOS MOMENTOS NO SE HA PODIDO CURSAR LA PETICIÓN' mod='correosexpress'}");
                }
            },
            error: function(msg) {

                if (msg.readyState == 4 && msg.status == 200) {
                    alert("{l s='LA PETICIÓN HA SIDO CURSADA' mod='correosexpress'}");
                } else {
                    alert("{l s='EN ESTOS MOMENTOS NO SE HA PODIDO CURSAR LA PETICIÓN' mod='correosexpress'}");
                }
            }
        });
    }).on('pnotify.cancel', function() {

    });
}

function mostrar() {
    $('#informacion_comercial').css('display', 'block');
    document.getElementById('informacion_comercial').style.display = 'block';
}

function mostrarConfiguracion(event) {
    event.preventDefault();
    (jQuery)('#formulario_inicial').hide();
    (jQuery)('#formulario_ajustes').css('display', 'block');
}

function mostrarRemitenteAlternativo() {
    if ((jQuery)('#MXPS_LABELSENDER').prop('checked') == true) {
        (jQuery)('#remitenteAlt').removeClass('d-none');
    } else {
        (jQuery)('#remitenteAlt').addClass('d-none');
    }
}

function inicializarForms() {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'getInitForm',
            'id_language': "{$id_language|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(msg) {
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}

function inicializarDatosCron() {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'getUserConfig',
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            pintarEstadosFormularioUser(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
            horasIntervalo();
        },
        error: function(msg) {
            pintarEstadosFormularioUser(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}

function adaptarMultiSite() {
    $('#remitente').next('div').css('float', 'left').addClass('jumbotron col-xs-10 col-xs-offset-1').removeClass('panel');
}

function cambiar_estado_enableOfficeDelivery() {
    (jQuery)('#activar_entrega_oficina_group').toggle();
    if ((jQuery)('#MXPS_ENABLEOFFICEDELIVERY').prop('checked') == false) {
    }
}

function mostrarUrlWebService() {
    if ((jQuery)('#MXPS_DEFAULTWS').val() === "SOAP") {
        (jQuery)('#mostrarSoap').removeClass('d-none');
        (jQuery)('#mostrarRest').addClass('d-none');
    } else {
        (jQuery)('#mostrarRest').removeClass('d-none');
        (jQuery)('#mostrarSoap').addClass('d-none');

    }
}

function mostrarPesoDefecto() {
    if ((jQuery)('#MXPS_ENABLEWEIGHT').prop('checked') == true) {
        (jQuery)('#pesodefecto').removeClass('d-none');
    } else {
        (jQuery)('#pesodefecto').addClass('d-none');
    }
}

function mostrarOcultarLog(activado){
    if(activado || activado == "true"){
        (jQuery)("#botonesLogCron").removeClass('d-none');
        (jQuery)("#acordeonSoporte").removeClass('d-none');
    }else{
        (jQuery)("#botonesLogCron").addClass('d-none');
        (jQuery)("#acordeonSoporte").addClass('d-none');
    }
}

function mostrarProteccionDatos() {
    if ((jQuery)('#MXPS_NODATAPROTECTION').prop('checked') === true) {
        (jQuery)('#proteccionDatos').removeClass('d-none');
    } else {
        (jQuery)('#proteccionDatos').addClass('d-none');
    }
}

function mostrarFormLogo(url) {
    if ((jQuery)('#MXPS_CHECKUPLOADFILE').prop('checked') == true) {
        if((jQuery)('#mostrarImagenLogo').hasClass('d-none')){
            (jQuery)('#MXPS_UPLOADFILE').click();
            (jQuery)('#mostrarLogo').removeClass('d-none');
            (jQuery)('#mostrarImagenLogo').removeClass('d-none');
            (jQuery)('#mostrarLogo').addClass('d-flex');
            (jQuery)("#imagenLogoEtiqueta").attr("src", url);
        }
    } else {
        (jQuery)('#mostrarLogo').addClass('d-none');
        (jQuery)('#mostrarImagenLogo').addClass('d-none');
        (jQuery)('#mostrarLogo').removeClass('d-flex');
        eliminarImagen();
    }
}

function mostrarEstadoGrabacion() {
    if ((jQuery)('#MXPS_SAVEDSTATUS').prop('checked') == true) {
        (jQuery)('#estado_grabacion').removeClass('d-none');
    } else {
        (jQuery)('#estado_grabacion').addClass('d-none');
        (jQuery)('#MXPS_RECORDSTATUS').prop('selectedIndex', 0);
    }
}

function animacionBoton(panel) {
    var icono = (jQuery)(panel).parent().find('span#Cex-arrow i.fas');
    (jQuery)(icono).toggleClass('fas fa-chevron-up fas fa-chevron-down');
    inicializarDatosCron();
}

function pintarRespuestaAjax(msg) {
    (jQuery)('#CEX-loading').removeClass('d-none');
    var retorno = msg;
    (jQuery)('#resultados').css('display', 'block');

    if (retorno.remitentes != 'undefined' && retorno.remitentes != null && retorno.remitentes != false) {
        tablaRemitentes(retorno.remitentes);
    }

    if (retorno.codigos != 'undefined' && retorno.codigos != null) {
        tablaCodigos(retorno.codigos);
        if (retorno.codigos.length > 0) {
            (jQuery)('#saved_codes').removeClass('d-none');
        } else {
            (jQuery)('#saved_codes').addClass('d-none');
        }
    }

    if (retorno.selectCodCliente != 'undefined' && retorno.selectCodCliente != null && retorno.selectCodCliente != false)
        selectCodigosCliente(retorno.selectCodCliente);

    if (retorno.selectRemitentes != 'undefined' && retorno.selectRemitentes != null) {
        selectRemitentes(retorno.selectRemitentes, retorno.datosRemitente);
    }

    if(retorno.selectDestinatarios != 'undefined' && retorno.selectDestinatarios!=null){
        (jQuery)('#MXPS_DEFAULTDELIVER').html(retorno.selectDestinatarios);
    }  

    if (retorno.productos != 'undefined' && retorno.productos != null && retorno.productos != false) {
        var container = '<div class="container col-12">';
        var row1 = "<div class='col-lg-6'>";
        var row2 = "<div class='col-lg-6'>";
        var endRow = "</div>";
        var contElemento = "<div class='form-group my-2 d-flex'>";
        var endContElemento = "</div>";
        var launchCityPaqEvent = true;

        for (var i = 0; i < retorno.productos.length; i++) {
            var elemento = '';
            var checked = '';

            if (retorno.productos[i]['checked'] == 1)
                checked = 'checked';

            elemento = "<input type='checkbox' id='prod" + i + "' name='MXPS_SELMODESHIP' class='form-control m-1 d-inline-block check_productos' value='" + retorno.productos[i]['id_bc'] + "' " + checked + "><label for='prod" + i + "' class='d-inline-block ml-2'>" + retorno.productos[i]['name'] + " </label>";
            elemento = contElemento + elemento + endContElemento;

            if (i <= (retorno.productos.length / 2))
                row1 += elemento;
            else
                row2 += elemento;

            if (retorno.productos[i]['id_bc'] == CITY_PAQ_ID_BC && checked) {
                var panel = (jQuery)('#panel_cityPaq').parent().parent();

                getProductsFromStoreAndFillOutList(CITYPAQ, '#storeProductList');
                getProductsFromServiceAndFillOutList(CITYPAQ, '#cityPaqProductList');

                //panel.removeClass('d-none'); Deshabilito para no mostrar la ventana CITYPAQ
            }

        }

        var productos = container + row1 + endRow + row2 + endRow + endRow;

        (jQuery)('#productos_cex').html(productos);

        if (launchCityPaqEvent) {
            (jQuery)('#productos_cex input[type="checkbox"]:checked').each(function () {
                var elem = (jQuery)(this);

                if (elem.val() == CITY_PAQ_ID_BC)
                    elem.change();

            });

        }

        (jQuery)(":checkbox[value='" + PAQ24_ID_BC + "']").change();
    }

    if (retorno.selectEstados != 'undefined' && retorno.selectEstados != null && retorno.selectEstados != false) {

        var literalEnCurso = "{l s='En curso CEX' mod='correosexpress'}";
        var literalDevuelto = "{l s='Devuelto CEX' mod='correosexpress'}";
        var literalAnulado = "{l s='Anulado CEX' mod='correosexpress'}";
        var literalEntregado = "{l s='Entregado CEX' mod='correosexpress'}";

        var selectEstados = retorno.selectEstados.replaceAll("En curso CEX", literalEnCurso);
        selectEstados = selectEstados.replaceAll("Devuelto CEX", literalDevuelto);
        selectEstados = selectEstados.replaceAll("Anulado CEX", literalAnulado);
        selectEstados = selectEstados.replaceAll("Entregado CEX", literalEntregado);

        var literalCabecera = "{l s='Selecciona un estado' mod='correosexpress'}";
        var cabecera = '<option value="" disabled  checked>'+literalCabecera+'</option>';
        retorno.selectEstados = cabecera+selectEstados;

        (jQuery)('#MXPS_RECORDSTATUS').html(retorno.selectEstados);
        (jQuery)('#MXPS_SENDINGSTATUS').html(retorno.selectEstados);
        (jQuery)('#MXPS_DELIVEREDSTATUS').html(retorno.selectEstados);
        (jQuery)('#MXPS_CANCELEDSTATUS').html(retorno.selectEstados);
        (jQuery)('#MXPS_RETURNEDSTATUS').html(retorno.selectEstados);
    }

    if (retorno.active_gateways != 'undefined' && retorno.active_gateways != null && retorno.active_gateways != false) {
        var literalNinguno = "{l s='Ninguno' mod='correosexpress'}";
        var cabecera = "<option value='Ninguno'>"+literalNinguno+"</option>";
        var active_gateways = cabecera+retorno.active_gateways;

        (jQuery)('#MXPS_DEFAULTPAYBACK').html(active_gateways);
    }

    if (retorno.selectTransportistas != 'undefined' && retorno.selectTransportistas != null && retorno.selectTransportistas != false) {
        literalProductos = "{l s='No corresponde a productos CEX' mod='correosexpress'}";
        literalActivos = "{l s='No hay productos CEX activos' mod='correosexpress'}";

        var selectTransportistas = retorno.selectTransportistas.replaceAll("No corresponde a productos CEX", literalProductos);
        selectTransportistas = selectTransportistas.replaceAll("No hay productos CEX activos", literalActivos);

        (jQuery)('#transportistas').html(selectTransportistas);
    }

    if (retorno.mensaje != 'undefined' && retorno.mensaje != null)
        pintarNotificacion(retorno.mensaje);

    if (retorno.selectCodCliente != 'undefined' && retorno.selectCodCliente != null && retorno.selectCodCliente != false) {
        if (retorno.selectCodCliente.indexOf("disabled") != -1) {
            (jQuery)('#guardarRemitente').prop("disabled", true);
            (jQuery)('#guardarRemitenteMsn').removeClass('d-none');
        } else {
            (jQuery)('#guardarRemitente').prop("disabled", false);
            (jQuery)('#guardarRemitenteMsn').addClass('d-none');
        }
    }

    if (retorno.unidadMedida != 'undefined' && retorno.unidadMedida != null) {
        (jQuery)('#unidadMedida span').html(" (" + retorno.unidadMedida + ")");
    }

    validarRemitente();
}

function abrirModalCodigoCliente(cliente) {
    (jQuery)('#codigo_cliente_modal').val(cliente.customer_code);
    (jQuery)('#id_cod_cliente_modal').val(cliente.id);
    (jQuery)('#ajustes').addClass('d-none');
    (jQuery)('#modal_codigo_client').removeClass('d-none');
    (jQuery)('#CEX-manualInteractivo').addClass('d-none');
    (jQuery)('#CEX-manualRemitente').addClass('d-none');
    (jQuery)('#CEX-manualCodigoCliente').removeClass('d-none');
    (jQuery)('#toggleIntroJS').prop('checked', true);
    checkIntroJS();
}

function borrarModalCodigoCliente() {
    (jQuery)('#ajustes').removeClass('d-none');
    (jQuery)('#modal_codigo_client').removeClass('d-none');
    (jQuery)('#modal_codigo_client').addClass('d-none');
    (jQuery)('#CEX-manualRemitente').addClass('d-none');
    (jQuery)('#CEX-manualCodigoCliente').addClass('d-none');
    (jQuery)('#CEX-manualInteractivo').removeClass('d-none');
}

function abrirModalRemitente(remitente) {
    (jQuery)('#id_modal').val(remitente.id_sender);
    (jQuery)('#name_sender_modal').val(remitente.name);
    (jQuery)('#address_sender_modal').val(remitente.address);
    (jQuery)('#postcode_sender_modal').val(remitente.postcode);
    (jQuery)('#city_sender_modal').val(remitente.city);
    (jQuery)('#country_sender_modal').val(remitente.iso_code_pais);
    (jQuery)('#contact_sender_modal').val(remitente.contact);
    (jQuery)('#phone_sender_modal').val(remitente.phone);
    (jQuery)('#email_sender_modal').val(remitente.email);
    (jQuery)('#fromHH_sender_modal').val(remitente.from_hour);
    (jQuery)('#fromMM_sender_modal').val(remitente.from_minute);
    (jQuery)('#toHH_sender_modal').val(remitente.to_hour);
    (jQuery)('#toMM_sender_modal').val(remitente.to_minute);
    (jQuery)('#remitente_codigo_cliente_modal').val(remitente.customer_code);
    (jQuery)('#ajustes').addClass('d-none');
    (jQuery)('#remitente').removeClass('d-none');
    (jQuery)('#CEX-manualInteractivo').addClass('d-none');
    (jQuery)('#CEX-manualCodigoCliente').addClass('d-none');
    (jQuery)('#CEX-manualRemitente').removeClass('d-none');
    (jQuery)('#toggleIntroJS').prop('checked', true);

    (jQuery)("#formUpdateRemt input").keyup(function(event) {
        validarEditarRemitente();
    });
    
    validarEditarRemitente();

    checkIntroJS();
}

function borrarModalRemitente() {
    (jQuery)('#toggleEdicionRemitenteJS').prop('checked', true);
    checkEdicionRemitenteJS();
    (jQuery)('#ajustes').removeClass('d-none');
    (jQuery)('#remitente').addClass('d-none');
    (jQuery)('#CEX-manualRemitente').addClass('d-none');
    (jQuery)('#CEX-manualCodigoCliente').addClass('d-none');
    (jQuery)('#CEX-manualInteractivo').removeClass('d-none');
}

function validarEditarRemitente(){
    var validateEditar = 0;
    (jQuery)("#formUpdateRemt input").each(function () {
        var input = (jQuery)(this);
        if (input.val() != "" && input.val() != "undefined") {
            (jQuery)(this).parent().removeClass("has-error");
        } else {
            validateEditar++;
            (jQuery)(this).parent().addClass("has-error");
        }
        if(input.attr('id')=="fromHH_sender_modal" || input.attr('id')=="toHH_sender_modal"){
            if(input.val()>=0 && input.val()<=23){
                jQuery(this).parent().removeClass("has-error");
            }else{
                validateEditar++;
                jQuery(this).parent().addClass("has-error");
            }
        }
        if(input.attr('id')=="fromMM_sender_modal" || input.attr('id')=="toMM_sender_modal"){
            if(input.val()>=0 && input.val()<=59){
                jQuery(this).parent().removeClass("has-error");
            }else{
                validateEditar++;
                jQuery(this).parent().addClass("has-error");
            }
        }
        if(validateEditar == 0){
            (jQuery)("#guardar_modal_remitente").prop("disabled", false);
        }else {
            (jQuery)("#guardar_modal_remitente").prop("disabled", true);
        }
    });
}

function validarCodigoCliente() {
    if ((jQuery)('#customer_code').val().length == 9) {
        return true;
    }
    var mensaje = new Array();
    mensaje['title'] = "{l s='Error de Código de Cliente' mod='correosexpress'}";
    mensaje['mensaje'] = "{l s='El número de dígitos no corresponden con ningún Código Cliente' mod='correosexpress'}";
    mensaje['type'] = "error";
    pintarNotificacion(mensaje);

    return false;

}

function guardarCodigoCliente() {
    if (document.getElementById("customer_code").checkValidity()) {
        if (validarCodigoCliente()) {
            (jQuery).ajax({
                type: "POST",
                url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
                data: {
                    'action': 'guardarCodigoCliente',
                    'customer_code': (jQuery)('#customer_code').val(),
                    'code_demand': (jQuery)('#code_demand').val(),
                    'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
                    'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
                    'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
                },
                success: function(msg) {
                    pintarRespuestaAjax(msg);
                    (jQuery)('#CEX-loading').addClass('d-none');
                },
                error: function(msg) {
                    pintarRespuestaAjax(msg);
                    (jQuery)('#CEX-loading').addClass('d-none');
                }
            });

            (jQuery)('#customer_code').val('');
            (jQuery)('#code_demand').val('');
        }
    } else {
        PNotify.prototype.options.styling = "bootstrap3";
        new PNotify({
            title: titleErrorActualizarCliente,
            text: textErrorActualizarCliente,
            type: "error",
            stack: myStack
        })
    }
}

function actualizarCodigoCliente() {
    if (document.getElementById("codigo_cliente_modal").checkValidity()) {
        (jQuery).ajax({
            type: "POST",
            url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
            data: {
                'id': (jQuery)('#id_cod_cliente_modal').val(),
                'action': 'actualizarCodigoCliente',
                'customer_code': (jQuery)('#codigo_cliente_modal').val(),
                'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
                'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
                'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
            },
            success: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
        (jQuery)('#cerrar_modal_codigo').click();
    } else {
        PNotify.prototype.options.styling = "bootstrap3";
        new PNotify({
            title: titleErrorActualizarCliente,
            text: textErrorActualizarCliente,
            type: "error",
            stack: myStack
        })
    }
}

function borrarCodigoCliente(id) {
    PNotify.prototype.options.styling = "bootstrap3";
    new PNotify({
        title: "{l s='Confirma el borrado' mod='correosexpress'}",
        text: "{l s='¿Estas seguro de borrar el codigo de cliente y sus remitentes asociados?' mod='correosexpress'}",
        icon: 'fas fa-question-circle',
        hide: false,
        confirm: {
            confirm: true
        },
        buttons: {
            closer: false,
            sticker: false
        }
    }).get().on('pnotify.confirm', function() {
        (jQuery).ajax({
            type: "POST",
            url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
            data: {
                'action': 'borrarCodigoCliente',
                'id': id,
                'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
                'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
                'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
            },
            success: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
    }).on('pnotify.cancel', function() {

    });
}

function calcularCodigoCustomer() {
    var codigo_costumer = (jQuery)('#customer_code').val();
    (jQuery)('#code_demand').val("P" + codigo_costumer);
}

function validarRemitente(){
    var validate = 0;
    (jQuery)("#formCrearRemt input").each(function () {
        var input = (jQuery)(this);
        if (input.val() != "" && input.val() != "undefined") {
            (jQuery)(this).parent().removeClass("has-error");
        } else {
            validate++;
            (jQuery)(this).parent().addClass("has-error");
        }
          if(input.attr('id')=="fromHH_sender" || input.attr('id')=="toHH_sender"){
            if(input.val()>=0 && input.val()<=23){
                jQuery(this).parent().removeClass("has-error");
            }else{
                validate++;
                jQuery(this).parent().addClass("has-error");
            }
          }
          if(input.attr('id')=="fromMM_sender" || input.attr('id')=="toMM_sender"){
            if(input.val()>=0 && input.val()<=59){
                jQuery(this).parent().removeClass("has-error");
            }else{
                validate++;
                jQuery(this).parent().addClass("has-error");
            }
          }
        if(validate == 0){
            (jQuery)("#guardarRemitente").prop("disabled", false);
        }else {
            (jQuery)("#guardarRemitente").prop("disabled", true);
        }
    });
}

(jQuery)("#formCrearRemt input").keyup(function(event) {
    validarRemitente();
});

function crearRemitente(event) {
    event.preventDefault();
    var validate = {};
    (jQuery)('#formCrearRemt select').each(function() {
        var select = (jQuery)(this);
        if (select.val() != '' && select.val() != 'undefined') {
            validate[this.name] = true;
            (jQuery)(this).parent().removeClass('has-error');
        } else {
            validate[this.name] = false;
            (jQuery)(this).parent().addClass('has-error');
        }
    });
    (jQuery)('#formCrearRemt input').each(function() {
        var input = (jQuery)(this);
        if (input.val() != '' && input.val() != 'undefined') {
            validate[this.name] = true;
            (jQuery)(this).parent().removeClass('has-error');
        } else {
            validate[this.name] = false;
            (jQuery)(this).parent().addClass('has-error');
        }
    });
    var save = true;
    (jQuery).each(validate, function(item, value) {
        if (value == false) {
            save = false;
            return save;
        } else {
            save = true;
        }
    });
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'guardarRemitente',
            'name': (jQuery)('#name_sender').val(),
            'address': (jQuery)('#address_sender').val(),
            'postcode': (jQuery)('#postcode_sender').val(),
            'city': (jQuery)('#city_sender').val(),
            'iso_code': (jQuery)('#country_sender').val(),
            'contact': (jQuery)('#contact_sender').val(),
            'phone': (jQuery)('#phone_sender').val(),
            'email': (jQuery)('#email_sender').val(),
            'from_hour': (jQuery)('#fromHH_sender').val(),
            'from_minute': (jQuery)('#fromMM_sender').val(),
            'to_hour': (jQuery)('#toHH_sender').val(),
            'to_minute': (jQuery)('#toMM_sender').val(),
            'codigo_cliente': (jQuery)('#codigo_cliente').val(),
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#name_sender').val('');
            (jQuery)('#address_sender').val('');
            (jQuery)('#postcode_sender').val('');
            (jQuery)('#city_sender').val('');
            (jQuery)('#contact_sender').val('');
            (jQuery)('#phone_sender').val('');
            (jQuery)('#email_sender').val('');
            (jQuery)('#fromHH_sender').val('');
            (jQuery)('#fromMM_sender').val('');
            (jQuery)('#toHH_sender').val('');
            (jQuery)('#toMM_sender').val('');
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}

function pedirRemitente(id) {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'retornarRemitente',
            'id': id,
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
        },
        success: function(remitente) {
            abrirModalRemitente(remitente);
        },
        error: function(msg) {

        }
    });
    (jQuery)('#id').val('');
}

function guardarRemitenteDefecto() {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'id': (jQuery)('#CEX_REMITENTE_DEFECTO').find(":selected").val(),
            'action': 'guardarRemitenteDefecto',
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}

function actualizarRemitente() {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'id': (jQuery)('#id_modal').val(),
            'action': 'actualizarRemitente',
            'name': (jQuery)('#name_sender_modal').val(),
            'address': (jQuery)('#address_sender_modal').val(),
            'postcode': (jQuery)('#postcode_sender_modal').val(),
            'city': (jQuery)('#city_sender_modal').val(),
            'iso_code': (jQuery)('#country_sender_modal').val(),
            'contact': (jQuery)('#contact_sender_modal').val(),
            'phone': (jQuery)('#phone_sender_modal').val(),
            'email': (jQuery)('#email_sender_modal').val(),
            'from_hour': (jQuery)('#fromHH_sender_modal').val(),
            'from_minute': (jQuery)('#fromMM_sender_modal').val(),
            'to_hour': (jQuery)('#toHH_sender_modal').val(),
            'to_minute': (jQuery)('#toMM_sender_modal').val(),
            'codigo_cliente': (jQuery)('#remitente_codigo_cliente_modal').val(),
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
    (jQuery)('#cerrar_modal_remitente').click();
}

function borrarRemitente(id) {
    PNotify.prototype.options.styling = "bootstrap3";
    new PNotify({
        title: "{l s='Confirma el borrado' mod='correosexpress'}",
        text: "{l s='¿Estas seguro de borrar el remitente?' mod='correosexpress'}",
        icon: 'fas fa-question-circle',
        hide: false,
        confirm: {
            confirm: true
        },
        buttons: {
            closer: false,
            sticker: false
        },
    }).get().on('pnotify.confirm', function() {
        (jQuery).ajax({
            type: "POST",
            url: "{$baseUrl|escape:'javascript':'UTF - 8'}",

            data: {
                'action': 'borrarRemitente',
                'id': id,
                'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
                'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
                'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
            },
            success: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
        (jQuery)('#id').val('');
    }).on('pnotify.cancel', function() {

    });
}

function validarCredenciales() {
    (jQuery)('#CEX-loading').removeClass('d-none');
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'validarCredenciales',
            'user': (jQuery)('#MXPS_USER').val(),
            'pass': (jQuery)('#MXPS_PASSWD').val(),
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(validation) {
            return validation;
        },
        error: function(validation) {
            return false;
        }
    });
}

function editarCredenciales() {
    (jQuery)('#MXPS_USER').val('');
    (jQuery)('#MXPS_PASSWD').val('');
    (jQuery)('#stepUser1').removeClass('d-none');
    (jQuery)('#stepUser2').removeClass('d-none');
    (jQuery)('#stepUser21').addClass('d-none');
    (jQuery)('#guardarCredenciales').removeClass('d-none');
    (jQuery)('#editarCredenciales').addClass('d-none');
}

(jQuery)('#panel_usuario input').keyup(function() {
    validarCredencialesYBultosVacio();
});

function validarCredencialesYBultosVacio(){
    var errores = 0
    var comprobar = ['MXPS_USER','MXPS_PASSWD'];

    for (var i = 0; i < comprobar.length; i++) {
        if((jQuery)('#'+comprobar[i]).val() == ""){
            (jQuery)('#'+comprobar[i]).parent().addClass('has-error');
            errores++;
        }else{
            (jQuery)('#'+comprobar[i]).parent().removeClass('has-error');
        }
    }
    errores == 0 ? (jQuery)('#guardarCredenciales').prop("disabled", false) : (jQuery)('#guardarCredenciales').prop("disabled", true);

    if((jQuery)('#MXPS_DEFAULTBUL').val() == ""){
        (jQuery)('#MXPS_DEFAULTBUL').parent().addClass('has-error');
        (jQuery)('#guardarDatosCliente').prop("disabled", true);
        errores++;
    }else{
        (jQuery)('#MXPS_DEFAULTBUL').parent().removeClass('has-error');
        (jQuery)('#guardarDatosCliente').prop("disabled", false);
    }
}

function guardarCredenciales() {
    (jQuery)('#CEX-loading').removeClass('d-none');
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'validarCredenciales',
            'user': (jQuery)('#MXPS_USER').val(),
            'pass': (jQuery)('#MXPS_PASSWD').val(),
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            mensaje = JSON.parse(msg);
            if (mensaje.validacion) {
                pintarNotificacion(mensaje.mensaje);
                (jQuery).ajax({
                    type: "POST",
                    url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
                    data: {
                        'action': 'guardarCredenciales',
                        'MXPS_USER': (jQuery)('#MXPS_USER').val(),
                        'MXPS_PASSWD': (jQuery)('#MXPS_PASSWD').val(),
                        'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
                        'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
                        'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
                    },
                    success: function(msg) {
                        inicializarDatosCron();
                        mensaje = JSON.parse(msg);
                        pintarRespuestaAjax(mensaje);
                        (jQuery)('#CEX-loading').addClass('d-none');
                    },
                    error: function(msg) {
                        mensaje = JSON.parse(msg);
                        pintarRespuestaAjax(mensaje);
                        (jQuery)('#CEX-loading').addClass('d-none');
                    }
                });
            } else {
                pintarNotificacion(mensaje.mensaje);
            }
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(validation) {
            (jQuery)('#CEX-loading').addClass('d-none');
            return false;
        }
    });
}

function sleep(milliseconds) {
    const date = Date.now();
    let currentDate = null;
    do {
        currentDate = Date.now();
    } while (currentDate - date < milliseconds);
}

function cambiarImagen(e){
    if(e.target.files.length <= 0){
        (jQuery)('#divImagenLogo').addClass('d-none');
        (jQuery)('#MXPS_CHECKUPLOADFILE').prop('checked',false);
        return;
    }else{
        (jQuery)('#divImagenLogo').removeClass('d-none');
        (jQuery)('#MXPS_CHECKUPLOADFILE').prop('checked',true);
        var fileSize = e.target.files[0].size;
        var sizekiloByte = parseInt(fileSize / 1024);

        if (sizekiloByte > 400) {
            PNotify.prototype.options.styling = "bootstrap3";
            new PNotify({
                title: titleErrorTamañoImagen,
                text:  textErrorTamañoImagen,
                type: "error",
                stack: myStack
            })
        }

        var url = URL.createObjectURL(e.target.files[0]);
        var random = Math.floor(Math.random() * 100);
        pintarImagen(url);

        var formdata = new FormData();

        formdata.append('action', 'guardarImagenLogo');
        formdata.append('MXPS_UPLOADFILE', (jQuery)('#MXPS_UPLOADFILE').prop("files")[0]);
        formdata.append('MXPS_CHECKUPLOADFILE', (jQuery)('#MXPS_CHECKUPLOADFILE').prop('checked'));
        formdata.append('token', "{$cex_token|escape:'javascript':'UTF - 8'}");
        (jQuery).ajax({
            type: "POST",
            url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
            processData: false,
            contentType: false,
            data: formdata,
            success: function(msg) {
                pintarRespuestaAjax(msg);
                if(msg.imagenLogo){
                    var random = Math.floor(Math.random() * 100);
                    pintarImagen(msg.imagenLogo);
                }
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
    }
}

function abrirBuscarImagen(){
    (jQuery)("#MXPS_UPLOADFILE").click();
}

function eliminarImagen(){
    var formdata = new FormData();

    formdata.append('action', 'eliminarLogo');
    formdata.append('token', "{$cex_token|escape:'javascript':'UTF - 8'}");
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        processData: false,
        contentType: false,
        data: formdata,
        success: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
            (jQuery)('#MXPS_CHECKUPLOADFILE').prop('checked',false);
            (jQuery)('#mostrarLogo').addClass('d-none');
            (jQuery)('#mostrarImagenLogo').addClass('d-none');
            (jQuery)('#mostrarLogo').removeClass('d-flex');
        },
        error: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}

function comprobarRemitenteVacio() {
    var comprobante = (jQuery)('#MXPS_LABELSENDER').prop('checked');
}

function guardarDatosUser() {
    var checkLog = (jQuery)('#MXPS_CHECK_LOG').prop('checked');
    mostrarOcultarLog(checkLog);

    var formdata = new FormData();
    var MXPS_DEFAULTBUL = (jQuery)('#MXPS_DEFAULTBUL').val();
    MXPS_DEFAULTBUL = MXPS_DEFAULTBUL.replace(/^0+/, '');

    formdata.append("action", "guardarCustomerOptions");
    formdata.append('MXPS_DEFAULTWS', (jQuery)('#MXPS_DEFAULTWS').find(":selected").val());
    formdata.append('MXPS_WSURL', (jQuery)('#MXPS_WSURL').val());
    formdata.append('MXPS_WSURLREC', (jQuery)('#MXPS_WSURLREC').val());
    formdata.append('MXPS_WSURLSEG', (jQuery)('#MXPS_WSURLSEG').val());
    formdata.append('MXPS_WSURL_REST', (jQuery)('#MXPS_WSURL_REST').val());
    formdata.append('MXPS_WSURLREC_REST', (jQuery)('#MXPS_WSURLREC_REST').val());
    formdata.append('MXPS_WSURLSEG_REST', (jQuery)('#MXPS_WSURLSEG_REST').val());
    formdata.append('MXPS_ENABLEWEIGHT', (jQuery)('#MXPS_ENABLEWEIGHT').prop('checked'));
    formdata.append('MXPS_DEFAULTKG', (jQuery)('#MXPS_DEFAULTKG').val());
    formdata.append('MXPS_CHECK_LOG', checkLog);
    formdata.append('MXPS_IDORREF', (jQuery)('#MXPS_IDORREF').prop('checked'));
    formdata.append('MXPS_ENABLESHIPPINGTRACK', (jQuery)('#MXPS_ENABLESHIPPINGTRACK').prop('checked'));
    formdata.append('MXPS_DEFAULTBUL', MXPS_DEFAULTBUL);
    formdata.append('MXPS_DEFAULTPDF', (jQuery)('#MXPS_DEFAULTPDF').find(":selected").val());
    formdata.append('MXPS_DEFAULTPAYBACK', (jQuery)('#MXPS_DEFAULTPAYBACK').find(":selected").val());
    formdata.append('MXPS_DEFAULTDELIVER', (jQuery)('#MXPS_DEFAULTDELIVER').find(":selected").val());
    formdata.append('MXPS_LABELSENDER', (jQuery)('#MXPS_LABELSENDER').prop('checked'));
    if ((jQuery)('#MXPS_LABELSENDER').prop('checked')) {
        formdata.append('MXPS_LABELSENDER_TEXT', (jQuery)('#MXPS_LABELSENDER_TEXT').val());
    } else {
        formdata.append('MXPS_LABELSENDER_TEXT', ' ');
        (jQuery)('#MXPS_LABELSENDER_TEXT').val(' ');
    }
    formdata.append('MXPS_NODATAPROTECTION', (jQuery)('#MXPS_NODATAPROTECTION').prop('checked'));
    formdata.append('MXPS_DATAPROTECTIONVALUE', (jQuery)('#MXPS_DATAPROTECTIONVALUE').find(":selected").val());
    formdata.append('MXPS_REFETIQUETAS', (jQuery)('#MXPS_REFETIQUETAS').find(":selected").val());
    formdata.append('MXPS_CHECKUPLOADFILE', (jQuery)('#MXPS_CHECKUPLOADFILE').prop('checked'));
    formdata.append('token', "{$cex_token|escape:'javascript':'UTF - 8'}");


    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        processData: false,
        contentType: false,
        data: formdata,
        success: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}

(jQuery)('#MXPS_CHECKUPLOADFILE').click(function(event) {
    mostrarFormLogo(' ');
});

(jQuery)('#MXPS_UPLOADFILE').click(function(event) {
    cambiarImagen(event);
});

(jQuery)('#MXPS_UPLOADFILE').change(function(event) {
    cambiarImagen(event);
});

function pintarImagen(url){
    var img = "<img class='img-logo w-50' id='imagenLogoEtiqueta' src='"+url+"'>";
    var iconos = '<div class="row d-block"><div class="col"><i class="fas fa-file-upload fa-2x ml-3 mt-2 CEX-text-blue" data-toogle="tooltip" title="Subir una nueva imagen" onclick="abrirBuscarImagen();"></i></div><div class="col"><i class="fas fa-trash-alt fa-2x ml-3 mt-2 text-danger" data-toogle="tooltip" title="Eliminar Imagen" onclick="eliminarImagen();"></i></div></div><a href="" title=""></a>';
    (jQuery)('#divImagenLogo').html(img+iconos);
}

function cambiar_estado_enableOfficeDelivery() {
    (jQuery)('#activar_entrega_oficina_group').toggle();

    if ((jQuery)('#MXPS_ENABLEOFFICEDELIVERY').prop('checked') == false) {
    }
}

function cambiar_estado_sendCron() {
    (jQuery)('#activar_cron_enviado_group').toggle();

    if ((jQuery)('#MXPS_ENABLESENDCRON').prop('checked') == false) {
    }
}

function cambiar_estado_deliveryCron() {
    (jQuery)('#activar_cron_entregado_group').toggle();

    if ((jQuery)('#MXPS_ENABLEDELIVERCRON').prop('checked') == false) {
    }
}

function pintarEstadosFormularioUser(retorno) {
    if (retorno.MXPS_USER != '' && retorno.MXPS_USER != '*****' && retorno.MXPS_PASSWD != '') {
        var literalCuenta = "{l s='Cuenta Conectada' mod='correosexpress'}";
        (jQuery)('#cex_account_title').html('<i id="cex_account_connect" class="fas fa-check-circle mr-2"></i>'+literalCuenta);
        (jQuery)('#cex_username').html('<strong>Usuario:</strong> ' + retorno.MXPS_USER);
        (jQuery)('#cex_passw').html('<strong>Password:</strong> ' + retorno.MXPS_PASSWD);
        (jQuery)('#MXPS_USER').val('');
        (jQuery)('#MXPS_PASSWD').val('');
        (jQuery)('#stepUser1').addClass('d-none');
        (jQuery)('#stepUser2').addClass('d-none');
        (jQuery)('#stepUser21').removeClass('d-none');
        (jQuery)('#guardarCredenciales').addClass('d-none');
        (jQuery)('#editarCredenciales').removeClass('d-none');
    }
    mostrarUrlWebService();
    (jQuery)('#MXPS_WSURL').val(retorno.MXPS_WSURL);
    (jQuery)('#MXPS_WSURLREC').val(retorno.MXPS_WSURLREC);
    (jQuery)('#MXPS_WSURLSEG').val(retorno.MXPS_WSURLSEG);
    (jQuery)('#MXPS_WSURL_REST').val(retorno.MXPS_WSURL_REST);
    (jQuery)('#MXPS_WSURLREC_REST').val(retorno.MXPS_WSURLREC_REST);
    (jQuery)('#MXPS_WSURLSEG_REST').val(retorno.MXPS_WSURLSEG_REST);
    (jQuery)('#MXPS_DEFAULTKG').val(retorno.MXPS_DEFAULTKG);
    (jQuery)('#MXPS_DEFAULTBUL').val(retorno.MXPS_DEFAULTBUL);

    (jQuery)('#MXPS_RECORDSTATUS').val(retorno.MXPS_RECORDSTATUS);
    (jQuery)('#MXPS_SENDINGSTATUS').val(retorno.MXPS_SENDINGSTATUS);
    (jQuery)('#MXPS_DELIVEREDSTATUS').val(retorno.MXPS_DELIVEREDSTATUS);
    (jQuery)('#MXPS_CANCELEDSTATUS').val(retorno.MXPS_CANCELEDSTATUS);
    (jQuery)('#MXPS_RETURNEDSTATUS').val(retorno.MXPS_RETURNEDSTATUS);
    (jQuery)('#CEX_CRONINTERVAL').val(retorno.CEX_CRONINTERVAL);

    if (retorno.MXPS_ENABLEWEIGHT == "true") {
        (jQuery)("#MXPS_ENABLEWEIGHT").attr("checked", "checked");
        mostrarPesoDefecto();
    } else {
        (jQuery)("#MXPS_ENABLEWEIGHT").attr("checked", null);
    }

    if (retorno.MXPS_CHECK_LOG == "true") {
        (jQuery)("#MXPS_CHECK_LOG").attr("checked", "checked");
        mostrarOcultarLog(true);
    } else {
        (jQuery)("#MXPS_CHECK_LOG").attr("checked", null);
        mostrarOcultarLog(false);
    }

    if (retorno.MXPS_IDORREF == "true") {
        (jQuery)("#MXPS_IDORREF").attr("checked", "checked");
    } else {
        (jQuery)("#MXPS_IDORREF").attr("checked", null);
    }

    if (retorno.MXPS_CHECKUPLOADFILE == "true") {
        (jQuery)("#MXPS_CHECKUPLOADFILE").prop("checked", true);
        (jQuery)('#mostrarLogo').removeClass('d-none');
        (jQuery)('#mostrarImagenLogo').removeClass('d-none');
        (jQuery)('#mostrarLogo').addClass('d-flex');
        (jQuery)("#imagenLogoEtiqueta").attr("src", retorno.MXPS_UPLOADFILE);
    }

    if (retorno.MXPS_ENABLESHIPPINGTRACK == "true") {
        (jQuery)("#MXPS_ENABLESHIPPINGTRACK").attr("checked", "checked");
    } else {
        (jQuery)("#MXPS_ENABLESHIPPINGTRACK").attr("checked", null);
    }

    if (retorno.MXPS_NODATAPROTECTION == "true") {
        (jQuery)("#MXPS_NODATAPROTECTION").attr("checked", "checked");
        (jQuery)("#proteccionDatos").removeClass('d-none');

    } else {
        (jQuery)("#MXPS_NODATAPROTECTION").attr("checked", null);
    }

    (jQuery)('#MXPS_DATAPROTECTIONVALUE option[value=' + retorno.MXPS_DATAPROTECTIONVALUE + ']').attr('selected', 'selected');

    if (retorno.MXPS_SAVEDSTATUS == "true") {
        (jQuery)("#MXPS_SAVEDSTATUS").attr("checked", "checked");
        (jQuery)("#estado_grabacion").removeClass('d-none');
    } else {
        (jQuery)("#MXPS_SAVEDSTATUS").attr("checked", null);
        (jQuery)("#estado_grabacion").addClass('d-none');
    }

    if (retorno.MXPS_TRACKINGCEX == "true") {
        (jQuery)("#MXPS_TRACKINGCEX").attr("checked", "checked");
        activarCambioEstado();
    } else {
        (jQuery)("#MXPS_TRACKINGCEX").attr("checked", null);
        activarCambioEstado();
    }

    if (retorno.MXPS_CHANGESTATUS == "true") {
        (jQuery)("#MXPS_CHANGESTATUS").attr("checked", "checked");
        (jQuery)("#estados_cron").removeClass('d-none');
    } else {
        (jQuery)("#MXPS_CHANGESTATUS").attr("checked", null);
        (jQuery)("#estados_cron").addClass('d-none');
    }

    if (retorno.MXPS_ENABLEOFFICEDELIVERY_SPAN == "true") {
        (jQuery)("#MXPS_ENABLEOFFICEDELIVERY").attr("checked", "checked");
        (jQuery)("#activar_entrega_oficina_group").show();

    } else {
        (jQuery)("#MXPS_ENABLEOFFICEDELIVERY").attr("checked", null);
        (jQuery)("#activar_entrega_oficina_group").hide();
    }

    if (retorno.MXPS_SHOW_DELETED_TRANSPORTS == "true" ||
        retorno.MXPS_SHOW_DELETED_TRANSPORTS == true) {
        (jQuery)("#MXPS_SHOW_DELETED_TRANSPORTS").attr("checked", "checked");
    } else {
        (jQuery)("#MXPS_SHOW_DELETED_TRANSPORTS").attr("checked", null);
    }

    if (retorno.MXPS_LABELSENDER == "true") {
        (jQuery)('#MXPS_LABELSENDER').prop('checked', true);
    } else {
        (jQuery)('#MXPS_LABELSENDER').prop('checked', false);
    }
    (jQuery)('#MXPS_LABELSENDER_TEXT').val(retorno.MXPS_LABELSENDER_TEXT);
    mostrarRemitenteAlternativo();
    (jQuery)('#MXPS_DEFAULTPDF').val(retorno.MXPS_DEFAULTPDF);
    (jQuery)('#MXPS_DEFAULTPAYBACK').val(retorno.MXPS_DEFAULTPAYBACK);

    validarCredencialesYBultosVacio();
}

function activarCambioEstado() {
    if ((jQuery)('#MXPS_TRACKINGCEX').prop('checked') == true) {
        (jQuery)("#MXPS_CHANGESTATUS").prop("disabled", false);
    } else {
        (jQuery)("#MXPS_CHANGESTATUS").prop('checked', false);
        (jQuery)("#MXPS_CHANGESTATUS").prop('disabled', true);
        mostrarEstadosCron();
    }
}

function mostrarEstadosCron() {
    if ((jQuery)('#MXPS_CHANGESTATUS').prop('checked') == true) {
        (jQuery)("#estados_cron").removeClass('d-none');
    } else {
        (jQuery)("#estados_cron").addClass('d-none');
        (jQuery)('#MXPS_SENDINGSTATUS').prop('selectedIndex', 0);
        (jQuery)('#MXPS_DELIVEREDSTATUS').prop('selectedIndex', 0);
        (jQuery)('#MXPS_CANCELEDSTATUS').prop('selectedIndex', 0);
        (jQuery)('#MXPS_RETURNEDSTATUS').prop('selectedIndex', 0);
    }
}

function datosCronErrores(contenedor) {
    var validate = {};
    contenedor.forEach(function(value) {
        if (!(jQuery)('#' + value).hasClass('d-none')) {
            (jQuery)('#' + value + ' select').each(function() {
                var select = (jQuery)(this);
                if (select.val() != '' && select.val() != 'undefined' && select.val() != null) {
                    validate[this.name] = true;
                    (jQuery)(this).parent().removeClass('has-error');
                } else {
                    validate[this.name] = false;
                    (jQuery)(this).parent().addClass('has-error');
                }
            });
        } else {
            return false;
        }
    });
    return validate;
}

function guardarValidarDatosCron(event) {
    event.preventDefault();
    var validate = datosCronErrores(['estado_grabacion', 'estados_cron']);
    var save = true;
    if (validate != false) {
        (jQuery).each(validate, function(item, value) {
            if (value == false) {
                save = false;
                return save;
            } else {
                save = true;
            }
        });
    }
    if (save == true) {
        (jQuery).ajax({
            type: "POST",
            url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
            data: {
                'action': 'guardarCustomerOptions',
                'MXPS_SAVEDSTATUS': (jQuery)('#MXPS_SAVEDSTATUS').prop('checked'),
                'MXPS_RECORDSTATUS': (jQuery)('#MXPS_RECORDSTATUS').val(),
                'MXPS_TRACKINGCEX': (jQuery)('#MXPS_TRACKINGCEX').prop('checked'),
                'MXPS_CHANGESTATUS': (jQuery)('#MXPS_CHANGESTATUS').prop('checked'),
                'MXPS_SENDINGSTATUS': (jQuery)('#MXPS_SENDINGSTATUS').val(),
                'MXPS_DELIVEREDSTATUS': (jQuery)('#MXPS_DELIVEREDSTATUS').val(),
                'MXPS_CANCELEDSTATUS': (jQuery)('#MXPS_CANCELEDSTATUS').val(),
                'MXPS_RETURNEDSTATUS': (jQuery)('#MXPS_RETURNEDSTATUS').val(),
                'CEX_CRONINTERVAL': (jQuery)('#CEX_CRONINTERVAL').val(),
                'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
            },
            success: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                pintarRespuestaAjax(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
    }
}

function guardarProductosCex() {
    nodosActivos = '';
    var checkeds = (jQuery)('.check_productos');

    for (i = 0; i < checkeds.length; i++) {

        if (checkeds[i].checked) {
            nodosActivos += checkeds[i].value + ';';
        }
    }

    if (nodosActivos == "") {
        var msg = {
            title: guardarProd,
            mensaje: unProducto,
            type: 'error'
        };
        pintarNotificacion(msg);
        return false;
    }

    nodosActivos = nodosActivos.substr(0, nodosActivos.length - 1);
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'guardarProductosCex',
            'productos': nodosActivos,
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function (msg) {
            pintarRespuestaAjax(JSON.parse(msg));
            location.reload();
        },
        error: function (msg) {
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}

function obtenerProductosCex() {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'retornarProductosCex',
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            pintarRespuestaAjax(JSON.parse(msg));
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(msg) {
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}

function mapearTransportistas() {
    var transportistas = (jQuery)('#transportistas').serializeArray();

    if(transportistas == ""){
        var msg = {
            title  : guardarTransport,
            mensaje: unTransport,
            type   : 'error'
        };
        pintarNotificacion(msg);
        return false;
    }

    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'guardarMapeoTransportistas',
            'formulario': transportistas,
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            pintarRespuestaAjax(JSON.parse(msg));
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(msg) {

        }
    });
}

function selectCodigosCliente(select) {
    var elementos = '';

    if (select != undefined || select.length > 0) {
        for (var i = 0; i < select.length; i++) {
            elementos += "<select id='codigo_cliente' name='codigo_cliente' class='form-control'>" +
                "<option value='" + select[i]['id'] + "'>" + select[i]['customer_code'] + "</option>" +
                "</select>";
        }
    } else {
        elementos += "<select id='codigo_cliente' name='codigo_cliente' class='form-control' disabled>" +
            "<option value=' '>{l s='No hay códigos de cliente disponibles' mod='correosexpress'}</option>" +
            "</select>";
    }

    (jQuery)('#codigo_cliente').html(elementos);
}

function tablaRemitentes(datos) {
    var cabecera = "<thead>" +
        "<tr>" +
        "<th align='center'></th>" +
        "<th align='center'></th>" +
        "<th>{l s='Nombre' mod='correosexpress'}</th>" +
        "<th>{l s='Código cliente' mod='correosexpress'}</th>" +
        "<th>{l s='Dirección' mod='correosexpress'}</th>" +
        "<th>{l s='CP' mod='correosexpress'}</th>" +
        "<th>{l s='Ciudad' mod='correosexpress'}</th>" +
        "<th>{l s='País' mod='correosexpress'}</th>" +
        "<th>{l s='Contacto' mod='correosexpress'}</th>" +
        "<th>{l s='Teléfono' mod='correosexpress'}</th>" +
        "<th>{l s='Correo electrónico' mod='correosexpress'}</th>" +
        "<th>{l s='Desde' mod='correosexpress'}</th>" +
        "<th>{l s='Hasta' mod='correosexpress'}</th>" +
        "</tr>" +
        "</thead>" +
        "<tbody>";

    var footer = "</tbody></table>";
    var tabla = cabecera + datos + footer;
    (jQuery)('#savedsenders').html(tabla);
}

function tablaCodigos(datos) {
    var cabecera ='<div class="row-fluid CEX-background-blue CEX-text-white p-1 d-flex align-items-center">'+
        '<div class="col-8 col-sm-8 my-auto">{l s='Código cliente' mod="correosexpress"}</div>'+
        '<div class="col-4 col-sm-4 d-none my-auto">{l s="Código solicitante" mod="correosexpress"}</div></div>';
    var contenido = '';
    var clase = '';
    var i = 1;

    if (datos) {
        datos.forEach(function(dato) {
            if (i % 2 != 0) { clase = ''; } else { clase = ''; }
            contenido += '<div id="cc' + dato['id'] + '" class="row ' + clase + ' p-3 d-flex align-items-center">' +
                '<div class="col-6 col-sm-8 my-auto">' + dato['customer_code'] + '</div>' +
                '<div class="col-6 col-sm-4 d-none my-auto">' + dato['code_demand'] + '</div>' +
                '<div class="col-6 col-sm-4 my-auto">' +
                '<a id="' + dato['id'] + '" tabindex="" class="CEX-btn CEX-button-blue cex_actualizar_codigo_cliente d-inline-block mr-2" onclick="pedirCodigoCliente(this.id);"><i class="fas fa-pencil-alt"></i></a>' +
                '<a id="' + dato['id'] + '" tabindex="" class="CEX-btn CEX-button-cancel cex_borrar_codigo_cliente d-inline-block" onclick="borrarCodigoCliente(this.id)"><i class="fas fa-times"></i></a></div></div>';
            i++;
        });
    }

    var codigos = cabecera + contenido;
    (jQuery)('#saved_codes').html(codigos);
}

function selectRemitentes(remitentes, remitenteDefecto) {
    var elementos = '';
    var cabecera = "<select id='CEX_REMITENTE_DEFECTO' name='CEX_REMITENTE_DEFECTO' class='form-control'>";
    var footer = "</select>";
    var control = 0;

    if (remitentes != undefined && remitentes.length > 0) {
        for (var i = 0; i < remitentes.length; i++) {
            if (remitentes[i]['id_sender'] == remitenteDefecto['id_sender']) {
                elementos += "<option value='" + remitentes[i]['id_sender'] + "' selected>" + remitentes[i]['name'] + "</option>";
                control = 1;
            } else {
                elementos += "<option value='" + remitentes[i]['id_sender'] + "'>" + remitentes[i]['name'] + "</option>";
            }
        }
        if (control === 0) {
            elementos += "<option value='0' selected>{l s='SIN REMITENTE POR DEFECTO' mod='correosexpress'}</option>";
        }
    } else {
        elementos += "<select id='CEX_REMITENTE_DEFECTO' name='CEX_REMITENTE_DEFECTO' class='form-control' disabled>" +
            "<option value=' '>{l s='No hay remitentes dados de alta' mod='correosexpress'}</option>" +
            "</select>";
    }

    var select = cabecera + elementos + footer;

    (jQuery)('#CEX_REMITENTE_DEFECTO').html(select);
}

function generarLogBBDD(){
    var archivo = (jQuery)("#datos_tablas").val();     
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action'   : 'generarLogBBDD',
            'nombre'   : archivo,
            'token'    : "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {            
            (jQuery)("#descargaBBDD").attr("download", archivo+".txt");
            (jQuery)("#descargaBBDD").attr("href", 'data:text/plain;charset=utf-8,' + encodeURIComponent(msg));
            (jQuery)("#descargaBBDD")[0].click();
        },
        error: function(msg) {}
    });
}               

function pintarNotificacion(msg) {
    switch (msg.title) {
        case 'Error logo':
            msg.title = titleErrorTamañoImagen;
            msg.mensaje = textErrorTamañoImagen;
            break;
        case 'Error logo Invalido':
            msg.title = titleErrorActualizar;
            msg.mensaje = textErrorFormato;
            break;
        case 'Error logo Obligatorio':
            msg.title = titleErrorActualizar;
            msg.mensaje = textErrorArchivo;
            break;
        case 'Error logo eliminado':
            msg.title = "{l s='Guardar configuración de usuario' mod='correosexpress'}";
            msg.mensaje = "{l s='Imagen eliminada' mod='correosexpress'}";
            break;
        case 'Logo Guardado':
            msg.title = "{l s='Guardar configuración de usuario' mod='correosexpress'}";
            msg.mensaje = "{l s='Logo para las etiquetas guardado' mod='correosexpress'}";
            break;
        case 'Error Validar Credenciales 1':
            msg.title = "{l s='Error Validar Credenciales' mod='correosexpress'}";
            msg.mensaje = "{l s='Servicio temporalmente no disponible, inténtelo más tarde' mod='correosexpress'}";
            break;
        case 'Error Validar Credenciales 2':
            msg.title = "{l s='Error Validar Credenciales' mod='correosexpress'}";
            msg.mensaje = "{l s='Las credenciales son incorrectas' mod='correosexpress'}";
            break;
        case 'Actualizar datos del usuario 1':
            msg.title = "{l s='Actualizar datos del usuario' mod='correosexpress'}";
            msg.mensaje = "{l s='Los datos se han actualizado correctamente' mod='correosexpress'}";
            break;
        case 'Actualizar datos del usuario 2':
            msg.title = "{l s='Actualizar datos del usuario' mod='correosexpress'}";
            msg.mensaje = "{l s='Los datos no han sido modificados' mod='correosexpress'}";
            break;
        case 'Actualizar datos del usuario 3':
            msg.title = "{l s='Actualizar datos del usuario' mod='correosexpress'}";
            msg.mensaje = "{l s='Los datos no han sido guardados' mod='correosexpress'}";
            break;
        case 'Actualizar datos del usuario 4':
            msg.title = "{l s='Actualizar datos del usuario' mod='correosexpress'}";
            msg.mensaje = "{l s='Formato Inválido (JPG/PNG)' mod='correosexpress'}";
            break;
        case 'Credenciales correctas':
            msg.title = "{l s='Credenciales correctas' mod='correosexpress'}";
            msg.mensaje = "{l s='Guarde sus credenciales en un lugar seguro' mod='correosexpress'}";
            break;
        case 'Crear cliente':
            msg.title = "{l s='Crear código de cliente' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='El código de cliente se ha creado con exito' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='El código de cliente no ha podido ser creado' mod='correosexpress'}";
            }

            break;
        case 'Actualizar cliente':
            msg.title = "{l s='Actualizar código de cliente' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='El código de cliente se ha actualizado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='El código de cliente no se ha podido actualizar' mod='correosexpress'}";
            }

            break;
        case 'Borrar cliente':
            msg.title = "{l s='Borrar código de cliente' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='El código de cliente se ha borrado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='El código de cliente no se ha podido borrar' mod='correosexpress'}";
            }

            break;
        case 'Crear remitente':
            msg.title = "{l s='Crear remitente' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='El remitente se ha agregado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='El remitente no se ha podido crear' mod='correosexpress'}";
            }

            break;
        case 'Remitente duplicado':
            msg.title = "{l s='Crear remitente' mod='correosexpress'}";
            msg.mensaje = "{l s='El remitente no se ha podido crear, ya existe.' mod='correosexpress'}";
            msg.type == 'error';
            break;
        case 'Actualizar remitente':
            msg.title = "{l s='Actualizar remitente' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='Los datos del remitente se han actualizado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='Los datos del remitente no se han actualizado' mod='correosexpress'}";
            }

            break;
        case 'Borrar remitente':
            msg.title = "{l s='Borrar remitente' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='El remitente ha sido borrado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='El remitente no ha podido ser borrado' mod='correosexpress'}";
            }

            break;
        case 'Actualizar usuario':
            msg.title = "{l s='Actualizar configuración de usuario' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='Los configuración de usuario se ha actualizado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='Los configuración de usuario no se ha actualizado correctamente' mod='correosexpress'}";
            }

            if (msg.mensaje == 'Sin usuario ni contrasena') {
                msg.title = "{l s='Actualizar configuración de usuario' mod='correosexpress'}";
                msg.type == 'error'
                msg.mensaje = "{l s='Debe introducir usuario y contraseña' mod='correosexpress'}";
            }

            break;
        case 'No remitente defecto':
            msg.title = "{l s='Guardar productos' mod='correosexpress'}";
            msg.mensaje = "{l s='Debes configurar el remitente por defecto para completar la configuracion de los productos' mod='correosexpress'}";

            break;
        case 'Guardar productos':
            msg.title = "{l s='Guardar productos' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='Los productos se han actualizado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='Los productos no se han actualizado' mod='correosexpress'}";
            }

            break;
        case 'Actualizar cron':
            msg.title = "{l s='Actualizar cron' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='La configuración del cron se ha actualizado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='La configuración del cron no se ha actualizado correctamente' mod='correosexpress'}";
            }

            break;
        case 'Guardar transportistas':
            msg.title = "{l s='Guardar zonas de envio y transportistas' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='Productos y transportistas vinculados correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='Productos y transportistas no se han podido vincular' mod='correosexpress'}";
            }

            break;
        case 'Validar credenciales':
            msg.title = "{l s='Validar credenciales' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='Usuario y contraseña correctos' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='Usuario o contraseña invalidos' mod='correosexpress'}";
            }

            break;
        case 'Actualizar remitente defecto':
            msg.title = "{l s='Actualizar remitente por defecto' mod='correosexpress'}";

            if (msg.type == 'success') {
                msg.mensaje = "{l s='El remitente por defecto se ha actualizado correctamente' mod='correosexpress'}";
            } else {
                msg.mensaje = "{l s='El remitente por defecto no es  valido' mod='correosexpress'}";
            }

            break;
            break;
    }

    PNotify.prototype.options.styling = "bootstrap3";
    new PNotify({
        title: msg.title,
        text: msg.mensaje,
        type: msg.type,
        stack: myStack
    });
}

var myStack = {literal} {"dir1":"down", "dir2":"right", "push":"top"} {/literal};

</script>
<!-- VENTANAS MODALES -->
<script>
function pedirCodigoCliente(idCliente) {
    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'retornarCodigoCliente',
            'id': idCliente,
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}"
        },
        success: function(cliente) {
            abrirModalCodigoCliente(cliente);
        },
        error: function(msg) {}
    });
}
</script>
<script>
function guardarCheckTransportistas() {
    var MXPS_SHOW_DELETED_TRANSPORTS = (jQuery)('#MXPS_SHOW_DELETED_TRANSPORTS').is(":checked");


    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'guardarCustomerOptions',
            'MXPS_SHOW_DELETED_TRANSPORTS': MXPS_SHOW_DELETED_TRANSPORTS,
            'id_language': "{$id_language|escape:'javascript':'UTF - 8'}",
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
            'id_shop': "{$id_shop|escape:'javascript':'UTF - 8'}",
            'id_shop_group': "{$id_shop_group|escape:'javascript':'UTF - 8'}"
        },
        success: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        },
        error: function(msg) {
            pintarRespuestaAjax(msg);
            (jQuery)('#CEX-loading').addClass('d-none');
        }
    });
}


function generarArchivoCron(event, file) {
    event.preventDefault();

    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'nombre': file,
            'action': 'cex_generar_informe_cron',            
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
        },
        success: function(msg){            
            (jQuery)("#log_cron").attr("download", file+".txt");
                (jQuery)("#log_cron").attr("href", 'data:text/plain;charset=utf-8,' + encodeURIComponent(msg));
                (jQuery)("#log_cron")[0].click(); 
        },
        error: function(msg){  
            console.log(msg);

         }
    });    
}

function BorrarCarpetaLog() {
    event.preventDefault();

    (jQuery).ajax({
        type: "POST",
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            'action': 'BorrarCarpetaLog',            
            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
        },
        success: function(msg){ 
            mensaje = JSON.parse(msg);   
            pintarNotificacion(mensaje.mensaje);        
        },
        error: function(msg){  
            console.log(msg);

         }
    });    
}

(jQuery)("#storeProductList, #cityPaqProductList").sortable({
    connectWith: ".connectedSortable"
}).disableSelection();

(jQuery)("#cityPaqProductList").droppable({
    drop: function (event, ui) {
        var item = ui.draggable.clone();
        var productData = item.data('myobjlielem')

        addProductToService(productData['id_product'], CITYPAQ);
    }
});

(jQuery)("#storeProductList").droppable({
    drop: function (event, ui) {
        var item = ui.draggable.clone();
        var productData = item.data('myobjlielem')

        deleteProductFromService(productData['id_product'], CITYPAQ);
    }
});

(jQuery)('html').off('change', '#productos_cex input[type="checkbox"]');
(jQuery)('html').on('change', '#productos_cex input[type="checkbox"]', function () {
    var checkElement = (jQuery)(this);

    if (checkElement.val() == CITY_PAQ_ID_BC && checkElement.is(':checked')) {
        var canDisplayCity = checkServiceConditionsToEnable(checkElement, CITYPAQ_RESTRICTIONS);
    }

    checkStatus(checkElement);
});

/**
 *
 * @param checkedElement
 * @param restrictions
 * @returns boolean
 */
function checkServiceConditionsToEnable(checkedElement, restrictions) {
    var meetSomeCondition = false;

    if (checkedElement.is(':checked')) {

        restrictions.forEach(element => {

            if ((jQuery)(':checkbox[value=' + element + ']').is(':checked'))
                meetSomeCondition = true;

        });

    }

    return meetSomeCondition;
}

function checkStatus() {
    var meetSomeCondition = false;
    var panelCitypaq = (jQuery)('#panel_cityPaq').parent().parent();
    var panelMondial = (jQuery)('#panel_disashop').parent().parent();

    CITYPAQ_RESTRICTIONS.forEach(element => {

        if ((jQuery)(':checkbox[value=' + element + ']').is(':checked'))
            meetSomeCondition = true;

    });

    if (!meetSomeCondition) {
        (jQuery)(":checkbox[value=" + CITY_PAQ_ID_BC + "]").prop('disabled', true);
        (jQuery)(":checkbox[value=" + CITY_PAQ_ID_BC + "]").prop('checked', false);
        panelCitypaq.addClass('d-none');
    } else
        (jQuery)(":checkbox[value=" + CITY_PAQ_ID_BC + "]").prop('disabled', false);

    meetSomeCondition = false;
    DISASHOP_RESTRICTIONS.forEach(element => {

        if ((jQuery)(':checkbox[value=' + element + ']').is(':checked'))
            meetSomeCondition = true;

    });

    if (!meetSomeCondition) {
        (jQuery)(":checkbox[value=" + DISASHOP_ID_BC + "]").prop('disabled', true);
        (jQuery)(":checkbox[value=" + DISASHOP_ID_BC + "]").prop('checked', false);
    } else
        (jQuery)(":checkbox[value=" + DISASHOP_ID_BC + "]").prop('disabled', false);

    meetSomeCondition = false;
    MONDIAL_RESTRICTIONS.forEach(element => {

        if ((jQuery)(':checkbox[value=' + element + ']').is(':checked'))
            meetSomeCondition = true;

    });
/*
    if (!meetSomeCondition) {
        (jQuery)(":checkbox[value=" + MONDIAL_ID_BC + "]").prop('disabled', true);
        (jQuery)(":checkbox[value=" + MONDIAL_ID_BC + "]").prop('checked', false);
        panelMondial.addClass('d-none');
    } else
        (jQuery)(":checkbox[value=" + MONDIAL_ID_BC + "]").prop('disabled', false);
*/

}

(jQuery)('#saveProductDimensity').off('click');
(jQuery)('#saveProductDimensity').on('click', function (e) {
    e.preventDefault();

    sendProductForm();
});

(jQuery)(function () {
    var searchInput = '#searchProductInList',
        allItemsList = '#storeProductList li';

    makeSearch(searchInput, allItemsList);

    searchInput = '#searchProductInCityPaq';
    allItemsList = '#cityPaqProductList li';

    makeSearch(searchInput, allItemsList);

    searchInput = '#searchProductInListDisashop';
    allItemsList = '#storeProductListDisashop li';

    makeSearch(searchInput, allItemsList);

    searchInput = '#searchProductInDisashop';
    allItemsList = '#disashopProductList li';

    makeSearch(searchInput, allItemsList);
});

function makeSearch(searchInputId, allItemsListId) {
    var searchInput = (jQuery)(searchInputId);

    searchInput.on('keyup', () => {
        var searchValue = searchInput.val(),
            $allListElements = (jQuery)(allItemsListId);

        var $matchingListElements = $allListElements.filter(function (i, li) {
            var listItemText = (jQuery)(li).text().toUpperCase(),
                searchText = searchValue.toUpperCase();

            return ~listItemText.indexOf(searchText);
        });

        $allListElements.hide();
        $matchingListElements.show();
    });
}

(jQuery)('.addAllProducts').on('click', function () {
    var serviceType = (jQuery)(this).data('type');

    switch (serviceType) {

        case CITYPAQ:
            var initialList = (jQuery)('#storeProductList li');
            var finalList = (jQuery)('#cityPaqProductList');

            break;

    }

    moveElementsToList(initialList, finalList, 'add', serviceType);
});

(jQuery)('.deleteAllProducts').on('click', function () {
    var serviceType = (jQuery)(this).data('type');

    switch (serviceType) {

        case CITYPAQ:
            var finalList = (jQuery)('#storeProductList');
            var initialList = (jQuery)('#cityPaqProductList li');

            break;

        case DISASHOP:
            var finalList  = (jQuery)('#storeProductListDisashop');
            var initialList = (jQuery)('#disashopProductList li');

            break;
    }

    moveElementsToList(initialList, finalList, 'delete', serviceType);
});

/**
 *
 * @param initialList
 * @param destinationList
 * @param action
 * @param serviceType
 */
function moveElementsToList(initialList, destinationList, action, serviceType) {
    var elemList = [];

    initialList.each(function () {
        var itemLi = (jQuery)(this);
        var isChecked = itemLi.find('input[type="checkbox"]').is(':checked');

        if (isChecked)
            elemList.push(this);

    });

    if (elemList.length < 1)
        elemList = initialList;

    if (elemList.length > 1) {

        if (action === 'add')
            addProductsToService(elemList, serviceType);
        else if (action === 'delete')
            deleteProductsFromService(elemList, serviceType);

        (jQuery)(elemList).each(function () {
            var item = (jQuery)(this);
            item.find('input').prop('checked', false);

            destinationList.append(item.clone());
        });

    } else {

        (jQuery)(elemList).each(function () {
            var item = (jQuery)(this);
            var productData = item.data('myobjlielem');

            item.find('input').prop('checked', false);

            if (action === 'add')
                addProductToService(productData['id_product'], serviceType);
            else if (action === 'delete')
                deleteProductFromService(productData['id_product'], serviceType);

            destinationList.append(item.clone());
        });

    }

    (jQuery)(elemList).remove();
}

(jQuery)('#cityPaqProductList').on('click', 'li', function () {
    (jQuery)('#cityPaqProductList li.selected').removeClass('selected');
    (jQuery)(this).addClass("selected");

    var productData = (jQuery)(this).data('myobjlielem');

    productConfiguration(productData);
});

/**
 *
 * @param type
 * @param outListIdentifier
 */
function getProductsFromStoreAndFillOutList(type, outListIdentifier) {

    (jQuery).ajax({
        method: 'POST',
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            action: 'getProductosFromStore',
            type: type,
            storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
            token: "{$cex_token|escape:'javascript':'UTF - 8'}",
        },
        success: function (response) {

            for (let i = 0; i < response.products.length; i++) {
                var product = response.products[i];

                fillOutProductsList(product, outListIdentifier);
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log('Error getting product list: ' + textStatus + ' - ' + errorThrown);
        }
    });

}

/**
 *
 * @param type
 * @param outListIdentifier
 */
function getProductsFromServiceAndFillOutList(type, outListIdentifier) {

    (jQuery).ajax({
        method: 'POST',
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            action: 'getProductosFromService',
            type: type,
            storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
            token: "{$cex_token|escape:'javascript':'UTF - 8'}",
        },
        success: function (response) {

            for (let i = 0; i < response.products.length; i++) {
                var product = response.products[i];

                fillOutProductsList(product, outListIdentifier);
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log('Error getting product list: ' + textStatus + ' - ' + errorThrown);
        }
    });

}

function fillOutProductsList(product, htmlIdentifierList) {
    var html = '<li class="ui-state-default" id="store-product-%idProduct%" data-myobjlielem=\'%data%\'>' +
                    '<input type="checkbox" name="selectedStoreProducts" value="%idProduct%"></imput>' +
                    '%name%' +
                '</li>';

    if (product.active == 1) {
        var name = !(typeof product.name === 'object') ? product.name : product.name[1];
        var productData = {
            "id_product": product["id_product"],
            "isbn": product["isbn"],
            "width": product["width"],
            "height": product["height"],
            "depth": product["depth"],
            "weight": product["weight"],
            "id_shop": product["id_shop"],
            "name": name
        };

        html = html.replace('%name%', name);
        html = html.replaceAll('%idProduct%', product['id_product']);
        html = html.replace('%data%', JSON.stringify(productData));

        (jQuery)(htmlIdentifierList).append(html);
    }
}

/**c
 *
 * @param productId
 * @param type
 */
function addProductToService(productId, type) {

    (jQuery).ajax({
        method: 'POST',
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            action: 'addProductToServiceList',
            type: type,
            storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
            token: "{$cex_token|escape:'javascript':'UTF - 8'}",
            productId: productId
        },
        success: function (response) {

            if (response.success) {
                pintarNotificacion({
                    mensaje: response.message,
                    title: 'Añadido a ' + type,
                    type: 'success',
                });

                clearDimensionProductForm();
            }

        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log('Error getting product list: ' + textStatus + ' - ' + errorThrown);
        }
    });

}

/**
 *
 * @param list
 * @param type
 */
function addProductsToService(list, type) {
    var lista = [];

    (jQuery)(list).each(function () {
        var item = (jQuery)(this);
        var productData = item.data('myobjlielem');
        lista.push(productData['id_product']);
    });

    (jQuery).ajax({
        method: 'POST',
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            action: 'addProductToServiceList',
            type: type,
            storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
            token: "{$cex_token|escape:'javascript':'UTF - 8'}",
            list: JSON.stringify(lista),
        },
        success: function (response) {

            if (response.success) {
                pintarNotificacion({
                    mensaje: response.message,
                    title: 'Añadido a ' + type,
                    type: 'success',
                });

                clearDimensionProductForm();
            }

        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log('Error getting product list: ' + textStatus + ' - ' + errorThrown);
        }
    });

}

/**
 *
 * @param productId
 * @param type
 */
function deleteProductFromService(productId, type) {

    (jQuery).ajax({
        method: 'POST',
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            action: 'deleteProductFromServiceList',
            type: type,
            storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
            token: "{$cex_token|escape:'javascript':'UTF - 8'}",
            productId: productId
        },
        success: function (response) {

            if (response.success) {
                pintarNotificacion({
                    mensaje: response.message,
                    title: 'Borrado de ' + type,
                    type: 'warning',
                });

                clearDimensionProductForm();
            }

        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log('Error getting product list: ' + textStatus + ' - ' + errorThrown);
        }
    });

}

/**
 *
 * @param list
 * @param type
 */
function deleteProductsFromService(list, type) {
    var lista = [];

    (jQuery)(list).each(function () {
        var item = (jQuery)(this);
        var productData = item.data('myobjlielem');
        lista.push(productData['id_product']);
    });

    (jQuery).ajax({
        method: 'POST',
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            action: 'deleteProductFromServiceList',
            type: type,
            storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
            token: "{$cex_token|escape:'javascript':'UTF - 8'}",
            list: JSON.stringify(lista),
        },
        success: function (response) {

            if (response.success) {
                pintarNotificacion({
                    mensaje: response.message,
                    title: 'Borrado de ' + type,
                    type: 'warning',
                });

                clearDimensionProductForm();
            }

        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log('Error getting product list: ' + textStatus + ' - ' + errorThrown);
        }
    });

}

/**
 *
 * @param product
 */
function productConfiguration(product) {
    (jQuery)('#productName').html(product.name);
    (jQuery)('#alturaProducto').val(parseFloat(product.height).toFixed(2));
    (jQuery)('#anchuraProducto').val(parseFloat(product.width).toFixed(2));
    (jQuery)('#largoProducto').val(parseFloat(product.depth).toFixed(2));
    (jQuery)('#pesoProducto').val(parseFloat(product.weight).toFixed(2));
    (jQuery)('#idProductoCityPaq').val(product.id_product);
    (jQuery)('.cityPaqForm').parent().removeClass('d-none');
}

            function InsertPriceDelivery(){
          
                (jQuery).ajax({
                        type: "POST",
                     url: '{$baseUrl|escape:'javascript':'UTF - 8'}',
                        data: {
                            action: 'cex_insertar_price_ship',
                            storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
                            token: '{$cex_token|escape:'javascript':'UTF - 8'}',
                            disa: (jQuery)('#price-disashop').val(),
                            city: (jQuery)('#price-citypaq').val(),
                            eof: (jQuery)('#price-Oficina').val()
                        },
                        

                        showLoader: true,
                    success: function (msg) {
                       // console.log(msg);
                       msg="Precios guardado correctamente.";
                       pintarNotificacion({
                                    mensaje: 'Precios guardados correctamente.',
                                    title: 'Guardado correctamente',
                                    type: 'success',
                                });
                       recogerPriceDelivery();
                    },
                    error: function (msg) {
                       // console.log(msg);
                    }
                });

            }

            function recogerPriceDelivery(){
          
          (jQuery).ajax({
                  type: "POST",
               url: '{$baseUrl|escape:'javascript':'UTF - 8'}',
                  data: {
                      action: 'cex_recoger_price_ship',
                      storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
                    token: '{$cex_token|escape:'javascript':'UTF - 8'}',
                      disa: (jQuery)('#price-disashop').val(),
                      city: (jQuery)('#price-citypaq').val(),
                      eof: (jQuery)('#price-Oficina').val()
                  },
                  showLoader: true,
              success: function (msg) {
                $valores=msg;
       

        comillas=/'/g;
        $valor=msg.replace(comillas,'"');
        precios=JSON.parse($valor);
         
                    (jQuery)('#price-disashop').val(precios['Disashop']);
                    (jQuery)('#price-citypaq').val(precios['CityPaq']);
                    (jQuery)('#price-Oficina').val(precios['Entrega en Oficina']);
            
              
              },
              error: function (msg) {
                 // console.log(msg);
              }
          });

      }

function sendProductForm() {
    var productId = (jQuery)('#idProductoCityPaq').val(),
        height = (jQuery)('#alturaProducto').val(),
        width = (jQuery)('#anchuraProducto').val(),
        depth = (jQuery)('#largoProducto').val(),
        weight = (jQuery)('#pesoProducto').val();

    (jQuery).ajax({
        method: 'POST',
        url: "{$baseUrl|escape:'javascript':'UTF - 8'}",
        data: {
            action: 'modifyStoreProduct',
            type: CITYPAQ,
            storeId: '{$id_shop|escape:'javascript':'UTF-8'}',
            token: "{$cex_token|escape:'javascript':'UTF - 8'}",
            productDimension: {
                id: productId,
                height: height,
                width: width,
                depth: depth,
                weight: weight
            },
        },
        success: function (response) {

            if (response.success) {
                var elem = (jQuery)('#store-product-' + productId);
                var elemData = elem.data('myobjlielem');

                elemData.height = height;
                elemData.width = width;
                elemData.depth = depth;
                elemData.weight = weight;

                elem.attr('data-myobjlielem', JSON.stringify(elemData));

                pintarNotificacion({
                    mensaje: 'Producto modificado: ' + response.message,
                    title: 'Modificado',
                    type: 'success',
                });
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.log('Error getting product list: ' + textStatus + ' - ' + errorThrown);
        }
    });

}

function clearDimensionProductForm() {
    (jQuery)('#alturaProducto').val('');
    (jQuery)('#anchuraProducto').val('');
    (jQuery)('#largoProducto').val('');
    (jQuery)('#pesoProducto').val('');
    (jQuery)('#productName').html('');
    (jQuery)('#idProductoCityPaq').val('');
    (jQuery)('.cityPaqForm').parent().addClass('d-none');
}


function ipHistoryModule(){

                    (jQuery).ajax({
                        type: "POST",
                     url: '{$baseUrl|escape:'javascript':'UTF - 8'}',
                        data: {
                            action: 'cex_ip_module',
                            'token': "{$cex_token|escape:'javascript':'UTF - 8'}",
                     
                        },             

                        showLoader: true,
                    success: function (msg) {
                        (jQuery)('#ipServidor').html(msg);

                     
                    },
                    error: function (msg) {
                       // console.log(msg);
                    }
                });

}

</script>
