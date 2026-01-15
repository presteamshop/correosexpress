<?php
/**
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
 */

include_once(dirname(__FILE__)."/helpers.php");
include_once(dirname(__FILE__).'/../controllers/admin/AdminRestController.php');

class CexCron extends Module
{
    public function cambiarEstadoOrder($idOrder, $idState, $id_employee = 1)
    {
        $objOrder   = new Order($idOrder);
        $datosOrden =  $objOrder->getFields();

        if (!empty($idState)) {
            if (strcmp($datosOrden['current_state'], $idState) != 0) {                
                $objOrder->setCurrentState($idState, $id_employee);
                $objOrder->save();
            }
        }
    }

    public function cambiarEstadoSavedShips($num_ship, $respuesta_tracking, $status)
    {
        $table = 'cex_savedships'; 
        $savedship['WS_ESTADO_TRACKING']    = (int) $respuesta_tracking;
        $savedship['status']                = $status;
        $savedship['updated_at']            = date("Y-m-d H:i:s");        
        $where                              = "type = 'Envio' and numship = '".pSQL($num_ship)."' AND status != '".$status ."' ";    
        $comprobante = Db::getInstance()->update($table,$savedship,$where);
        return $comprobante;
    }

    public function cron_function()
    {  
        $this->purgarTablas();

        $nombreTabla            = _DB_PREFIX_.'cex_savedships';
        $nombreTablaSinPrefijo  = 'cex_savedships';
        $opciones               = getCustomerOptions();
        $tracking               = $opciones['MXPS_TRACKINGCEX'];        
        $controlador            = new AdminRestController();


        $hora_inicial           = date('d-m-Y H:i:s');
        $hora_inicial           = new DateTime($hora_inicial);

        if($tracking){

            $sql =  "SELECT distinct p2.codigo_cliente 
                FROM (SELECT  id_order, MAX(id_ship) AS id
                        FROM $nombreTabla
                        WHERE TYPE = 'Envio'
                        GROUP BY id_order 
                        ORDER BY id_ship DESC) p1 
                JOIN $nombreTabla p2 
                ON p1.id = p2.id_ship 
                WHERE TIMESTAMPDIFF(MONTH, updated_at, NOW()) < 1
                AND numship !=''
                AND (WS_ESTADO_TRACKING != 12 && 
                WS_ESTADO_TRACKING != 13 && 
                WS_ESTADO_TRACKING != 14 && 
                WS_ESTADO_TRACKING != 15 && 
                WS_ESTADO_TRACKING != 16 && 
                WS_ESTADO_TRACKING != 17 && 
                WS_ESTADO_TRACKING != 19 && 
                WS_ESTADO_TRACKING != 31)
                AND p2.deleted_at is null
                ORDER BY id_ship ASC
            LIMIT 500";
            $codigos_cliente    = Db::getInstance()->executeS($sql);

            $i = 0;

            foreach ($codigos_cliente as $codigo_cliente) {

                $sql = "SELECT p2.* 
                FROM (SELECT id_order, MAX(id_ship) AS id
                        FROM $nombreTabla
                        WHERE TYPE = 'Envio'
                        GROUP BY id_order 
                        ORDER BY id_ship DESC) p1 
                JOIN $nombreTabla p2 
                ON p1.id = p2.id_ship 
                WHERE TIMESTAMPDIFF(MONTH, updated_at, NOW()) < 1
                AND numship !=''
                AND (WS_ESTADO_TRACKING != 12 && 
                WS_ESTADO_TRACKING != 13 && 
                WS_ESTADO_TRACKING != 14 && 
                WS_ESTADO_TRACKING != 15 && 
                WS_ESTADO_TRACKING != 16 && 
                WS_ESTADO_TRACKING != 17 && 
                WS_ESTADO_TRACKING != 19 && 
                WS_ESTADO_TRACKING != 31)
                AND p2.codigo_cliente = '".$codigo_cliente["codigo_cliente"]."'
                AND p2.deleted_at is null
                ORDER BY id_ship ASC
                LIMIT 500";  

                $ordenes    = Db::getInstance()->executeS($sql);

                try { 
                    $rest = $controlador->enviarPeticionTrackingCex($ordenes);
                } catch (Exception $e) {
                     echo $e->getMessage()."\n";
                }

                try {               
                    $retorno = $controlador->procesarCurlCron($rest); 
                } catch (Exception $e) {
                     echo $e->getMessage()."\n";
                }
                
                $retornoJson = $retorno;
                $retorno = json_decode($retorno, true);

                //Popular Tabla cex_envios_cron
                //Definir tabla
                $cexEnvioCron = 'cex_envios_cron';
                $cexEnvioCronSQL = _DB_PREFIX_.'cex_envios_cron';
                //Definir formato hora reconocible por BBDD
                $hora_registro = date("Y-m-d H:i:s");
                //Rellenar datos registro tabla
                $envioCron = array(                 
                        'peticion_envio'        =>$rest["peticion"],                   
                        'respuesta_envio'       =>$retornoJson,
                        'codError'              =>$retorno["codError"],
                        'descError'             =>$retorno["desError"],
                        'codCliente'            =>$codigo_cliente["codigo_cliente"], 
                        'created_at'            =>$hora_registro        
                        );                                                            

                Db::getInstance()->insert($cexEnvioCron, $envioCron);
                
                //Recoger el id_envio_cron para inyectar en registros tabla cex_respuesta_cron              
                $sql="SELECT max(id_envio_cron) FROM $cexEnvioCronSQL";
                $id_envio_cron = Db::getInstance()->getValue($sql);    
                
                //tenemos $ordenes, recogido por un select a la BBDD
                //tenemos $ordenesWs que esw el array de ordenes devuelto por el ws
                $ordenesWs =  $retorno['listaEnvios'];
                foreach ($ordenesWs as $orden) {                    
                    //popular el nuevo campo 'estadoantiguo'
                    foreach($ordenes as $ordenAntigua){ 
                        if(strcmp($ordenAntigua['numship'],$orden['nEnvio'] == 0)) {
                        $estadoAntiguo = $ordenAntigua['WS_ESTADO_TRACKING'];
                        }
                    }

                    // buscar la orden en BBDD que corresponda con la respuesta iterada d la consulta a BBDD
                    $estadoWS = $this->cexBuscarOrdenByNumship($orden['nEnvio'], $ordenes);
                    $this->cexProcesarOrdenTrackingRest($orden, $opciones, $estadoWS);
                    $i++;

                    //popular tabla cex_respuesta_cron
                    //Definir la tabla
                    $cexRespuestaCron = 'cex_respuesta_cron';
                    //Definir formato hora reconocible por BBDD
                    $hora_registro = date("Y-m-d H:i:s");
                    //Rellenar datos registro tabla
                    $respuestaCron = array(                
                        'nEnvioCliente'         =>$orden['nEnvio'],
                        'referencia'            =>$orden['referencia'],
                        'codigoIncidencia'      =>$orden['codigoIncidencia'],
                        'descripcionIncidencia' =>$orden['descripcionIncidencia'],
                        'codigoEstado'          =>$orden['codigoEstado'],
                        'descripcionEstado'     =>$orden['descripcionEstado'],
                        'estadoAntiguo'         =>$estadoAntiguo,
                        'created_at'            =>$hora_registro,                        
                        'id_envio_cron'         =>$id_envio_cron                        
                    );
                    Db::getInstance()->insert($cexRespuestaCron, $respuestaCron);                    
                }   
            }
            
        }
        
        echo  "<br>Finalizando cron, número de ordenes ejecutadas => ".$i."\n";

        try {
            // Datos para BBDD
            $fecha = date("Y-m-d H:i:s");
            Configuration::updateValue('CEX_CRON', $fecha, 0, 0, 0);
        } catch (Exception $e) {
            echo $e->getMessage()."\n";
        }

        // FINALIZAMOS
        $hora_final         = date('d-m-Y H:i:s');
        $hora_final         = new DateTime($hora_final);
        $tiempo_ejecucion   = $hora_inicial->diff($hora_final);

        echo "Tiempo transcurrido en ejecución => ".$tiempo_ejecucion->format('%h horas %i minutos %s segundos'."\n");
        echo "<br>Finalizada cron_cex_function con exito<br>";
    }

    public function cexProcesarOrdenTrackingRest($pedido,$opciones,$estadoTrackingBBDD)
    {
        $nombreTablaSinPrefijo  = 'cex_savedships';                    
        $cambiar_estado         = $opciones['MXPS_CHANGESTATUS'];     
        $respuesta_tracking     = $pedido['codigoEstado']; 
        $numship = $pedido['nEnvio']; 
        $id_orden = $this->cexObtenerOrderIdFromNumShip($numship);
        $objectOrderStart       = new Order($id_orden);
        $currentState           = $objectOrderStart->getCurrentState();

        $esAnulado=$this->esAnulado($respuesta_tracking);
        $estaEnCurso=$this->estaEnCurso($respuesta_tracking);

        echo "Orden id => ".$id_orden." con estado actual => ".$currentState;
        echo "<br>  La respuesta del WS ha sido".$respuesta_tracking."<br>";

        if ($estaEnCurso == true) {
            // ESTADO ENVIADO CEX
            if ($cambiar_estado==true) {    
                $this->cambiarEstadoOrder($id_orden,$opciones['MXPS_SENDINGSTATUS']);                
                echo "Estado de la orden => ".$id_orden." ha cambiado a => Enviado<br>";
                $this->cambiarEstadoSavedShips($numship,$respuesta_tracking,'Enviado');
                }
        }elseif ($esAnulado == true){ 
            // ESTADO ANULADO CEX
            if ($cambiar_estado==true) {    
                $this->cambiarEstadoOrder($id_orden,$opciones['MXPS_CANCELEDSTATUS']);                
                echo "Estado de la orden => ".$id_orden." ha cambiado a => Cancelado <br>";
                $this->cambiarEstadoSavedShips($numship,$respuesta_tracking,'Anulado');          
            }
        } elseif ($respuesta_tracking ==17) {        
            // ESTADO DEVUELTO CEX
            if ($cambiar_estado==true) {      
                $this->cambiarEstadoOrder($id_orden,$opciones['MXPS_RETURNEDSTATUS']);
                echo "estado de la orden => ".$id_orden." ha cambiado a => Devuelto<br>"; 
                $this->cambiarEstadoSavedShips($numship,$respuesta_tracking,'Devuelto');        
            }
        } elseif ($respuesta_tracking==12) {
            //COMPLETADO CEX
            if ($cambiar_estado==true) {     
                $this->cambiarEstadoOrder($id_orden,$opciones['MXPS_DELIVEREDSTATUS']);                
                echo "estado de la orden => ".$id_orden." ha cambiado a => Completado<br>";  
                $this->cambiarEstadoSavedShips($numship,$respuesta_tracking,'Entregado');        
            }
        }else{            
            echo "estado de la orden => ".$id_orden." no ha cambiado"; 
        }
    }

    public function esAnulado($respuesta_tracking)
    {
        $flag = false;
        $arrayAnulados = array(13,14,15,16,19,31);        
        return array_search($respuesta_tracking, $arrayAnulados);
    }

    public function estaEnCurso($respuesta_tracking)
    {
        $flag = false;
        $arrayEnCurso = array(2,3,4,5,6,7,8,9,10,11,18,20,21,22,23,24,25,26,27,28,29,30,32,33,34,35,36,37,38,39,40,41,42);        
        return array_search($respuesta_tracking, $arrayEnCurso);
    }

    public function cexObtenerOrderIdFromNumShip($numship){ 
        $table = _DB_PREFIX_.'cex_savedships';        
        $sql = "SELECT id_order
        FROM $table
        WHERE numship= '$numship'";
        $valor = Db::getInstance()->getValue($sql);
        return $valor;
    }

    public function cexBuscarOrdenByNumship($numship, $arrayBBDD){
        foreach($arrayBBDD as $orden){
            if($numship == $orden['numship']){
                return $orden['WS_ESTADO_TRACKING'];
            }
        }
    }

    function purgarTablas(){          
        $tabla1 = _DB_PREFIX_.'cex_envios_cron';
        $tabla2 = _DB_PREFIX_.'cex_respuesta_cron';    
            
        $sql = "DELETE FROM $tabla2";
        $borrarRespuestaCron = Db::getInstance()->Execute($sql);    

        $sql = "DELETE FROM $tabla1";
        $borrarEnvioCron = Db::getInstance()->Execute($sql); 

        $tabla = _DB_PREFIX_.'cex_savedships';        
        $sql = "DELETE FROM $tabla WHERE deleted_at is not null";
        $borrarSavedShips = Db::getInstance()->Execute($sql);

        $tabla = _DB_PREFIX_.'cex_envios_bultos';        
        $sql = "DELETE FROM $tabla WHERE deleted_at is not null";
        $borrarEnviosbultos = Db::getInstance()->Execute($sql);    

        $tabla = _DB_PREFIX_.'cex_history';        
        $sql = "DELETE FROM $tabla WHERE TIMESTAMPDIFF(MONTH, fecha,  NOW() ) > 2";
        $borrarHistory = Db::getInstance()->Execute($sql);    
    }


}
