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
<style type="text/css">
    .cexmodal {
        display: none;
        position: absolute;
        z-index: 1;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        overflow: auto;
        background-color: rgb(0,0,0);
        background-color: rgba(0,0,0,0.4);
    }

    #loading{
        position:fixed;
        top:0px;
        right:0px;
        width:100%;
        height:100%;
        background-color:#666;
        background-image:url('../modules/correosexpress/views/img/loading.gif');
        background-repeat:no-repeat;
        background-position:center;
        z-index:10000000;
        opacity: 0.4;
    }

    .cexmodal-content {
        background-color: #fefefe;
        margin: 15% auto;
        padding: 20px;
        border: 1px solid #888;
        width: 80%;
    }

    .cexclose {
        color: #aaa;
        float: right;
        font-size: 28px;
        font-weight: bold;
    }

    .cexclose:hover,
    .cexclose:focus {
        color: black;
        text-decoration: none;
        cursor: pointer;
    }

    body.loading {
        overflow: hidden;
    }

    .ui-pnotify-container {
        background-image: none;
        background-color: #f8efc0;
    }
</style>

<div class="col-lg-12" id="bloqueCEX">
    <div id="CEX" class="card mt-2">
        <div class="card-header">
            <i class="icon-send"></i>
            {l s='Formulario CEX' mod='correosexpress'}
        </div>
        <div class="container-fluid pt-3">
            <div class="row">
                <div class="col-12 col-md-8 col-lg-8">
                    <p id="token_pedido"></p>
                </div>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
    inicializarTokenPedido();

    function inicializarTokenPedido(){
        (jQuery).ajax({
            type: "POST",
            url: '{$baseUrl|escape:'javascript':'UTF-8'}', 
            data:
            {
                'action'            :'inicializarToken',
                'templateOrigen'    :'orden',
                'id_employee'       :'{$id_employee|escape:'javascript':'UTF-8'}',
                'literal'           :'{$literal|escape:'javascript':'UTF-8'}',
                'id'                :getQueryVariable('id_order'),
                'token'             :'{$cex_token|escape:'javascript':'UTF-8'}'
            },
            success: function(msg){
                var linkConfig = "{$link->getAdminLink('AdminConfiguracion')}";
                (jQuery)('#token_pedido').append(msg);
                (jQuery)('#linkconfig').attr('href', linkConfig);
            },
            error: function(msg){
                
            }
        });
    }

    function getQueryVariable(variable) {
        var query = window.location.search.substring(1);
        var vars = query.split("&");
        var retorno = '';

        for (var i=0; i < vars.length; i++) {
            var pair = vars[i].split("=");

            if(pair[0] == variable) {
                retorno =  pair[1];
            }
        }

        if (retorno == ''){
            retorno = $('#content > div.row > div > div:nth-child(4) > div.col-lg-7 > div:nth-child(1) > div.panel-heading > span:nth-child(3)').text()
            retorno = retorno.substring(2);

        }
        return retorno;
    }
</script>