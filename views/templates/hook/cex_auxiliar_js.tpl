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
    
function limitarObservaciones(){
    var comprobante = (jQuery)('[name="message"]');
    if(comprobante){
        if ((jQuery)('.originalTextareaInfo').length == 0) {
            var options2 = {
               'maxCharacterSize': 69,
               'originalStyle': 'originalTextareaInfo',
               'warningStyle' : 'warningTextareaInfo',
               'warningNumber': 10,
               'displayFormat': '#input caracteres | #left caracteres restantes | #words palabras'
            };
            (jQuery)('[name="message"]').textareaCount(options2);
        }
    }
}

</script>
