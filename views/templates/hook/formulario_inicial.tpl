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

<link href="../modules/correosexpress/views/css/bootstrap.min.css" rel="stylesheet" >
<link href="../modules/correosexpress/views/css/bootstrap-theme.css" rel="stylesheet" >
<link href="../modules/correosexpress/views/css/fontawesome.min.css" rel="stylesheet" >
<link href="../modules/correosexpress/views/css/pnotify.custom.min.css" rel="stylesheet" >
<link href="../modules/correosexpress/views/css/correosexpress.css" rel="stylesheet" >

<div class="col-lg-12">
    <div id="CEX">
        <div class="CEX-container container CEX-panel info_content mb-0 shadow-none py-5 px-3" id="fieldset_0">
            <div id="content_entrada">
                <div class="container-fluid">
                    <div class="row">
                        <div id="form_salesforce_resp"></div>
                        <div class="col-12 col-xs-12 col-md-12 col-lg-12 text-center">
                            <img src="../modules/correosexpress/views/img/logo-correosexpress-nuevo.png" width=40%                     
                                class="img-fluid mx-auto d-block" id="img-correos-express">
                        </div>
                        <div class="col-12 col-xs-12 col-md-12 col-lg-6 mt-5">
                            <h3 class="mt-3 mb-4 CEX-text-blue">
                                {l s='Las mejores soluciones de transporte urgente para tus clientes online' mod='correosexpress'}
                            </h3>
                            <div id="form_salesforce_resp"></div>
                            <div class="row mt-3 d-flex aling-items-center">
                                <div class="col-2 col-xs-2 text-center my-auto">
                                    <img class="CEX-icon"
                                        src="../modules/correosexpress/views/img/paq24.png">
                                </div>
                                <div class="col-10 col-xs-10">
                                    <h4 class="CEX-text-blue mt-0">
                                        {l s='ENTREGA EN OFICINA DE CORREOS' mod='correosexpress'}</h4>
                                    <p>{l s='Correos Express ofrece, en exclusiva y ' mod='correosexpress'}<strong
                                            class="CEX-text-blue">{l s='sin coste adicional' mod='correosexpress'}</strong>{l s=',el servicio de entrega en oficina de Correos.' mod='correosexpress'}
                                    </p>
                                    <p><small>({l s='Servicio gratuito incluido en tu envío PAQ24H' mod='correosexpress'})</small>
                                    </p>
                                </div>
                            </div>
                            <div class="row mt-3 d-flex aling-items-center">
                                <div class="col-2 col-xs-2 text-center my-auto">
                                    <img class="CEX-icon"
                                        src="../modules/correosexpress/views/img/Entrega_Flexible.png">
                                </div>
                                <div class="col-10 col-xs-10">
                                    <h4 class="CEX-text-blue mt-0">
                                        {l s='AHÓRRALES ESPERAS CON LA ENTREGA FLEXIBLE' mod='correosexpress'}
                                    </h4>
                                    <p>{l s='Ahora tu cliente destinatario ya puede elegir cuando recibir sus compras si la franja horaria propuesta no le conviene' mod='correosexpress'}
                                    </p>
                                </div>
                            </div>
                            <div class="row mt-3 d-flex aling-items-center">
                                <div class="col-2 col-xs-2 text-center my-auto">
                                    <img class="CEX-icon"
                                        src="../modules/correosexpress/views/img/localizacion.png">
                                </div>
                                <div class="col-10 col-xs-10">
                                    <h4 class="CEX-text-blue mt-0">
                                        {l s='MINIMIZA LAS INCIDENCIAS.' mod='correosexpress'}</h4>
                                    <p>{l s='Localización inmediata del destinatario, en caso de ausencia' mod='correosexpress'}
                                    </p>
                                </div>
                            </div>
                            <div class="row mt-3 d-flex aling-items-center">
                                <div class="col-2 col-xs-2 text-center my-auto">
                                    <img class="CEX-icon"
                                        src="../modules/correosexpress/views/img/check.png">
                                </div>
                                <div class="col-10 col-xs-10">
                                    <h4 class="CEX-text-blue mt-0">
                                        {l s='ELIMINA INCERTIDUMBRE.' mod='correosexpress'}</h4>
                                    <p>{l s='Si no están en casa, contactamos con ellos para una segunda entrega. Gestión proactiva de incidencias.' mod='correosexpress'}
                                    </p>
                                </div>
                            </div>
                            <div class="row mt-3 d-flex aling-items-center">
                                <div class="col-2 col-xs-2 text-center my-auto">
                                    <img class="CEX-icon"
                                        src="../modules/correosexpress/views/img/sms.png">
                                </div>
                                <div class="col-10 col-xs-10">
                                    <h4 class="CEX-text-blue mt-0 ">
                                        {l s='REGÁLALES TRANQUILIDAD.' mod='correosexpress'}</h4>
                                    <p>{l s='Avisamos a tus clientes del estado de su envío, vía SMS.' mod='correosexpress'}
                                    </p>
                                </div>
                            </div>
                            <div class="row mt-3 d-flex aling-items-center">
                                <div class="col-2 col-xs-2 text-center my-auto">
                                    <img class="CEX-icon"
                                        src="../modules/correosexpress/views/img/calendario.png">
                                </div>
                                <div class="col-10 col-xs-10">
                                    <h4 class="CEX-text-blue mt-0">{l s='ENTREGA CUANTO ANTES.' mod='correosexpress'}
                                    </h4>
                                    <p>{l s='Porque hay cosas que no pueden esperar, entregamos tu pedido en sábado.' mod='correosexpress'}
                                    </p>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-xs-12 col-md-12 col-lg-6 mt-5 mb-0 pt-3">
                            <div id="CEX-esCliente" class="jumbotron p-4 rounded-0 d-block d-sm-flex mb-0">
                                <h3 class="d-block d-sm-inline-block my-auto CEX-font-size-1-5">
                                    <strong>{l s='Hola,' mod='correosexpress'}<br/>{l s='¿Eres cliente' mod='correosexpress'}<br/>{l s='de' mod='correosexpress'} <span class="CEX-text-blue">{l s='Correos' mod='correosexpress'}</span> <span class="CEX-text-blue">{l s='Express' mod='correosexpress'}</span>{l s='?' mod='correosexpress'}</strong>
                                </h3>
                                <button
                                    class="d-block d-sm-inline-block CEX-btn btn-large CEX-button-yellow m-0 text-uppercase float-sm-right mt-5 ml-3 px-2 py-3"
                                    onclick="window.location = linkConfig ">                               
                                    {l s='Sí, configurar mi módulo' mod='correosexpress'}
                                </button>
                            </div>
                            <div class="CEX-card mt-0 rounded-0 shadow-none">
                                <h3 class="text-center CEX-text-yellow text-uppercase">
                                    {l s='Soy Nuevo, ¡Llamadme!' mod='correosexpress'}</h3>
                                <div id="informacion_comercial" class="form-group">
                                    <h4 class="CEX-text-yellow text-center">
                                        {l s='Déjanos tus datos y te llamamos con una oferta de servicios específica para ti. ¡Sin compromiso!' mod='correosexpress'}
                                    </h4>
                                </div>
                                <form id="CEX-form_info">
                                    <div class="form-group w-75 mx-auto">
                                        <input type="text" class="form-control" name="nombre" id="nombre"
                                            placeholder="{l s='Nombre:' mod='correosexpress'} *" required>
                                    </div>
                                    <div class="form-group w-75 mx-auto">
                                        <input type="tel" class="form-control" name="telefono" id="telefono" maxlength="9"
                                            placeholder="{l s='Teléfono de contacto *' mod='correosexpress'}"
                                            required>
                                    </div>
                                    <div class="form-group w-75 mx-auto">
                                        <input type="email" class="form-control" name="correoelectronico"
                                            id="correoelectronico"
                                            placeholder="{l s='Correo electrónico *' mod='correosexpress'}"
                                            required>
                                        <input type="hidden" id="lead_source"  name="lead_source" value="Wordpress" />
                                        <input type="hidden" id="00Nb00000040KMY" name="00Nb00000040KMY" value="0-NO INFORMADA" />
                                        <input type="hidden" id="URL" maxlength="80" name="URL" size="20" value='http://.$_SERVER[HTTP_HOST].$_SERVER[PHP_SELF]'>
                                        <input type=hidden id="oid" name="oid" value="00Db0000000Ykj6">
                                        <input type=hidden id="resp" name="resp" value="">      
                                        <input type=hidden name="retURL" value='http://.$_SERVER[HTTP_HOST].$_SERVER[PHP_SELF]' >
                                    </div>
                                    <div class="form-group w-75 mx-auto CEX-text-yellow">
                                        <span
                                            class="label_required_title_field">{l s='Los campos con ' mod='correosexpress'}</span>
                                        <span class="label_required CEX-text-yellow">*</span><span
                                            class="label_required_title_field">{l s=' son requeridos.' mod='correosexpress'}</span>
                                    </div>
                                    <!--<div class="form-group d-flex">
                                        <input type="checkbox" class="form-control d-inline-block m-0 mr-2" name="newsletter" value="1" aria-invalid="false">
                                        <label for="newsletter" class="d-inline-block CEX-text-weight-normal m-0"> Suscribirme al newsletter</label>            
                                    </div>-->
                                    <div class="form-group d-flex w-75 mx-auto CEX-text-yellow">
                                        <input type="checkbox" class="form-control d-inline-block m-0 mr-2" name="politica"
                                            id="politica" value="1" aria-invalid="false" required>
                                        <label for="politica" class="CEX-text-weight-normal d-inline-block m-0">
                                            {l s='He leído y acepto la' mod='correosexpress'} <a target="_blank" href="https://www.correosexpress.com/web/correosexpress/politica-de-proteccion-de-datos">{l s='política de privacidad' mod='correosexpress'}</a> {l s='la' mod='correosexpress'} <a href="https://www.correosexpress.com/web/correosexpress/politica-de-proteccion-de-datos" target="_blank">{l s='política de protección de datos' mod='correosexpress'}</a> {l s='y el' mod='correosexpress'} <span id="data-show" class="text-uppercase" onclick="jQuery('#CEX-gdpr-info').toggle();"><strong>{l s='Detalle legal del formulario' mod='correosexpress'}</strong></span></label>
                                    </div>
                                    <div id="CEX-gdpr" class="form-group">
                                        <div id="CEX-gdpr-info" class="CEX-text-yellow">
                                            <span class="closed" onclick="jQuery('#CEX-gdpr-info').toggle();"><span
                                                    class="fas fa-times" aria-hidden="true"></span></span>
                                            <h5>{l s='Información básica sobre protección de datos' mod='correosexpress'}
                                            </h5>
                                            <ul>
                                                <li><strong>{l s='Responsable:' mod='correosexpress'}</strong>
                                                    {l s='CORREOS EXPRESS S.L.' mod='correosexpress'}</li>
                                                <li><strong>{l s='Finalidad:' mod='correosexpress'}</strong>
                                                    {l s='Comercial' mod='correosexpress'}</li>
                                                <li><strong>{l s='Legitimación:' mod='correosexpress'}</strong>
                                                    {l s='Consentimiento del interesado' mod='correosexpress'}</li>
                                                <li><strong>{l s='Destinatarios:' mod='correosexpress'}</strong>
                                                    {l s='Encargados del tratamiento.' mod='correosexpress'}</li>
                                                <li><strong>{l s='Derechos del Interesado:' mod='correosexpress'}</strong>
                                                    {l s='Acceso, rectificación, supresión, cancelación, limitación y portabilidad de los datos.' mod='correosexpress'}
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="form-group w-75 mx-auto">
                                        <button id="guardar_form" class="CEX-btn CEX-button-yellow" name="Envio"
                                            value="{l s='ENVIAR' mod='correosexpress'}"
                                            onclick="sendForm(event);">{l s='ENVIAR' mod='correosexpress'}</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="../modules/correosexpress/views/js/popper.min.js"></script>
<script src="../modules/correosexpress/views/js/bootstrap.min.js"></script>
<script src="../modules/correosexpress/views/js/pnotify.custom.min.js"></script>

<script type="text/javascript">

    var linkConfig =  "{$link->getAdminLink('AdminConfiguracion')}";
    
    function revisar(e) {
        var input = (jQuery)(e);
        input.parent().removeClass('has-error');
        if (!(input.attr('onkeypress'))) {
            input.removeAttr('onclick');
        } else {
            input.removeAttr('onkeypress');
        }
    }

    function sendForm(event){
        event.preventDefault();
        var telefono = CEXvalidateTelefono((jQuery)('#telefono').val());
        var correo = CEXvalidateCorreo((jQuery)('#correoelectronico').val());
        var politica = CEXvalidatePolitica();
        if ((jQuery)('#nombre').val() != '' && (jQuery)('#telefono').val() != '' && (jQuery)('#correoelectronico').val() !=
            '' && (jQuery)('#politica').prop('checked')) {
            if (telefono == true && correo == true && politica == true) {
                PNotify.prototype.options.styling = "bootstrap3";
                new PNotify({
                    title: "{l s='Confirma la operación' mod='correosexpress'}",
                    text: "{l s='¿Estas seguro querer que le visite un comercial?' mod='correosexpress'}",
                    icon: 'fas fa-question-circle',
                    hide: false,
                    confirm: {
                        confirm: true
                    },
                    buttons: {
                        closer: false,
                        sticker: false
                    }
                }).get().on('pnotify.confirm', function(){
                    (jQuery).ajax({
                        type: "POST",
                        url: 'https://webto.salesforce.com/servlet/servlet.WebToLead?encoding=UTF-8',
                        crossDomain: true,
                        dataType: "jsonp",
                        data:
                        {
                            'company'                        : (jQuery)('#compania').val(),
                            'first_name'                     : (jQuery)('#nombre').val(),
                            'last_name'                      : '',
                            'phone'                          : (jQuery)('#telefono').val(),
                            'email'                          : (jQuery)('#correoelectronico').val(),
                            '00Nb00000040JtK'                : (jQuery)('#observaciones').val(),
                            'lead_source'                    : (jQuery)('#lead_source').val(),
                            '00Nb00000040KMY'                : (jQuery)('#00Nb00000040KMY').val(),
                            'URL'                            : (jQuery)('#URL').val(),
                            'oid'                            : (jQuery)('#oid').val(),                          
                        },
                        success: function(msg){
                            if(msg.readyState == 4 && msg.status == 200 ){
                                alert("{l s='LA PETICIÓN HA SIDO CURSADA' mod='correosexpress'}");
                            }else{
                                alert("{l s='EN ESTOS MOMENTOS NO SE HA PODIDO CURSAR LA PETICIÓN' mod='correosexpress'}");
                            }
                        },
                        error: function(msg){
                            if(msg.readyState == 4 && msg.status == 200 ){
                                alert("{l s='LA PETICIÓN HA SIDO CURSADA' mod='correosexpress'}");
                            }else{
                                alert("{l s='EN ESTOS MOMENTOS NO SE HA PODIDO CURSAR LA PETICIÓN' mod='correosexpress'}");
                            }
                        }
                    });
                }).on('pnotify.cancel', function(){
                });
            }
            else {
                CEXmarcarErrores(telefono, correo, politica);
            }
        } else {
            CEXmarcarErrores(telefono, correo, politica);
        }
    }

    function mostrar(){
        $('#informacion_comercial').css('display','block' );
        document.getElementById('informacion_comercial').style.display = 'block';
    }

    function pintarNotificacion(msg){
        PNotify.prototype.options.styling = "bootstrap3";
        new PNotify({
            title: msg.title,
            text: msg.mensaje,
            type: msg.type,
            stack: myStack
        });
    }

    var myStack = {literal} {"dir1":"down", "dir2":"right", "push":"top"} {/literal};

    function CEXvalidateTelefono(telefono) {
        if (!(isNaN(telefono)) && telefono.length == 9) {
            return true;
        } else {
            return false;
        }
    }

    function CEXvalidateCorreo(correo) {
        {literal}
        var regex = /^([a-zA-Z0-9_\.\-\+])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
        {/literal}
        if (!regex.test(correo)) {
            return false;
        } else {
            return true;
        }
    }

    function CEXvalidatePolitica() {
        if (!(jQuery)('#politica').prop('checked')) {
            return false;
        } else {
            return true;
        }
    }

    function CEXmarcarErrores(telefono = false, correo = false, politica = false) {
        if ((jQuery)('#telefono').val() == '' || telefono == false) {
            (jQuery)('#telefono').parent().addClass('has-error');
        } else {
            (jQuery)('#telefono').parent().removeClass('has-error');
            (jQuery)('#telefono').parent().addClass('has-success');
        }
        if ((jQuery)('#correoelectronico').val() == '' || correo == false) {
            (jQuery)('#correoelectronico').parent().addClass('has-error');
        } else {
            (jQuery)('#correoelectronico').parent().removeClass('has-error');
            (jQuery)('#correoelectronico').parent().addClass('has-success');
        }
        if ((jQuery)('#nombre').val() == '') {
            (jQuery)('#nombre').parent().addClass('has-error');
        } 
        if ((!(jQuery)('#politica').prop('checked') && !(jQuery)('#politica').prop('checked')) || politica == false) {
            (jQuery)('#politica').parent().addClass('has-error');
        } else {
            (jQuery)('#politica').parent().removeClass('has-error');
            (jQuery)('#politica').parent().addClass('has-success');
        }
        if ((jQuery)(".has-error").length > 0) {
            (jQuery)(".has-error").each(function() {
                var input = (jQuery)(this).find('input');
                if (input.attr('type') == 'checkbox') {
                    input.attr('onclick', 'revisar(this)');
                } else {
                    input.attr('onkeypress', 'revisar(this)');
                }
            });
        }
    }

</script>
