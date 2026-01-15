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





<link rel="stylesheet" type="text/css" href="../../../../../modules/correosexpress/views/css/bootstrap.min.css">

<link rel="stylesheet" type="text/css" href="../../../../../modules/correosexpress/views/css/bootstrap-theme.css">

<link rel="stylesheet" type="text/css" href="../../../../../modules/correosexpress/views/css/fontawesome.min.css">

<link rel="stylesheet" type="text/css" href="../../../../../modules/correosexpress/views/css/correosexpress.css">



<!-- pnotify -->

<link rel="stylesheet" type="text/css" href="../../../../../modules/correosexpress/views/css/pnotify.custom.min.css">

<!-- Intro.js -->

<link rel="stylesheet" type="text/css" href="../../../../../modules/correosexpress/views/css/introjs.css">

<link rel="stylesheet" type="text/css" href="../../../../../modules/correosexpress/views/css/introjs_modern_theme.css">

<!-- DataTables -->

<link rel="stylesheet" type="text/css"

      href="https://cdn.datatables.net/v/dt/jszip-2.5.0/dt-1.12.1/af-2.4.0/b-2.2.3/b-colvis-2.2.3/b-html5-2.2.3/b-print-2.2.3/cr-1.5.6/date-1.1.2/fc-4.1.0/fh-3.2.4/kt-2.7.0/r-2.3.0/rg-1.2.0/rr-1.2.8/sc-2.0.7/sb-1.3.4/sp-2.0.2/sl-1.4.0/sr-1.1.1/datatables.min.css"/>

<!-- DatePicker -->

<link rel="stylesheet"

      href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.6.4/css/bootstrap-datepicker3.css"/>



<script src="../../../../../modules/correosexpress/views/js/popper.min.js"></script>

<script src="../../../../../modules/correosexpress/views/js/bootstrap.min.js"></script>

<script src="../../../../../modules/correosexpress/views/js/pnotify.custom.min.js"></script>

<!-- pnotify -->

<script src="../../../../../modules/correosexpress/lib/pnotify.custom.min.js"></script>

<!-- Intro.js -->

<script type="text/javascript" src="../../../../../modules/correosexpress/views/js/intro.js"></script>

<script type="text/javascript" src="../../../../../modules/correosexpress/views/js/introJS-templateOrder.js"></script>

<!-- DataTables -->

<script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.36/pdfmake.min.js"></script>

<script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.36/vfs_fonts.js"></script>

<script type="text/javascript"

        src="https://cdn.datatables.net/v/dt/jszip-2.5.0/dt-1.12.1/af-2.4.0/b-2.2.3/b-colvis-2.2.3/b-html5-2.2.3/b-print-2.2.3/cr-1.5.6/date-1.1.2/fc-4.1.0/fh-3.2.4/kt-2.7.0/r-2.3.0/rg-1.2.0/rr-1.2.8/sc-2.0.7/sb-1.3.4/sp-2.0.2/sl-1.4.0/sr-1.1.1/datatables.min.js"></script>

<!-- DatePicker -->

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.7.1/js/bootstrap-datepicker.min.js"></script>



<div class="col-lg-12" id="bloqueCEX">

    <div id="CEX" class="mi-panel-principal">

        <div class="mi-panel">

            <h2 class="handle ui-sortable-handle pl-2">{l s='Registro Envío Correos Express' mod='correosexpress'}</h2>

        </div>

        <div class="container-fluid pt-3">

            <div class="row">

                <div class="col-12 col-md-8 col-lg-8">

                    <div class="row">

                        <div id="introjsFormRemitente" class="col-12 col-md-6 col-lg-6">

                            <div id="introjsCopiarRemitente" class="form-group CEX-mi-border p-2 rounded"

                                 title="{l s='Intercambiar los datos con los del destinatario' mod='correosexpress'}">

                                <input type="checkbox" class="form-control" id="copia_remitente" value=""

                                       onchange="pedirRemitente();">

                                <label for="copia_remitente"

                                       class="mb-1">{l s='Copiar datos remitente' mod='correosexpress'}</label>

                            </div>

                            <div id="introjsRemitente" class="form-group">

                                <label for="cex_select_remitentes">{l s='Remitentes' mod='correosexpress'}</label>

                                <select id="cex_select_remitentes" name="cex_select_remitentes" class="form-control"

                                        onchange="pedirRemitente();">

                                    <option disabled="">{l s='Seleccione un remitente' mod='correosexpress'}</option>

                                </select>

                            </div>

                            <div id="introjsValoresRemitente">

                                <div class="form-group">

                                    <label for="cex_nombre_remitente">{l s='Nombre remitente' mod='correosexpress'}</label>

                                    <input id="cex_nombre_remitente" class="form-control" name="cex_nombre_remitente"

                                           maxlength="40"

                                           type="text" placeholder="{l s='Nombre remitente' mod='correosexpress'}">

                                </div>

                                <div class="form-group">

                                    <label for="cex_persona_contacto_rem">{l s='Persona contacto' mod='correosexpress'}</label>

                                    <input id="cex_persona_contacto_rem" class="form-control"

                                           name="cex_persona_contacto_rem"

                                           maxlength="40" type="text"

                                           placeholder="{l s='Persona contacto' mod='correosexpress'}">

                                </div>

                                <div class="form-group">

                                    <label for="cex_direccion_recogida">{l s='Dirección recogida' mod='correosexpress'}</label>

                                    <input id="cex_direccion_recogida" class="form-control"

                                           name="cex_direccion_recogida" maxlength="300"

                                           type="text" placeholder="{l s='Dirección recogida' mod='correosexpress'}">

                                </div>

                                <div class="form-group">

                                    <label for="cex_codigo_postal_rem">{l s='Código postal recogida' mod='correosexpress'}</label>

                                    <input type="text" class="form-control" id="cex_codigo_postal_rem"

                                           name="cex_codigo_postal_rem"

                                           placeholder="00000" maxlength="7">

                                </div>

                                <div class="form-group">

                                    <label for="cex_poblacion">{l s='Población recogida' mod='correosexpress'}</label>

                                    <input id="cex_poblacion" class="form-control" name="cex_poblacion" maxlength="40"

                                           type="text"

                                           placeholder="{l s='Población' mod='correosexpress'}">

                                </div>

                                <div class="form-group">

                                    <label for="cex_select_paisrte">{l s='País recogida' mod='correosexpress'}</label>

                                    <select class="form-control" id="cex_select_paisrte" name="cex_select_paisrte"

                                            onchange="mostrarCodigoAt();">

                                        <option disabled="">{l s='Seleccione un país' mod='correosexpress'}</option>

                                        <option value="ES">{l s='España' mod='correosexpress'}</option>

                                        <option value="PT">{l s='Portugal' mod='correosexpress'}</option>

                                    </select>

                                </div>

                                <div class="form-group">

                                    <label for="cex_telefono">{l s='Teléfono remitente' mod='correosexpress'}</label>

                                    <input id="cex_telefono" class="form-control" name="cex_telefono" type="tel"

                                           placeholder="{l s='612345789' mod='correosexpress'}" maxlength="15">

                                </div>

                                <div class="form-group">

                                    <label for="cex_email_remitente">{l s='Email remitente' mod='correosexpress'}</label>

                                    <input id="cex_email_remitente" class="form-control" name="cex_email_remitente"

                                           maxlength="75"

                                           type="email" placeholder="email@email.com">

                                </div>

                            </div>

                            <div id="introjsObservacionesRemitente" class="form-group">

                                <label for="cex_observaciones_recogida">{l s='Observaciones recogida' mod='correosexpress'}</label>

                                <textarea id="cex_observaciones_recogida" class="form-control" maxlength="80"

                                          name="cex_observaciones_recogida" rows="5" type="text" wrap="soft"

                                          placeholder="{l s='Observaciones recogida' mod='correosexpress'}"></textarea>

                            </div>

                        </div>

                        <div id="introjsFormDestinatario" class="col-12 col-xs-12 col-md-6 col-lg-6">

                            <div id="introjsDevolucion" class="form-group CEX-mi-border p-2 rounded"

                                 title="{l s='Intercambiar los datos con los del remitente' mod='correosexpress'}">

                                <input type="checkbox" class="form-control" id="es_devolucion" value=""

                                       onclick="esUnaDevolucion();">

                                <label for="es_devolucion"

                                       class="mb-1">{l s='Es una devolución' mod='correosexpress'}</label>

                            </div>

                            <div id="introjsValoresDestinatario">

                                <div class="form-group">

                                    <label for="cex_select_destinatarios">{l s='Dirección de destino' mod='correosexpress'}</label>

                                    <select id="cex_select_destinatarios" class="form-control"

                                            name="cex_select_destinatarios"

                                            onchange="pedirDestinatario();">

                                        <option disabled="">{l s='Seleccione una dirección de destino' mod='correosexpress'}</option>

                                    </select>

                                </div>

                                <div class="form-group">

                                    <label for="cex_nombre_destinatario">{l s='Nombre destinatario' mod='correosexpress'}</label>

                                    <input id="cex_nombre_destinatario" class="form-control"

                                           name="cex_nombre_destinatario"

                                           maxlength="40" type="text"

                                           placeholder="{l s='Nombre destinatario' mod='correosexpress'}">

                                </div>

                                <div class="form-group">

                                    <label for="cex_persona_contacto_dest">{l s='Persona contacto' mod='correosexpress'}</label>

                                    <input id="cex_persona_contacto_dest" class="form-control"

                                           name="cex_persona_contacto_dest"

                                           maxlength="40" type="text"

                                           placeholder="{l s='Persona contacto' mod='correosexpress'}">

                                </div>

                                <div class="form-group">

                                    <label for="cex_direccion">{l s='Dirección destino' mod='correosexpress'}</label>

                                    <input id="cex_direccion" class="form-control" name="cex_direccion" maxlength="300"

                                           type="text"

                                           placeholder="{l s='Dirección' mod='correosexpress'}">

                                </div>

                                <div class="form-group">

                                    <label for="cex_codigo_postal_dest">{l s='Código postal destino' mod='correosexpress'}</label>

                                    <input id="cex_codigo_postal_dest" class="form-control"

                                           name="cex_codigo_postal_dest" maxlength="7"

                                           type="text" placeholder="{l s='Código postal' mod='correosexpress'}">

                                </div>

                                <div class="form-group">

                                    <label for="cex_ciudad">{l s='Población destino' mod='correosexpress'}</label>

                                    <input type="text" class="form-control" id="cex_ciudad" name="cex_ciudad"

                                           placeholder="{l s='Ciudad' mod='correosexpress'}"

                                           maxlength="40">

                                </div>

                                <div id="introjsPaisDestino" class="form-group">

                                    <label for="cex_select_paises">{l s='País destino' mod='correosexpress'}</label>

                                    <select id="cex_select_paises" class="form-control" name="cex_select_paises"

                                            onclick="comprobarMetodo()" onchange="mostrarCodigoAt();">

                                        <option disabled>{l s='Seleccione un país' mod='correosexpress'}</option>

                                    </select>

                                </div>

                                <div class="form-group">

                                    <label for="cex_telefono_destinatario">{l s='Teléfono destinatario' mod='correosexpress'}</label>

                                    <input class="form-control" type="tel" id="cex_telefono_destinatario"

                                           name="cex_telefono_destinatario"

                                           placeholder="{l s='Teléfono' mod='correosexpress'}" maxlength="15">

                                </div>

                                <div class="form-group">

                                    <label for="cex_email_destinatario">{l s='Email destinatario' mod='correosexpress'}</label>

                                    <input id="cex_email_destinatario" class="form-control" maxlength="75"

                                           name="cex_email_destinatario"

                                           size="20" type="email"

                                           placeholder="{l s='email@email.com' mod='correosexpress'}">

                                </div>

                            </div>

                            <div id="introjsObservacionesEntrega" class="form-group">

                                <label for="cex_observaciones_entrega">{l s='Observaciones entrega' mod='correosexpress'}</label>

                                <textarea id="cex_observaciones_entrega" class="form-control" maxlength="80"

                                          name="cex_observaciones_entrega" rows="5" type="text" wrap="soft"

                                          placeholder="{l s='Observaciones entrega' mod='correosexpress'}"></textarea>

                            </div>

                        </div>

                    </div>

                </div>

                <div id="introjsFormExtra" class="col-12 col-xs-12 col-md-4 col-lg-4">

                    <div class="CEX-mi-border p-2 rounded mb-3">

                        <label class="mb-1">{l s='Datos del envío' mod='correosexpress'}</label>

                    </div>

                    <div id="introjsCodCliente" class="form-group">

                        <label>{l s='Código cliente de facturación' mod='correosexpress'}</label>

                        <select id="cex_select_codigos_cliente" class="form-control" name="cex_select_codigos_cliente">

                        </select>

                    </div>

                    <div id="introjsRefEnvio" class="form-group">

                        <label for="cex_referencia_envio">{l s='Referencia de envío' mod='correosexpress'}</label>

                        <input id="cex_referencia_envio" class="form-control" name="cex_referencia_envio" size="20"

                               type="text"

                               placeholder="{l s='Referencia de envío' mod='correosexpress'}">

                    </div>

                    <div id="introjsAtPortugal" class="form-group d-none">

                        <label for="cex_at_portugal">{l s='Código AT' mod='correosexpress'}</label>

                        <input id="cex_at_portugal" class="form-control" name="cex_at_portugal" size="25" type="text"

                               maxlength="25"

                               placeholder="{l s='Envíos con origen y/o destino Portugal' mod='correosexpress'}">

                    </div>

                    <div class="form-group">

                        <label for="cex_descripcion1">{l s='Descripción referencia(1)' mod='correosexpress'}</label>

                        <input id="cex_descripcion1" class="form-control" name="cex_descripcion1" size="20" type="text"

                               placeholder="{l s='Descripción referencia(1)' mod='correosexpress'}">

                    </div>

                    <div class="form-group">

                        <label for="cex_descripcion2">{l s='Descripción referencia(2)' mod='correosexpress'}</label>

                        <input id="cex_descripcion2" class="form-control" name="cex_descripcion2" size="20" type="text"

                               placeholder="{l s='Descripción referencia(2)' mod='correosexpress'}">

                    </div>

                    <div id="introjsFechaEntrega" class="form-group">

                        <label for="cex_fecha_entrega">{l s='Fecha de grabación' mod='correosexpress'}</label>

                        <input id="cex_fecha_entrega" class="form-control" name="cex_fecha_entrega"

                               data-date-format="DD-MM-YYYY">

                    </div>

                    <div id="introjsHHMM" class="row form-group">

                        <div class="col-6 col-xs-6">

                            <label for="cex_desdeh">{l s='Recogida Desde(h:m)' mod='correosexpress'}</label>

                        </div>

                        <div class="col-6 col-xs-6">

                            <label for="cex_hastah">{l s='Recogida Hasta(h:m)' mod='correosexpress'}</label>

                        </div>

                        <div class="col-6 col-xs-6 d-flex">

                            <input class="form-control d-inline-block mr-1 p-2" type="number" min="0" max="23" step="1"

                                   value="00" id="cex_desdeh" name="cex_desdeh">

                            <span class="d-inline-block my-auto"><strong>:</strong></span>

                            <input class="form-control d-inline-block ml-1 p-2" type="number" min="0" max="59" step="1"

                                   value="00" id="cex_desdem" name="cex_desdem">

                        </div>

                        <div class="col-6 col-xs-6 d-flex">

                            <input class="form-control d-inline-block mr-1 p-2" type="number" min="0" max="23" step="1"

                                   value="00" id="cex_hastah" name="cex_hastah">

                            <span class="d-inline-block my-auto"><strong>:</strong></span>

                            <input class="form-control d-inline-block ml-1 p-2" type="number" min="0" max="59" step="1"

                                   value="00" id="cex_hastam" name="cex_hastam">

                        </div>

                    </div>

                    <div id="introjsBultosKilos" class="row form-group">

                        <div class="col-6 col-xs-6">

                            <label for="cex_bultos">{l s='Bultos' mod='correosexpress'}</label>

                            <input class="form-control" type="number" id="cex_bultos" name="cex_bultos" min="0"

                                   max="9999" step="1"

                                   placeholder="{l s='Número de bultos por defecto' mod='correosexpress'}">

                        </div>

                        <div class="col-6 col-xs-6">

                            <label id="unidadMedida" for="cex_kilos">

                                {l s='Peso por defecto ' mod='correosexpress'}

                                <span></span>

                            </label>



                            <input class="form-control" type="number" id="cex_kilos" name="cex_kilos" value="1" min="0"

                                   max="9999" step="0.01" placeholder="{l s='KG' mod='correosexpress'}">

                        </div>

                    </div>

                    <div id="introjsContrareembolso" class="form-group">

                        <input type="checkbox" id="cex_contrareembolso" class="form-control" value=""

                               onchange="pedirPrecioPedido();">

                        <label for="cex_contrareembolso">{l s='Contrareembolso' mod='correosexpress'}</label>

                        <div id="introjsValorContrareembolso">

                            <input id="cex_valor_contrareembolso" class="form-control" name="cex_valor_contrareembolso"

                                   placeholder="{l s='Valor contrareembolso' mod='correosexpress'}" size="20"

                                   type="text">

                        </div>

                    </div>

                    <div id="introjsValorAsegurado" class="form-group">

                        <label for="cex_valor_asegurado">{l s='Valor asegurado' mod='correosexpress'}</label>

                        <input id="cex_valor_asegurado" class="form-control" name="cex_valor_asegurado" size="20"

                               type="text">

                    </div>

                    <div id="introjsModalidadEnvio">

                        <div class="form-group">

                            <label for="cex_select_modalidad_envio">{l s='Modalidad de envío' mod='correosexpress'}</label>

                            <select id="cex_select_modalidad_envio" class="form-control"

                                    name="cex_select_modalidad_envio"

                                    onchange="mostrarCheck();comprobarMetodo();">

                                <option disabled>{l s='Seleccione una modalidad de envío' mod='correosexpress'}</option>

                            </select>

                        </div>

                        <div class="form-group">

                            <input type="checkbox" id="cex_entrega_sabado" class="form-control" value=""

                                   onclick="comprobarMetodo()">

                            <label for="cex_entrega_sabado">{l s='Entrega sábado' mod='correosexpress'}</label>

                        </div>

                    </div>

                </div>

                <div class="col-12 col-xs-12 col-sm-8 col-lg-8">

                    <div class="row CEX-background-order py-3 rounded-2 m-0">

                        <div id="introjsCaracteristicasEtiquetas" class="col-12">

                            <div class="row">

                                <div id="introjsTipoEtiquetas" class="form-group col-6 col-xs-6">

                                    <label for="select_etiqueta">{l s='Tipo de etiqueta' mod='correosexpress'}</label>

                                    <select class="form-control" id="select_etiqueta" onchange="pintarSelectPosicion()">

                                        <option disabled>{l s='Seleccione el tipo de Etiqueta' mod='correosexpress'}</option>

                                        <option value="1">{l s='Adhesiva' mod='correosexpress'}</option>

                                        <option value="2">{l s='Medio folio' mod='correosexpress'}</option>

                                        <option value="3">{l s='Térmica' mod='correosexpress'}</option>

                                    </select>

                                </div>

                                <div id="introjsPosicionEtiquetas" class="form-group col-6 col-xs-6">

                                    <label for="posicion_etiqueta">{l s='Posición de etiqueta' mod='correosexpress'}</label>

                                    <select class="form-control" id="posicion_etiqueta">

                                        <option disabled>{l s='Seleccione la posición de la Etiqueta' mod='correosexpress'}</option>

                                    </select>

                                </div>

                            </div>

                        </div>

                        <div class="form-group col-12 col-xs-12">

                            <input type="checkbox" class="form-control mt-0" id="grabar_recogida" value="">

                            <label for="grabar_recogida"

                                   class="mb-0">{l s='Grabar Recogida' mod='correosexpress'}</label>

                        </div>

                        <div class="col-12 col-xs-12">

                            <button id="grabar_envio" class="CEX-btn CEX-button-yellow mx-auto my-3" name="grabar_envio"

                                    onclick="validarDatos(event);">{l s='Grabar Envío' mod='correosexpress'}</button>

                        </div>

                    </div>

                </div>



                <div id="informacion_oficina"

                     class="form-group alert alert-info col-12 col-sm-4 col-md-4 col-lg-4 mt-3 mt-sm-0 py-3 px-sm-1 mb-1 d-none">

                    <div class="form-group d-flex mb-1">

                        <input type="checkbox" class="form-control m-0" id="entrega_oficina" name="entrega_oficina"

                               onchange="mostrarBoton();">

                        <label for="entrega_oficina">{l s='Entrega en oficinas de correos' mod='correosexpress'}</label>

                    </div>

                    <p class="mb-1">

                        <small>{l s='*El servicio de entrega en oficinas no se puede realizar con importe de reembolso.' mod='correosexpress'}</small>

                    </p>

                    <p class="mb-1"><strong>{l s='Código de Oficina: ' mod='correosexpress'}</strong>

                        <span id="span_text_oficina" style="display:none;"></span>

                        <span id="span_codigo_oficina"></span></p>

                    <p class="mb-0">

                        <button name="buscador_oficina" id="buscador_oficina" class="CEX-btn CEX-button-blue d-none"

                                onclick="mostrarBuscador(event);">{l s='BUSCADOR OFICINAS' mod='correosexpress'}</button>

                    </p>

                </div>



                <div id="informacion_producto"

                     class="form-group alert alert-info col-12 col-sm-4 col-md-4 col-lg-4 mt-3 mt-sm-0 py-3 px-sm-1 mb-1 d-none">

                    <div class="form-group d-flex mb-1">

                        <label for="entrega_producto">{l s='Entrega' mod='correosexpress'} <span class="entrega_producto_name"></span></label>

                    </div>

                    <p class="mb-1">

                        <small>El servicio de entrega en <span class="entrega_producto_name"></span> no se puede realizar con importe de reembolso.</small>

                    </p>

                    <p class="mb-1"><strong>Código <span class="entrega_producto_name"></span>:</strong>

                        <span id="span_codigo_producto"></span></p>

                        <span id="span_text_producto" style="display:none;"></span>

                    <p class="mb-0">

                        <button name="buscador_oficina" id="buscador_producto" class="CEX-btn CEX-button-blue"

                                onclick="mostrarBuscadorServices(event);">{l s='BUSCADOR' mod='correosexpress'}</button>

                    </p>

                </div>



            </div>

            <div id="CEX-loading" class="cexmodal d-none"></div>

        </div>



        <div id="buscador_ofi" class="cexmodal d-none">

            <div id="buscador_ofiContent" class="cexmodal-content CEX-background-bluelight2 CEX-text-blue rounded">

                <span class="cexclose" onclick="cerrarModal();">&times;</span>

                <h3 class="mt-1 mb-4 CEX-text-blue">{l s='Buscador' mod='correosexpress'}</h3>

                <div class="row">

                    <div class="col-6 col-md-6 col-lg-6 form-group">

                        <label for="cex_codigo_postal_ofi">{l s='Código Postal' mod='correosexpress'}</label>

                        <input type="number" class="form-control" name="cex_codigo_postal_ofi"

                               id="cex_codigo_postal_ofi">

                    </div>

                    <div class="col-6 col-md-6 col-lg-6 form-group">

                        <label for="cex_poblacion_ofi">{l s='Población' mod='correosexpress'}</label>

                        <input type="text" class="form-control" name="cex_poblacion_ofi" id="cex_poblacion_ofi">

                    </div>

                </div>

                <div class="row">

                    <div class="col-12 col-md-12 col-lg-12">

                        <button class="CEX-btn CEX-button-yellow" name="buscar_oficina" value=""

                                onclick="buscarOficina(event);">

                            {l s='Buscar oficinas' mod='correosexpress'}

                        </button>

                    </div>

                </div>



                <div id="contenedor_tab_oficinas" class="row mt-3 mx-1 d-none">

                    <div id="tab_oficinas" class="col-12 col-md-12 col-lg-12 px-0 table-responsive">

                        <table id="tabla_oficinas" border="0" class="table table-striped m-0"></table>

                    </div>

                </div>

            </div>

        </div>



        <div id="buscador_prod" class="cexmodal d-none">

            <div id="buscador_prodContent" class="cexmodal-content CEX-background-bluelight2 CEX-text-blue rounded">

                <span class="cexclose" onclick="cerrarModal();">&times;</span>

                <h3 class="mt-1 mb-4 CEX-text-blue">{l s='Buscador' mod='correosexpress'} <span class="entrega_producto_name"></span></h3>

                <div class="row">

                    <div class="col-6 col-md-6 col-lg-6 form-group">

                        <label for="codigo_postal_producto">{l s='Código Postal' mod='correosexpress'}</label>

                        <input type="number" class="form-control" name="codigo_postal_producto"

                               id="codigo_postal_producto">

                    </div>

                </div>

                <div class="row">

                    <div class="col-12 col-md-12 col-lg-12">

                        <button class="CEX-btn CEX-button-yellow" name="buscar_producto" value=""

                                onclick="buscarPunto(event);">

                            {l s='Buscar' mod='correosexpress'}

                        </button>

                    </div>

                </div>



                <div id="contenedor_tab_disashop" class="row mt-3 mx-1 d-none">

                    <div id="tab_disashop" class="col-12 col-md-12 col-lg-12 px-0 table-responsive"></div>

                </div>

            </div>

        </div>



        <div id="respuestaWS" class="container-fluid d-none"></div>



        <a id='etiqueta' download='etiqueta.pdf' href="" title='Download pdf document' class="d-none"> </a>

    </div>

</div>

                    <input type="hidden" id="alto" name="alto_bulto">

                    <input type="hidden" id="largo" name="largo_bulto">

                    <input type="hidden" id="ancho" name="ancho_bulto">



<script type="text/javascript">

    var introjsFormRemitente = "{l s='Sección de datos referente al remitente.' mod='correosexpress'}";

    var introjsFormDestinatario = "{l s='Sección de datos referente al destinatario.' mod='correosexpress'}";

    var introjsFormExtra = "{l s='Información extra sobre el pedido.' mod='correosexpress'}";



    var introjsRemitente = "{l s='Desplegable con el listado de remitentes de la tienda en curso. Siempre vendrá seleccionado nuestro “Remitente por defecto”, pudiendo cambiarlo cuando se desee.' mod='correosexpress'}";

    var introjsCopiarRemitente = "{l s='Utilidad que nos permite rellenar automáticamente la sección remitente con los datos del remitente seleccionado en el apartado inferior.' mod='correosexpress'}";

    var introjsValoresRemitente = "{l s='Resto de campos con información del remitente.' mod='correosexpress'}";

    var introjsObservacionesRemitente = "{l s='Campo para indicar cualquier detalle de interés, sobre la recogida del pedido.' mod='correosexpress'}";



    var introjsDevolucion = "{l s='Utilidad que nos permite copiar los datos del remitente al destinatario, en caso de que sea una devolución.' mod='correosexpress'}";

    var introjsValoresDestinatario = "{l s='Resto de campos con información del destinatario.' mod='correosexpress'}";

    var introjsObservacionesEntrega = "{l s='Campo para indicar cualquier detalle de interés, sobre la entrega del pedido.' mod='correosexpress'}";



    var introjsCodCliente = "{l s='Código de cliente sobre el que se graba el envío.' mod='correosexpress'}";

    var introjsFechaEntrega = "{l s='Fecha marcada para la entrega del pedido.' mod='correosexpress'}";

    var introjsHHMM = "{l s='Horario en el que se realizará la recogida' mod='correosexpress'}";

    var introjsRefEnvio = "{l s='Codigo de referencia del envío.' mod='correosexpress'}";

    var introjsAtPortugal = "{l s='Envíos con origen y/o destino Portugal' mod='correosexpress'}";

    var introjsPaisDestino = "{l s='País de destino del pedido, el CP del destinatario debe pertenecer al país seleccionado.' mod='correosexpress'}";

    var introjsContrareembolso = "{l s='Utilidad que nos permite cobrar un importe contrareembolso.' mod='correosexpress'}";

    var introjsValorContrareembolso = "{l s='Valor a cobrar por el método contrareembolso.' mod='correosexpress'}";

    var introjsValorAsegurado = "{l s='Si el pedido está asegurado, aquí se introducirá el importe del mismo.' mod='correosexpress'}";

    var introjsBultosKilos = "{l s='Campos para establecer el número de bultos y los kilos del paquete respectivamente.' mod='correosexpress'}";

    var introjsModalidadEnvio = "{l s='Seleccionable de los productos activos seleccionados en la configuración por usted.' mod='correosexpress'}";



    var introjsTipoEtiquetas = "{l s='Desplegable mediante el que seleccionaremos el tipo de etiqueta que queramos obtener.' mod='correosexpress'}";

    var introjsPosicionEtiquetas = "{l s='Desplegable con las posiciones posibles para el tipo de etiqueta seleccionado.' mod='correosexpress'}";



    var grabar_recogida = "{l s='Solo seleccionar esta opción en caso de necesitar envio con recogida.' mod='correosexpress'}";

    var grabar_envio = "{l s='Botón mediante el que grabaremos el envío y obtendremos la etiqueta.' mod='correosexpress'}";

    var errorWs = "{l s=' Error en la respuesta, vuelva a intentarlo más tarde' mod='correosexpress'}";

    var errorRef = "{l s=' No es una referencia Guardada en Base de Datos' mod='correosexpress'}";



    var tabla_historico = "{l s='Tabla en la que podremos consultar el histórico del pedido.' mod='correosexpress'}";

    var introjsCaracteristicasEtiquetasReimpresion = "{l s='Selección de Etiquetas para la reimpresión'}";



    var introjsTipoEtiquetasReimpresion = "{l s='Desplegable mediante el que seleccionaremos el tipo de etiqueta que queramos obtener.' mod='correosexpress'}";

    var introjsPosicionEtiquetasReimpresion = "{l s='Desplegable con las posiciones posibles para el tipo de etiqueta seleccionado.' mod='correosexpress'}";

    var introjsCheckEnvios = "{l s='Su selección permite la reimpresión de las etiquetas de ese envío al pulsar el botón Reimprimir'}";

    var introjsIconoReimprimir = "{l s='Reimprimirá las etiquetas del envío de esa fila de la tabla con el tipo y posicion determinado en los desplegables inferiores '}";

    var introjsIconoBorrarEnvio = "{l s='Borrará el envío de los registros de Correos Express'}";

    var introjsBotonReimprimir = "{l s='Reimprimirá las etiquetas que se hayan seleccionado en la tabla de grabaciones del tipo seleccionado en los desplegables'}";

    var introjsIdentificador = "{l s='Enlace que abrirá la página de seguimiento de pedido de Correos Express'}";



    var cp= "{l s='CP'}";

    var nombre= "{l s='Nombre'}";

    var poblacion= "{l s='Población'}";

    var direccion= "{l s='Dirección'}";

    var cod_oficina= "{l s='Cod Oficina'}";

    var seleccionar= "{l s='Seleccionar'}";



    var cod_punto= "{l s='Cod Punto'}";





</script>



<script type="text/javascript">

    const CITYPAQ_IDBC = 201;

    const CITYPAQ = 'CityPaq';

    const EOF_IDBC = 44;

    const EOF="Entrega en Oficina";

    const MONDIAL_IDBC = 203;

    const MONDIAL = 'Mondial';

    const DISASHOP_IDBC = 202;

    const DISASHOP = 'Disashop';

    var PTOCONV_IDBC = 18;

    var PTOCONV = 'Paq. Punto';

    const IGNORE_CITYPAQ_SUCCESS_MESSAGE = "Envio almacenado correctamente en CityPaq";

    const IGNORE_SERVICES_SUCCESS_MESSAGE = ["Envio almacenado correctamente en CityPaq","Envío grabado en punto de entrega correctamente. "]



    var myStack = {literal}{"dir1": "down", "dir2": "right", "push": "top"}{/literal};

    // Comentario para que se vea bien el codigo



    (jQuery)(document).ready(function ($) {

        inicializar();

        pintarSelectPosicion();

        (jQuery)('#ManualOrder').hide();

        $("#buscador_ofi input").keydown(function (event) {

            if (event.keyCode == 13) {

                event.preventDefault();

                buscarOficina(event);

            }

        });

        (jQuery)('#cex_fecha_entrega').datepicker({

            uiLibrary: 'bootstrap4',

            iconsLibrary: 'fontawesome',

            weekStartDay: 1,

            format: 'dd/mm/yyyy'

        }).datepicker("setDate", new Date());

        pintarManual();

        cronCex();

    });



    function inicializar() {

        var body = (jQuery)("body");

        literal = "{l s='Debe seleccionar remitente por defecto para poder gestionar esta orden.' mod='correosexpress'}";

        (jQuery).ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data:

                {

                    'action': 'cexFormOrderTemplate',

                    'id': '{$id_order|escape:'javascript':'UTF-8'}',

                    'token': '{$cex_token|escape:'javascript':'UTF-8'}',

                    'id_shop': '{$id_shop|escape:'javascript':'UTF-8'}',

                    'id_shop_group': '{$id_shop_group|escape:'javascript':'UTF-8'}',

                    'id_language': '{$id_language|escape:'javascript':'UTF-8'}'

                },

            success: function (msg) {

                pintarRespuestaAjax(msg);

                mostrarCheck();



                if ((jQuery)('#cex_select_modalidad_envio').val() == EOF_IDBC) {

                    (jQuery)('#entrega_oficina').prop('checked', 'checked');

                }

                mostrarBoton();

                if (msg.peso && msg.peso != 0 && msg.peso != 'undefined')

                    (jQuery)('#cex_kilos').val(msg.peso);



                (jQuery)('#CEX-loading').addClass("d-none");



                mostrarCodigoAt();

            },

            error: function (msg) {

                pintarRespuestaAjax(msg);

                (jQuery)('#CEX-loading').addClass("d-none");

            }

        });

    }



    function cronCex() {

        (jQuery).ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data:

                {

                    'action': 'comprobarCron',

                    'token': '{$cex_token|escape:'javascript':'UTF-8'}',

                },

            success: function (msg) {

            },

            error: function (msg) {

            }

        });

    }



    function selectCodigosCliente(select) {

        var elementos = '';

        var literal = "{l s='No hay códigos de cliente disponibles' mod='correosexpress'}";



        if (select != undefined || select.length > 0) {

            select.forEach(function (element) {

                elementos += "<select id='codigo_cliente' name='codigo_cliente' class='form-control'>" +

                    "<option value='" + element['id'] + "'>" + element['customer_code'] + "</option>" +

                    "</select>";

            });

        } else {

            elementos += "<select id='codigo_cliente' name='codigo_cliente' class='form-control' disabled>" +

                +"<option value=' '>" + literal + "</option>" +

                +"</select>";

        }



        (jQuery)('#cex_select_codigos_cliente').html(elementos);

    }



    function selectRemitentes(select) {

        var elementos = '';

        var literal = "{l s='No hay remitentes dados de alta' mod='correosexpress'}";

        var cabecera = "<select id='cex_select_remitentes' name='cex_select_remitentes' class='form-control'>";

        var footer = "</select>";



        if (select != undefined || select.length > 0) {

            select.forEach(function (element) {

                elementos += "<option value='" + element['id_sender'] + "'>" + element['name'] + "</option>";

            });

        } else {

            elementos += "<option value=''>" + literal + "</option>";

        }



        var tabla = cabecera + elementos + footer;

        (jQuery)('#cex_select_remitentes').html(tabla);

    }



    function pintarRespuestaAjax(retorno) {



         $alto=retorno.alto;

            $largo=retorno.largo;

            $ancho=retorno.ancho;

            console.log(retorno.alto);

            (jQuery)('#alto').val(retorno.alto);

            (jQuery)('#largo').val(retorno.largo);

            (jQuery)('#ancho').val(retorno.ancho);

        (jQuery)('#CEX-loading').removeClass("d-none");

        

        if (retorno.selectCodCliente != 'undefined' && retorno.selectCodCliente != null)

            selectCodigosCliente(retorno.selectCodCliente);



        if (retorno.selectRemitentes != 'undefined' && retorno.selectRemitentes != null) {

            selectRemitentes(retorno.selectRemitentes);

        }



        if (retorno.selectDestinatarios != 'undefined' && retorno.selectDestinatarios != null) {

            (jQuery)('#cex_select_destinatarios').html(retorno.selectDestinatarios);

        }



        if (retorno.productos != 'undefined' && retorno.productos != null)

            (jQuery)('#cex_select_modalidad_envio').html(retorno.productos);



        if (retorno.paises != 'undefined' && retorno.paises != null) {

            (jQuery)('#cex_select_paises').html(retorno.paises);

            (jQuery)('#cex_select_paisrte').html(retorno.paises);

        }



        if (retorno.mensaje != 'undefined' && retorno.mensaje != null)

            pintarNotificacion(retorno.mensaje);



        if (retorno.datosRemitente != 'undefined' && retorno.datosRemitente != null)

            pintarInformacionRemitente(retorno.datosRemitente);



        if (retorno.etiquetaDefecto != 'undefined' && retorno.etiquetaDefecto != null) {

            (jQuery)('#select_etiqueta').val(retorno.etiquetaDefecto);

            pintarSelectPosicion();

            (jQuery)('#select_etiqueta_reimpresion').val(retorno.etiquetaDefecto);

            pintarSelectPosicionReimpresion();

        }



        if (retorno.metodoEnvioFront != 'undefined' && retorno.metodoEnvioFront != null){

           

            (jQuery)('#cex_select_modalidad_envio').val(retorno.metodoEnvioFront);

            (jQuery)('#cex_select_modalidad_envio').attr('data-shipping', retorno.metodoEnvio);

        }



        if (retorno.datosEnvio != 'undefined' && retorno.datosEnvio != null) {

            pintarInformacionEnvio(retorno.datosEnvio);

            (jQuery)('#cex_telefono_destinatario').val(fijo_valido(retorno.datosEnvio));

        }



        if (retorno.contrareembolso != 'undefined' && retorno.contrareembolso != null) {

            (jQuery)('#cex_contrareembolso').prop('checked', 'checked');

            (jQuery)('#cex_valor_contrareembolso').val(retorno.contrareembolso);

        }



        if (retorno.paisOrden != 'undefined' && retorno.paisOrden != null)

            (jQuery)('#cex_select_paises').val(retorno.paisOrden);



        if (retorno.datosOficina != 'undefined' && retorno.datosOficina != null && retorno.datosOficina.id_order == getQueryVariable('id_order')) {

            (jQuery)('#span_codigo_producto').text(retorno.datosOficina.codigo_oficina);

            (jQuery)('#span_text_producto').text(retorno.datosOficina.texto_oficina);

           // (jQuery)('#span_text_producto').text(retorno.datosProducto['tipo_via_punto'] + ' ' + retorno.datosProducto['nombre_via_punto'] + ' ' + retorno.datosProducto['poblacion_punto']);

           // (jQuery)('#span_codigo_producto').html(retorno.datosProducto['nombre_punto']);



            (jQuery)('#span_codigo_producto').addClass('font-weight-bold');

            (jQuery)('#span_text_producto').show();

        }



        if (retorno.datosProducto != 'undefined' && retorno.datosProducto != null && retorno.datosProducto.id_order == getQueryVariable('id_order')) {

            (jQuery)('#span_text_producto').text(retorno.datosProducto['tipo_via_punto'] + ' ' + retorno.datosProducto['nombre_via_punto'] + ' ' + retorno.datosProducto['poblacion_punto']);

            (jQuery)('#span_codigo_producto').html(retorno.datosProducto['nombre_punto']);



            (jQuery)('#span_codigo_producto').addClass('font-weight-bold');

            (jQuery)('#span_text_producto').show();

        }



        if (retorno.peso != 'undefined' &&

            retorno.peso != null &&

            retorno.peso != '' &&

            retorno.peso != 0) {

            (jQuery)('#cex_kilos').val(retorno.peso);

        }



        if (retorno.unidadMedida != 'undefined' && retorno.unidadMedida != null) {

            (jQuery)('#unidadMedida span').html(" (" + retorno.unidadMedida + ")");

        }



    }



    function pintarInformacionRemitente(pago) {

        var phone;

        (jQuery)('#cex_nombre_remitente').val(pago.name);

        (jQuery)('#cex_persona_contacto_rem').val(pago.contact);

        (jQuery)('#cex_direccion_recogida').val(pago.address);

        (jQuery)('#cex_codigo_postal_rem').val(pago.postcode);

        (jQuery)('#cex_poblacion').val(pago.city);

        (jQuery)('#cex_select_paisrte').val(pago.iso_code);





        if (pago.phone != "" && pago.phone != null) {

            phone = pago.phone.replace('+', '00');

        } else {

            phone = '';

        }



        (jQuery)('#cex_telefono').val(phone);

        (jQuery)('#cex_email_remitente').val(pago.email);



        (jQuery)('#cex_desdeh').val(pago.from_hour);

        (jQuery)('#cex_desdem').val(pago.from_minute);

        (jQuery)('#cex_hastah').val(pago.to_hour);

        (jQuery)('#cex_hastam').val(pago.to_minute);



        (jQuery)('#cex_select_codigos_cliente').val(pago.id_customer_code);



        (jQuery)('#cex_select_remitentes').val(pago.id_sender);



        (jQuery)('#cex_bultos').val(pago.bultos_defecto);

        (jQuery)('#cex_kilos').val(pago.kg_defecto);



        (jQuery)("#copia_remitente").prop('checked', true);



        let referenciaEnvio = pago.id_order_or_ref == 'true' ? '{$referencia|escape:'javascript':'UTF-8'}' : getQueryVariable('id_order');

        (jQuery)('#cex_referencia_envio').val(referenciaEnvio);

    }



    function fijo_valido(envio) {

        var RegExPattern =  {literal} /^(8|9)[0-9]{8}$/ {/literal};

        //Comentario

        var telefono = envio.telf;

        var movil = envio.movil;

        var phone = '';



        if (telefono != null || telefono != '')

            telefono = telefono.replace('+', '00');



        if (movil == null || movil == '') {

            if (telefono.match(RegExPattern) && (telefono != '')) {

                phone = telefono;

            } else {

                phone = telefono;

            }

        } else {

            movil = movil.replace('+', '00');

            phone = movil;

        }

        return phone;

    }



    function pintarInformacionEnvio(envio) {

        var oficina = envio.oficina;

        var phone = fijo_valido(envio);

        if (oficina != null && oficina != '') {

            var split_oficina = oficina.split("#!#");

            (jQuery)('#entrega_oficina').prop('checked', true);

            (jQuery)('#span_codigo_producto').html(split_oficina[0]);

            (jQuery)('#span_text_producto').html(oficina);

            mostrarCheck();

            mostrarBoton();

        }

        (jQuery)('#cex_nombre_destinatario').val(envio.first_name + ' ' + envio.last_name);

        (jQuery)('#cex_persona_contacto_dest').val(envio.company);

        (jQuery)('#cex_direccion').val(envio.address + ' ' + envio.address2);

        (jQuery)('#cex_codigo_postal_dest').val(envio.postcode);

        (jQuery)('#cex_ciudad').val(envio.city);

        (jQuery)('#cex_email_destinatario').val(envio.email);

        (jQuery)('#cex_observaciones_entrega').val(envio.customer_message);

        (jQuery)('#cex_select_paises').val(envio.country);

        (jQuery)('#cex_telefono_destinatario').val(phone);

    }



    function getQueryVariable(variable) {

        var retorno = '{$id_order|escape:'javascript':'UTF-8'}';

        return retorno;

    }



    function pintarSelectPosicion() {

        var option = "";

        switch ((jQuery)("#select_etiqueta").val()) {

            case '1':

                (jQuery)("#introjsPosicionEtiquetas").removeClass('d-none');

                option += "<option value='1'>1</option>" +

                    "<option value='2'>2</option>" +

                    "<option value='3'>3</option>";

                break;

            case '2':

                (jQuery)("#introjsPosicionEtiquetas").removeClass('d-none');

                option += "<option value='1'>1</option>" +

                    "<option value='2'>2</option>";

                break;

            case '3':

                (jQuery)("#introjsPosicionEtiquetas").addClass('d-none');

                option += "<option value='1'>1</option>";

                break;

        }

        (jQuery)("#posicion_etiqueta").html(option);

    }



    function generarEtiqueta(numCollect, etiqueta) {

        var nombre = 'CEX_Order_' + numCollect + '.pdf';

        (jQuery)("#etiqueta").attr("download", nombre);

        (jQuery)("#etiqueta").attr("href", "data:application/pdf;base64," + etiqueta);

        (jQuery)("#etiqueta")[0].click();

    }





    function generarEtiquetaRest(etiqueta) {

        var numCollect = (jQuery)('#cex_referencia_envio').val();

        var nombre = 'CEX_Order_' + numCollect + '.pdf';

        (jQuery)("#etiqueta").attr("download", nombre);

        (jQuery)("#etiqueta").attr("href", "data:application/pdf;base64," + etiqueta);

        (jQuery)("#etiqueta")[0].click();

        location.reload();

    }



    function esUnaDevolucion() {

        if (!(jQuery)('#es_devolucion').prop('checked')) {



            var auxnombredestinatario = (jQuery)('#cex_nombre_destinatario').val();

            var auxpersonacontactodest = (jQuery)('#cex_persona_contacto_dest').val();

            var auxdireccion = (jQuery)('#cex_direccion').val();

            var auxcodigopostaldest = (jQuery)('#cex_codigo_postal_dest').val();

            var auxciudad = (jQuery)('#cex_ciudad').val();



            var auxtelefonofijo = (jQuery)('#cex_telefono_destinatario').val();

            var auxemaildestinatario = (jQuery)('#cex_email_destinatario').val();

            var auxpaisdestinatario = (jQuery)('#cex_select_paises option:selected').val();



            (jQuery)('#cex_nombre_destinatario').val((jQuery)('#cex_nombre_remitente').val());

            (jQuery)('#cex_persona_contacto_dest').val((jQuery)('#cex_persona_contacto_rem').val());

            (jQuery)('#cex_direccion').val((jQuery)('#cex_direccion_recogida').val());

            (jQuery)('#cex_codigo_postal_dest').val((jQuery)('#cex_codigo_postal_rem').val());

            (jQuery)('#cex_ciudad').val((jQuery)('#cex_poblacion').val());

            (jQuery)('#cex_telefono_destinatario').val((jQuery)('#cex_telefono').val());

            (jQuery)('#cex_email_destinatario').val((jQuery)('#cex_email_remitente').val());

            (jQuery)('#cex_select_paises').val((jQuery)('#cex_select_paisrte option:selected').val()).change();



            (jQuery)('#cex_nombre_remitente').val(auxnombredestinatario);

            (jQuery)('#cex_persona_contacto_rem').val(auxpersonacontactodest);

            (jQuery)('#cex_direccion_recogida').val(auxdireccion);

            (jQuery)('#cex_codigo_postal_rem').val(auxcodigopostaldest);

            (jQuery)('#cex_poblacion').val(auxciudad);

            (jQuery)('#cex_telefono').val(auxtelefonofijo);

            (jQuery)('#cex_email_remitente').val(auxemaildestinatario);

            (jQuery)('#cex_select_paisrte').val(auxpaisdestinatario).change();



            var referencia = (jQuery)('#cex_referencia_envio').val();

            var ultimaLetra = referencia.slice(referencia.length - 1, referencia.length);



            (jQuery)('#grabar_recogida').prop('checked', false);

            if (ultimaLetra == 'd') {

                referencia = referencia.slice(0, referencia.length - 1);

                (jQuery)('#cex_referencia_envio').val(referencia);

            }



        } else {

            var auxnombreremitente = (jQuery)('#cex_nombre_remitente').val();

            var auxpersonacontactorem = (jQuery)('#cex_persona_contacto_rem').val();

            var auxdireccionrecogida = (jQuery)('#cex_direccion_recogida').val();

            var auxcodigopostalrem = (jQuery)('#cex_codigo_postal_rem').val();

            var auxpoblacion = (jQuery)('#cex_poblacion').val();

            var auxtelefono = (jQuery)('#cex_telefono').val();

            var auxemailremitente = (jQuery)('#cex_email_remitente').val();

            var auxpaisremitente = (jQuery)('#cex_select_paisrte option:selected').val();



            (jQuery)('#cex_nombre_remitente').val((jQuery)('#cex_nombre_destinatario').val());

            (jQuery)('#cex_persona_contacto_rem').val((jQuery)('#cex_persona_contacto_dest').val());

            (jQuery)('#cex_direccion_recogida').val((jQuery)('#cex_direccion').val());

            (jQuery)('#cex_codigo_postal_rem').val((jQuery)('#cex_codigo_postal_dest').val());

            (jQuery)('#cex_poblacion').val((jQuery)('#cex_ciudad').val());



            (jQuery)('#cex_telefono').val((jQuery)('#cex_telefono_destinatario').val());

            (jQuery)('#cex_email_remitente').val((jQuery)('#cex_email_destinatario').val());

            (jQuery)('#cex_select_paisrte').val((jQuery)('#cex_select_paises option:selected').val()).change();



            (jQuery)('#cex_nombre_destinatario').val(auxnombreremitente);

            (jQuery)('#cex_persona_contacto_dest').val(auxpersonacontactorem);

            (jQuery)('#cex_direccion').val(auxdireccionrecogida);

            (jQuery)('#cex_codigo_postal_dest').val(auxcodigopostalrem);

            (jQuery)('#cex_ciudad').val(auxpoblacion);

            (jQuery)('#cex_telefono_destinatario').val(auxtelefono);

            (jQuery)('#cex_email_destinatario').val(auxemailremitente);

            (jQuery)('#cex_select_paises').val(auxpaisremitente).change();



            (jQuery)('#cex_referencia_envio').val((jQuery)('#cex_referencia_envio').val() + 'd');

            (jQuery)('#grabar_recogida').prop('checked', true);

        }

    }



    function pedirRemitente() {

        var id = (jQuery)('#cex_select_remitentes').find(":selected").val();



        if ((jQuery)('#copia_remitente').prop('checked')) {

            (jQuery).ajax({

                type: "POST",

                url: '{$baseUrl|escape:'javascript':'UTF-8'}',

                data:

                    {

                        'action': 'retornarRemitente',

                        'id': id,

                        'token': '{$cex_token|escape:'javascript':'UTF-8'}',

                    },

                success: function (remitente) {

                    (jQuery)('#cex_nombre_remitente').val(remitente.name);

                    (jQuery)('#cex_persona_contacto_rem').val(remitente.contact);

                    (jQuery)('#cex_direccion_recogida').val(remitente.address);

                    (jQuery)('#cex_codigo_postal_rem').val(remitente.postcode);

                    (jQuery)('#cex_poblacion').val(remitente.city);

                    (jQuery)('#cex_telefono').val(remitente.phone);

                    (jQuery)('#cex_email_remitente').val(remitente.email);

                    (jQuery)('#cex_select_codigos_cliente').val(remitente.id_customer_code);

                    (jQuery)('#cex_desdeh').val(remitente.from_hour);

                    (jQuery)('#cex_desdem').val(remitente.from_minute);

                    (jQuery)('#cex_hastah').val(remitente.to_hour);

                    (jQuery)('#cex_hastam').val(remitente.to_minute);

                    (jQuery)('#cex_select_paisrte').val(remitente.iso_code_pais);

                    mostrarCodigoAt();

                },

                error: function (msg) {



                }

            });

        }

    }



    function pedirDestinatario() {

        var idDeliveryOption = (jQuery)('#cex_select_destinatarios').find(":selected").val();

        (jQuery).ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data:

                {

                    'action': 'retornarDestinatario',

                    'id': '{$id_order|escape:'javascript':'UTF-8'}',

                    'idDeliveryOption': idDeliveryOption,

                    'token': '{$cex_token|escape:'javascript':'UTF-8'}',



                },

            success: function (retorno) {

                if (retorno.datosEnvio != 'undefined' && retorno.datosEnvio != null) {

                    pintarInformacionEnvio(retorno.datosEnvio);

                    (jQuery)('#cex_telefono_destinatario').val(fijo_valido(retorno.datosEnvio));

                }

            },

            error: function (msg) {



            }

        });

    }



    function pedirPrecioPedido() {

        var contenido = (jQuery)('#cex_select_modalidad_envio').val();



        if ((jQuery)('#cex_contrareembolso').prop('checked')) {



            switch (contenido) {

                case '13':

                case '93':

                case '76':

                case '77':

                case '63':



                    (jQuery).ajax({

                        type: "POST",

                        url: '{$baseUrl|escape:'javascript':'UTF-8'}',

                        data:

                            {

                                'action': 'retornarPrecioPedido',

                                'id': '{$id_order|escape:'javascript':'UTF-8'}',

                                'token': '{$cex_token|escape:'javascript':'UTF-8'}',

                            },

                        success: function (msg) {

                            (jQuery)('#cex_valor_contrareembolso').val(msg);

                        },

                        error: function (msg) {



                        }

                    });



                    break;

                default:

                    var literal = "{l s='El producto CEX seleccionado no permite entrega con contrareembolso.' mod='correosexpress'}";

                    alert(literal);

                    (jQuery)("#cex_contrareembolso").prop("checked", false);

                    break;

            }



        } else {

            (jQuery)('#cex_valor_contrareembolso').val('');

        }



    }



    jQuery('html').off('keyup', '#cex_valor_asegurado');

    jQuery('html').on('keyup', '#cex_valor_asegurado', function () {

        var contenido = (jQuery)('#cex_select_modalidad_envio').val();



        switch (contenido) {

            case '13':

            case '93':

            case '76':

            case '77':

            case '63':

                break;

            default:

                var literal = "{l s='El producto CEX seleccionado no permite entrega con valor asegurado.' mod='correosexpress'}";

                alert(literal);

                (jQuery)("#cex_valor_asegurado").val('');

                break;

        }



    });



    function mostrarCheck() {



        if ((jQuery)('#cex_select_modalidad_envio').val() == EOF_IDBC) {



            (jQuery)('#informacion_producto').removeClass('d-none');

            (jQuery)('#informacion_producto').find('.entrega_producto_name').html("Puntos de Entrega");

            (jQuery)('#informacion_oficina').addClass('d-none');



            if ((jQuery)('#span_text_producto').text() == '') {

                (jQuery)('#grabar_envio').attr('disabled', 'disabled');

                (jQuery)('#grabar_envio').addClass('disabled');

            }



         /*   (jQuery)('#informacion_oficina').removeClass('d-none');

            (jQuery)('#informacion_producto').addClass('d-none');



            if ((jQuery)('#span_codigo_oficina').text() == '') {

                (jQuery)('#grabar_envio').attr('disabled', 'disabled');

                (jQuery)('#grabar_envio').addClass('disabled');

            }*/



        } else if ((jQuery)('#cex_select_modalidad_envio').val() == CITYPAQ_IDBC) {

            (jQuery)('#informacion_producto').removeClass('d-none');

            (jQuery)('#informacion_producto').find('.entrega_producto_name').html(CITYPAQ);

            (jQuery)('#informacion_oficina').addClass('d-none');



            if ((jQuery)('#span_codigo_producto').text() == '') {

                (jQuery)('#grabar_envio').attr('disabled', 'disabled');

                (jQuery)('#grabar_envio').addClass('disabled');

            }



        } else if ((jQuery)('#cex_select_modalidad_envio').val() == "18") {

            (jQuery)('#informacion_producto').removeClass('d-none');

            (jQuery)('#informacion_producto').find('.entrega_producto_name').html("Puntos de Entrega");

            (jQuery)('#informacion_oficina').addClass('d-none');



            if ((jQuery)('#span_text_producto').text() == '') {

                (jQuery)('#grabar_envio').attr('disabled', 'disabled');

                (jQuery)('#grabar_envio').addClass('disabled');

            }   



        } else if ((jQuery)('#select_modalidad_envio').val() == PTOCONV_IDBC) {

            (jQuery)('#informacion_producto').removeClass('d-none');

            (jQuery)('#informacion_producto').find('.entrega_producto_name').html("Puntos de Entrega");

            (jQuery)('#informacion_oficina').addClass('d-none');



            if ((jQuery)('#span_text_producto').text() == '') {

                (jQuery)('#grabar_envio').attr('disabled', 'disabled');

                (jQuery)('#grabar_envio').addClass('disabled');

            }  



        } else {

            (jQuery)('#entrega_oficina').prop('checked', false);

            (jQuery)('#span_codigo_oficina').text('');

            (jQuery)('#span_codigo_producto').text('');

            (jQuery)('#buscador_oficina').addClass('d-none');

            (jQuery)('#informacion_oficina').addClass('d-none');

            (jQuery)('#informacion_producto').addClass('d-none');

            (jQuery)('#grabar_envio').removeClass('d-none');

            (jQuery)('#grabar_envio').removeAttr('disabled');

            (jQuery)('#grabar_envio').removeClass('disabled');

        }



    }



    function mostrarBoton() {



        if ((jQuery)('#entrega_oficina').prop('checked') && !(jQuery)('#cex_contrareembolso').prop('checked'))

            (jQuery)('#buscador_oficina').removeClass('d-none');



        if ((jQuery)('#entrega_oficina').prop('checked') && (jQuery)('#cex_contrareembolso').prop('checked')) {

            alert("{l s='No se puede utilizar el servicio entrega en oficina con la opcion de contrareembolso activada' mod='correosexpress'}");

            (jQuery)("#entrega_oficina").prop('checked', false);

        }



        if (!(jQuery)('#entrega_oficina').prop('checked'))

            (jQuery)('#buscador_oficina').addClass('d-none');



    }



    function comprobarMetodo() {

        var myStack = {

            "dir1": "down",

            "dir2": "right",

            "push": "top"

        };

        var contenido = (jQuery)('#cex_select_modalidad_envio').val();

        var iso_code = (jQuery)('#cex_select_paises').val();



        if (document.getElementById('cex_entrega_sabado').checked) {

            if (iso_code != "ES") {

                var literal = "{l s='El producto CEX seleccionado no permite entrega los sábados para el país seleccionado.' mod='correosexpress'}";

                alert(literal);

                (jQuery)("#cex_entrega_sabado").prop("checked", false);

            } else {

                switch (contenido) {

                    case '13':

                    case '93':

                    case '76':

                    case '77':

                    case '63':

                    case '201':

                        break;

                    default:

                        var literal = "{l s='El producto CEX seleccionado no permite entrega los sábados.' mod='correosexpress'}";

                        alert(literal);

                        (jQuery)("#cex_entrega_sabado").prop("checked", false);

                        break;

                }

            }

        }

    }



    function buscarOficina(event) {

        event.preventDefault();

        if (((jQuery)('#cex_codigo_postal_ofi').val() === '' && (jQuery)('#cex_poblacion_ofi').val() === '')) {

            pintarNotificacionError("{l s='Introduzca datos de búsqueda' mod='correosexpress'}");

            return;

        }

        (jQuery)('#CEX-loading').removeClass("d-none");

        (jQuery).ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data:

                {

                    'action': 'procesarCurlOficinaRest',

                    'cod_postal': (jQuery)('#cex_codigo_postal_ofi').val(),

                    'poblacion': (jQuery)('#cex_poblacion_ofi').val(),

                    'token': '{$cex_token|escape:'javascript':'UTF-8'}',

                },

            success: function (msg) {

                pintarOficinasModal(msg);

                (jQuery)('#CEX-loading').addClass("d-none");

            },

            error: function (msg) {

                (jQuery)('#CEX-loading').addClass("d-none");

            }

        });

    }



    function buscarPunto(event) {

        event.preventDefault();



        if (((jQuery)('#codigo_postal_producto').val() === '')) {

            pintarNotificacionError("{l s='Introduzca datos de búsqueda' mod='correosexpress'}");

            return;

        }



        (jQuery)('#CEX-loading').removeClass("d-none");



        var productType = parseInt($('#cex_select_modalidad_envio').val());



        switch (productType) {



             case EOF_IDBC:

                 getDisashopPoint(PTOCONV)

                 break;



            case CITYPAQ_IDBC:

                getDisashopPoint(PTOCONV)

                break;



            case DISASHOP_IDBC:

                getDisashopPoint(PTOCONV)

                break; 



            case PTOCONV_IDBC:

                getDisashopPoint(PTOCONV)

                break;   



           // case MONDIAL_IDBC:

             //   break;

        }



    }



    function getCityPaqTAP(productType) {



        $.ajax({

            method: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: {

                action: 'searchProductoRest',

                productType: productType,

                cod_postal: $('#codigo_postal_producto').val(),

                token: '{$cex_token|escape:'javascript':'UTF-8'}',

            },

            success: function (response) {

                var tap = response.content['TAP'],

                    elements = [];



                tap.forEach(function (elem) {

                    elements.push({

                        'Cod': elem['cod_homepaq'],

                        'Oficina': elem['det_canal'],

                        'Nombre': elem["alias"],

                        'Dirección': elem["des_via"] + ' ' + elem["direccion"] + ' ' + elem["numero"] + ' ' + elem["portal"] + ' ' + elem["bloque"] + ' ' + elem["escalera"],

                        'CP': elem["cod_postal"],

                        'Población': elem["desc_localidad"],

                        'data': elem

                    });

                })



                createProductOfficeTable(elements, productType);

                (jQuery)('#CEX-loading').addClass("d-none");

            },

            error: function (msg) {



            }

        });



    }



    function getDisashopPoint(productType) {



        $.ajax({

            method: 'POST',

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: {

                action: 'searchProductoRest',

                productType: productType,

                cod_postal: $('#codigo_postal_producto').val(),

                alto: (jQuery)('#alto').val(),

                ancho: (jQuery)('#ancho').val(),

                largo: (jQuery)('#largo').val(),

                peso: (jQuery)('#cex_kilos').val(),
                
                pais: (jQuery)('#cex_select_paises').val(),

                token: '{$cex_token|escape:'javascript':'UTF-8'}',

            },

            success: function (response) {



                  var tap = response['ptoConv'],

                        elements = [];



                tap.forEach(function (elem) {

                    elements.push({

                            'Tipo': elem['nombreProveedor'],

                            'Punto de Entrega': elem['nombrePtoConv'],

                           // 'Nombre': elem['nombrePtoConv'],

                            'Dirección': elem['direccionPtoConv'],

                            'CP': elem['codigoPostalPtoConv'],

                            'Ciudad': elem['ciudadPtoConv'],

                            'data': elem

                    });

                })



                createProductOfficeTable(elements, productType);

                (jQuery)('#CEX-loading').addClass("d-none");

            },

            error: function (msg) {



            }

        });



    }



    function createProductOfficeTable(tap, productType) {

        var tableObj = $('#tab_disashop'),

            table = $("<table id='tabla_oficinas' class='w-100'>"),

            tHead = $('<thead>'),

            tBody = $('<tbody>'),

            headerRow = $("<tr>"),

            tapData = tap

        ;

        table.addClass('table table-striped m-0');



        if(tap=="" || tap==null){

              //  headerRow.append((jQuery)("<th>").text('Error en el código Postal'));

             headerRow.append((jQuery)("<th>").text('No hay puntos de entrega disponibles'));

                tHead.append(headerRow)

                table.append(tHead);

                tableObj.html(table);

   

        }



        $.each(tap[0], function (key, value) {



            if (key !== 'data')

                headerRow.append($("<th>").text(key));



        });



       // headerRow.append((jQuery)("<th>").text('Horarios'));

        headerRow.append($("<th>").text(''));



        tHead.append(headerRow)

        table.append(tHead);

        table.append(tBody);



        $.each(tap, function (index, object) {



            $valor=object['data']['idPtoExterno'].substr(0, 2);





            switch($valor){

                case '00':

                    $valor="Disashop";

                  //  precio=precios["Disashop"];

                    break;



                case '09':

                    $valor="Entrega en Oficina";

                   // precio=precios["Entrega en oficina"];

                    break;

                    

            }









                    var dataRow = $("<tr>"),

                buttonHTML = '<button type="button" class="CEX-btn CEX-button-success" style="margin-top: 7.5px!important;" data-productdata=\'%data%\' product="' +

                    $valor + '" >{l s="Seleccionar" mod="correosexpress"}</button>'

            ;



           // var dataRow1 = (jQuery)("<tr>"),

            //    buttonHTMLModal = '<td><input type="button" class="CEX-btn CEX-button-success mostrarHorario" style="font-size:12px;" data-Horariodata=\'%data%\' value="Mostrar Horario" onclick="mostrarHorarioConsulPudos((jQuery)(this));"></td>'

           // ;



            $.each(object, function (key, value) {



                if (typeof value != 'object')

                    dataRow.append($("<td>").text(value));



            });



                    

           







    



            buttonHTML = buttonHTML.replace('%data%', JSON.stringify(tapData[index].data));

          //  buttonHTMLModal = buttonHTMLModal.replace('%data%', JSON.stringify(tapData[index].data["listaHorariosPtoConv"]));



            // dataRow.append((jQuery)(buttonHTMLModal));

            dataRow.append($(buttonHTML));



            table.append(dataRow);

        });



        tableObj.html(table);

        tableObj.parent().removeClass('d-none');

    }



    $('html').off('clcik', '#tab_disashop #tabla_oficinas button');

    $('html').on('click', '#tabla_oficinas button', function () {

        var productType = $(this).attr('product'),

            productData = $(this).data('productdata')

        ;



        var requestData = generateRequestData(productData, productType);



        storeProduct(requestData);

    });



    /**

     *

     * @param productData

     * @param productType

     */

    function generateRequestData(productData, productType) {

        var request = [];



        switch (productType) {



             case EOF:



                var concatenado = productData.idPtoExterno + "#!#" +

                productData.direccionPtoConv;

                var split = concatenado.split("#!#");

      



                request = {

                    action: 'guardarOficinaOrden',

                    codigo_oficina     : split[0],

                    texto_oficina       : split[1],

                    id_order: '{$id_order|escape:'javascript':'UTF-8'}',

                    token: '{$cex_token|escape:'javascript':'UTF-8'}',

                }





             break;



            case CITYPAQ:

           

                var concatenado = productData.cod_homepaq + "#!#" +

                    productData.des_via + ' ' +  productData.direccion  +  ' ' +  productData.numero  + "#!#" +

                    productData.det_canal + "#!#" +

                    productData.cod_postal + "#!#" +

                    productData.desc_localidad;

                var split = concatenado.split("#!#");



                request = {

                    action: 'guardarDeliveryPoint',

                    codPunto      : split[0],

                    address       : split[1],

                    nombrePunto   : split[2],

                    cpPunto       : split[3],

                    poblacionPunto: split[4],

                    serviceType   : productType,

                    idOrder       : '{$id_order|escape:'javascript':'UTF-8'}',

                    token: '{$cex_token|escape:'javascript':'UTF-8'}',

                }



                break;



            case DISASHOP:

         

                var concatenado = productData.idPtoExterno + "#!#" +

                    productData.direccionPtoConv + "#!#" +

                    productData.nombrePtoConv + "#!#" +

                    productData.codigoPostalPtoConv + "#!#" +

                    productData.ciudadPtoConv;

                var split = concatenado.split("#!#");



                request = {

                    action: 'guardarDeliveryPoint',

                    codPunto      : split[0],

                    address       : split[1],

                    nombrePunto   : split[2],

                    cpPunto       : split[3],

                    poblacionPunto: split[4],

                    serviceType   : productType,

                    idOrder       : '{$id_order|escape:'javascript':'UTF-8'}',

                    token: '{$cex_token|escape:'javascript':'UTF-8'}',

                }



                break;



            case MONDIAL:

         

                break;

         

           

                



        }



        return request;

    }



    function storeProduct(requestData) {

       

        $.ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: requestData,

            success: function (response) {

             

               if(typeof response !== 'object'){

                   response = JSON.parse(response);

                   

                if (response.success) {

                    (jQuery)('#CEX-loading').addClass("d-none");

                    (jQuery)('#span_codigo_producto').html(response.nombrePunto);

                    (jQuery)('#span_text_producto').html(response.tipoVia + ' ' + response.address + ' ' + response.poblacionPunto);

                    (jQuery)('#grabar_envio').removeAttr('disabled');

                    (jQuery)('#grabar_envio').removeClass('disabled');

                    (jQuery)('#grabar_envio').removeClass('d-none');

                    cerrarModal();

                }

               }else{



                if (response.success) {

                    (jQuery)('#CEX-loading').addClass("d-none");

                    (jQuery)('#span_codigo_producto').html(response.productInfo.code);

                    (jQuery)('#span_text_producto').html(response.productInfo.alias);

                    (jQuery)('#grabar_envio').removeAttr('disabled');

                    (jQuery)('#grabar_envio').removeClass('disabled');

                    (jQuery)('#grabar_envio').removeClass('d-none');

                    cerrarModal();

                }



               }

             





            },

            error: function (msg) {

                $('#CEX-loading').addClass("d-none");

            }

        });



    }



    function pintarOficinasModal(oficinas) {

        var tabla = '';

        var literal = "{l s='Seleccionar' mod='correosexpress'}";

        oficinas = JSON.parse(oficinas);



        if (oficinas != null && oficinas != 'null') {

            tabla += '<thead><tr>';

            tabla += "<th>{l s='Codigo Oficina' mod='correosexpress'}</th>";

            tabla += "<th>{l s='CP' mod='correosexpress'}</th>";

            tabla += "<th>{l s='Dirección' mod='correosexpress'} </th>";

            tabla += "<th>{l s='Nombre' mod='correosexpress'}</th>";

            tabla += "<th>{l s='Población' mod='correosexpress'}</th>";

            tabla += "<th></th>";

            tabla += '</tr></thead>';

            tabla += '<tbody>';



            for (i = 0; i < oficinas.length; i++) {

                var codigo_oficina = "'" + oficinas[i].codigoOficina + "'";

                var concatenado = "'" + oficinas[i].codigoOficina + "#!#"

                    + oficinas[i].direccionOficina + "#!#"

                    + oficinas[i].nombreOficina + "#!#"

                    + oficinas[i].codigoPostalOficina + "#!#"

                    + oficinas[i].poblacionOficina + "'";

                tabla += '<tr>';

                tabla += '<td>' + oficinas[i].codigoOficina + '</td>';

                tabla += '<td>' + oficinas[i].codigoPostalOficina + '</td>';

                tabla += '<td>' + oficinas[i].direccionOficina + '</td>';

                tabla += '<td>' + oficinas[i].nombreOficina + '</td>';

                tabla += '<td>' + oficinas[i].poblacionOficina + '</td>';

                tabla += '<td><button type="button" class="CEX-btn CEX-button-blue" onclick="setCodigoOficina(' + codigo_oficina + ',' + concatenado + ',event);">' + literal + '</button></td>';

                tabla += '</tr>';

            }

            tabla += '</tbody>';

        } else {

            var literal = "{l s='Ha ocurrido un error en la busqueda por favor revise los datos y vuelva a intentarlo' mod='correosexpress'}";

            alert(literal);

        }



        (jQuery)('#tabla_oficinas').html(tabla);

        (jQuery)('#contenedor_tab_oficinas').removeClass("d-none");

    }



    function setCodigoOficina(nombre, concatenado, event) {

        event.preventDefault();

        var split = concatenado.split("#!#");

        var codigofi = split[0];



        (jQuery)('#span_codigo_producto').html(codigofi);

        (jQuery)('#span_text_producto').html(concatenado);

        (jQuery)('#grabar_envio').removeAttr('disabled');

        (jQuery)('#grabar_envio').removeClass('disabled');

        (jQuery)('#grabar_envio').removeClass('d-none');



        cerrarModal();

    }



    function validarDatos(event) {

        event.preventDefault();

        (jQuery)('#grabar_envio').attr('disabled', 'disabled');

        (jQuery)('#grabar_envio').addClass('disabled');

        if (!(jQuery)('#respuestaWS').hasClass('d-none')) {

            (jQuery)('#respuestaWS').addClass('d-none');

            (jQuery)('#respuestaWS').html();

        }

        validarDestinoEnvio(event);

    }



    function validarDestinoEnvio(event) {

        var postcode_receiver = (jQuery)('#cex_codigo_postal_dest').val();

        var postcode_rem = (jQuery)('#cex_codigo_postal_rem').val();

        var contenidoText = (jQuery)('#cex_select_modalidad_envio').text();

        var contenidoVal = (jQuery)('#cex_select_modalidad_envio').val();

        var iso_code = (jQuery)('#cex_select_paises').val();

        var modificacionAutomatica = 0;



        if (postcode_receiver.search('-') !== -1) {

            var split = postcode_receiver.split("-");

            (jQuery)('#cex_codigo_postal_dest').val(split[0]);

        }

        if (postcode_rem.search('-') !== -1) {

            var split = postcode_rem.split("-");

            (jQuery)('#cex_codigo_postal_rem').val(split[0]);

        }



        if (iso_code == "PT") {

            (jQuery).ajax({

                type: "POST",

                url: '{$baseUrl|escape:'javascript':'UTF-8'}',

                data:

                    {

                        'action': 'obtenerProductosCex',

                        'id_customer_code': (jQuery)('#cex_select_codigos_cliente').val(),

                        'token': '{$cex_token|escape:'javascript':'UTF-8'}',

                    },

                success: function (msg) {

                    if (postcode_receiver.search('-') !== -1 ||

                        (jQuery)('#cex_select_paises').val() != 'ES') {

                        (jQuery)('#entrega_oficina').prop("checked", false);

                    }



                    grabarEnvio(event, modificacionAutomatica);



                    (jQuery)('#CEX-loading').addClass("d-none");

                },

                error: function (msg) {

                    (jQuery)('#CEX-loading').addClass("d-none");

                }

            });



        } else {

            grabarEnvio(event, modificacionAutomatica);

        }



    }



    function grabarEnvio(event, modificacionAutomatica = 0) {

        (jQuery)('#respuestaWS').html("");

        var telefono_destinatario = '';

        var telefono_destinatario2 = '';

        var texto_oficina = '';

        var codigo_oficina = '';

        var texto_producto = '';

        var codigo_producto = '';



        (jQuery)('#cex_referencia_envio').removeClass('is-invalid');



        if ((jQuery)('#cex_select_modalidad_envio').val() == EOF_IDBC && (jQuery)('#telefono_movil').val() == '') {

            (jQuery)('#respuestaWS').html("<span class='alert alert-danger mt-3 rounded-2 d-block'>{l s='PARA LA ENTREGA EN OFICINA ES NECESARIO INTRODUCIR EL TEL&Eacute;FONO M&Oacute;VIL' mod='correosexpress'}</span>");

            (jQuery)('#respuestaWS').removeClass('d-none');

        } else if ((jQuery)('#cex_bultos').val() == 0 || (jQuery)('#cex_bultos').val() == null || (jQuery)('#cex_bultos').val() == '') {

            (jQuery)('#respuestaWS').html("<span class='alert alert-danger mt-3 rounded-2 d-block'>{l s='N&uacute;MERO DE BULTOS NO PERMITIDO' mod='correosexpress'}</span>");

            (jQuery)('#respuestaWS').removeClass('d-none');

        } else if ((jQuery)('#cex_referencia_envio').val() == '') {

            (jQuery)('#respuestaWS').html("<span class='alert alert-danger mt-3 rounded-2 d-block'>{l s='DEBE INTRODUCIR UNA REFERENCIA' mod='correosexpress'}</span>");

            (jQuery)('#respuestaWS').removeClass('d-none');

            (jQuery)('#cex_referencia_envio').addClass('is-invalid');

            (jQuery)('#grabar_envio').removeAttr('disabled');

            (jQuery)('#grabar_envio').removeClass('disabled');

        } else {

            if ((jQuery)('#cex_telefono_destinatario').val() !== '' && (jQuery)('#cex_telefono_destinatario').val() !== null) {

                telefono_destinatario = (jQuery)('#cex_telefono_destinatario').val();

            }

            if ((jQuery)('#cex_desdeh').val() < 10) {

                var desdeh = '0' + parseInt((jQuery)('#cex_desdeh').val());

            } else {

                var desdeh = parseInt((jQuery)('#cex_desdeh').val());

            }



            if ((jQuery)('#cex_desdem').val() < 10 || (jQuery)('#cex_desdem').val() == '00') {

                var desdem = '0' + parseInt((jQuery)('#cex_desdem').val());

            } else {

                var desdem = parseInt((jQuery)('#cex_desdem').val());

            }



            if ((jQuery)('#cex_hastah').val() < 10) {

                var hastah = '0' + parseInt((jQuery)('#cex_hastah').val());

            } else {

                var hastah = parseInt((jQuery)('#cex_hastah').val());

            }



            if ((jQuery)('#cex_hastam').val() < 10 || (jQuery)('#cex_hastam').val() == '00') {

                var hastam = '0' + parseInt((jQuery)('#cex_hastam').val());

            } else {

                var hastam = parseInt((jQuery)('#cex_hastam').val());

            }



            if (document.getElementById('cex_contrareembolso').checked) {

                var contrareembolso = (jQuery)('#cex_valor_contrareembolso').val();

            } else {

                var contrareembolso = 0;

            }



            if (document.getElementById('entrega_oficina').checked) {

                texto_oficina = (jQuery)("#span_text_producto").text();

                codigo_oficina = (jQuery)("#span_codigo_producto").text();

            } else {

                texto_oficina = '';

                codigo_oficina = '';

            }



            texto_producto = (jQuery)("#span_text_producto").text();

            codigo_producto = (jQuery)("#span_codigo_producto").text();



            var fecha = (jQuery)('#cex_fecha_entrega').val();

            var split_fecha = fecha.split('-');



            if (split_fecha[0].length != 4) {

                var split_fecha = fecha.split('/');

                var fecha = split_fecha[2] + '-' + split_fecha[1] + '-' + split_fecha[0]

            } else {

                var fecha = (jQuery)('#cex_fecha_entrega').val();

            }



            event.preventDefault();



            PNotify.prototype.options.styling = "bootstrap3";

            new PNotify({

                title: "{l s='Confirma la operación' mod='correosexpress'}",

                text: "{l s='¿Guardar datos de pedido?' mod='correosexpress'}",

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

            }).get().on('pnotify.confirm', function () {

                (jQuery)('#CEX-loading').removeClass("d-none");

                (jQuery).ajax({

                    type: "POST",

                    url: '{$baseUrl|escape:'javascript':'UTF-8'}',

                    data:

                        {

                            'action': 'cexFormPedido',

                            'id': '{$id_order|escape:'javascript':'UTF-8'}',

                            'token': '{$cex_token|escape:'javascript':'UTF-8'}',

                            'id_employee': '{$id_employee|escape:'javascript':'UTF-8'}',



                            'loadSender': (jQuery)('#cex_select_remitentes').val(),

                            'name_sender': (jQuery)('#cex_nombre_remitente').val(),

                            'contact_sender': (jQuery)('#cex_persona_contacto_rem').val(),

                            'address_sender': (jQuery)('#cex_direccion_recogida').val(),

                            'postcode_sender': (jQuery)('#cex_codigo_postal_rem').val(),

                            'city_sender': (jQuery)('#cex_poblacion').val(),

                            'country_sender': (jQuery)('#cex_select_paisrte :selected').text(),

                            'iso_code_remitente': (jQuery)('#cex_select_paisrte').val(),

                            'phone_sender': (jQuery)('#cex_telefono').val(),

                            'email_sender': (jQuery)('#cex_email_remitente').val(),

                            'grabar_recogida': (jQuery)('#grabar_recogida').prop('checked'),

                            'note_collect': (jQuery)('#cex_observaciones_recogida').val(),



                            'loadReceiver': (jQuery)('#es_devolucion').prop('checked'),

                            'name_receiver': (jQuery)('#cex_nombre_destinatario').val(),

                            'contact_receiver': (jQuery)('#cex_persona_contacto_dest').val(),

                            'address_receiver': (jQuery)('#cex_direccion').val(),

                            'postcode_receiver': (jQuery)('#cex_codigo_postal_dest').val(),

                            'city_receiver': (jQuery)('#cex_ciudad').val(),

                            'phone_receiver1': telefono_destinatario,

                            'phone_receiver2': telefono_destinatario2,

                            'email_receiver': (jQuery)('#cex_email_destinatario').val(),

                            'country_receiver': (jQuery)('#cex_select_paises :selected').text(),

                            'note_deliver': (jQuery)('#cex_observaciones_entrega').val(),

                            'id_codigo_cliente': (jQuery)('#cex_select_codigos_cliente').val(),

                            'codigo_cliente': (jQuery)('#cex_select_codigos_cliente :selected').text(),

                            'codigo_solicitante': 'P' + (jQuery)('#cex_select_codigos_cliente :selected').text(),

                            'datepicker': fecha,

                            'fromHH_sender': desdeh,

                            'fromMM_sender': desdem,

                            'toHH_sender': hastah,

                            'toMM_sender': hastam,

                            'ref_ship': (jQuery)('#cex_referencia_envio').val(),

                            'at_portugal': (jQuery)('#cex_at_portugal').val(),

                            'desc_ref_1': (jQuery)('#cex_descripcion1').val(),

                            'desc_ref_2': (jQuery)('#cex_descripcion2').val(),

                            'selCarrier': (jQuery)('#cex_select_modalidad_envio').val(),

                            'nombre_modalidad': (jQuery)('#cex_select_modalidad_envio :selected').text(),

                            'deliver_sat': (jQuery)('#cex_entrega_sabado').prop('checked'),

                            'iso_code': (jQuery)('#cex_select_paises').val(),

                            'entrega_oficina': (jQuery)('#entrega_oficina').prop('checked'),

                            'codigo_oficina': codigo_oficina,

                            'text_oficina': texto_oficina,

                            'entrega_producto': (jQuery)('#entrega_producto').prop('checked'),

                            'codigo_producto': codigo_producto,

                            'text_producto': texto_producto,

                            'payback_val': contrareembolso,

                            'insured_value': (jQuery)('#cex_valor_asegurado').val(),

                            'bultos': (jQuery)('#cex_bultos').val(),

                            'kilos': (jQuery)('#cex_kilos').val(),

                            'contrareembolso': (jQuery)('#cex_contrareembolso').prop('checked'),

                            'modificacionAutomatica': modificacionAutomatica,

                            'tipoEtiqueta': (jQuery)('#select_etiqueta :selected').val(),

                            'posicionEtiqueta': (jQuery)('#posicion_etiqueta :selected').val(),

                            'idiomaContexto': "{$lang_iso}",

                            'productoType': getProductType()

                        },

                    success: function (msg) {

                        pintarNotificacion(event, JSON.parse(msg));

                        (jQuery)('#CEX-loading').addClass("d-none");

                        location.href = '#grabar_envio';

                        (jQuery)('#grabar_envio').removeClass('d-none');

                        (jQuery)('#grabar_envio').removeAttr('disabled');

                        (jQuery)('#grabar_envio').removeClass('disabled');

                    },

                    error: function (msg) {

                        (jQuery)('#CEX-loading').addClass("d-none");

                        location.href = '#grabar_envio';

                        (jQuery)('#grabar_envio').removeClass('d-none');

                        (jQuery)('#grabar_envio').removeAttr('disabled');

                        (jQuery)('#grabar_envio').removeClass('disabled');

                    }

                });

            }).on('pnotify.cancel', function () {

                (jQuery)('#CEX-loading').addClass("d-none");

                (jQuery)('#grabar_envio').removeClass('d-none');

                (jQuery)('#grabar_envio').removeAttr('disabled');

                (jQuery)('#grabar_envio').removeClass('disabled');

            });

        }

    }



    /**

     * Retorna el tipo de producto segun el selector de producto

     *

     * @returns {null}

     */

    function getProductType() {

        var productSelected = parseInt((jQuery)('#select_modalidad_envio').attr('data-shipping')),

            type = null;



        switch (productSelected) {



            case CITYPAQ_IDBC:

                type = CITYPAQ;

                break;



            case DISASHOP_IDBC:

                type = DISASHOP

                break;



             case PTOCONV_IDBC:

                type = "Paq. Punto";

                break;    



           // case MONDIAL_IDBC:

            //    type = MONDIAL;

            //    break;



        }



        return type;

    }

    

    function pintarNotificacion(event, aux) {

        var recogida = '';

        var literal_recogida = "{l s='La petición de recogida se ha cursado con exito: ' mod='correosexpress'}";

        var envio = '';



        var literal_envio = "{l s='La petición de envio se ha cursado con exito: ' mod='correosexpress'}";

        var literalErrorDuplicado = "{l s='Error [PSDBE] al guardar el envio, referencia duplicada en la BD [SAVED]. Cambie la referencia y vuelva a intentarlo ' mod='correosexpress'}";

        var literalErrorSinRemitente = "{l s='Sin remitente por defecto configurado.' mod='correosexpress'}";

        var literalAvisoProductos = "{l s='Modificados productos configurados, se asigna y añade PAQ 24' mod='correosexpress'}";

        var literalAvisoTransportistas = "{l s='Modificada relacion transportista, se asigna PAQ 24' mod='correosexpress'}";

        if (aux.resultado == 0) {



            switch (aux.mensajeRetorno) {

                case "ErrorDuplicado":

                    envio += "<span class='alert alert-danger mt-3 rounded-2 d-block'>" + literalErrorDuplicado + "</span>";

                    break;

                case "ErrorSinRemitente":

                    envio += "<span class='alert alert-danger mt-3 rounded-2 d-block'>" + literalErrorSinRemitente + "</span>";

                    break;

                case "AvisoTransportistas":

                    envio += "<span class='alert alert-danger mt-3 rounded-2 d-block'>" + literalAvisoTransportistas + "</span>";

                    break;

                case "AvisoProductos":

                    envio += "<span class='alert alert-danger mt-3 rounded-2 d-block'>" + literalAvisoProductos + "</span>";

                    break;

                default:

                    envio += "<span class='alert alert-danger mt-3 rounded-2 d-block'>" + aux.mensajeRetorno + "</span>";

                    break;

            }

        } else {

            if (aux.codigoRetorno == 0 && aux.mensajeRetorno != "" && !IGNORE_SERVICES_SUCCESS_MESSAGE.includes(aux.mensajeRetorno)) {

                 envio += "<span class='alert alert-success mt-3 rounded-2 d-block'>" + literal_envio + aux.numShip + "</span>";

                    recogida += "<span class='alert alert-success mt-3 rounded-2 d-block'>" + literal_recogida + aux.numRecogida + "</span>";



                    if (aux.etiqueta) {

                        generarEtiquetaRest(aux.etiqueta);

                    } else {

                        generarEtiqueta(event);

                    }

            } else {

                if (IGNORE_SERVICES_SUCCESS_MESSAGE.includes(aux.mensajeRetorno) || aux.mensajeRetorno == "" || aux.mensajeRetorno == null ) {

                    envio += "<span class='alert alert-success mt-3 rounded-2 d-block'>" + literal_envio + aux.numShip + "</span>";

                    recogida += "<span class='alert alert-success mt-3 rounded-2 d-block'>" + literal_recogida + aux.numRecogida + "</span>";



                    if (aux.etiqueta) {

                        generarEtiquetaRest(aux.etiqueta);

                    } else {

                        generarEtiqueta(event);

                    }



                } else {

                    envio += "<span class='alert alert-danger mt-3 rounded-2 d-block'>" + aux.mensajeRetorno + "</span>";

                }

            }

        }

        (jQuery)('#respuestaWS').html(recogida + envio);

        (jQuery)('#respuestaWS').removeClass('d-none');

        inicio();

    }



    function mostrarBuscador(event) {

        event.preventDefault();

        (jQuery)('#buscador_ofi').removeClass('d-none');

        (jQuery)('html,body').animate({

            scrollTop: (jQuery)("#buscador_ofiContent").offset().top - 200

        }, 'slow');

    }



    function mostrarBuscadorServices(event) {

        event.preventDefault();

        $('#tab_disashop #tabla_oficinas').remove();

        (jQuery)('#buscador_prod').removeClass('d-none');

        (jQuery)('html,body').animate({

            scrollTop: (jQuery)("#buscador_prodContent").offset().top - 200

        }, 'slow');

    }



    function cerrarModal() {

        (jQuery)('#buscador_ofi').addClass("d-none");

        (jQuery)('#buscador_prod').addClass("d-none");

        (jQuery)('#contenedor_tab_oficinas').addClass('d-none');

    }



    function pintarManual() {

        var literal_manual = "{l s='Manual interactivo Grabación del pedido' mod='correosexpress'}";

        var literal_activar = "{l s='Activar / Desactivar' mod='correosexpress'}";

        var literal_interactivo = "{l s='Manual interactivo' mod='correosexpress'}";

        manual = '<div id="CEX" class="panel"><div id="ManualOrder" class="CEX-manual mb-3"> <fieldset class="rounded CEX-background-white border CEX-border-blue px-3"> <legend class="p-2 ml-2 CEX-background-blue CEX-text-white rounded-2 w-auto border-0 mb-3">'

            + literal_manual

            + '</legend> <div id="contenidoManual" class="form-group mb-3 w-auto d-flex"> <input id="toggleOrderIntroJS" type="checkbox" class="form-control mt-1 my-auto" onchange="checkIntroJS();"> <label for="toggleOrderIntroJS" class="m-0 my-auto mr-4 CEX-text-blue">'

            + literal_activar

            + '</label> <a id="manualInteractivoOrder" class="px-2 CEX-btn btn-large CEX-button-info my-auto d-none" href="javascript:onclick=introjsTourCompleto();">'

            + literal_interactivo

            + ' </a> </div> </fieldset> </div> </div>';

        (jQuery)('#CEX').before(manual);

    }



    function mostrarCodigoAt() {

        if ((jQuery)('#cex_select_paises').val() == "PT" || (jQuery)('#cex_select_paisrte').val() == "PT") {

            (jQuery)('#introjsAtPortugal').removeClass("d-none");

        } else {

            (jQuery)('#introjsAtPortugal').addClass("d-none");

        }

    }



    function cex_generar_etiquetas_reimpresion(numCollect) {



        if (numCollect == false) {

            numCollect = (jQuery)('#cex_referencia_envio').val();

        }



        (jQuery)('#CEX-loading').removeClass('d-none');

        (jQuery)('#erroresReimpresion').addClass('d-none');



        var referencia = [numCollect];

        var tipoEtiqueta = (jQuery)('#select_etiqueta_reimpresion').val();

        var posicion = (jQuery)("#posicion_etiqueta_reimpresion").val();



        (jQuery).ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: {

                'action': 'generarEtiquetasReimpresion',

                'numCollect': referencia,

                'tipoEtiqueta': tipoEtiqueta,

                'posicion': posicion,

                'tipoReimpresion': 2,

                'token': '{$cex_token|escape:'javascript':'UTF-8'}',

            },

            success: function (msg) {

                (jQuery)('#CEX-loading').addClass('d-none');

                msg = JSON.parse(msg);

                if (msg.etiquetas != false) {

                    msg.etiquetas.forEach(function (etiqueta) {

                        generarEtiquetaRest(etiqueta);

                    });

                } else {

                    pintarNotificacionError("{l s='Han habido errores durante la reimpresión' mod='correosexpress'}");

                    pintarErroresReimpresion(msg.errores);

                }



            },

            error: function (msg) {

                (jQuery)('#CEX-loading').addClass('d-none');

            }

        });

    }



    function generarEtiquetasReimpresion(event) {

        event.preventDefault();



        (jQuery)('#CEX-loading').removeClass('d-none');

        (jQuery)('#contenedor_errores_reimpresion').html('');

        (jQuery)('#contenedor_errores_reimpresion').addClass('d-none');

        var numCollect = obtenerNumCollects();

        if (numCollect.length == 0) {

            pintarNotificacionVacio();

            return;

        }

        var tipoEtiqueta = (jQuery)('#select_etiqueta_reimpresion').val();

        var posicionEtiqueta = (jQuery)("#posicion_etiqueta_reimpresion").val();



        (jQuery).ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: {

                'action': 'generarEtiquetasReimpresion',

                'numCollect': numCollect,

                'tipoEtiqueta': tipoEtiqueta,

                'posicion': posicionEtiqueta,

                'tipoReimpresion': 2,

                'token': '{$cex_token|escape:'javascript':'UTF-8'}',

            },

            success: function (msg) {

                (jQuery)('#CEX-loading').addClass('d-none');

                msg = JSON.parse(msg);

                if (msg.etiquetas != false) {

                    msg.etiquetas.forEach(function (etiqueta) {

                        generarEtiquetaRest(etiqueta);

                    });

                } else {

                    pintarNotificacionError("{l s='Han habido errores durante la reimpresión' mod='correosexpress'}");

                    pintarErroresReimpresion(msg.errores);

                }



            },

            error: function (msg) {

                (jQuery)('#CEX-loading').addClass('d-none');

            }

        });

    }



    function obtenerErroresEtiquetas(msgParseado) {

        let errores = [];

        let etiquetas = [];

        let result = {};

        msgParseado.forEach(function (item) {

            switch (item.codErr) {

                case 0:

                    if (item.listaEtiquetas != '' && item.listaEtiquetas != null) {

                        etiquetas.push(item.listaEtiquetas);

                    }

                    break;

                case 1:

                    errores.push(item.listaErrores);

                    break;

                default:

                    let listaErrores = [];

                    let lista = {};

                    lista.codError = item.codErr;

                    lista.desErr = item.desErr;

                    listaErrores.push(lista);

                    errores.push(listaErrores);

            }

        });

        result.errores = errores;

        result.etiquetas = etiquetas;

        return result;



    }



    function quitarRepetidos(numCollect) {

        var retorno = numCollect.filter(function (item, index, array) {

            return array.indexOf(item) === index;

        });

        return retorno;

    }



    function pintarNotificacionVacio() {

        (jQuery)('#CEX-loading').addClass('d-none');

        PNotify.prototype.options.styling = "bootstrap3";

        new PNotify({

            title: '{l s='Debe seleccionar al menos un envio de la lista' mod='correosexpress'}',

            type: 'error',

            stack: myStack

        });

    }



    function pintarErroresReimpresion(mensajeRetorno) {

        let alert = "<span class='alert alert-danger mt-3 rounded-2 d-block'>" + mensajeRetorno + "</span>";

        (jQuery)('#erroresReimpresion').html(alert);

        (jQuery)('#erroresReimpresion').removeClass('d-none');

    }



    function pintarNotificacionError(mensaje) {

        (jQuery)('#CEX-loading').addClass('d-none');

        PNotify.prototype.options.styling = "bootstrap3";

        new PNotify({

            title: 'Error',

            text: mensaje,

            type: 'error',

            stack: myStack

        });

    }





    function obtenerNumCollects() {

        var retorno = [];

        var checkboxes = (jQuery)("#tabla_historico input.marcarPedidos:checked");

        for (i = 0; i < checkboxes.length; i++) {

            retorno.push(checkboxes[i].value);

        }

        retorno = quitarRepetidos(retorno);

        return retorno;

    }



    window.onclick = function (event) {

        if (event.target == document.getElementById('buscador_ofi')) {

            (jQuery)('#buscador_ofi').addClass("d-none");

            (jQuery)('#grabar_envio').removeClass('d-none');

        }

    }

</script>

