# Parche de Compatibilidad: OnepageCheckoutPS

**Versión:** 5.5.2-patch1
**Fecha:** 15 de Enero de 2026
**Tipo:** Corrección de bug

---

## 🐛 Problema Solucionado

El selector de puntos de recogida (CityPaq, Disashop, Paq. Punto) **no aparecía** en el checkout cuando el módulo **OnepageCheckoutPS** estaba activo.

**Síntoma:** El botón "Buscar" para seleccionar punto de recogida no se mostraba al cliente en el proceso de compra.

---

## ✅ Solución

Se ha corregido un error en la selección de plantilla que impedía mostrar el buscador de puntos de recogida con OnepageCheckoutPS.

### Cambio Principal

**Archivo:** `correosexpress.php`
**Línea:** 1065

```php
// ❌ ANTES (incorrecto)
if (Module::isInstalled('onepagecheckoutps') && Module::isEnabled('onepagecheckoutps')) {
    $this->_html = $this->display(__FILE__, 'entrega_oficina_17opc.tpl');
}

// ✅ AHORA (correcto)
if (Module::isInstalled('onepagecheckoutps') && Module::isEnabled('onepagecheckoutps')) {
    $this->_html = $this->display(__FILE__, 'base_productos_177opc.tpl');
}
```

**Explicación:** En PrestaShop < 1.7.7 con OnepageCheckoutPS, se cargaba la plantilla de "Entrega en Oficina" en lugar de la plantilla de "Productos", causando que el selector no funcionara.

---

## 📝 Archivos Modificados

### 1. correosexpress.php
- **Cambio:** Corrección de plantilla cargada (línea 1065)
- **Impacto:** ⚠️ **CRÍTICO** - Soluciona el problema principal

### 2. views/templates/hook/base_productos_177opc.tpl
- **Cambio 1:** Selectores jQuery mejorados para OnepageCheckoutPS (~línea 467-469)
- **Cambio 2:** Botón "Buscar" persistente después de selección (~línea 1651-1662)
- **Impacto:** Mejora de robustez y experiencia de usuario

### 3. views/templates/hook/base_productos_177.tpl
- **Cambio:** Botón "Buscar" persistente después de selección (~línea 1882-1893)
- **Impacto:** Consistencia entre checkout nativo y OnepageCheckoutPS

---

## 🧪 Cómo Probar

### En tienda con OnepageCheckoutPS activo:

1. Activar el módulo **OnepageCheckoutPS**
2. Agregar productos al carrito
3. Ir al checkout
4. Seleccionar transportista **"Punto de recogida"**
5. ✅ Debe aparecer el botón **"Buscar"**
6. Buscar y seleccionar un punto de recogida
7. ✅ Debe mostrar el punto seleccionado + botón "Buscar"
8. ✅ Debe poder cambiar el punto haciendo clic en "Buscar"

### Verificación en base de datos:

```sql
SELECT *
FROM ps_cex_service_deliveryPoints
WHERE id_cart = [ID_DEL_CARRITO]
ORDER BY updated_at DESC;
```

Debe mostrar el punto seleccionado con:
- `cod_punto`: Código del punto
- `nombre_punto`: Nombre visible
- `service_type`: CityPaq, Disashop, etc.

---

## 🎯 Compatibilidad

- ✅ PrestaShop 1.7.x (< 1.7.7)
- ✅ PrestaShop 1.7.7+
- ✅ PrestaShop 8.x
- ✅ OnepageCheckoutPS v5
- ✅ Checkout nativo de PrestaShop

---

## 📊 Tabla Afectada

**Tabla:** `ps_cex_service_deliveryPoints`

Los puntos de recogida seleccionados se guardan aquí asociados al `id_cart`.

---

## ⚙️ Instalación del Parche

### Opción 1: Actualización completa
1. Descargar el módulo desde este repositorio
2. Desinstalar versión anterior (opcional, si desea limpieza completa)
3. Instalar nueva versión
4. Configurar credenciales API
5. Probar funcionalidad

### Opción 2: Aplicar solo los cambios
1. Hacer backup de los archivos originales
2. Reemplazar los 3 archivos modificados:
   - `correosexpress.php`
   - `views/templates/hook/base_productos_177opc.tpl`
   - `views/templates/hook/base_productos_177.tpl`
3. Limpiar caché de PrestaShop
4. Probar funcionalidad

---

## 📞 Soporte

Si encuentras problemas con este parche:

1. Verifica que OnepageCheckoutPS esté actualizado (v5+)
2. Limpia la caché de PrestaShop
3. Revisa que las credenciales API estén configuradas
4. Abre un issue en GitHub con detalles del error

---

## 🔄 Historial de Versiones

### v5.5.2-patch1 (15/01/2026)
- ✅ Corregida compatibilidad con OnepageCheckoutPS
- ✅ Añadido botón persistente para cambiar punto de recogida
- ✅ Mejorados selectores jQuery para mayor robustez

---

**Desarrollado por:** PresTeamShop
**Repositorio:** https://github.com/presteamshop/correosexpress
