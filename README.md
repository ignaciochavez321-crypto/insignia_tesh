# 🏅 Proyecto `insignia_tesh` (Sui Move)

Sistema de **insignias digitales** en la blockchain **Sui**.  
Permite a un profesor **emitir**, **transferir** y **eliminar** insignias (NFTs simples) para estudiantes.

---

## ✨ Funciones del módulo

- `crear_insignia(direccion_profesor, nombre_curso, descripcion, estudiante, fecha_unix, ctx)`
- `transferir_insignia(insignia, destino, ctx)`
- `eliminar_insignia(insignia, ctx)`

> **Nota de control de acceso:**  
> `crear_insignia` valida que `tx_context::sender(ctx)` sea **igual** a `direccion_profesor`.  
> Es decir: **debes firmar la transacción desde la misma dirección** que pasas como `direccion_profesor`, o la función abortará.

---

## 📦 Paquete desplegado

- **Package ID (mainnet):** `0xd1c88495b68fda7f5a7e1bb2bf3cd15e3b342f09e0d899ffda650376817dbeaa`
- **Módulo:** `insignia_tesh`

---

## 🚀 Ejemplos de uso (Sui CLI)

### 1) Crear una insignia (ejemplo real usado en producción)

```bash
sui client call \
  --package 0xd1c88495b68fda7f5a7e1bb2bf3cd15e3b342f09e0d899ffda650376817dbeaa \
  --module insignia_tesh \
  --function crear_insignia \
  --args \
    0xf85268e0a504a3dd6f7a806ffb4e7e5a8d67f6cdc115fc8e8447762867ea0069 \
    "Insignia de Excelencia" \
    "Otorgada por desempeño académico en 2025" \
    0x9c22b72d711067d4480f8f04712b063d2bc37a8bed24d4f68ff53f07f459d549 \
    2025 \
  --gas-budget 30000000

2.- Transferir una insignia

Necesitas el Object ID de la insignia (lo obtienes que se obteiene con los efectos de la transacción de creación o listando tus objetos).

sui client call \
  --package 0xd1c88495b68fda7f5a7e1bb2bf3cd15e3b342f09e0d899ffda650376817dbeaa \
  --module insignia_tesh \
  --function transferir_insignia \
  --args <INSIGNIA_OBJECT_ID> <DIRECCION_DESTINO> \
  --gas-budget 30000000


3.- Eliminar una insignia

sui client call \
  --package 0xd1c88495b68fda7f5a7e1bb2bf3cd15e3b342f09e0d899ffda650376817dbeaa \
  --module insignia_tesh \
  --function eliminar_insignia \
  --args <INSIGNIA_OBJECT_ID> \
  --gas-budget 30000000


🧱 Estructura del proyecto

insignia_tesh/
├── Move.toml
└── sources/
    └── insignia_tesh.move

