# 🖥️ Problema de Escalado High DPI en Delphi 13.1 Florence Update 1

Solución al redimensionado automático de formularios VCL en monitores 4K con escala personalizada.

---

## 🔍 Contexto

| Elemento | Detalle |
|----------|---------|
| **Entorno** | RAD Studio 13.1 Florence Update 1 (Delphi 13.1) |
| **Tipo de proyecto** | Aplicación VCL con formularios MDI (TdxRibbonForm) |
| **Sistema operativo** | Windows 11 Pro |
| **Monitor** | 4K con escala personalizada de **150%** |

---

## ⚠️ Descripción del Problema

Al migrar o trabajar en Delphi 13.1 con un monitor configurado al 150% de escala,
los formularios se **redimensionaban automáticamente** al guardar los cambios en el IDE.

### Síntoma específico

1. Se fijaba un tamaño determinado (Width/Height) a un formulario en el diseñador.
2. Se guardaban los cambios (Ctrl+S).
3. El formulario aparecía con un tamaño diferente al que se había establecido.
4. El problema se repetía cada vez que se abría y guardaba el formulario.

### Comportamiento observado

Cada ciclo de abrir y guardar multiplicaba las dimensiones del formulario
por el factor de escala del monitor:

```
Tamaño original : 500 px
Monitor al 150% : 500 x 1.5 = 750 px  (lo que Delphi "veía")
Al guardar      : guardaba 750 px en lugar de 500 px
```

Con el tiempo los formularios crecían de manera progresiva e impredecible.

---

## 🔬 Causa Raíz

El problema se produce por la combinación de tres factores:

| Factor | Valor | Efecto |
|--------|-------|--------|
| Monitor | 150% de escala = 144 DPI | El IDE renderiza a 144 DPI |
| `VCL Designer High DPI mode` | Automatic (Screen DPI) | El diseñador usa el DPI real del monitor |
| `Scaled` en el formulario | `True` (valor por defecto) | El formulario aplica su propio escalado encima |

⚠️ El **doble escalado** (IDE + formulario) generaba un conflicto al momento de guardar el DFM,
escribiendo dimensiones ya escaladas en lugar de los valores originales en 96 DPI base.

---

## ✅ Soluciones

### Solución 1 — Desactivar `Scaled` *(solución rápida)*

En el Object Inspector de cada formulario, cambiar:

```
Scaled = False
```

Esto le indica a Delphi que **no aplique escalado automático**. El formulario se muestra y
guarda en sus dimensiones exactas, pero no escala en tiempo de ejecución en monitores de alta resolución.

💡 **Cuándo usarla:** Aplicaciones donde el escalado automático en producción no es un requisito,
o cuando se prefiere control manual del tamaño.

---

### Solución 2 — Configurar correctamente el IDE *(solución recomendada)* ⭐

Mantener `Scaled = True` en los formularios y ajustar las opciones del IDE:

**Tools → Options → IDE → High DPI**

| Opción | Valor a establecer |
|--------|--------------------|
| VCL Designer High DPI mode | **Custom** |
| Custom Design PPI | **144** *(ver fórmula abajo)* |
| Save in 96 DPI | **Activado** ✅ |

Con esta configuración:

✅ El diseñador muestra los formularios a 144 DPI, cómodo para trabajar en un monitor 4K al 150%  
✅ Al guardar, Delphi normaliza automáticamente a 96 DPI base (`Save in 96 DPI`)  
✅ En tiempo de ejecución, `Scaled = True` escala correctamente los formularios según el DPI del usuario final

---

## 🧮 Fórmula para Calcular el Custom Design PPI

El valor de **Custom Design PPI** debe coincidir con el DPI real del monitor
según el porcentaje de escala configurado en Windows:

```
DPI = 96 × (Escala% / 100)
```

> **96 DPI** es el valor base histórico de Windows (equivale al 100% de escala).

### Tabla de referencia

| Escala en Windows | Cálculo | Custom Design PPI |
|-------------------|---------|-------------------|
| 100% | 96 × 1.00 | 96 |
| 125% | 96 × 1.25 | 120 |
| **150%** | **96 × 1.50** | **144** |
| 175% | 96 × 1.75 | 168 |
| 200% | 96 × 2.00 | 192 |
| 225% | 96 × 2.25 | 216 |
| 250% | 96 × 2.50 | 240 |

⚠️ Si en algún momento se cambia la escala de Windows, se debe actualizar el
**Custom Design PPI** con el valor correspondiente de esta tabla.

---

## 🚀 Comportamiento en Tiempo de Ejecución *(con Solución 2)*

```
PixelsPerInch guardado en DFM   =  96  (normalizado al guardar)
DPI real del monitor            = 144  (150% de escala)
Factor aplicado por Scaled      = 144 / 96 = x1.5

Resultado: el formulario escala correctamente al abrirse en producción.
```

---

## 📝 Notas Adicionales

- Este comportamiento se volvió más notable a partir de **Delphi 12 Athens**,
  cuando el IDE pasó a ser de 64 bits con manejo de DPI mejorado.
- En **Delphi 13.1 Florence Update 1** el comportamiento es más agresivo
  en monitores de alta resolución.
- La nota al pie de las opciones del IDE indica:
  *"Feature not supported by FireMonkey"* — estas opciones aplican
  exclusivamente a formularios **VCL**. Los formularios FMX tienen
  su propio sistema de escalado independiente.
- Los componentes **DevExpress** respetan la propiedad `Scaled` del formulario
  y escalan correctamente con cualquiera de las dos soluciones.

---

---

# 🧮 Utilidad: Calculadora de DPI

Herramienta de escritorio en Delphi para calcular rápidamente el **Custom Design PPI**
que debe ingresarse en las opciones del IDE.

---

## 📋 Descripción

Pequeña aplicación desarrollada en Delphi para calcular el valor de **DPI (Dots Per Inch)**
a partir del porcentaje de escala configurado en Windows.

Creada como herramienta de apoyo al problema de High DPI descrito en este documento,
para determinar rápidamente qué valor ingresar en el campo **Custom Design PPI**
de las opciones del IDE de Delphi.

---

## 🎮 Uso

1. Ingresar el porcentaje de escala de Windows en el campo de texto
   (ejemplo: `150` para una escala del 150%)
2. Presionar el botón **Calcular** o la tecla **Enter**
3. El resultado muestra el DPI correspondiente y la fórmula aplicada

### Ejemplo

```
Entrada   : 150
Resultado : 144 DPI
Fórmula   : 96 × 1.50 = 144
```

---

## 📦 Archivos del Proyecto

| Archivo | Descripción |
|---------|-------------|
| `UCalculadoraDPI.pas` | Lógica del formulario y cálculo |
| `UCalculadoraDPI.dfm` | Diseño visual del formulario |

---

## ✅ Validaciones

✅ Solo acepta valores numéricos enteros  
✅ Rango válido: entre **1%** y **500%**  
✅ El cálculo se ejecuta automáticamente al iniciar con el valor **150%**  
✅ Operable con el botón **Calcular** o la tecla **Enter**

---

## 💡 Fórmula Interna

```pascal
DPI := Round(96 * (Escala / 100));
```

---

**Desarrollado con ❤️ en Delphi 13.1 Florence Update 1**
