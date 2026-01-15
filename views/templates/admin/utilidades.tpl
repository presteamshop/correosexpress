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


    <link href="../modules/correosexpress/views/css/bootstrap.min.css" rel="stylesheet">
    <link href="../modules/correosexpress/views/css/bootstrap-theme.css" rel="stylesheet">
    <link href="../modules/correosexpress/views/css/fontawesome.min.css" rel="stylesheet">
    <link href="../modules/correosexpress/views/css/pnotify.custom.min.css" rel="stylesheet">
    <link href="../modules/correosexpress/views/css/correosexpress.css" rel="stylesheet">
    <!-- Intro.js -->
    <link href="../modules/correosexpress/views/css/introjs.css" rel="stylesheet">
    <link href="../modules/correosexpress/views/css/introjs_modern_theme.css" rel="stylesheet">
    <!-- DataTables -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/v/dt/jszip-2.5.0/dt-1.12.1/af-2.4.0/b-2.2.3/b-colvis-2.2.3/b-html5-2.2.3/b-print-2.2.3/cr-1.5.6/date-1.1.2/fc-4.1.0/fh-3.2.4/kt-2.7.0/r-2.3.0/rg-1.2.0/rr-1.2.8/sc-2.0.7/sb-1.3.4/sp-2.0.2/sl-1.4.0/sr-1.1.1/datatables.min.css"/>
    <!-- DatePicker -->
    <link href="../modules/correosexpress/views/css/gijgo.min.css" rel="stylesheet">

    <script src="../modules/correosexpress/views/js/popper.min.js"></script>
    <script src="../modules/correosexpress/views/js/bootstrap.min.js"></script>
    <script src="../modules/correosexpress/views/js/pnotify.custom.min.js"></script>
    <!-- Intro.js -->
    <script type="text/javascript" src="../modules/correosexpress/views/js/intro.js"></script>
    <script type="text/javascript" src="../modules/correosexpress/views/js/introJS-utilidades.js"></script>
    <!-- DataTables -->
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.36/pdfmake.min.js"></script>
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.36/vfs_fonts.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/v/dt/jszip-2.5.0/dt-1.12.1/af-2.4.0/b-2.2.3/b-colvis-2.2.3/b-html5-2.2.3/b-print-2.2.3/cr-1.5.6/date-1.1.2/fc-4.1.0/fh-3.2.4/kt-2.7.0/r-2.3.0/rg-1.2.0/rr-1.2.8/sc-2.0.7/sb-1.3.4/sp-2.0.2/sl-1.4.0/sr-1.1.1/datatables.min.js"></script>
    <!-- DatePicker -->
    <script type="text/javascript" src="../modules/correosexpress/views/js/gijgo.min.js"></script>
    <script type="text/javascript" src="../modules/correosexpress/views/js/messages/messages.es-es.js"></script>

    <link href="https://unpkg.com/gijgo@1.9.14/css/gijgo.min.css" rel="stylesheet" type="text/css" />

    <div id="CEX">
        <div id="utilidades" class="CEX-container CEX-panel py-5 px-3 container pr-sm-5">
            <div class="row">
                <div class="col-12 col-md-12 col-lg-12">
                    <div class="row mb-1 d-flex align-items-center">
                        <!--Inicio Cabecera menu opciones-->
                        <div class="col-6 col-sm-6 my-auto">
                            <h2 class="CEX-text-blue">{l s='Utilidades' mod='correosexpress'}</h2>
                            <button id="ejecutarUpdateButton" class="d-none" name="ejecutarUpdateButton" onclick="ejecutarUpdate();">
                                {l s='Ejecutar actualizaciones' mod='correosexpress'}
                            </button>
                        </div>
                        <div class="col-6 col-sm-6 text-right my-auto">
                            <img class="img-fluid w-50" src="../modules/correosexpress/views/img/logo-correosexpress-nuevo.png">
                        </div>
                    </div>
                    <div class="row mb-5 d-flex align-items- center">
                        <div id="Manuales" class="col-12 col-sm-12 my-auto">
                            <div id="grabar_enviosManual" class="CEX-manual">
                                <fieldset class="rounded-2 CEX-background-white border CEX-border-blue px-3">
                                    <legend class="p-2 ml-2 CEX-background-blue CEX-text-white rounded-2 w-auto border-0 mb-3">
                                        {l s='Manual interactivo Grabación masiva' mod='correosexpress'}
                                    </legend>
                                    <div id="contenidoManual" class="form-group mb-3 w-auto d-flex">
                                        <input id="toggleGrabacionIntroJS" type="checkbox" class="form-control mt-1 my-auto" onchange="checkGrabacionIntroJS();">
                                        <label for="toggleGrabacionIntroJS" class="m-0 my-auto mr-5 CEX-text-blue">{l s='Activar / Desactivar' mod='correosexpress'}</label>
                                        <button id="manualInteractivoGrabacion" class="CEX-btn btn-large CEX-button-info my-auto d-none" href="javascript:void(0)" onclick="introjsTourGrabacion();">
                                            {l s='Manual interactivo' mod='correosexpress'}
                                        </button>
                                    </div>
                                </fieldset>
                            </div>
                            <div id="cex_generar_etiquetasManual" class="CEX-manual d-none">
                                <fieldset class="rounded-2 CEX-background-white border CEX-border-blue px-3">
                                    <legend class="p-2 ml-2 CEX-background-blue CEX-text-white rounded-2 w-auto border-0 mb-3">
                                    {l s='Manual interactivo Reimpresión' mod='correosexpress'}</legend>
                                    <div id="contenidoManual" class="form-group mb-3 w-auto d-flex">
                                        <input id="toggleReimpresionIntroJS" type="checkbox" onchange="checkReimpresionIntroJS();" class="form-control mt-1 my-auto">
                                        <label for="toggleReimpresionIntroJS" class="m-0 my-auto mr-5 CEX-text-blue">{l s='Activar / Desactivar' mod='correosexpress'}</label>
                                        <button id="manualInteractivoReimpresion" class="CEX-btn btn-large CEX-button-info my-auto d-none" href="javascript:void(0)" onclick="introjsTourReimpresion();">
                                            {l s='Manual interactivo' mod='correosexpress'}
                                        </button>
                                    </div>
                                </fieldset>
                            </div>
                            <div id="cex_generar_resumenManual" class="CEX-manual d-none">
                                <fieldset class="rounded-2 CEX-background-white border CEX-border-blue px-3">
                                    <legend class="p-2 ml-2 CEX-background-blue CEX-text-white rounded-2 w-auto border-0 mb-3">
                                    {l s='Manual interactivo Resumen pedidos' mod='correosexpress'}</legend>
                                    <div id="contenidoManual" class="form-group mb-3 w-auto d-flex">
                                        <input id="toggleResumenIntroJS" type="checkbox" onchange="checkResumenIntroJS();" class="form-control mt-1 my-auto">
                                        <label for="toggleResumenIntroJS" class="m-0 my-auto mr-5 CEX-text-blue">{l s='Activar / Desactivar' mod='correosexpress'}</label>
                                        <button id="manualInteractivoResumen" class="CEX-btn btn-large CEX-button-info my-auto d-none" href="javascript:void(0)" onclick="introjsTourResumen();">
                                            {l s='Manual interactivo' mod='correosexpress'}
                                        </button>
                                    </div>
                                </fieldset>
                            </div>
                        </div>
                        <!--Fin cabecera menu opciones-->
                    </div>
                    <div class="mt-5">
                        <ul id="CEX-tabs-menu" class="nav nav-tabs border-0" role="tablist">
                            <li id="introjsGrabacionMasiva" class="CEX-mi-nav-item">
                                <a class="nav-link active px-2 CEX-text-blue CEX-mi-border" data-toggle="tab" role="tab" href="#grabar_envios" onclick="activarManual('grabar_envios',1);" aria-controls="grabar_envios" aria-selected="true">
                                    {l s='Grabación masiva de pedidos' mod='correosexpress'}
                                </a>
                            </li>
                            <li id="introjsReimpresion" class="CEX-mi-nav-item">
                                <a class="nav-link px-2 CEX-text-blue CEX-mi-border" data-toggle="tab" role="tab" href="#cex_generar_etiquetas" onclick="activarManual('cex_generar_etiquetas',2);" aria-controls="cex_generar_etiquetas" aria-selected="false">
                                    {l s='Reimpresión de etiquetas' mod='correosexpress'}
                                </a>
                            </li>
                            <li id="introjsResumen" class="CEX-mi-nav-item">
                                <a class="nav-link px-2 CEX-text-blue CEX-mi-border" data-toggle="tab" role="tab" href="#cex_generar_resumen" onclick="activarManual('cex_generar_resumen',3);" aria-controls="cex_generar_resumen" aria-selected="false">
                                    {l s='Generación de resumen de pedidos' mod='correosexpress'}
                                </a>
                            </li>
                        </ul>
                    </div>

                    <div id="CEX-tab-content" class="tab-content border CEX-border-blue CEX-background-white p-md-3 rounded-md-top-left-0 rounded-2 d-block" role="tablist">
                        <div id="grabar_envios" class="tab-pane fade show active" role="tabpanel" aria-labelledby="tab-grabar_envios">
                            <div class="tab-header" role="tab" id="heading-grabar_envios">
                                <a data-toggle="collapse" href="#collapse-grabar_envios" aria-expanded="true" aria-controls="collapse-grabar_envios" onclick="activarManual('grabar_envios',1);">
                                    {l s='Grabación masiva de pedidos' mod='correosexpress'}
                                </a>
                            </div>
                            <div id="collapse-grabar_envios" class="collapse show" data-parent="#CEX-tab-content" role="tabpanel" aria-labelledby="heading-grabar_envios" eq="0">
                                <div class="b-body p-0 container-fluid pb-3">
                                    <div id="fila1" class="row m-0">
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12">
                                            <h2 class="text-center mb-5">
                                                    {l s='Buscador de Pedidos' mod='correosexpress'}
                                            </h2>
                                        </div>
                                        <div class="col-6 col-sm-6 offset-md-3 col-md-3 col-lg-3 form-group">
                                            <label for="fecha_desde">{l s='Desde:' mod='correosexpress'}</label>
                                            <input id="fecha_desde" class="form-control" data-date-format="DD-MM-YYYY">
                                        </div>
                                        <div class="col-6 col-sm-6 col-md-3 col-lg-3 form-group">
                                            <label for="fecha_hasta">{l s='Hasta:' mod='correosexpress'}</label>
                                            <input id="fecha_hasta" class="form-control" data-date-format="DD-MM-YYYY">
                                        </div>

                                        <div id="fila2" class="col-12 col-xs-12 col-md-12 col-lg-12 text-center form-group mt-5">
                                            <button class="CEX-btn CEX-button-yellow" onclick="obtenerPedidosBusqueda();">
                                                {l s='Buscar Envíos' mod='correosexpress'}
                                            </button>
                                        </div>
                                    </div>

                                    <div id="contenedor_respuesta_buscador_pedidos" class="row mx-0 mt-3 d-none">
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12">
                                            <div id="respuesta_buscador_pedidos" class=""></div>
                                        </div>
                                    </div>
                                    <div id="contenedor_etiquetas_grabacion" class="d-none">
                                        <div class="row">
                                            <div id="introjsSeleccionarTodos1" class="col-12 col-xs-12 col-md-3 col-lg-3 form-group text-left d-flex">
                                                <img src="../modules/correosexpress/views/img/arrow_ltr.png" />
                                                <input type="checkbox" name="todos" class="form-control mt-1 my-auto marcarTodos" data-parent="grabar_envios">
                                                <label class="my-auto" for="todos">{l s='Seleccionar todos' mod='correosexpress'}</label>
                                            </div>
                                            <div class="col-12 col-xs-12 col-md-9 col-lg-9 text-right">
                                                <p>
                                                    <small>
                                                        {l s='**Los pedidos que no se pueden seleccionar ya tienen número de envío, solo se podrán reimprimir las etiquetas. (Ya se encuentran grabados)' mod='correosexpress'}
                                                    </small>
                                                </p>
                                            </div>
                                        </div>
                                        <div class="row mb-3">
                                            <div id="introjsTipoEtiqueta" class="col-4 col-xs-4">
                                                <div class="input-group">
                                                    <div class="input-group-prepend">
                                                        <label for="select_tipo_etiqueta" class="input-group-text">
                                                            {l s='Tipo de etiqueta' mod='correosexpress'}
                                                        </label>
                                                    </div>
                                                    <select id="select_tipo_etiqueta" class="form-control rounded-left-0 rounded-right m-0" onchange="pintarSelectPosicion()">
                                                        <option value="1">{l s='Adhesiva' mod='correosexpress'}
                                                        </option>
                                                        <option value="2">{l s='Medio Folio' mod='correosexpress'}
                                                        </option>
                                                        <option value="3">{l s='Termica' mod='correosexpress'}
                                                        </option>
                                                    </select>
                                                </div>
                                            </div>
                                            <div id="introjsPosicionEtiqueta" class="col-4 col-xs-4">
                                                <div class="input-group">
                                                    <div class="input-group-prepend">
                                                        <label for="posicion_etiqueta_masiva" class="input-group-text">
                                                            {l s='Posición de la etiqueta' mod='correosexpress'}
                                                        </label>
                                                    </div>
                                                    <select id="posicion_etiqueta_masiva" class="form-control rounded-left-0 rounded-right m-0">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mt-5">
                                            <div  class="col-12 col-xs-12 col-sm-12 col-lg-12 form-group text-center">
                                                <button id="introjsGenerarGrabacionEnvio" class="CEX-btn CEX-button-success" onclick="generarNumerosEnvio(event);">
                                                    {l s='Generar Envíos' mod='correosexpress'}
                                                </button>
                                            </div>
                                        </div>
                                        <div id="contenedor_errores">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div id="cex_generar_etiquetas" class="tab-pane fade" role="tabpanel" aria-labelledby="tab-cex_generar_etiquetas">
                            <div class="tab-header" role="tab" id="heading-cex_generar_etiquetas">
                                <a class="collapsed" data-toggle="collapse" href="#collapse-cex_generar_etiquetas" aria-expanded="false" aria-controls="collapse-cex_generar_etiquetas" onclick="activarManual('cex_generar_etiquetas',2);">
                                    {l s='Reimpresión de etiquetas' mod='correosexpress'}
                                </a>
                            </div>
                            <div id="collapse-cex_generar_etiquetas" class="collapse" role="tabpanel" aria-labelledby="heading-cex_generar_etiquetas" data-parent="#CEX-tab-content" eq="1">
                                <div class="b-body container-fluid pb-3">
                                    <div class="row text-center m-0">
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12">
                                            <h2>{l s='Reimpresión de etiquetas' mod='correosexpress'}</h2>
                                        </div>
                                        <div id="fecha" class="col-12 col-xs-12 col-md-6 col-lg-6 offset-md-3 form-group">
                                            <label for="selector_fecha">{l s='Selecciona la fecha de la que quieres ver los pedidos' mod='correosexpress'}</label>
                                            <input id="selector_fecha" class="m-auto form-control" data-date-format="DD-MM-YYYY">
                                        </div>
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12 form-group">
                                            <button type="button" class="CEX-btn CEX-button-yellow" onclick="buscar_pedido(event);">{l s='Buscar' mod='correosexpress'}</button>
                                        </div>
                                    </div>
                                    <div id="contenedor_pedidos" class="row mx-0 mt-3 d-none">
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12">
                                            <!--todo nuevo-->
                                            <div id="contenedor_pedidos_reimpresion"></div>
                                        </div>
                                    </div>
                                    <div id="contenedor_etiquetas_reimpresion" class="mb-3 d-none">
                                        <div class="row reimpresion">
                                            <div id="introjsSeleccionarTodos2" class="col-12 col-xs-12 col-md-3 col-lg-3 form-group d-flex">
                                                <img src="../modules/correosexpress/views/img/arrow_ltr.png" />
                                                <input type="checkbox" name="todos" class="form-control my-auto marcarTodos" data-parent="cex_generar_etiquetas">
                                                <label for="todos" class="my-auto">{l s='Seleccionar todos' mod='correosexpress'}</label>
                                            </div>
                                            <div class="col-12 col-xs-12 col-md-9 col-lg-9 text-center">
                                                <p>
                                                    {l s='(*Los pedidos que no tengan la opción de reimprimir la etiqueta ya han pasado el periódo de validez de 7 días desde su grabación.)' mod='correosexpress'}
                                                </p>
                                            </div>
                                        </div>
                                        <div class="row mb-3">
                                            <div id="introjsTipoEtiqueta2" class="col-4 col-xs-4 col-md-4 col-lg-4 ">
                                                <div class="input-group">
                                                    <div class="input-group-prepend">
                                                        <label for="select_tipo_etiqueta2" class="input-group-text">
                                                            {l s='Tipo de etiqueta' mod='correosexpress'}
                                                        </label>
                                                    </div>
                                                    <select id="select_tipo_etiqueta2" class="form-control rounded-left-0 rounded-right m-0" onchange="pintarSelectPosicion2()">
                                                        <option value="1">{l s='Adhesiva' mod='correosexpress'}
                                                        </option>
                                                        <option value="2">{l s='Medio Folio' mod='correosexpress'}
                                                        </option>
                                                        <option value="3">{l s='Termica' mod='correosexpress'}
                                                        </option>
                                                    </select>
                                                </div>
                                            </div>
                                            <div id="introjsPosicionEtiqueta2" class="col-4 col-xs-4 col-md-4 col-lg-4">
                                                <div class="input-group">
                                                    <div class="input-group-prepend">
                                                        <label for="posicion_etiquetas" class="input-group-text">
                                                            {l s='Posición de la etiqueta' mod='correosexpress'}
                                                        </label>
                                                    </div>
                                                    <select id="posicion_etiquetas" class="form-control rounded-left-0 rounded-right m-0">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mt-5">
                                            <div class="col-12 col-xs-12 col-md-12 col-lg-12 form-group text-center">
                                                <button type="button" id="grabar_etiqueta" class="CEX-btn CEX-button-success" onclick="generarEtiquetasReimpresion(event);">
                                                    {l s='Imprimir Etiquetas' mod='correosexpress'}
                                                </button>
                                            </div>
                                        </div>
                                        <div id="contenedor_errores_reimpresion" class="d-none">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div id="cex_generar_resumen" class="tab-pane fade" role="tabpanel" aria-labelledby="tab-cex_generar_resumen">
                            <div class="tab-header" role="tab" id="heading-cex_generar_resumen">
                                <a class="collapsed" data-toggle="collapse" href="#collapse-cex_generar_resumen" aria-expanded="false" aria-controls="collapse-cex_generar_resumen" onclick="activarManual('cex_generar_resumen',3);">
                                    {l s='Generación de resumen de pedidos' mod='correosexpress'}
                                </a>
                            </div>
                            <div id="collapse-cex_generar_resumen" class="collapse" role="tabpanel" aria-labelledby="heading-cex_generar_resumen" data-parent="#CEX-tab-content" eq="2">
                                <div class="b-body container-fluid pb-3">
                                    <div class="row text-center m-0">
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12">
                                            <h2>{l s='Generación de resumen de pedidos' mod='correosexpress'}
                                            </h2>
                                        </div>
                                        <div class="col-12 col-xs-12 col-md-6 col-lg-6 offset-md-3 form-group text-center">
                                            <label for="introjsFechaResumen">{l s='Selecciona la fecha de la que quieres imprimir el resumen de pedidos' mod='correosexpress'}</label>
                                            <input id="introjsFechaResumen" class="form-control d-block m-auto">
                                        </div>
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12 form-group">
                                            <button type="button" class="CEX-btn CEX-button-yellow" onclick="buscar_resumen(event);">
                                                {l s='Buscar' mod='correosexpress'}
                                            </button>
                                        </div>
                                    </div>
                                    <div id="contenedor_resumen" class="row mx-0 mt-3 d-none">
                                        <div class="col-12 col-xs-12 col-md-12 col-lg-12">
                                            <div id="contenedor_resumen_pedidos"></div>
                                        </div>
                                    </div>
                                    <div id="opcionesResumen" class="row d-none mt-5">
                                        <div id="marcarResumen" class="col-6 col-xs-6 col-md-3 col-lg-3 form-group d-flex">
                                            <img src="../modules/correosexpress/views/img/arrow_ltr.png" />
                                            <input type="checkbox" class="form-control my-auto marcarTodosInforme" data-parent="cex_generar_resumen">
                                            <label class="my-auto" for="todos">{l s='Seleccionar todos' mod='correosexpress'}</label>
                                        </div>
                                        <div class="col-12 col-xs-12 col-md-9 col-lg-9 text-right">
                                            <p>
                                                <small>
                                                    {l s='(* La fecha seleccionada será la fecha para la que se grabaron los pedidos)' mod='correosexpress'}
                                                </small>
                                            </p>
                                        </div>
                                    </div>
                                    <div class="row mt-5">
                                        <div id="boton_resumen" class="col-12 col-xs-12 col-md-12 col-lg-12 form-group text-center">
                                            <button type="button" id="grabar_resumen" class="CEX-btn CEX-button-success d-none" onclick="imprimirResumen(event);">
                                                {l s='Imprimir Resumen' mod='correosexpress'}
                                            </button>
                                        </div>
                                    </div>
                                    <div id="contenedor_errores_resumen" class="d-none">
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div id="CEX-loading" class="modal d-none"></div>

        <a id="etiquetas" download="etiquetas.pdf" class="d-none" href=""></a>
    </div>

    <!-- PreventDefault a los button para que no hagan submit -->
    <script type="text/javascript">
    var idTablaGrab = "{l s='ID' mod='correosexpress'}";
    var refEnvioTablaGrab = "{l s='REFERENCIA' mod='correosexpress'}";
    var estadoTablaGrab = "{l s='ESTADO' mod='correosexpress'}";
    var clienteTablaGrab = "{l s='CLIENTE' mod='correosexpress'}";
    var fechaTablaGrab = "{l s='FECHA' mod='correosexpress'}";
    var numEnvioTablaGrab = "{l s='N. ENV&Iacute;O' mod='correosexpress'}";
    var codOficinaTablaGrab = "{l s='COD. OFICINA' mod='correosexpress'}";
    var productoSeleccionado = "{l s='PRODUCTO SELECCIONADO' mod='correosexpress'}";
    var productoCex = "{l s='PRODUCTO CEX' mod='correosexpress'}";
    var bultosTablaGrab = "{l s='BULTOS' mod='correosexpress'}";

    var introjsGrabacionMasiva =
    "{l s='Utilidad mediante la que grabaremos nuestros pedidos de forma masiva.' mod='correosexpress'}";
    var introjsBuscadorPedidos =
    "{l s='Desplegable con las tiendas disponibles, deberemos seleccionar la tienda sobre la que queremos trabajar.' mod='correosexpress'}";
    var fila1 =
    "{l s='Filtro mediante el que realizar la b&uacute;squeda de nuestros pedidos.' mod='correosexpress'}";
    var fila2 = "{l s='Detalle del resultado de la b&uacute;squeda de pedidos.' mod='correosexpress'}";
    var respuesta_buscador_pedidos =
    "{l s='Detalle del resultado de la b&uacute;squeda de pedidos.' mod='correosexpress'}";
    var introjsSeleccionarTodos1 =
    "{l s='Seleccionaremos todos los pedidos de la tabla.' mod='correosexpress'}";
    var introjsTipoEtiqueta =
    "{l s='Desplegable mediante el que seleccionaremos el tipo de etiqueta que queramos obtener.' mod='correosexpress'}";
    var introjsPosicionEtiqueta =
    "{l s='Desplegable con las posiciones posibles para el tipo de etiqueta seleccionado.' mod='correosexpress'}";
    var introjsGenerarGrabacionEnvio =
    "{l s='Bot&oacute;n para grabar todas las ordenes seleccionadas.' mod='correosexpress'}";

    var introjsReimpresion =
    "{l s='Utilidad mediante la que reimprimiremos cualquier etiqueta generada previamente.' mod='correosexpress'}";
    var fecha = "{l s='Fecha sobre la que realizaremos la b&uacute;squeda de pedidos.' mod='correosexpress'}";
    var contenedor_pedidos =
    "{l s='Detalle del resultado de la b&uacute;squeda de pedidos.' mod='correosexpress'}";
    var introjsSeleccionarTodos2 =
    "{l s='Seleccionaremos todos los pedidos de la tabla.' mod='correosexpress'}";
    var select_tipo_etiqueta =
    "{l s='Desplegable mediante el que seleccionaremos el tipo de etiqueta que queramos obtener.' mod='correosexpress'}";
    var posicion_etiquetas =
    "{l s='Desplegable con las posiciones posibles para el tipo de etiqueta seleccionado.' mod='correosexpress'}";
    var grabar_etiqueta =
    "{l s='Bot&oacute;n para imprimir todas las etiquetas seleccionadas.' mod='correosexpress'}";

    var introjsResumen =
    "{l s='Utilidad mediante la que imprimiremos el resumen de nuestros pedidos.' mod='correosexpress'}";
    var introjsFechaResumen =
    "{l s='Fecha sobre la que realizaremos la b&uacute;squeda de pedidos.' mod='correosexpress'}";
    var contenedor_resumen =
    "{l s='Detalle del resultado de la b&uacute;squeda de pedidos.' mod='correosexpress'}";
    var marcarResumen = "{l s='Seleccionaremos todos los pedidos de la tabla.' mod='correosexpress'}";
    var boton_resumen =
    "{l s='Bot&oacute;n para imprimir el resumen todas los pedidos seleccionados.' mod='correosexpress'}";

    var idTabla = "{l s='ID' mod='correosexpress'}";
    var refEnvioTabla = "{l s='REF ENV&Iacute;O' mod='correosexpress'}";
    var codEnvioTabla = "{l s='C&Oacute;DIGO ENV&Iacute;O' mod='correosexpress'}";
    var nomDestinatarioTabla = "{l s='NOMBRE DESTINATARIO' mod='correosexpress'}";
    var dirDestinatarioTabla = "{l s='DIRECCI&Oacute;N DESTINATARIO' mod='correosexpress'}";
    var fechaCreacionTabla = "{l s='FECHA CREACI&Oacute;N' mod='correosexpress'}";

    var erroresReimpresionCabecera = "{l s='Gestiona los errores de tu pedido' mod='correosexpress'}";
    var erroresReimpresionIdOrder = "{l s='ID ORDEN' mod='correosexpress'}";
    var erroresReimpresionMensaje = "{l s='MENSAJE' mod='correosexpress'}";
    var erroresReimpresionEnlace = "{l s='ENLACE' mod='correosexpress'}";

    var introJSErroresGrabacionTable = "{l s='Tabla de errores, tanto a nivel de petición como a nivel de etiqueta' mod='correosexpress'}";
    var introJSErroresGrabacionIdOrder = "{l s='Número de orden del pedido que ha provocado el error, si procede (000 en caso de error genérico)' mod='correosexpress'}";
    var introJSErroresGrabacionMensaje = "{l s='Descripción del error' mod='correosexpress'}";
    var introJSErroresGrabacionEnlace = "{l s='Enlace al pedido que ha provocado el error, si procede(ERROR GENERAL en caso de error genérico)' mod='correosexpress'}";

    var tablaGrabacion;

    (jQuery)(document).ready(function($) {
        cronCex();
        declareDatePicker();
        inicializar_utilidades(1);
        pintarSelectPosicion2();
        pintarSelectPosicion();
        var datefield = document.createElement("input");
        datefield.setAttribute("type", "date");
        (jQuery)("#selector_fecha").val(fechaHoy());
        (jQuery)("#fecha_desde").val(fechaHoy());
        (jQuery)("#fecha_hasta").val(fechaHoy());
        (jQuery)("#introjsFechaResumen").val(fechaHoy());
    });

    function declareDatePicker() {

            (jQuery)('#fecha_desde').datepicker({
                uiLibrary: 'bootstrap4',
                iconsLibrary: 'fontawesome',
                locale: 'es-es',
                weekStartDay: 1,
                format: 'dd/mm/yyyy',
                maxDate: function () {
                    return (jQuery)('#fecha_hasta').val();
                },
            });

            (jQuery)('#fecha_hasta').datepicker({
                uiLibrary: 'bootstrap4',
                iconsLibrary: 'fontawesome',
                locale: 'es-es',
                weekStartDay: 1,
                format: 'dd/mm/yyyy',
                minDate: function () {
                    return (jQuery)('#fecha_desde').val();
                }
            });

            (jQuery)('#selector_fecha').datepicker({
                uiLibrary: 'bootstrap4',
                iconsLibrary: 'fontawesome',
                locale: 'es-es',
                weekStartDay: 1,
                format: 'dd/mm/yyyy'
            });

            (jQuery)('#introjsFechaResumen').datepicker({
                uiLibrary: 'bootstrap4',
                iconsLibrary: 'fontawesome',
                locale: 'es-es',
                weekStartDay: 1,
                format: 'dd/mm/yyyy'
            });

    }

    function declareDataTables(dataTable, orden) {
        var table = (jQuery)('#' + dataTable).DataTable({
            dom: 'Bfrtlip',
            order: orden,            
            responsive: true,
            language: {
                "sProcessing": "{l s='Procesando...' mod='correosexpress'}",
                "sLengthMenu": "{l s='Mostrar _MENU_ registros' mod='correosexpress'}",
                "sZeroRecords": "{l s='No se encontraron resultados' mod='correosexpress'}",
                "sEmptyTable": "{l s='Ningún dato disponible en esta tabla' mod='correosexpress'}",
                "sInfo": "{l s='Mostrando registros del _START_ al _END_ de un total de _TOTAL_ registros' mod='correosexpress'}",
                "sInfoEmpty": "{l s='Mostrando registros del 0 al 0 de un total de 0 registros' mod='correosexpress'}",
                "sInfoFiltered": "{l s='(filtrado de un total de _MAX_ registros)' mod='correosexpress'}",
                "sInfoPostFix": "",
                "sSearch": "{l s='Buscar:' mod='correosexpress'}",
                "sUrl": "",
                "sInfoThousands": ",",
                "sLoadingRecords": "{l s='Cargando...' mod='correosexpress'}",
                "oPaginate": {
                    "sFirst": "{l s='Primero' mod='correosexpress'}",
                    "sLast": "{l s='Último' mod='correosexpress'}",
                    "sNext": "{l s='Siguiente' mod='correosexpress'}",
                    "sPrevious": "{l s='Anterior' mod='correosexpress'}"
                },
                "oAria": {
                    "sSortAscending": "{l s=': Activar para ordenar la columna de manera ascendente' mod='correosexpress'}",
                    "sSortDescending": "{l s=': Activar para ordenar la columna de manera descendente' mod='correosexpress'}"
                }
            },
            buttons: [{
                extend: 'colvis',
                text: "{l s='Mostrar/Ocultar columnas' mod='correosexpress'}",
            }]
        });
        (jQuery)('#' + dataTable + ' tfoot th').each(function(index, value) {
            var title = (jQuery)(this).text();
            (jQuery)(this).html('<button class="CEX-btn CEX-button-yellow w-100 activarBuscador" id="activarBuscador' + index + '"><i class="fa fa-search w-100"></i></button><input id="inputBuscador' + index + '" type="text" class="form-control w-100 d-none inputBuscador" />');
        });
        var data = table.buttons.exportData({
            columns: ':visible'
        });
        table.columns().every(function() {
            var that = this;
            (jQuery)('input', this.footer()).on('keyup change', function() {
                if (this.value != '') {
                    if (that.search() !== this.value) {
                        that.search(this.value).draw();
                    }
                } else {
                    (jQuery)(this).addClass('d-none');
                    (jQuery)(this).parent().find('.activarBuscador').removeClass('d-none');
                    that.search(this.value).draw();
                }
            });
        });
        (jQuery)('.activarBuscador').click(function(event) {
            event.stopPropagation();
            (jQuery)(this).addClass('d-none');
            (jQuery)(this).parent().find('.inputBuscador').removeClass('d-none');

        });
        (jQuery)('.inputBuscador').click(function(event) {
            event.stopPropagation();
        });

        (jQuery)('html').click(function(event) {
            if ((jQuery)('.activarBuscador').length > 0) {
                (jQuery)('.activarBuscador').each(function(index, value) {
                    var input = (jQuery)(this).parent().find('.inputBuscador');
                    if (input.val() == '') {
                        (jQuery)(this).parent().find('.activarBuscador').removeClass('d-none');
                        input.addClass('d-none');
                    }
                });
            }
        });
    }

    function declareDataTableGrabacionMasiva(dataTable, orden) {
        var table = (jQuery)('#' + dataTable).DataTable({
            dom: 'Bfrtlip',
            order: orden,
            responsive: true,
            language: {
                "sProcessing": "{l s='Procesando...' mod='correosexpress'}",
                "sLengthMenu": "{l s='Mostrar _MENU_ registros' mod='correosexpress'}",
                "sZeroRecords": "{l s='No se encontraron resultados' mod='correosexpress'}",
                "sEmptyTable": "{l s='Ningún dato disponible en esta tabla' mod='correosexpress'}",
                "sInfo": "{l s='Mostrando registros del _START_ al _END_ de un total de _TOTAL_ registros' mod='correosexpress'}",
                "sInfoEmpty": "{l s='Mostrando registros del 0 al 0 de un total de 0 registros' mod='correosexpress'}",
                "sInfoFiltered": "{l s='(filtrado de un total de _MAX_ registros)' mod='correosexpress'}",
                "sInfoPostFix": "",
                "sSearch": "{l s='Buscar:' mod='correosexpress'}",
                "sUrl": "",
                "sInfoThousands": ",",
                "sLoadingRecords": "{l s='Cargando...' mod='correosexpress'}",
                "oPaginate": {
                    "sFirst": "{l s='Primero' mod='correosexpress'}",
                    "sLast": "{l s='Último' mod='correosexpress'}",
                    "sNext": "{l s='Siguiente' mod='correosexpress'}",
                    "sPrevious": "{l s='Anterior' mod='correosexpress'}"
                },
                "oAria": {
                    "sSortAscending": "{l s=': Activar para ordenar la columna de manera ascendente' mod='correosexpress'}",
                    "sSortDescending": "{l s=': Activar para ordenar la columna de manera descendente' mod='correosexpress'}"
                }
            },
            buttons: [{
                extend: 'colvis',
                text: "{l s='Mostrar/Ocultar columnas' mod='correosexpress'}",
            }]
        });
        (jQuery)('#'+dataTable+' tfoot th').each( function (index,value) {
            var title = (jQuery)(this).text();
            if( index!= 10 && index!=11)
                (jQuery)(this).html( '<button class="CEX-btn CEX-button-yellow w-100 activarBuscador" id="activarBuscador'+index+'"><i class="fa fa-search w-100"></i></button><input id="inputBuscador'+index+'" type="text" class="form-control w-100 d-none inputBuscador" />' );
        });
        var data = table.buttons.exportData({
            columns: ':visible'
        });
        table.columns().every(function() {
            var that = this;
            (jQuery)('input', this.footer()).on('keyup change', function() {
                if (this.value != '') {
                    if (that.search() !== this.value) {
                        that.search(this.value).draw();
                    }
                } else {
                    (jQuery)(this).addClass('d-none');
                    (jQuery)(this).parent().find('.activarBuscador').removeClass('d-none');
                    that.search(this.value).draw();
                }
            });
        });
        (jQuery)('.activarBuscador').click(function(event) {
            event.stopPropagation();
            (jQuery)(this).addClass('d-none');
            (jQuery)(this).parent().find('.inputBuscador').removeClass('d-none');

        });
        (jQuery)('.inputBuscador').click(function(event) {
            event.stopPropagation();
        });

        (jQuery)('html').click(function(event) {
            if ((jQuery)('.activarBuscador').length > 0) {
                (jQuery)('.activarBuscador').each(function(index, value) {
                    var input = (jQuery)(this).parent().find('.inputBuscador');
                    if (input.val() == '') {
                        (jQuery)(this).parent().find('.activarBuscador').removeClass('d-none');
                        input.addClass('d-none');
                    }
                });
            }
        });
    }

    function fechaHoy() {
        var today = new Date();
        var ret = "";
        var dd = today.getDate();
        var mm = today.getMonth() + 1;
        var yyyy = today.getFullYear();

        if (dd < 10) {
            dd = '0' + dd
        }

        if (mm < 10) {
            mm = '0' + mm
        }

        ret = dd + '/' + mm + '/' + yyyy;
        return ret;
    }

    function inicializar_utilidades(id_shop) {
        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}',
            data: {
                'action'                    :'getInitUtilitiesForm',
                'id_shop'                   :id_shop,
                'id_language'               :{$id_language|escape:'javascript':'UTF-8'},
                'token'                     :'{$cex_token|escape:'javascript':'UTF-8'}',
            },
            success: function(msg) {
                pintarEstados(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
    }

    function buscar_pedido(event) {
        (jQuery)('#CEX-loading').removeClass('d-none');
        (jQuery)('#contenedor_errores_reimpresion').html('');
        (jQuery)('#contenedor_errores_reimpresion').addClass('d-none');
        event.preventDefault();
        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}',
            data: {
                'action'                    :'retornarRefenciasDia',
                'fecha'                     :formatFecha((jQuery)('#selector_fecha').val()),
                'id_language'               :{$id_language|escape:'javascript':'UTF-8'},
                'token'                     :'{$cex_token|escape:'javascript':'UTF-8'}',
            },
            success: function(msg) {
                pintarPedido(msg);
                (jQuery)('#contenedor_pedidos').removeClass('d-none');
                (jQuery)('#contenedor_pedidos_reimpresion').removeClass('d-none');
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
    }

    (jQuery)('.marcarTodos').on('click', function() {
        var valor = (jQuery)(this).prop('checked');
        var padre = (jQuery)(this).attr('data-parent');
        (jQuery)('#' + padre + ' table tr td input[type="checkbox"]').each(function() {
            if (!(jQuery)(this).prop('disabled'))
                (jQuery)(this).prop('checked', valor);
        });
    });

    (jQuery)('.marcarTodosInforme').on('click', function() {
        var valor = (jQuery)(this).prop('checked');
        var padre = (jQuery)(this).attr('data-parent');
        (jQuery)('#' + padre + ' table tr td input[type="checkbox"]').each(function() {
            if (!(jQuery)(this).prop('disabled'))
                (jQuery)(this).prop('checked', valor);
        });
    });
    

    function buscar_resumen(event) {
        event.preventDefault();
        (jQuery)('#contenedor_resumen_pedidos').html('');
        (jQuery)('#contenedor_resumen').addClass('d-none');
        (jQuery)('#CEX-loading').removeClass('d-none');
        var desde = formatFecha((jQuery)('#introjsFechaResumen').val());
        var hasta = formatFecha((jQuery)('#introjsFechaResumen').val());
        var id_shop = '';

        if ((jQuery)('#tiendas').val() != '' && (jQuery)('#tiendas').val() != null) {
            id_shop = (jQuery)('#tiendas').val();
        }else {
            id_shop = 1;
        }

        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}',
            data: {
                'action'                    : 'obtenerPedidosBusqueda',
                'desde'                     : desde,
                'hasta'                     : hasta,
                'resumen'                   : true,
                'id_language'               : {$id_language|escape:'javascript':'UTF-8'},
                'id_shop'                   : {$id_shop|escape:'javascript':'UTF-8'},
                'token'                     : '{$cex_token|escape:'javascript':'UTF-8'}'
            },
            success: function(msg) {                
                pintarResumen(msg);
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
    }

    function quitardia() {
        var fecha = (jQuery)('#fecha_desde').val();
        var date = new Date(fecha);

        date = date.setDate(date.getDate() - 1);

        var date_desde = new Date(date);
        var day = date_desde.getDate();

        if (day < 10) {
            day = "0" + date_desde.getDate();
        }
        var mes = date_desde.getMonth();
        var month = mes + 1;

        if (month < 10) {
            month = "0" + (mes + 1);
        }
        var fecha_desde = date_desde.getFullYear() + "-" + month + "-" + day;

        return fecha_desde;
    }

    function agregardia() {
        var fecha = (jQuery)('#fecha_hasta').val();
        var date = new Date(fecha);

        date = date.setDate(date.getDate() + 1);

        var date_hasta = new Date(date);
        var day = date_hasta.getDate();

        if (day < 10) {
            day = "0" + date_hasta.getDate();
        }
        var mes = date_hasta.getMonth();
        var month = mes + 1;

        if (month < 10) {
            month = "0" + (mes + 1);
        }
        var fecha_hasta = date_hasta.getFullYear() + "-" + month + "-" + day;

        return fecha_hasta;
    }

    function obtenerPedidosBusqueda(borrado = 0) {
        (jQuery)('#CEX-loading').removeClass('d-none');
        var desde = formatFecha((jQuery)('#fecha_desde').val());
        var hasta = formatFecha((jQuery)('#fecha_hasta').val());
        var id_shop = '';

        if ((jQuery)('#tiendas').val() != '' && (jQuery)('#tiendas').val() != null) {
            id_shop = (jQuery)('#tiendas').val();
        } else {
            id_shop = 1;
        }

        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}',
            data:
            {
                'action'                    :'obtenerPedidosBusqueda',
                'desde'                     :desde,
                'hasta'                     :hasta,
                'resumen'                   :false,
                'id_language'               :{$id_language|escape:'javascript':'UTF-8'},
                'id_shop'                   :{$id_shop|escape:'javascript':'UTF-8'},
                'token'                     :'{$cex_token|escape:'javascript':'UTF-8'}',

            },
            success: function(msg) {
                pintarSelectPosicion();
                (jQuery)('#respuesta_buscador_pedidos').removeClass('d-none');
                pintarPedidosBusqueda(msg, borrado);
                (jQuery)('#CEX-loading').addClass('d-none');
            },
            error: function(msg) {
                (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
    }

    function formatFecha(fecha) {
        var fechaArray = fecha.split('/');
        var nuevo_formato = fechaArray[2] + '-' + fechaArray[1] + '-' + fechaArray[0];
        return nuevo_formato;
    }

    function pintarPedidosBusqueda(resultado, borrado) {
        var pedidos = JSON.parse(resultado);
        var tabla = '';
        if (borrado == 0) {
            (jQuery)("#contenedor_errores").empty();
        }

        var cabecera = "<table id='grabacionMasiva' border=0 class='table w-100'>" +
        "<thead>" +
        "<tr>" +
        "<th>{l s='ID' mod='correosexpress'}</th>" +
        "<th>{l s='Referencia' mod='correosexpress'}</th>" +
        "<th>{l s='Transportista' mod='correosexpress'}</th>" +
        "<th>{l s='Estado' mod='correosexpress'}</th>" +
        "<th>{l s='Cliente' mod='correosexpress'}</th>" +
        "<th>{l s='Fecha Pedido'  mod='correosexpress'}</th>" +
        "<th>{l s='Fecha Grabacion'  mod='correosexpress'}</th>" +
        "<th>{l s='Número Envio'  mod='correosexpress'}</th>" +
        "<th>{l s='Oficina'  mod='correosexpress'}</th>" +
        "<th>{l s='Producto Seleccionado'  mod='correosexpress'}</th>" +
        "<th>{l s='Producto CEX'  mod='correosexpress'}</th>" +
        "<th>{l s='Bultos' mod='correosexpress'}</th>" +
        "<th>{l s='Tienda' mod='correosexpress'}</th>" +
        "</tr>" +
        "</thead><tbody>";
        var cierre = "</tbody>" +
        "<tfoot>" +
        "<tr>" +
        "<th>{l s='ID' mod='correosexpress'}</th>" +
        "<th>{l s='Referencia' mod='correosexpress'}</th>" +
        "<th>{l s='Transportista' mod='correosexpress'}</th>" +
        "<th>{l s='Estado' mod='correosexpress'}</th>" +
        "<th>{l s='Cliente' mod='correosexpress'}</th>" +
        "<th>{l s='Fecha Pedido'  mod='correosexpress'}</th>" +
        "<th>{l s='Fecha Grabacion'  mod='correosexpress'}</th>" +
        "<th>{l s='Número Envio'  mod='correosexpress'}</th>" +
        "<th>{l s='Oficina'  mod='correosexpress'}</th>" +
        "<th>{l s='Producto Seleccionado'  mod='correosexpress'}</th>" +
        "<th>{l s='Producto CEX'  mod='correosexpress'}</th>" +
        "<th>{l s='Bultos' mod='correosexpress'}</th>" +
        "<th>{l s='Tienda' mod='correosexpress'}</th>" +
        "</tr>" +
        "</tfoot>" +
        "</table>";
        var elementos = '';

        if (pedidos[0].remitenteDefecto == false) {
            var literal = "{l s='Debe configurar un remitente por defecto, ¿Desea configurarlo ahora?' mod='correosexpress'}";
            var linkConfig = "{$link->getAdminLink('AdminConfiguracion')}";

            var result = confirm(literal);
            if ( result ) {
                window.location.href = linkConfig;
            }
        }

        if (pedidos == null || pedidos[0].idOrden == '') {
            if (borrado == 0) {
                (jQuery)('#contenedor_etiquetas_grabacion').addClass('d-none');
            }
        } else {
            (jQuery)('#contenedor_etiquetas_grabacion').removeClass('d-none');
            pedidos.forEach(function(element) {
                var checkbox = '';

                if (!element.numeroEnvio) {
                    checkbox = "<input type='checkbox' id='" + element.idOrden + "'class='marcarPedidos form-control my-auto'  value='" + element.idOrden + "' title='{l s='Click para seleccionar' mod='correosexpress'}'>" + element.idOrden;
                } else {
                    checkbox = "<input type='checkbox' id='" + element.idOrden + "'class='marcarPedidos form-control my-auto'  value='" + element.idOrden + "'  title='{l s='Pedido GRABADO' mod='correosexpress'}' disabled>" + element.idOrden;
                }

                var precio = parseFloat(element.precio).toFixed(2);
                var oficina = (element.oficina != null) ? element.oficina : '';
                if (element.fechaGrabacion === null) {
                    element.fechaGrabacion = "";
                }
                elementos += "<tr>" +
                "<td>" + checkbox + "</td>" +
                "<td>" + element.numCollect + "</td>" +
                "<td>" + element.transportista + "</td>" +
                "<td>" + element.estado + "</td>" +
                "<td>" + element.cliente + "</td>" +
                "<td>" + element.fechaPedido + "</td>" +
                "<td>" + element.fechaGrabacion + "</td>" +
                "<td>" + element.numeroEnvio + "</td>" +
                "<td>" + oficina + "</td>" +
                "<td> "+ element.productoSeleccionado + "</td>" +
                "<td> "+ element.productoCex + "</td>" +
                "<td><input type='number' class='form-control' value='" + element.bultos + "'></td>" +
                "<td> "+ element.nameShopOrden + "</td>" +
                "</tr>";
            });
        }
        (jQuery)('#respuesta_buscador_pedidos').html(cabecera + elementos + cierre);
        (jQuery)('#contenedor_respuesta_buscador_pedidos').removeClass('d-none');
        $orden = new Array();
        $orden = [
        [6, 'asc'],
        [1, 'desc']
        ];
        declareDataTableGrabacionMasiva('grabacionMasiva', $orden);
    }

            function pintarSelectPosicion() {
                var option = "";
                if ((jQuery)("#select_tipo_etiqueta").val() == '1') {
                    (jQuery)("#introjsPosicionEtiqueta").removeClass('d-none');
                    option += "<option value='1'>1</option>" +
                    "<option value='2'>2</option>" +
                    "<option value='3'>3</option>";
                } else if ((jQuery)("#select_tipo_etiqueta").val() == '2') {
                    (jQuery)("#introjsPosicionEtiqueta").removeClass('d-none');
                    option += "<option value='1'>1</option>" +
                    "<option value='2'>2</option>";
                } else {
                    (jQuery)("#introjsPosicionEtiqueta").addClass('d-none');
                    option += "<option value='1' selected>1</option>";
                }
                (jQuery)("#posicion_etiqueta_masiva").html(option);

            }

            function pintarSelectPosicion2() {
                var option = "";
                if ((jQuery)("#select_tipo_etiqueta2").val() == '1') {
                    (jQuery)("#introjsPosicionEtiqueta2").removeClass('d-none');
                    option += "<option value='1'>1</option>" +
                    "<option value='2'>2</option>" +
                    "<option value='3'>3</option>";
                } else if ((jQuery)("#select_tipo_etiqueta2").val() == '2') {
                    (jQuery)("#introjsPosicionEtiqueta2").removeClass('d-none');
                    option += "<option value='1'>1</option>" +
                    "<option value='2'>2</option>";
                } else {
                    (jQuery)("#introjsPosicionEtiqueta2").addClass('d-none');
                    option += "<option value='1' selected>1</option>";
                }
                (jQuery)("#posicion_etiquetas").html(option);

            }            

            function generarEtiquetasReimpresion(event) {
                event.preventDefault();
                (jQuery)('#CEX-loading').removeClass('d-none');                
                (jQuery)('#contenedor_errores_reimpresion').html('');
                (jQuery)('#contenedor_errores_reimpresion').addClass('d-none'); 
                var numCollect = obtenerNumCollects('contenedor_pedidos');
                if (numCollect.length == 0) {
                    pintarNotificacionError("{l s='Debe seleccionar al menos un elemento de la lista ' mod='correosexpress'}");
                    return;
                }               
                (jQuery).ajax({
                    type: "POST",
                    url: '{$baseUrl|escape:'javascript':'UTF-8'}',
                    data: {
                        'action'                    :'generarEtiquetasReimpresion',
                        'numCollect'                : numCollect,
                        'tipoEtiqueta'              : (jQuery)('#select_tipo_etiqueta2').val(),
                        'posicion'                  : (jQuery)("#posicion_etiquetas").val(),                        
                        'tipoReimpresion'           : 0,
                        'token'                     :'{$cex_token|escape:'javascript':'UTF-8'}',

                    },
                    success: function(msg) {                       
                        (jQuery)('#CEX-loading').addClass('d-none');                        
                        msg = JSON.parse(msg);                         
                        msg.etiquetas.forEach(function (etiqueta) {
                            if (etiqueta != null){
                                descargarEtiqueta(etiqueta);
                            }                            
                        });
                        
                        if(msg.errores !== false) {
                            pintarNotificacionError("{l s='Han habido errores durante la reimpresión' mod='correosexpress'}");                                  
                            (jQuery)('#contenedor_errores_reimpresion').html(msg.errores);
                            (jQuery)('#contenedor_errores_reimpresion').removeClass('d-none');
                        }
                    },  
                    error: function(msg) {
                        (jQuery)('#CEX-loading').addClass('d-none');
                    }
                });
            }

            function pintarNotificacionError(mensaje){
                (jQuery)('#CEX-loading').addClass('d-none');
                PNotify.prototype.options.styling = "bootstrap3";
                    new PNotify({
                    title:'Error',
                    text: mensaje,
                    type: 'error',
                    stack: myStack
                });
            }

            function descargarEtiqueta(etiqueta){
                var date    = new Date();
                var nombre  = 'Etiqueta_' + date.getDate() + '_' + (date.getMonth()+1) + '_' +date.getFullYear() + '_'  +'.pdf';
                (jQuery)("#etiquetas").attr("download", nombre);
                (jQuery)("#etiquetas").attr("href", "data:application/pdf;base64," + etiqueta);
                (jQuery)("#etiquetas")[0].click(); 
            }

            function parsearGrabacionMasiva() {
                var respuesta = new Array();
                (jQuery)('#grabacionMasiva input.marcarPedidos:checked').each(function() {
                    var linea = getRow(this);
                    if(linea != null)
                        respuesta.push(linea);
                });
                comprobarNumBultos(respuesta);
                return respuesta;
            }

            function getRow(resp) {
                var row = (jQuery)(resp).parents('tr');
                var producto = row.find('td:eq(10) option:selected').val();
                var retorno = null;
                if( producto != 0){
                    retorno = {
                        'id'            : row.find('td:eq(0) input').val(),
                        'oficina'       : row.find('td:eq(8)').text(),
                        'productosCex'  : row.find('td:eq(10) option:selected').val(),
                        'bultos'        : row.find('td:eq(11) input').val()
                    };
                }

                return retorno;
            }

            function comprobarNumBultos(ordenes) {
                ordenes.find(function(e) {
                    if (!(e.bultos >= 1)) {
                        alert("{l s='No se ha indicado el numero de bultos de la orden ' mod='correosexpress'}" + e.id);
                        (jQuery)('#CEX-loading').addClass('d-none');
                        throw new Error("{l s='se ha encontrado un error en los datos' mod='correosexpress'}");
                    }
                });
            }

            function generarNumerosEnvio(event) {
                event.preventDefault();
                (jQuery)('#CEX-loading').removeClass('d-none');               
                (jQuery)('#contenedor_errores').html('');
                (jQuery)('#contenedor_errores').addClass('d-none');
                var ordenes = parsearGrabacionMasiva();

                if (ordenes.length == 0) {
                    pintarNotificacionError("{l s='Debe seleccionar al menos un elemento de la lista ' mod='correosexpress'}");
                    return;
                }

                (jQuery).ajax({
                    type: "POST",
                    url: '{$baseUrl|escape:'javascript':'UTF-8'}',
                    data:
                    {
                        'action'                    :'cexFormPedidos',
                        'ordenes'                   : ordenes,
                        'id_language'               :{$id_language|escape:'javascript':'UTF-8'},
                        'token'                     :'{$cex_token|escape:'javascript':'UTF-8'}',
                        'id_employee'               :'{$id_employee|escape:'javascript':'UTF-8'}',
                        'tipoEtiqueta'              : (jQuery)('#select_tipo_etiqueta').val(),
                        'posicion'                  : (jQuery)("#posicion_etiqueta_masiva").val(),
                        'idiomaContexto'            :"{$lang_iso}"
                    },
                    success: function(msg) {                       
                        (jQuery)('#CEX-loading').addClass('d-none');  
                        msg= JSON.parse(msg); 
                        if(msg.etiquetas != false){
                            msg.etiquetas.forEach(function(etiqueta){                            
                                descargarEtiqueta(etiqueta)             
                            }); 
                        }
                        if(msg.errores != false){
                            pintarNotificacionError("{l s='Han habido errores durante la reimpresión' mod='correosexpress'}");
                            (jQuery)('#contenedor_errores').html(msg.errores);
                            (jQuery)('#contenedor_errores').removeClass('d-none');
                        }

                        if(msg.errores == false){
                            obtenerPedidosBusqueda(event,0);
                        } 
                    },
                    error: function(msg) {
                        (jQuery)('#CEX-loading').addClass('d-none');
                    }
                });
            }

            function obtenerErroresEtiquetas(msgParseado){
                let errores     = [];
                let etiquetas   = [];
                let result      = new Object();
                msgParseado.forEach(function(item){
                    switch (item.codErr){
                        case 0:
                            if(item.listaEtiquetas != '' && item.listaEtiquetas != null ){
                                etiquetas.push(item.listaEtiquetas);                                   
                            }
                        break; 
                        case 1:
                            errores.push(item.listaErrores);
                        break;
                        default:
                            let listaErrores    = [];
                            let lista           = new Object();
                            lista.codError      = item.codErr;
                            lista.desErr        = item.desErr;
                            lista.idOrder       = '000';
                            listaErrores.push(lista);
                            errores.push(listaErrores);
                    }
                });
                result.errores = errores;
                result.etiquetas= etiquetas;
                return result;
            }

            function obtenerNumCollects(contenedor) {
                var retorno = new Array();
                var checkboxes = (jQuery)("#"+contenedor+" input.marcarEtiquetas:checked");

                for (i = 0; i < checkboxes.length; i++) {
                    retorno.push(checkboxes[i].value);
                }

                return retorno;
            }

            function pintarEstados(retorno) {
                var retorno = JSON.parse(retorno);
                (jQuery)('#CEX-loading').removeClass('d-none');

                if (retorno.selectEstados != 'undefined' && retorno.selectEstados != null)
                    (jQuery)('#estados').html(retorno.selectEstados);

                if (retorno.selectTransportistas != 'undefined' && retorno.selectTransportistas != null) {
                    var datos = retorno.selectTransportistas;
                    var option = '';
                    for (i = 0; i < datos.length; i++) {
                        option = "<option value='" + datos[i].id_bc + "'>" + datos[i].nombre + "</option>";
                        (jQuery)('#transportistas').append(option);
                    }
                }

                if (retorno.tiendas != 'undefined' && retorno.tiendas != null && (jQuery)('#tiendas').val() == null && retorno.multitienda == true) {
                    var datos = retorno.tiendas;
                    var option = '';
                    for (i = 0; i < datos.length; i++) {
                        option += "<option value='" + datos[i].id_shop + "'>" + datos[i].name + "</option>";
                        (jQuery)('#tiendas').html(option);
                    }
                }
                if (retorno.multitienda == 'true' || retorno.multitienda == true) {
                    (jQuery)('#introjsBuscadorPedidos').removeClass('d-none');
                }


                if (retorno.etiquetaDefecto != 'undefined' && retorno.etiquetaDefecto != null) {
                    (jQuery)('#select_tipo_etiqueta').val(retorno.etiquetaDefecto);
                    pintarSelectPosicion();
                }

                if (retorno.etiquetaDefecto != 'undefined' && retorno.etiquetaDefecto != null) {
                    (jQuery)('#select_tipo_etiqueta2').val(retorno.etiquetaDefecto);
                    pintarSelectPosicion2();
                }
            }

            function mostrarGrabacioMasiva() {
                if ((jQuery)('#tiendas').val() != '') {
                    var id_shop = (jQuery)('#tiendas').val();
                    inicializar_utilidades(id_shop);
                    (jQuery)('#fila2').removeClass('d-none');
                } else {
                    (jQuery)('#fila2').addClass('d-none');
                }
            }

            function datediff(fec_pedido) {
                var fec_actual = new Date();
                fec_pedido = Date.parse(fec_pedido);

                return Math.round((fec_actual - fec_pedido) / (1000 * 60 * 60 * 24));
            }

            function pintarPedido(msg) {
                (jQuery)('#CEX-loading').removeClass('d-none');
                var pedidos = JSON.parse(msg);
                var cabecera = "<div class='col-12'><table id='reimpresionMasiva' border=0 class='table w-100'>" +
                "<thead>" +
                "<tr>" +
                "<th>{l s='ID' mod='correosexpress'}</th>" +
                "<th>{l s='Ref. Envio' mod='correosexpress'}</th>" +
                "<th>{l s='Código Envio' mod='correosexpress'}</th>" +
                "<th>{l s='Nombre Destinatario' mod='correosexpress'}</th>" +
                "<th>{l s='Dirección Destinatario' mod='correosexpress'}</th>" +
                "<th>{l s='Fecha Grabación' mod='correosexpress'}</th>" +
                "<th>{l s='Tienda' mod='correosexpress'}</th>" +
                "</tr>" +
                "</thead><tbody>";
                var cierre = "</tbody>" +
                "<tfoot>" +
                "<tr>" +
                "<th>{l s='ID'    mod='correosexpress'}</th>" +
                "<th>{l s='Ref. Envio' mod='correosexpress'}</th>" +
                "<th>{l s='Código Envio' mod='correosexpress'}</th>" +
                "<th>{l s='Nombre Destinatario' mod='correosexpress'}</th>" +
                "<th>{l s='Dirección Destinatario' mod='correosexpress'}</th>" +
                "<th>{l s='Fecha Grabación' mod='correosexpress'}</th>" +
                "<th>{l s='Tienda' mod='correosexpress'}</th>" +
                "</tr>" +
                "</tfoot>" +
                "</table></div>";

                var elementos = '';

                if (pedidos == null || pedidos == '') {
                    (jQuery)('#contenedor_etiquetas_reimpresion').addClass('d-none');
                    (jQuery)('#contenedor_pedidos').addClass('d-none');

                } else {
                    (jQuery)('#contenedor_etiquetas_reimpresion').removeClass('d-none');
                    pedidos.forEach(function(element) {

                        if (datediff(element.fechaPedido) >= 7) {
                            var checkbox = "<input type='checkbox' id='" + element.idOrden + "' value='" + element.numCollect + "' disabled>" + element.idOrden;
                        } else {
                            var checkbox = "<input type='checkbox' id='" + element.idOrden + "' class='marcarEtiquetas' value='" + element.numCollect + "'>" + element.idOrden;
                        }

                        elementos += "<tr>" +
                        "<td>" + checkbox + "</td>" +
                        "<td>" + element.numCollect + "</td>" +
                        "<td>" + element.numShip + "</td>" +
                        "<td>" + element.NombreDestinatario + "</td>" +
                        "<td>" + element.direccionDestino + "</td>" +
                        "<td>" + element.fechaGrabacion + "</td>" +
                        "<td>" + element.nameShopOrden + "</td>" +
                        "</tr>";
                    });
                }
                    (jQuery)('#contenedor_pedidos_reimpresion').html(cabecera + elementos + cierre);
                    (jQuery)('#contenedor_pedidos').removeClass('d-none');
                    pintarSelectPosicion2();
                    $orden = new Array();
                    $orden = [
                    [1, 'asc'],
                    [0, 'desc']
                    ];
                    declareDataTables('reimpresionMasiva', $orden);

            }

            function pintarResumen(msg) {
                (jQuery)('#CEX-loading').removeClass('d-none');
                var pedidos = JSON.parse(msg);
                var cabecera = "<table id='resumenPedidos' border=0 class='table w-100'>" +
                "<thead>" +
                    "<tr>" +
                        "<th>{l s='ID' mod='correosexpress'}</th>" +
                        "<th>{l s='Referencia' mod='correosexpress'}</th>" +
                        "<th>{l s='Transportista' mod='correosexpress'}</th>" +
                        "<th>{l s='Estado' mod='correosexpress'}</th>" +
                        "<th>{l s='Cliente' mod='correosexpress'}</th>" +
                        "<th>{l s='Fecha Pedido'  mod='correosexpress'}</th>" +
                        "<th>{l s='Fecha Grabacion'  mod='correosexpress'}</th>" +
                        "<th>{l s='Número Envio'  mod='correosexpress'}</th>" +
                        "<th>{l s='Oficina'  mod='correosexpress'}</th>" +
                        "<th>{l s='Producto Seleccionado'  mod='correosexpress'}</th>" +
                        "<th>{l s='Producto CEX'  mod='correosexpress'}</th>" +
                        "<th>{l s='Bultos' mod='correosexpress'}</th>" +
                        "<th>{l s='Tienda' mod='correosexpress'}</th>" +
                    "</tr>" +
                "</thead><tbody>";
                var cierre = "</tbody>" +
                "<tfoot>" +
                    "<tr>" +
                        "<th>{l s='ID' mod='correosexpress'}</th>" +
                        "<th>{l s='Referencia' mod='correosexpress'}</th>" +
                        "<th>{l s='Transportista' mod='correosexpress'}</th>" +
                        "<th>{l s='Estado' mod='correosexpress'}</th>" +
                        "<th>{l s='Cliente' mod='correosexpress'}</th>" +
                        "<th>{l s='Fecha Pedido'  mod='correosexpress'}</th>" +
                        "<th>{l s='Fecha Grabacion'  mod='correosexpress'}</th>" +
                        "<th>{l s='Número Envio'  mod='correosexpress'}</th>" +
                        "<th>{l s='Oficina'  mod='correosexpress'}</th>" +
                        "<th>{l s='Producto Seleccionado'  mod='correosexpress'}</th>" +
                        "<th>{l s='Producto CEX'  mod='correosexpress'}</th>" +
                        "<th>{l s='Bultos' mod='correosexpress'}</th>" +
                        "<th>{l s='Tienda' mod='correosexpress'}</th>" +
                    "</tr>" +
                "</tfoot>" +
                "</table>";
                var elementos = '';

                if (pedidos == null || pedidos == '') {
                    (jQuery)('#opcionesResumen').addClass('d-none');
                } else {
                    (jQuery)('#opcionesResumen').removeClass('d-none');
                    pedidos.forEach(function(element) {

                        var oficina = (element.oficina != null) ? element.oficina : '';
                        if (element.fechaGrabacion === null) {
                            element.fechaGrabacion = "";
                        }

                        var checkbox = "<input type='checkbox' id='" + element.idOrden + "' class='marcarEtiquetas' value='" + element.numCollect + "'>" + element.idOrden;

                        if(element.idOrden == ''){
                            (jQuery)('#CEX-loading').addClass('d-none');
                            elementos +="<tr><td colspan='6' style='text-align:center;'><b>{l s='No hay resultados para la busqueda' mod='correosexpress'}</b></td>"+"</tr>";
                        }else{
                            elementos += "<tr>" +
                            "<td>" + checkbox + "</td>" +
                            "<td>" + element.numCollect + "</td>" +
                            "<td>" + element.transportista + "</td>" +
                            "<td>" + element.estado + "</td>" +
                            "<td>" + element.cliente + "</td>" +
                            "<td>" + element.fechaPedido + "</td>" +
                            "<td>" + element.fechaGrabacion + "</td>" +
                            "<td>" + element.numeroEnvio + "</td>" +
                            "<td>" + oficina + "</td>" +
                            "<td> "+ element.productoSeleccionado + "</td>" +
                            "<td> "+ element.productoCex + "</td>" +
                            "<td> "+ element.bultos + "</td>" +
                            "<td> "+ element.nameShopOrden + "</td>" +
                            "</tr>";
                        }                        
                    });
                }
                (jQuery)('#contenedor_resumen_pedidos').html(cabecera + elementos + cierre);
                (jQuery)('#contenedor_resumen').removeClass('d-none');
                (jQuery)('#grabar_resumen').removeClass('d-none');
                (jQuery)("#contenedor_resumen").removeClass('d-none');
                (jQuery)("#opcionesResumen").removeClass('d-none');
                (jQuery)("#boton_resumen").removeClass('d-none');

                $orden = new Array();
                $orden = [
                [1, 'asc'],
                [0, 'desc']
                ];
                declareDataTables('resumenPedidos', $orden);
            }



    function imprimirResumen(event){
        event.preventDefault();
        (jQuery)('#contenedor_errores_resumen').html('');
        (jQuery)('#contenedor_errores_resumen').addClass('d-none');
        var retorno = new Array();
        var numCollect = obtenerNumCollects('contenedor_resumen');
         if (numCollect.length == 0) {
            pintarNotificacionError("{l s='Debe seleccionar al menos un elemento de la lista ' mod='correosexpress'}");
            return;
        } 
        (jQuery)('#CEX-loading').removeClass('d-none');

        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}', 
            data:
                {
                'action'                    :'generarResumen',
                'token'                     :'{$cex_token|escape:'javascript':'UTF-8'}',
                'fecha'                     : formatFecha((jQuery)('#introjsFechaResumen').val()),
                'numCollect'                : numCollect
                },
            success: function(msg){
            (jQuery)('#CEX-loading').addClass('d-none');
                msg = JSON.parse(msg); 
                msg.reports.forEach(function (report) {
                    if (report != false){
                        descargarResumen(report);
                    }                            
                });

                if(msg.errors !== false) {
                    pintarNotificacionError("{l s='Han habido errores durante la reimpresión' mod='correosexpress'}");                                  
                    (jQuery)('#contenedor_errores_resumen').html(msg.errors);
                    (jQuery)('#contenedor_errores_resumen').removeClass('d-none');
                }
            },
            error: function(msg){
            (jQuery)('#CEX-loading').addClass('d-none');
            }
        });
    }



function descargarResumen(resumen){
    var date    = new Date();
    var nombre  = 'Resumen_' + date.getDate() + '_' + (date.getMonth()+1) + '_' +date.getFullYear() + '_'  +'.pdf';
    (jQuery)("#etiquetas").attr("download", nombre);
    (jQuery)("#etiquetas").attr("href", "data:application/pdf;base64," + resumen);
    (jQuery)("#etiquetas")[0].click(); 
}


    function activarManual(manual, check) {
        manual += 'Manual';
        (jQuery)('.CEX-manual').addClass('d-none');
        (jQuery)('#' + manual).removeClass('d-none');
        toggleResumenIntroJS
        switch (check) {
            case 1:
            (jQuery)('#toggleGrabacionIntroJS').prop('checked', false);
            checkGrabacionIntroJS();
            break;
            case 2:
            (jQuery)('#toggleReimpresionIntroJS').prop('checked', false);
            checkReimpresionIntroJS();
            break;
            case 3:
            (jQuery)('#toggleResumenIntroJS').prop('checked', false);
            checkResumenIntroJS();
            break;
        }
    }

    function cronCex(){
       (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}', 
            data:
                {
                'action'    :'comprobarCron',
                'token'     :'{$cex_token|escape:'javascript':'UTF-8'}',
                },
            success: function(msg){
            console.log(msg);
            },
            error: function(msg){
            console.log(msg);
            }
        });
    }

        var myStack = {literal} {"dir1":"down", "dir2":"right", "push":"top"} {/literal};
        </script>
