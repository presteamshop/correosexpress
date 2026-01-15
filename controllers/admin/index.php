<?php
/**
* 2007-2017 PrestaShop
*
*
* NOTICE OF LICENSE
*
* This source file is subject to the Open Software License (OSL 3.0)
* that is bundled with this package in the file LICENSE.txt.
* It is also available through the world-wide-web at this URL:
* http://opensource.org/licenses/osl-3.0.php
* If you did not receive a copy of the license and are unable to
* obtain it through the world-wide-web, please send an email
* to license@prestashop.com so we can send you a copy immediately.
*
* DISCLAIMER
*
* Do not edit or add to this file if you wish to upgrade PrestaShop to newer
* versions in the future. If you wish to customize PrestaShop for your
* needs please refer to http://www.prestashop.com for more information.
*
*  @author PrestaShop SA <contact@prestashop.com>
*  @copyright  2007-2016 PrestaShop SA
*  @license    http://opensource.org/licenses/osl-3.0.php  Open Software License (OSL 3.0)
*  International Registered Trademark & Property of PrestaShop SA
*/

require_once(dirname(__FILE__).'/../../../../config/config.inc.php');
require_once(dirname(__FILE__).'/../../../../init.php');
include_once(dirname(__FILE__).'/AdminAjaxController.php');
include_once(dirname(__FILE__).'/AdminRestController.php');

class Routes extends Module
{
    public function newRoutes()    
    {
        switch (Tools::getValue('action')) {
            case 'comprobarEstadosyConfiguracion':
                $controlador = new AdminAjaxController();
                $controlador->comprobarEstadosyConfiguracion();
                break;
            case 'resetToken':
                $controlador = new AdminAjaxController();
                $controlador->resetToken();
                break;
        }

        if (strcasecmp(Configuration::get('CEX_TOKEN_USER'), Tools::getValue('token')) == 0)
        {
            switch (Tools::getValue('action')) {                            
                case 'comprobarCron':
                    cronPrestashop();
                    break;
                case 'sacarTransportistasOficina':
                    $controlador = new AdminAjaxController();
                    $controlador->sacarTransportistasOficina();
                    break;
                case 'sacarProductoCheckOut':
                    $controlador = new AdminAjaxController();
                    $controlador->sacarProductoCheckOut();
                    break;
                case 'guardarOficinaOrden':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarOficinaOrden();
                    break;
                case 'guardarProductoOrden':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarProductoOrden();
                    break;
                case 'borrarProductoOrden':
                    $controlador = new AdminAjaxController();
                    $controlador->borrarProductoOrden();
                    break;
                case 'procesarCurlOficinaRest':
                    $controller = new AdminRestController();
                    $controller->procesarCurlOficinaRest();
                    break;
                case 'searchProductoRest':
                    $controller = new AdminRestController();
                    $controller->searchProductoRest();
                    break;
                case 'cex_sacar_preciotransportistas':
                    $controller= new AdminAjaxController();
                    $controller->cex_sacar_preciotransportistas();
                    break;  
                case 'cex_productos_cart':
                    $controller = new AdminAjaxController();
                    $controller->cex_productos_cart();     
                    break;  
                          
                default:
                    exit("POR AQUI, MAL VAS CONTROLLERS INDEX.PHP");
                break;
            }
           
        } elseif (strcasecmp(Tools::getValue('token'), Tools::getAdminToken('AdminInicio')) == 0){           
            switch (Tools::getValue('action')) {
                case 'comprobarCron':
                    cronPrestashop();
                    break;
                case 'ejecutarCron':
                    $cron = new CexCron();
                    $cron->cron_function();
                    break;

            // AJAX CONTROLLER

                case 'cex_generar_informe_cron':
                    $controlador = new AdminAjaxController();
                    $controlador->cex_generar_informe_cron();
                    break;
                case 'getInitForm':
                    $controlador = new AdminAjaxController();
                    $controlador->getInitForm();
                    break;
                case 'getUserConfig':
                    $controlador = new AdminAjaxController();
                    $controlador->getUserConfig();
                    break;
                case 'inicializarToken':
                    $controlador = new AdminAjaxController();
                    $controlador->inicializarToken();
                    break;
                case 'retornarCodigoCliente':
                    $controlador = new AdminAjaxController();
                    $controlador->retornarCodigoCliente();
                    break;
                case 'actualizarCodigoCliente':
                    $controlador = new AdminAjaxController();
                    $controlador->actualizarCodigoCliente();
                    break;
                case 'guardarCodigoCliente':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarCodigoCliente();
                    break;
                case 'borrarCodigoCliente':
                    $controlador = new AdminAjaxController();
                    $controlador->borrarCodigoCliente();
                    break;
                case 'retornarRemitente':
                    $controlador = new AdminAjaxController();
                    $controlador->retornarRemitente();
                    break;
                case 'guardarRemitente':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarRemitente();
                    break;
                case 'actualizarRemitente':
                    $controlador = new AdminAjaxController();
                    $controlador->actualizarRemitente();
                    break;
                case 'borrarRemitente':
                    $controlador = new AdminAjaxController();
                    $controlador->borrarRemitente();
                    break;
                case 'guardarRemitenteDefecto':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarRemitenteDefecto();
                    break;
                case 'guardarCustomerOptions':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarCustomerOptions();
                    break;
                case 'guardarImagenLogo':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarImagenLogo();
                    break;
                case 'eliminarLogo':
                    $controlador = new AdminAjaxController();
                    $controlador->eliminarLogo();
                    break;               
                case 'guardarProductosCex':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarProductosCex();
                    break;
                case 'retornarMapeoTransportistas':
                    $controlador = new AdminAjaxController();
                    $controlador->retornarMapeoTransportistas();
                    break;
                case 'guardarMapeoTransportistas':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarMapeoTransportistas();
                    break;
                case 'generarLogBBDD':
                    $controlador = new AdminAjaxController();
                    $controlador->generarLogBBDD();
                    break;
                case 'BorrarCarpetaLog':
                    $controlador = new AdminAjaxController();
                    $controlador->BorrarCarpetaLog();
                    break;
                case 'retornarPrecioPedido':
                    $controlador = new AdminAjaxController();
                    $controlador->retornarPrecioPedido();
                    break;
                case 'retornarSavedshipsOrdenId':
                    $controlador = new AdminAjaxController();
                    $controlador->retornarSavedshipsOrdenId();
                    break;
                case 'getInitUtilitiesForm':
                    $controlador = new AdminAjaxController();
                    $controlador->getInitUtilitiesForm();
                    break;
                case 'retornarRefenciasDia':
                    $controlador = new AdminAjaxController();
                    $controlador->retornarRefenciasDia();
                    break;
                case 'obtenerPedidosBusqueda':
                    $controlador = new AdminAjaxController();
                    $controlador->obtenerPedidosBusqueda();
                    break;
                case 'cexFormOrderTemplate':
                    $controlador = new AdminAjaxController();
                    $controlador->cexFormOrderTemplate();
                    break;  
                case 'sacarTransportistasOficina':
                    $controlador = new AdminAjaxController();
                    $controlador->sacarTransportistasOficina();
                    break;
                case 'guardarOficinaOrden':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarOficinaOrden();
                    break;

                case 'cexFormPedidoBorrar':
                    $controlador = new AdminAjaxController();
                    $controlador->cexFormPedidoBorrar();
                    break;

                case 'cexFormPedidoModificar':
                    $controlador = new AdminAjaxController();
                    $controlador->cexFormPedidoModificar();
                    break;

                case 'ejecutarUpdateDB':
                    $controlador = new AdminAjaxController();
                    $controlador->ejecutarUpdateDB();
                    break;

                case 'addWsTracking':
                    $controlador = new AdminAjaxController();
                    $controlador->addWsTracking();
                    break;

                case 'cexShopOrderManual':
                    $controlador = new AdminAjaxController();
                    $controlador->cexShopOrderManual();
                    break;
                    
                case 'guardarCredenciales':
                    $controlador = new AdminAjaxController();
                    $controlador->guardarCredenciales();
                    break;

                case 'cexFormPedido':
                    $controlador = new AdminAjaxController();
                    $controlador->cexFormPedido();
                    break;

                case 'cexFormPedidos':
                    $controlador = new AdminAjaxController();
                    $controlador->cexFormPedidos();
                    break;
                case 'retornarDestinatario':
                    $controlador = new AdminAjaxController();
                    $controlador->retornarDestinatario();
                    break;
                case 'getProductosFromStore':
                    $controller = new AdminAjaxController();
                    $controller->getProductosFromStore();
                case 'getProductosFromService':
                    $controller = new AdminAjaxController();
                    $controller->getProductosFromService();
                case 'addProductToServiceList':
                    $controller = new AdminAjaxController();
                    $controller->addProductToServiceList();
                case 'deleteProductFromServiceList':
                    $controller = new AdminAjaxController();
                    $controller->deleteProductFromServiceList();
                case 'modifyStoreProduct':
                    $controller = new AdminAjaxController();
                    $controller->modifyStoreProduct();
                case 'guardarDeliveryPoint':
                    $controller = new AdminAjaxController();
                    $controller->guardarDeliveryPoint();
                    break;
                case 'cex_insertar_price_ship':
                    $controller = new AdminAjaxController();
                    $controller->cex_insertar_price_ship();
                    break;  
                case 'cex_recoger_price_ship':
                    $controller = new AdminAjaxController();
                    $controller->cex_recoger_price_ship();
                    break; 
                case 'cex_sacar_preciotransportistas':
                    $controller = new AdminAjaxController();
                    $controller->cex_sacar_preciotransportistas();     
                    break;
                case 'cex_productos_cart':
                    $controller = new AdminAjaxController();
                    $controller->cex_productos_cart();     
                    break;  
                case 'cex_ip_module':
                        $controller = new AdminAjaxController();
                        $controller->cex_ip_module();     
                    break;           
            //REST
                case 'cexFormPedidoRest':                
                    $controller = new AdminRestController();
                    $controller->cexFormPedidoRest();
                    break;
                case 'cexFormPedidosRest':
                    $controller = new AdminRestController();
                    $controller->cexFormPedidosRest();
                    break;
                case 'procesarPeticionRecogidaRestCex':
                    $controller = new AdminRestController();
                    $controller->procesarPeticionRecogidaRestCex();
                    break;
                case 'procesarCurlOficinaRest':
                    $controller = new AdminRestController();
                    $controller->procesarCurlOficinaRest();
                    break;
                case 'searchProductoRest':
                    $controller = new AdminRestController();
                    $controller->searchProductoRest();
                    break;
                case 'validarCredenciales':                
                    $controller = new AdminRestController();
                    $controller->validarCredenciales();
                    break;
                case 'generarEtiquetasReimpresion':
                    $controlador = new AdminRestController();
                    $controlador->generarEtiquetasReimpresion();
                    break;
                case 'generarResumen':
                    $controlador = new AdminRestController();
                    $controlador->generarResumen();
                    break;

                default:
                    exit("POR AQUI, MAL VAS");
                break;
            }
        }
        else {
            Controller::getController('PageNotFoundController')->run();
            die("SECURITY POLIZY");
        }
    }
}

$routes = new Routes();
$routes->newRoutes();
