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



<link rel="stylesheet" type="text/css" href="{$baseWeb|escape:'javascript':'UTF-8'}modules/correosexpress/views/css/bootstrap.min.css"  >

<link rel="stylesheet" type="text/css" href="{$baseWeb|escape:'javascript':'UTF-8'}modules/correosexpress/views/css/bootstrap-theme.css" >

<link rel="stylesheet" type="text/css" href="{$baseWeb|escape:'javascript':'UTF-8'}modules/correosexpress/views/css/fontawesome.min.css" >

<link rel="stylesheet" type="text/css" href="{$baseWeb|escape:'javascript':'UTF-8'}modules/correosexpress/views/css/correosexpress.css"  >



<div id="CEX">

    <div id="CEX-loading" class="cexmodal d-none"></div>

    <div id="card_buscador" class="modal CEX-background-white d-none pt-3">

        <div id='buscador_productoCabecera' class='d-none mb-2 w-50 mx-auto mt-5'>

            <h3 class='my-auto CEX-text-blue w-75 d-inline-block'>

                <strong>{l s='Buscador' mod='correosexpress'}</strong>

            </h3>

            <img src='{$baseWeb}modules/correosexpress/views/img/logo-correosexpress-nuevo.png'

                 class='img-fluid w-25 d-inline-block'>

        </div>

        <div id='buscador_productos'

             class='container CEX-card-front CEX-fit-content CEX-text-blue p-0 d-none CEX-mi-border'>

            <div class='cexmodal-content my-auto mx-auto w-100'>

                <span class='cexclose d-inline-block'>&times;</span>

                <div class='row d-flex mb'>

                    <div class='col-12 col-md-6 col-lg-6 form-group d-inline-block w-50 pr-3'>

                        <label for='codigo_postal_producto' class='d-block text-left CEX-text-blue'>

                            {l s='CP' mod='correosexpress'}

                        </label>

                        <input type='number' class='form-control d-block rounded w-75' name='codigo_postal_producto'

                               id='codigo_postal_producto'>

                    </div>

                </div>

                <div class='row'>

                    <div class='col-6 col-md-6 col-lg-6'>

                        <button class='CEX-btn CEX-button-yellow' disabled name='buscar_producto' id='buscar_producto'>

                            {l s='Buscar' mod='correosexpress'}

                        </button>

                    </div>

                    <div class='col-6 col-md-6 col-lg-6'>

                        <span id='spanModalProducto'

                              class='CEX-text-blue'><?php esc_html_e('*Introduzca un dato para buscar por favor', 'cex_pluggin');?>

                             {l s='*Introduzca un dato para buscar por favor' mod='correosexpress'}

                        </span>

                    </div>

                </div>

                <div id="tab_oficinas" class="d-none mt-3">

                    <div class='table-responsive CEX-text-blue' style="height: 250px"></div>

                </div>

        <div id="buscador_srvDelivery" class="cexmodal d-none">

        <div id="Horario_consPudos" class="cexmodal-content CEX-background-bluelight2 CEX-text-blue rounded">

        <span class="cexclose" style="color:black;" onclick="cerrarModal();">&times;</span>

        <div id="horarios" style="color:black;"></div>

        <div class="cexmodal-content my-auto mx-auto w-50">

        <div id="Horario_consPudos89" class="CEX-card-front CEX-text-white p-0 d-none CEX-mi-border">

        <div class="cexmodal-content my-auto mx-auto w-50">

        </div>

        </div>

            </div>

        </div>

    </div>

</div>



<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>



<script type="text/javascript">



    var EOF = 'Entrega en Oficina';

    var CITYPAQ = 'CityPaq';

    var MONDIAL = 'Mondial';

    var DISASHOP = 'Disashop';



    $(document).ready(function () {

      //recuperarentregaoficina();



      ProductCart();



    });



    function recuperarentregaoficina() {

        $('#CEX-loading').removeClass("d-none");



        $.ajax({

            type: 'POST',

            async: false,

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: {

                'action': 'sacarProductoCheckOut',

                'id_shop': '{$id_shop|escape:'javascript':'UTF-8'}',

                'id_shop_group': '{$id_shop_group|escape:'javascript':'UTF-8'}',

                'cart': '{$id_cart|escape:'javascript':'UTF-8'}',

                'token': '{$cex_token_user|escape:'javascript':'UTF-8'}',

            },

            success: function (response) {

                var transportistas = JSON.parse(response);



                assignProductForEachRadioButton(transportistas);



                $('#CEX-loading').addClass("d-none");



                $('html').on('change', '#js-delivery input[type="radio"]', function () {

                    writeButton();

                });



                setTimeout(function () {

                    writeButton();

                }, 1000);



                $('input[name^="delivery_option"]').on('change', function () {

                    var prod = $(this).attr('producto');



                    if (prod == undefined) {



                        $.ajax({

                            type: "POST",

                            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

                            data: {

                                'action': 'borrarProductoOrden',

                                'id_cart': '{$id_cart|escape:'javascript':'UTF-8'}',

                                'token': '{$cex_token_user|escape:'javascript':'UTF-8'}',

                            },

                            success: function (response) {



                            },

                            error: function (msg) {



                            }

                        });



                    }



                });



            },

            error: function (msg) {

                $('#CEX-loading').addClass("d-none");

            }

        });



    }



    /**

     * Asigna a cada radioButton el producto correspondiente a CeX

     *

     * @param transportistas

     */

    function assignProductForEachRadioButton(transportistas) {

        var radiosBtn = $('input[name*="delivery_option"]');

        var notEnabledTransportistas = transportistas.notValid;

        transportistas = transportistas.enabled;



        radiosBtn.each(function () {

            var radioVal = $(this).val();

            radioVal = radioVal.replace(',', '');

            var transportista = transportistas.find(obj => obj['id_bc'] == radioVal);



            if (transportista !== undefined)

                $(this).attr('producto', transportista.name);



        });



        radiosBtn.each(function () {

            var radioVal = $(this).val();

            radioVal = radioVal.replace(',', '');

            var transportista = notEnabledTransportistas.find(obj => obj['id_carrier'].replaceAll(';', '') == radioVal);



            if (transportista !== undefined)

                $(this).parent().parent().parent().hide();

        });



    }



    function writeButton() {

        var deliveryOption = $('input[name*=delivery_option]:checked'),

            hasOfficeProduct = deliveryOption.attr('producto'),

            literal = "{l s='Buscar' mod='correosexpress'}",

            btn = "<button class='CEX-btn CEX-button-blue mt-2' id='botonBuscador' >" + literal + "</button>",

            btnSearch = "<div id='CEX'> " +

                            "<div id='contenedor_producto'> " +

                                btn +

                            "</div>" +

                        "</div>",

            selector = comprobarSelector(),

            btnSearchObj = selector.find('#botonBuscador'),

            allBtnSearchObj = $('#botonBuscador'),

            contenedor = selector.find('#contenedor_producto')

        ;



        setTimeout(function () {

            allBtnSearchObj.find('#CEX').remove();

            selector = comprobarSelector();

            btnSearchObj = selector.find('#botonBuscador');



            if (btnSearchObj.length > 0 && contenedor.length < 1) {

                btnSearchObj.parent().parent().remove();

            } else if (contenedor.length > 0) {

                selector.find('#botonBuscador').remove();



                selector = contenedor;

                btnSearch = btn;

            }



            if (hasOfficeProduct !== undefined) {

                selector.append(btnSearch);

                disableCheckOutButton();

            } else {

                enableCheckOutButton();

                $('#spanPod').remove();

            }



        }, 1000);



    }



    function comprobarSelector() {

        var deliveryOption = $('input[name*=delivery_option]:checked'),

            arraySelectores = [

                $('input[class=delivery_option_radio]:checked').parent().parent().children('td').children('strong'),

                deliveryOption.parent().parent().siblings('label').children().children().children().children().children('span[class*=carrier-name]'),

                deliveryOption.parent().parent().children('div.carrier_delay').children('div.delivery_option_delay'),

                deliveryOption.parent().parent().parent().children('div.carrier-name'),

                deliveryOption.parent().parent().children('div.carrier-item-content > div.delivery-detail'),

                deliveryOption.parent().parent().children('label ').children('div').children('div'),

                $('input.delivery_option_radio.not_uniform:checked').closest('.delivery-option').find('.delivery-detail'),

                $('input.delivery_option_radio.not_uniform:checked').closest('.carrier-item-content').find('.delivery-detail')

            ],

            a = 0;



        for (var i = 0; i < arraySelectores.length; i++) {

            a = arraySelectores[i].length;



            if (a > 0)

                return arraySelectores[i];



        }



        return null;

    }



    function comprobarSelectorBoton() {

        var deliveryOption = $('input[name*=delivery_option]:checked'),

            arraySelectoresBoton = [

                $('input[class=delivery_option_radio]:checked').parent().parent().children('td').children('strong'),

                deliveryOption.parent().parent().siblings('label').children().children().children().children().children('span[class*=carrier-name]'),

                deliveryOption.parent().parent().children('div.carrier_delay').children('div.delivery_option_delay'),

                deliveryOption.parent().parent().parent().children('div.carrier-name'),

                deliveryOption.parent().parent().children('div.carrier-item-content > div.delivery-detail')

            ];



        var a = "";



        for (var i = 0; i < arraySelectoresBoton.length; i++) {

            a = arraySelectoresBoton[i].length;



            if (a > 0)

                return arraySelectoresBoton[i];



        }



        return null;

    }



    function comprobarSelectorBotonOld() {

        var arraySelectoresBoton = [

            $('button[name=processCarrier]'),

            $('button[name=confirmDeliveryOption]'),

            $('#btn_place_order'),

            $('#confirm_order')

        ];



        var a = "";



        for (var i = 0; i < arraySelectoresBoton.length; i++) {

            a = arraySelectoresBoton[i].length;



            if (a > 0)

                return arraySelectoresBoton[i];



        }



        return null;

    }



    function disableCheckOutButton() {



        setTimeout(function () {

            var selector = comprobarSelectorBoton(),

                selectorOld = comprobarSelectorBotonOld(),

                texto = "{l s='* Oficina obligatoria para seguir' mod='correosexpress'}",

                messageObj = $('#spanPod')

            ;



            if (messageObj.length > 0)

                messageObj.remove();



            selector.prop('disabled', true);

            selectorOld.prop('disabled', true);



            selector.after("<div id='spanPod'><span class='pull-right bg-danger'>" + texto + "</span></div>");

        }, 1000);



    }



    function enableCheckOutButton() {



        setTimeout(function () {

            var selector = comprobarSelectorBoton(),

                selectorOld = comprobarSelectorBotonOld(),

                messageObj = $('#spanPod')

            ;



            if (messageObj.length > 0)

                messageObj.remove();



            selector.prop('disabled', false);

            selectorOld.prop('disabled', false);

        }, 1000);



    }



    $('html').off('click', '#botonBuscador');

    $('html').on('click', '#botonBuscador', function (e) {

        e.preventDefault();

        e.stopPropagation();



        $('#card_buscador').removeClass('d-none');

        $('#buscador_productos').removeClass('d-none');

        $('#buscador_productoCabecera').removeClass('d-none');

        $('#buscador_productoCabecera').addClass('d-flex');

    });



    $('html').off('click', '.cexclose.d-inline-block');

    $('html').on('click', '.cexclose.d-inline-block', function () {

        $('#card_buscador').addClass('d-none');

        $('#buscador_productos').addClass('d-none');

        $('#buscador_productoCabecera').addClass('d-none');

        $('#buscador_productoCabecera').removeClass('d-flex');

    });



    $('html').off('keyup', '#codigo_postal_producto');

    $('html').on('keyup', '#codigo_postal_producto', function () {



        if ($(this).val() !== '')

            $('#buscar_producto').removeAttr('disabled');

        else

            $('#buscar_producto').prop('disabled', true);



    });



    $('html').off('click', '#buscar_producto');

    $('html').on('click', '#buscar_producto', function () {

        var deliveryOption = $('input[name*=delivery_option]:checked'),

            productType = deliveryOption.attr('producto');



        $('#CEX-loading').removeClass("d-none");



        switch (productType) {



            case EOF:

                getEOFTAP(productType);

                break;



            case CITYPAQ:

                getCityPaqTAP(productType);

                break;



            case DISASHOP:

                getDisashopPoint(productType);

                break;



            case MONDIAL:

                break;



            case "Paq. Punto":    

            

                getCityPaqTAP(productType);

                break;   

        }



    });



    /**

     *

     * @param type

     */

    function getEOFTAP(type) {



        $.ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: {

                'action': 'procesarCurlOficinaRest',

                'cod_postal': $('#codigo_postal_producto').val(),

                'token': '{$cex_token_user|escape:'javascript':'UTF-8'}',

            },

            success: function (response) {

                var oficinas = JSON.parse(response),

                    elements = [];



                oficinas.forEach(function (elem) {

                    elements.push({

                        'Cod': elem.codigoOficina,

                        'Oficina': elem.nombreOficina,

                        'Nombre': elem.nombreOficina,

                        'Dirección': elem.direccionOficina,

                        'CP': elem.codigoPostalOficina,

                        'Población': elem.poblacionOficina,

                        'data': elem

                    });

                })



                createProductOfficeTable(elements, type);

            },

            error: function (msg) {



            }

        });



    }



    /**

     *

     * @param type

     */

    function getCityPaqTAP(type) {



       // precio=recuperarPrecioDelivery();

        comillas=/'/g;

     // precio=precio.replace(comillas,'"');

      //  precios=JSON.parse(precio);



        $.ajax({

            method: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: {

                action: 'searchProductoRest',

                productType: type,

                cod_postal: $('#codigo_postal_producto').val(),

                alto: this.alto,

                largo: this.largo,

                ancho:  this.ancho,

                peso: this.peso,

                id_cart : '{$id_cart|escape:'javascript':'UTF-8'}',

                token: '{$cex_token_user|escape:'javascript':'UTF-8'}',

            },

            success: function (response) {

                var tap = response['ptoConv'],

                    elements = [];



                tap.forEach(function (elem) {

                    $valor= elem['idPtoExterno'].substr(0,2);

                   

                   if(elem['nombreProveedor']=="DISASHOP" || elem['nombreProveedor']=="CITYPAQ") {

                        elem['nombreProveedor']="PUNTO INTERNO";

                    }




                    elements.push({

                            'Tipo': elem['nombreProveedor'],

                            'Punto de Entrega': elem['nombrePtoConv'],

                            'Dirección': elem['direccionPtoConv'],

                            'CP': elem['codigoPostalPtoConv'],

                            'Ciudad': elem['ciudadPtoConv'],

                            //'Precio': precio,

                            'data': elem

                    });

                })



                createProductOfficeTable(elements, type);

            },

            error: function (msg) {



            }

        });



    }



    function getDisashopPoint(productType) {



        $.ajax({

            method: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: {

                action: 'searchProductoRest',

                productType: productType,

                cod_postal: $('#codigo_postal_producto').val(),

                token: '{$cex_token_user|escape:'javascript':'UTF-8'}',

            },

            success: function (response) {

                var tap = response.content['points'],

                    elements = [];



                tap.forEach(function (elem) {

                    
                      if(elem['nombreProveedor']=="DISASHOP" || elem['nombreProveedor']=="CITYPAQ") {

                        elem['nombreProveedor']="PUNTO INTERNO";

                    }

                    elements.push({

                        'Cod': elem['idPuntoConveniencia'],

                        'Oficina': elem['nombrePuntoConveniencia'],

                        'Nombre': elem['nombrePuntoConveniencia'],

                        'Dirección': elem['direccionPuntoConveniencia'],

                        'CP': elem['codigoPostalPuntoConveniencia'],

                        'Población': elem['ciudadPuntoConveniencia'],

                        'data': elem

                    });

                })



                createProductOfficeTable(elements, productType);

            },

            error: function (msg) {



            }

        });



    }



    /**

     * Escribe la tabla con cabecera value del array pasado

     *

     * @param tap

     * @param productType

     */

    function createProductOfficeTable(tap, productType) {

          var tableObj = $('#tab_oficinas div'),

            table = $("<table id='tabla_oficinas' class='w-100'>"),

            tHead = $('<thead>'),

            tBody = $('<tbody>'),

            headerRow = $("<tr>"),

            tapData = tap

        ;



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



        headerRow.append((jQuery)("<th>").text('Horario'));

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

                    $valor + '">{l s="Seleccionar" mod="correosexpress"}</button>'

            ;



            var dataRow1 = (jQuery)("<tr>"),

                buttonHTMLModal = '<td><input type="button" class="CEX-btn CEX-button-success mostrarHorario" style="font-size:12px;" data-Horariodata=\'%data%\' value="Mostrar Horario" onclick="mostrarHorarioConsulPudos((jQuery)(this));"></td>'

            ;

           



            $.each(object, function (key, value) {



                if (typeof value != 'object')

                    dataRow.append($("<td>").text(value));



            });



            buttonHTML = buttonHTML.replace('%data%', JSON.stringify(tapData[index].data));

            buttonHTMLModal = buttonHTMLModal.replace('%data%', JSON.stringify(tapData[index].data["listaHorariosPtoConv"]));



            dataRow.append((jQuery)(buttonHTMLModal));

            dataRow.append($(buttonHTML));



            table.append(dataRow);

        });



        tableObj.html(table);

        tableObj.parent().removeClass('d-none');



        $('#CEX-loading').addClass("d-none");

    }



    $('html').off('clcik', '#tabla_oficinas button');

    $('html').on('click', '#tabla_oficinas button', function () {

        var productType = $(this).attr('product'),

            productData = $(this).data('productdata'),

            productPrice = (jQuery)(this).attr('data-cost');

        ;



        var requestData = generateRequestData(productData, productType,productPrice);



        storeProduct(requestData);

    });





            function cerrarModal() {

            (jQuery)('#Horario_consPudos').addClass("d-none");

            (jQuery)('#buscador_srvDelivery').addClass("d-none"); 

            (jQuery)('html,body').animate({

                scrollTop: (jQuery)("#tabla_oficinas").offset().top - 400

            }, 'slow');

           // (jQuery)('#contenedor_tab_oficinas').addClass('d-none');

        }



    function mostrarHorarioConsulPudos(button) {

      

 



        HorarioService = button.attr('data-Horariodata');

      

      nomProv= (jQuery)(button).closest('tr').find('td:eq(1)').html();

      



       elemento="";

       elemento+="<center><h1 style='color: #002e6d;'>"+nomProv+"</h1></center>";

       elemento+="<center><table style='margin-bottom: 0px; background: #fff; border-left: 1px solid #002e6d; border-right: 1px solid #002e6d; border-top: 1px solid #002e6d; border-bottom: 1px solid #002e6d; width:60% !important;' class='w-100'>";

       elemento+="<thead>";

       elemento+="<tr><th style='background: #002e6d; color: #fff; width:30% !important; text-align: center;'>Dia</th><th style='background: #002e6d; color: #fff; width:30% !important; text-align: center;'>Hora</th></tr>";

       elemento+="</thead>";

   

        for (x of JSON.parse(HorarioService)) {

            switch (true){

                   

                case x["dia"]==1:

                    x["dia"]= "Lunes";

                    break;

                case x["dia"]==2:

                    x["dia"]= "Martes";

                    break;

                case x["dia"]==3:

                    x["dia"]= "Miércoles";

                    break;

                case x["dia"]==4:

                    x["dia"]= "Jueves";

                    break;

                    case x["dia"]==5:

                    x["dia"]= "Viernes";

                    break;

                    case x["dia"]==6:

                    x["dia"]= "Sábado";

                    break;

                    case x["dia"]==7:

                    x["dia"]= "Domingo";

                    break;

                }





                elemento+="<tr><td style='padding-left: 20px;'><center>"+ x["dia"]+ "</center></td>";

                if(x["horario1"]==null && x["horario2"]==null){

                    elemento+="<td><center>Punto de Entrega sin horario</center></td>";

                }else{

                    elemento+="<td><center>"+ x["horario1"] +" - "+ x["horario2"]+"</center></td>";

                }

                

                //elemento+="<td>"+ x["horario2"] + "</td></tr>";

            }

            elemento+="</tr>";

            elemento+="</table></center>";





    



            (jQuery)('#horarios').html(elemento);

            event.preventDefault();

            (jQuery)('#buscador_srvDelivery').removeClass('d-none');

            (jQuery)('#Horario_consPudos').removeClass('d-none');

            (jQuery)('html,body').animate({

                scrollTop: (jQuery)("#Horario_consPudos").offset().top - 400

            }, 'slow');

        }























    function generateRequestData(productData, productType) {

        var request = [];



        switch (productType) {



            case EOF:

                request = {

                    action: 'guardarOficinaOrden',

                    id_cart: '{$id_cart|escape:'javascript':'UTF-8'}',

                    id_carrier: '{$id_carrier|escape:'javascript':'UTF-8'}',

                    id_customer: '{$id_customer|escape:'javascript':'UTF-8'}',

                    codigo_oficina: productData['idPtoExterno'],

                    texto_oficina: productData['direccionPtoConv'],

                        alto: alto,

                        ancho: ancho,

                        largo: largo,

                    token: '{$cex_token_user|escape:'javascript':'UTF-8'}',

                };



                break;



            case CITYPAQ:



      request = {

                    action: 'guardarProductoOrden',

                    id_cart: '{$id_cart|escape:'javascript':'UTF-8'}',

                    product: {

                        code: productData['idPtoExterno'],

                        type: productType,

                        via: {

                            type: productData['des_via'],

                            name: productData['direccion'],

                            number: productData['numero'],

                        },

                        poblacion: productData['ciudadPtoConv'],

                        cp: productData['codigoPostalPtoConv'],

                        alto: alto,

                        ancho: ancho,

                        largo: largo,

                        data: productData

                    },

                    token: '{$cex_token_user|escape:'javascript':'UTF-8'}',

                };



                break;



            case DISASHOP:

            productData['alias'] = productData['nombrePtoConv'];

                addressArray = productData['direccionPtoConv'].split(" ");



                request = {

                    action: 'guardarProductoOrden',

                    id_cart: '{$id_cart|escape:'javascript':'UTF-8'}',

                    product: {

                        code: productData['idPtoExterno'],

                        type: productType,

                        via: {

                            type: addressArray[0],

                            name: addressArray.slice(1, addressArray.length - 1).join(' '),

                            number: addressArray[addressArray.length - 1]

                        },

                        poblacion: productData['ciudadPtoConv'],

                        cp: productData['codigoPostalPtoConv'],

                        alto: alto,

                        ancho: ancho,

                        largo: largo,

                        data: productData

                    },

                    token: '{$cex_token_user|escape:'javascript':'UTF-8'}',

                };



                break;



            case MONDIAL:

                break;



        }



        return request;

    }



    /**

     * LLamada a la API de guardado

     *

     * @param requestData

     */

    function storeProduct(requestData) {



        $.ajax({

            type: "POST",

            url: '{$baseUrl|escape:'javascript':'UTF-8'}',

            data: requestData,

            success: function (response) {



                if (response.success) {

                    showSelectedInfo(response);

                }



            },

            error: function (msg) {

                $('#CEX-loading').addClass("d-none");

            }

        });



    }



    /**

     * Escribe la info del punto de entrega seleccionado

     *

     * @param response

     */

    function showSelectedInfo(response) {

        var literal = "{l s='Buscar' mod='correosexpress'}",

            btnWithSearch = "<div id='contenedor_producto'> " +

                "<br>" +

                "<b id='texto_producto'>%dir%</b>" +

                "<br/>" +

                "<button class='CEX-btn CEX-button-blue mt-2' id='botonBuscador'>" + literal + "</button>" +

                "</div>",

            parentContainer = null,

            deliveryOptions = $('html').find('div.row .delivery-option');



        btnWithSearch = btnWithSearch.replaceAll('%dir%', response.productInfo.alias);



        $('.cexclose').click();



        deliveryOptions.each(function (i) {



            if ($(this).find('input').is(':not(:checked)')) {

                $(this).find('#CEX').remove();

            } else if ($(this).find('input').is(':checked')) {

                parentContainer = $(this).find('#CEX');

            }



        });



        parentContainer.html(btnWithSearch);

        enableCheckOutButton();

    }





    //Prueba ProductCart para desarrollo Paq. Punto





        function ProductCart() {

             

     

        $.ajax({

                type: "POST",

                    url: '{$baseUrl|escape:'javascript':'UTF-8'}',

                    data: {

                        'action': 'cex_productos_cart',

                        'id_cart': '{$id_cart|escape:'javascript':'UTF-8'}',

                        'token': '{$cex_token_user|escape:'javascript':'UTF-8'}',

                    },

          

            success: function (response) {

                var resultado=JSON.parse(response);

        



           if(resultado.success=="true"){

            console.log("ESTOY DENTROdds");

            recuperarentregaoficina();

              alto=resultado.width;

               largo=resultado.height;

               ancho=resultado.depth;

               peso=resultado.weight;

            //Deshabilitamos el boton paque por contrarrembolso

          //  $('.payment-options').find('#payment-option-2-container').css('display','none');

             

                var tap=JSON.parse(resultado.metodo);


                    for (x of tap){



                     if(   (jQuery)('#delivery_option_'+x['id']).is(':checked')){

                      
                          $('.payment-options').find('#payment-option-2-container').css('display','none');
                     }

                 //       (jQuery)('#delivery_option_'+x['id']).closest("div").closest(".delivery-option").css("display","none");

                   //     (jQuery)('#delivery_option_'+x['id']).prop("disabled", true);



         

                    }


              

           }else{



             var tap=JSON.parse(resultado.metodo);



                    for (x of tap){



                        (jQuery)('#delivery_option_'+x['id']).removeAttr('checked');

                        (jQuery)('#delivery_option_'+x['id']).closest("div").closest(".delivery-option").css("display","none");

                        (jQuery)('#delivery_option_'+x['id']).prop("disabled", true);



         

                    }

     

           }

         

            },

            error: function (msg) {

                $('#CEX-loading').addClass("d-none");

            }

        });





    // fin prueba productCart    



    }



</script>

