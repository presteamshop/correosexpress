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


{if $mostrarHistorico == true}
<!-- DataTables -->
<div class="col-lg-12" id="bloquehistorico">
    <div id="CEX" class="mi-panel-principal">
        <div class="mi-panel">
            <h2 class="handle ui-sortable-handle pl-2">{l s='Histórico Envío Correos Express' mod='correosexpress'}</h2> 
        </div>    
        <div id="history" class="card-body">
            <div class="">
                <table id="tabla_historico" border="0" class="table w-100">
                </table>
            </div>
            <div class="col-12 col-xs-12 col-sm-8 col-lg-8">
                <div class="row CEX-background-order py-3 rounded-2 m-0">
                    <div id="introjsCaracteristicasEtiquetasReimpresion" class="col-12">
                        <div class="row">
                            <div id="introjsTipoEtiquetasReimpresion" class="form-group col-6 col-xs-6">
                                <label for="select_etiqueta_reimpresion">{l s='Tipo de etiqueta' mod='correosexpress'}</label>
                                <select class="form-control" id="select_etiqueta_reimpresion" onchange="pintarSelectPosicionReimpresion()">
                                    <option disabled>{l s='Seleccione el tipo de Etiqueta' mod='correosexpress'}</option>
                                    <option value="1">{l s='Adhesiva' mod='correosexpress'}</option>
                                    <option value="2">{l s='Medio folio' mod='correosexpress'}</option>
                                    <option value="3">{l s='Térmica' mod='correosexpress'}</option>
                                </select>
                            </div>
                            <div id="introjsPosicionEtiquetasReimpresion" class="form-group col-6 col-xs-6">
                                <label for="posicion_etiqueta_reimpresion">{l s='Posición de etiqueta' mod='correosexpress'}</label>
                                <select class="form-control" id="posicion_etiqueta_reimpresion">
                                    <option disabled>{l s='Seleccione la posición de la Etiqueta' mod='correosexpress'}</option>
                                </select>
                            </div>
                        </div>
                    </div>                       
                        <div id="introjsBotonReimprimir" class="col-12 col-xs-12">                           
                            <button id="boton_reimprimir" class="CEX-btn CEX-button-yellow mx-auto my-3" name="boton_reimprimir" onclick="generarEtiquetasReimpresion(event);">
                                {l s='Reimprimir' mod='correosexpress'}
                            </button>
                        </div>
                        <div id="erroresReimpresion" class="container-fluid d-none border-0"></div>
                    </div>
                </div>
            </div>      
            <div id="modificar_recogida" class="cexmodal d-none">
                <div id="modal_modificar_recogida" class="cexmodal-content CEX-background-bluelight2 CEX-text-blue rounded"  style="overflow-y:hidden;">
                    <span class="cexclose" onclick="cerrarModalEditarEnvios(event);">&times;</span>
                    <h3 class="mt-1 mb-4 CEX-text-blue">{l s='Modificar Recogida/Envio' mod='correosexpress'}</h3>
                    <div class="row">            
                        <div class="col-4 col-md-4 col-lg-4 form-group">
                            <label for="fecha_recogida_ofi_modif_recog">{l s='Fecha Recogida' mod='correosexpress'}</label>
                            <input type="date" class="form-control" name="fecha_recogida" id="fecha_recogida_ofi_modif_recog">
                        </div>
                        <div class="col-4 col-md-4 col-lg-4 form-group">
                            <label for="desde_ofi_modif_recog">{l s='Desde:' mod='correosexpress'}</label>
                            <input type="time" class="form-control" name="desde" id="desde_ofi_modif_recog">
                        </div>
                        <div class="col-4 col-md-4 col-lg-4 form-group">
                            <label for="hasta_modif_recog">{l s='Hasta:' mod='correosexpress'}</label>
                            <input type="time" class="form-control" name="hasta" id="hasta_modif_recog">
                        </div>
                        <input type="hidden" class="form-control" name="numcollect" id="numcollect_modif_recog">
                        <input type="hidden" class="form-control" name="numship" id="numship_modif_recog">
                    </div>
                    <div class="row">
                    <div class="col-12 col-md-12 col-lg-12">
                        <button class="CEX-btn CEX-button-red" name="buscar_oficina" value="" onclick="enviarModificarPeticionCex(event)">
                            {l s='Modificar recogida' mod='correosexpress'}
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
{/if}
<script type="text/javascript">

    (jQuery)(document).ready(function($) {
        inicio();
    });

    function inicio(){
        var body = (jQuery)("body");
        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}', 
            data:
            {
                'action'        :'retornarSavedshipsOrdenId',
                'id'            :'{$id_order|escape:'javascript':'UTF-8'}',
                'token'         :'{$cex_token|escape:'javascript':'UTF-8'}',

            },
            success: function(msg){
               pintarTablaHistorico(msg);

            },
            error: function(msg){
            }
        });
    }

    function pintarTablaHistorico(msg){
        var cabecera = "<table id='grabacionMasiva' border=0 class='table w-100'>" +
        "<thead>" +
        "<tr>" +
        "<th>{l s='Seguimiento' mod='correosexpress'}</th>" +
        "<th>{l s='Fecha' mod='correosexpress'}</th>" +
        "<th>{l s='Ref.Pedido' mod='correosexpress'}</th>" +
        "<th>{l s='Tipo' mod='correosexpress'}</th>" +
        "<th>{l s='Identificador' mod='correosexpress'}</th>" +
        "<th>{l s='Recogida desde'  mod='correosexpress'}</th>" +
        "<th>{l s='Fecha de Recogida'  mod='correosexpress'}</th>" +
        "<th>{l s='Hora Recogida desde'  mod='correosexpress'}</th>" +
        "<th>{l s='Hora Recogida hasta'  mod='correosexpress'}</th>" +
        "<th>{l s='Estado'  mod='correosexpress'}</th>" +
        "<th>{l s='Acciones'  mod='correosexpress'}</th>" +
        "</tr>" +
        "</thead><tbody>";
        var cierre = "</tbody>" +
        "<tfoot>" +
        "<tr>" +
        "<th>{l s='Seguimiento' mod='correosexpress'}</th>" +
        "<th>{l s='Fecha' mod='correosexpress'}</th>" +
        "<th>{l s='Ref.Pedido' mod='correosexpress'}</th>" +
        "<th>{l s='Tipo' mod='correosexpress'}</th>" +
        "<th>{l s='Identificador' mod='correosexpress'}</th>" +
        "<th>{l s='Recogida desde'  mod='correosexpress'}</th>" +
        "<th>{l s='Fecha de Recogida'  mod='correosexpress'}</th>" +
        "<th>{l s='Hora Recogida desde'  mod='correosexpress'}</th>" +
        "<th>{l s='Hora Recogida hasta'  mod='correosexpress'}</th>" +
        "<th>{l s='Estado'  mod='correosexpress'}</th>" +
        "<th>{l s='Acciones'  mod='correosexpress'}</th>" +
        "</tr>" +
        "</tfoot>" +
        "</table>";

        var retorno = JSON.parse(msg);
        if(retorno != 'undefined' && retorno != null){
            retorno = cabecera + retorno + cierre;
            (jQuery)('#tabla_historico').html(retorno);
            (jQuery)('#boton_reimprimir').removeClass('d-none');
        }else{
            (jQuery)('#boton_reimprimir').addClass('d-none');
        }
    }


    function modificarPeticionCex(numship, numcollect){
        (jQuery)('#modificar_recogida').removeClass('d-none');
        (jQuery)('html,body').animate({
                scrollTop: (jQuery)("#modal_modificar_recogida").offset().top-20
            }, 'slow');

        (jQuery)('#numship_modif_recog').val(numship);
        (jQuery)('#numcollect_modif_recog').val(numcollect);
    }




    function cerrarModalEditarEnvios(){
        (jQuery)('#modificar_recogida').addClass("d-none");
    }


    function borrarPeticionCex(numship, numcollect){
        PNotify.prototype.options.styling = "bootstrap3";
            new PNotify({
                title: "{l s='Confirma la operación' mod='correosexpress'}",
                text: "{l s='¿Borrar datos?' mod='correosexpress'}",
                icon: 'glyphicon glyphicon-question-sign',
                hide: false,
                stack: myStack,
                confirm: {
                    confirm: true
                },
                buttons: {
                    closer: false,
                    sticker: false
                }
            }).get().on('pnotify.confirm', function(){
                (jQuery)('#CEX-loading').removeClass("d-none");
                (jQuery).ajax({
                    type: "POST",
                    url: '{$baseUrl|escape:'javascript':'UTF-8'}', 
                    data:
                    {
                        'action'        :'cexFormPedidoBorrar',
                        'numship'       : numship,
                        'numcollect'    : numcollect,
                        'idiomaContexto':"{$lang_iso}",
                        'token'         :'{$cex_token|escape:'javascript':'UTF-8'}',
                    },
                    success: function(msg){
                        pintarNotificacionBorrado(msg);
                        location.reload();
                    },
                    error: function(msg){

                    }
                });
            }).on('pnotify.cancel', function(){
                (jQuery)('#CEX-loading').addClass("d-none");
                (jQuery)('#grabar_envio').removeClass('d-none');
                (jQuery)('#grabar_envio').removeAttr('disabled');
                (jQuery)('#grabar_envio').removeClass('disabled'); 
            });  
    }

    function enviarModificarPeticionCex(event){
        event.preventDefault();
        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}', 
            data:
            {
                'action'        :'cexFormPedidoModificar',
                'numship'       : $('#numship_modif_recog').val(),
                'numcollect'    : $('#numcollect_modif_recog').val(),
                'fecha_recogida': $('#fecha_recogida_ofi_modif_recog').val(),
                'desde'         : $('#desde_ofi_modif_recog').val(),
                'hasta'         : $('#hasta_modif_recog').val(),
                'idiomaContexto':"{$lang_iso}",
                'token'         :'{$cex_token|escape:'javascript':'UTF-8'}',
            },
            success: function(msg){
                pintarNotificacionBorrado(msg);
                location.reload();
            },
            error: function(msg){

            }
        });
    }

    function pintarNotificacionBorrado(msg){
        var retorno = JSON.parse(msg);
        var textIni = "{l s='La petición con referencia: ' mod='correosexpress'}";
        var textFin = "{l s=' ha sido borrado correctamente' mod='correosexpress'}"
        var title = "{l s='Borrado' mod='correosexpress'}"

        PNotify.prototype.options.styling = "bootstrap3";
        new PNotify({
            title: title,
            text:  textIni+retorno.mensaje+textFin,
            type: 'success',
            stack: myStack
        });

    }

    function pintarSelectPosicionReimpresion(){
        var option= "";
        switch((jQuery)("#select_etiqueta_reimpresion").val()){
            case '1':
                (jQuery)("#introjsPosicionEtiquetasReimpresion").removeClass('d-none');
                option+="<option value='1'>1</option>"+
                        "<option value='2'>2</option>"+
                        "<option value='3'>3</option>";
                break;
            case '2':
                (jQuery)("#introjsPosicionEtiquetasReimpresion").removeClass('d-none');
                option+="<option value='1'>1</option>"+
                        "<option value='2'>2</option>";
                break;
            case '3':
                (jQuery)("#introjsPosicionEtiquetasReimpresion").addClass('d-none');
                option+="<option value='1'>1</option>";
                break;
        }   
        (jQuery)("#posicion_etiqueta_reimpresion").html(option);  
    }
</script>
