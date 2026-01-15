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

<script>


function cronCex(){
    if((jQuery) != 'undefined'){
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
    }else{
        $.ajax({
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
}

function defer(method) {
    if (window.jQuery) {
        method();
    } else {
        setTimeout(function() { defer(method) }, 50);
    }
}

defer(function () {
    cronCex();
    comprobarObservaciones();
});

</script>
