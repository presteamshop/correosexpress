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
<link href="../modules/correosexpress/views/css/correosexpress.css" rel="stylesheet" >

<div id="CEX">
    <div id="CEX-loading" class="cexmodal d-none"></div>     
    <div id="card_buscador" class="modal CEX-background-white d-none pt-3">
        <div id='buscador_ofiCabecera' class='d-none mb-2 w-50 mx-auto mt-5'>
            <h3 class='my-auto CEX-text-blue w-75 d-inline-block'>
                <strong>{l s='Buscador de Oficinas' mod='correosexpress'}</strong>
            </h3>
            <img src='../modules/correosexpress/views/img/logo-correosexpress-nuevo.png' class='img-fluid w-25 d-inline-block'>
        </div>
        <div id='buscador_ofi' class='container CEX-card-front CEX-fit-content CEX-text-blue p-0 d-none CEX-mi-border'>
            <div class='cexmodal-content my-auto mx-auto w-100'>
                <span class='cexclose d-inline-block' onclick='cerrarModal();'>&times;</span>
                <div class='row d-flex mb-3'>
                    <div class='col-12 col-md-6 col-lg-6 form-group d-inline-block w-50 pr-3'>
                        <label for='codigo_postal_ofi' class='d-block text-left CEX-text-blue'>
                            {l s='CP' mod='correosexpress'}
                        </label>
                        <input type='number' class='form-control d-block rounded w-75' name='codigo_postal_ofi' id='codigo_postal_ofi'>
                    </div>           
                    <div class='col-12 col-md-6 col-lg-6 form-group d-inline-block w-50'>
                        <label for='poblacion_ofi' class='d-block text-left CEX-text-blue'>
                            {l s='Población' mod='correosexpress'}
                        </label>
                        <input type='text' class='form-control d-block rounded w-75' name='poblacion_ofi' id='poblacion_ofi'>
                    </div>
                </div>
                <div class='row'>
                    <div class='col-6 col-md-6 col-lg-6'>
                        <button class='CEX-btn CEX-button-yellow' disabled name='buscar_oficina' value='' id='buscar_oficina' onclick='buscarOficina(event);'>
                            {l s='Buscar oficinas' mod='correosexpress'}
                        </button>
                    </div>
                    <div class='col-6 col-md-6 col-lg-6'>
                        <span id='spanModalOficina' class='CEX-text-blue'><?php esc_html_e('*Introduzca un dato para buscar por favor', 'cex_pluggin');?>
                             {l s='*Introduzca un dato para buscar por favor' mod='correosexpress'}
                        </span>
                    </div>
                </div>
                <div id="tab_oficinas" class="d-none mt-3">                         
                    <div class='table-responsive CEX-text-blue' style="height: 250px">
                        <table id='tabla_oficinas' class="w-100" ></table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.1/jquery.min.js"></script>

<script>

    if(!variableGlobalOficina)
        var variableGlobalOficina = '';

    if(!arrayGlobalTransportistas)
        var arrayGlobalTransportistas = null;


    function recuperarentregaoficina(){
        var literal = "{l s='Error de base de datos' mod='correosexpress'}";
        if(variableGlobalOficina == ''){
            (jQuery)('#CEX-loading').removeClass("d-none");
            (jQuery).ajax({
                type: 'POST',
                async: false,
                url: '{$baseUrl|escape:'javascript':'UTF-8'}',  
                data:
                {
                    'action'                    :'sacarTransportistasOficina',
                    'id_shop'                   :'{$id_shop|escape:'javascript':'UTF-8'}',
                    'id_shop_group'             :'{$id_shop_group|escape:'javascript':'UTF-8'}',
                    'cart'                      :'{$id_cart|escape:'javascript':'UTF-8'}',
                    'token'                     :'{$cex_token_user|escape:'javascript':'UTF-8'}',
                },
                success: function(msg){                    
                    arrayGlobalTransportistas = JSON.parse(msg);
                    if((jQuery)('#botonBuscador').length>0){
                        (jQuery)('#botonBuscador').parent().remove();
                    }
                    if((jQuery)('#contenedor_oficinas').length>0){
                        (jQuery)('#contenedor_oficinas').remove();
                    }
                    comprobarCheckout();
                    (jQuery)('#CEX-loading').addClass("d-none");
                },
                error: function(msg){
                    (jQuery)('#CEX-loading').addClass("d-none");
                }
            })
            .always( function() {
                (jQuery)('#CEX-loading').hide();
            });
        }
    }

    function comprobarLongitud(){
        var mensaje = document.getElementById("delivery_message");
        if(mensaje){
            var contador = mensaje.value.length;
            var maxLength = 68;
            var comprobante = document.getElementById("contadorCaracteres");

            if(comprobante == undefined){
                var aux = "<div id='contadorCaracteres'></div>";
                (jQuery)(aux).insertAfter('#delivery_message');
            }

            if(contador <= maxLength && contador > 0 ) {
                (jQuery)('#contadorCaracteres').html( (maxLength- (contador+1) ) + " {l s='caracteres restantes' mod='correosexpress'}" );
            }
            return;
        }
        mensaje = document.getElementById("message");
        if(mensaje){
            var contador = mensaje.value.length;
            var maxLength = 68;
            var comprobante = document.getElementById("contadorCaracteres");

            if(comprobante == undefined){
                var aux = "<div id='contadorCaracteres'></div>";
                (jQuery)(aux).insertAfter('#message');
            }

            if(contador <= maxLength && contador > 0 ) {
                (jQuery)('#contadorCaracteres').html( (maxLength- (contador+1) ) + " {l s='caracteres restantes' mod='correosexpress'}" );
            }
            return;
        }
    }

    function mostrar(){
        var bandera = false;
        var comprobante = (jQuery)("input[name='delivery_option["+arrayGlobalTransportistas[0].delivery_option+"]']:checked").length;

        if (comprobante == 1) {
            bandera = comprobarTransportistaOficina();
            if (bandera) {
                (jQuery)('#card_buscador').removeClass('d-none');
                (jQuery)('#buscador_ofi').removeClass('d-none');
                (jQuery)('#buscador_ofiCabecera').removeClass('d-none');
                (jQuery)('#buscador_ofiCabecera').addClass('d-flex');
            }else {
                (jQuery)('#card_buscador').addClass('d-none');
                (jQuery)('#buscador_ofi').addClass('d-none');
                (jQuery)('#buscador_ofiCabecera').addClass('d-none');    
                (jQuery)('#buscador_ofiCabecera').removeClass('d-flex');
            }
        } 
    }

    function mostrarBuscador(event){
        event.preventDefault();
        (jQuery)('#card_buscador').removeClass('d-none');
        (jQuery)('#buscador_ofi').removeClass('d-none');
        (jQuery)('#buscador_ofiCabecera').removeClass('d-none');        
        (jQuery)('#buscador_ofiCabecera').addClass('d-flex');               
        (jQuery)('html,body').animate({
            scrollTop: (jQuery)("#CEX").offset().top-200
        }, 'slow'); 
    }

    function comprobarTransportistaOficina(){
        var bandera = false;

        if (arrayGlobalTransportistas && arrayGlobalTransportistas[0].id_bc != "") {
            var transportistaSelecionado    = (jQuery)("input[name='delivery_option[" + arrayGlobalTransportistas[0].delivery_option + "]']:checked").val();
            if (typeof transportistaSelecionado !== 'undefined') {
                var texto                       = transportistaSelecionado.length-1;
                transportistaSelecionado        = transportistaSelecionado.substring(0,texto);
                for (var i = 0; i < arrayGlobalTransportistas.length; i++) {
                    if (transportistaSelecionado == arrayGlobalTransportistas[i].id_bc) {
                        bandera = true;
                    }
                }
            }
        }
        return bandera;
    }

    (jQuery)("#codigo_postal_ofi").keyup(activarBotonModal);
    (jQuery)("#poblacion_ofi").keyup(activarBotonModal);

    function activarBotonModal(){
        if(((jQuery)('#codigo_postal_ofi').val() === '' && (jQuery)('#poblacion_ofi').val() === '') ){
            (jQuery)('#buscar_oficina').prop('disabled',true);
            (jQuery)('#spanModalOficina').removeClass('d-none');
        }else{
            (jQuery)('#buscar_oficina').prop('disabled',false);
            (jQuery)('#spanModalOficina').addClass('d-none');
        }
    }

    function buscarOficina(event){
        event.preventDefault();
        (jQuery)('#CEX-loading').removeClass("d-none");
        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}', 
            data:
            {
                'action'                    :'procesarCurlOficinaRest',
                'cod_postal'                :(jQuery)('#codigo_postal_ofi').val(),
                'poblacion'                 :(jQuery)('#poblacion_ofi').val(),
                'token'                     :'{$cex_token_user|escape:'javascript':'UTF-8'}',
            },
            success: function(msg){
                pintarOficinasModal(msg);
                (jQuery)('#CEX-loading').addClass("d-none");
            },
            error: function(msg){
                (jQuery)('#CEX-loading').addClass("d-none");
            }
        });
    }

    function pintarOficinasModal(oficinas){
        oficinas            = JSON.parse(oficinas);
        var literal         = "{l s='Seleccionar' mod='correosexpress'}";
        var literal_alert   = "{l s='Ha ocurrido un error en la busqueda por favor revise los datos y vuelva a intentarlo' mod='correosexpress'}";
        var tabla           = '';
        tabla               += "<thead><tr>";
        tabla               += "<th>{l s='Cod Oficina' mod='correosexpress'}</th>";
        tabla               += "<th>{l s='CP' mod='correosexpress'}</th>";
        tabla               += "<th>{l s='Dirección' mod='correosexpress'}</th>";
        tabla               += "<th>{l s='Nombre' mod='correosexpress'}</th>";
        tabla               += "<th>{l s='Población' mod='correosexpress'}</th>";
        tabla               += "<th></th>";
        tabla               += "</tr></thead>";
        tabla               += "<tbody>";  

        if(oficinas != null && oficinas != 'null'){
            for (i = 0; i<oficinas.length; i++) {               
                var concatenado         = "'" + oficinas[i].codigoOficina + "#!#" +
                                                oficinas[i].direccionOficina + "#!#" +
                                                oficinas[i].nombreOficina + "#!#" +
                                                oficinas[i].codigoPostalOficina + "#!#" +
                                                oficinas[i].poblacionOficina + "'";
                var codigo_oficina      = "'" + oficinas[i].codigoOficina + "'";
                var nombre_oficina      = "'" + oficinas[i].nombreOficina + "'";

                tabla                   += '<tr>';
                tabla                   += '<td>' + oficinas[i].codigoOficina + '</td>';
                tabla                   += '<td>' + oficinas[i].codigoPostalOficina + '</td>';
                tabla                   += '<td>' + oficinas[i].direccionOficina + '</td>';
                tabla                   += '<td>' + oficinas[i].nombreOficina + '</td>';
                tabla                   += '<td>' + oficinas[i].poblacionOficina + '</td>';
                tabla                   += '<td><button type="button" class="CEX-btn CEX-button-success" onclick="setCodigoOficina(' + concatenado +
                                            ',event);">{l s="Seleccionar" mod="correosexpress"}</button></td>';
                tabla                   += '</tr>'
            }
        } else {
            var tabla = '';
            alert(literal_alert);
        }
        tabla += '</tbody>';
        (jQuery)('#tabla_oficinas').html(tabla);
        (jQuery)('#tab_oficinas').removeClass("d-none");
    }

    function setCodigoOficina(concatenado, event){
        event.preventDefault(event);
        var split = concatenado.split("#!#");
        variableGlobalOficina   = split[0]+" - "+split[1];
        var codigo_oficina = split[0];
        (jQuery)('#CEX-loading').removeClass("d-none");
        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}', 
            data:
            {
                'action'                    :'guardarOficinaOrden',
                'id_cart'                   :'{$id_cart|escape:'javascript':'UTF-8'}',
                'id_carrier'                :'{$id_carrier|escape:'javascript':'UTF-8'}',
                'id_customer'               :'{$id_customer|escape:'javascript':'UTF-8'}',
                'codigo_oficina'            :codigo_oficina,
                'texto_oficina'             :concatenado,
                'token'                     :'{$cex_token_user|escape:'javascript':'UTF-8'}',

            },
            success: function(msg){
                comprobarCheckout();
                cerrarModal();
                (jQuery)('#CEX-loading').addClass("d-none");
            },
            error: function(msg){
                (jQuery)('#CEX-loading').addClass("d-none");
            }
        });
    }

    function comprobarSelector(){
        var arraySelectores = [(jQuery)('input[class=delivery_option_radio]:checked').parent().parent().children('td').children('strong'),

                               (jQuery)('input[name*=delivery_option]:checked').parent().parent().siblings('label').children().children().children().children().children('span[class*=carrier-name]'),

                               (jQuery)('input[name*=delivery_option]:checked').parent().parent().children('div.carrier_delay').children('div.delivery_option_delay'),

                               (jQuery)('input[name*=delivery_option]:checked').parent().parent().children('div.carrier-item-content > div.delivery-detail')
                              ];        
        var a=""; 
        for(var i = 0 ; i<arraySelectores.length ; i++){
            a = arraySelectores[i].length;
            if(a > 0){
                return arraySelectores[i];
            }
        }
    }

    function comprobarCheckout(){       
        var selector = comprobarSelector();
        var bandera = comprobarTransportistaOficina();
        var literal = "{l s='Buscar Oficina' mod='correosexpress'}";
        var textoBoton="{l s='Buscar Oficina' mod='correosexpress'}";
        var botonBuscar = '<div id="contenedor_oficinas"><button id="botonBuscador" class="CEX-btn CEX-button-blue mt-2" onclick="mostrarBuscador(event);">'+textoBoton+'</button></div>';
        var botonBuscarOtra = "<div id='CEX'> <div id='contenedor_oficinas'> <br><b id='texto_oficina'>"+variableGlobalOficina+"</b><br/><button class='CEX-btn CEX-button-blue mt-2' id='botonBuscador' onclick='clickBotonBuscador(event);'>"+literal+"</button> </div></div>"

        if(bandera){
            (jQuery)('#contenedor_oficinas').remove();
            selector.append(botonBuscarOtra);
        }else{
            (jQuery)('#contenedor_oficinas').remove();
        }
        
    }

    function sleep(milliseconds) {
        var start = new Date().getTime();
        for (var i = 0; i < 1e7; i++) {
            if ((new Date().getTime() - start) > milliseconds){
                break;
            }
        }
    }

    function cerrarModal() {
        (jQuery)('#card_buscador').addClass('d-none');
        (jQuery)('#buscador_ofi').addClass('d-none');
        (jQuery)('#buscador_ofiCabecera').addClass('d-none');
        (jQuery)('#buscador_ofiCabecera').removeClass('d-flex');
    }

    window.onclick = function(event) {
        if (event.target == document.getElementById('buscador_ofi')) {
            (jQuery)('#card_buscador').removeClass('d-none');
            (jQuery)('#buscador_ofi').removeClass('d-none');
            (jQuery)('#buscador_ofiCabecera').removeClass('d-none');
            (jQuery)('#buscador_ofiCabecera').addClass('d-flex');
        }
    }
    function clickBotonBuscador(event){
        event.preventDefault(); 
        event.stopPropagation(); 
        mostrar();
    } 

    function defer(method) {
        if (window.jQuery) {
            method();
        } else {
            setTimeout(function() { defer(method) }, 5);
        }
    }

    function comprobarSelectorBoton(){
        var arraySelectoresBoton = [(jQuery)('button[name=processCarrier]'),
                                    (jQuery)('button[name=confirmDeliveryOption]'),
                                    (jQuery)('#btn_place_order'),
                                    (jQuery)('#confirm_order')
                              ];        
        var a=""; 
        for(var i = 0 ; i<arraySelectoresBoton.length ; i++){
            a = arraySelectoresBoton[i].length;
            if(a > 0){                
                return arraySelectoresBoton[i];
            }
        }
        return null;
    }   

    function activarBotonCheckOut(selector){
        (jQuery)('#botonBuscador').addClass('d-none');
        selector.prop('disabled',false);
        (jQuery)('#spanOfi').remove();
    }

    function desactivarBotonCheckOut(selector){
        while((jQuery)('#spanOfi').length > 0){
            (jQuery)('#spanOfi').remove();
        }                
        selector.prop('disabled',true);
        var texto = "{l s='* Oficina obligatoria para seguir' mod='correosexpress'}";
        selector.after("<div id='spanOfi'><span class='pull-right bg-danger'>" + texto + "</span></div>");
    }

    function validarSinOficina(){
        var selector = comprobarSelectorBoton();
        var bandera  = comprobarTransportistaOficina();
        if (selector != null){
            if(bandera){
                if(variableGlobalOficina != ""){
                    activarBotonCheckOut(selector);
                }else{
                    desactivarBotonCheckOut(selector);
                }
            }else{
                activarBotonCheckOut(selector);
            }
        }        
    }

    defer(function () {
       recuperarentregaoficina();
       (jQuery)('input[name*=delivery_option]').on( "change", comprobarOficinaCex);

       (jQuery)('input:checked').on( "click", comprobarOficinaCex);
    });

    function comprobarOficinaCex(event) {               
        variableGlobalOficina='';
        recuperarentregaoficina();
    }

    function background(){
        comprobarLongitud(); 
        validarSinOficina();
    }


    setInterval(background, 200);

</script>
