# ALU Combinacional de 4 bits en FPGA

Este proyecto es la implementación en hardware de una Unidad Aritmético Lógica (ALU) de 4 bits, diseñada en **VHDL** y probada físicamente en una tarjeta FPGA de la familia Cyclone.

## Operaciones Soportadas
La ALU está controlada por un selector de 2 bits (implementado físicamente con DIP switches) que ejecuta 4 operaciones fundamentales:

* `00` : **Suma** (Con manejo de desbordamiento/Carry out).
* `01` : **Resta** (Implementa representación en Complemento a 2 para resultados negativos).
* `10` : **AND Lógico**
* `11` : **OR Lógico**

## Arquitectura del Hardware
El diseño se estructuró de manera modular utilizando el estándar `IEEE.numeric_std`, dividiendo el sistema en los siguientes componentes:

1. **ALU Core (`ALU.vhd`):** Procesa las entradas de 4 bits y genera un resultado de 5 bits para capturar el acarreo.
2. **Decodificador Hexadecimal (`dec_hex.vhd`):** Traduce los 4 bits menos significativos del resultado a un formato legible en un display de 7 segmentos.
3. **Manejo de Acarreo (`dec_acarreo.vhd`):** Interpreta el 5to bit (MSB) para indicar visualmente un desbordamiento o un signo negativo en un segundo display.

## Demostración Funcional
En el siguiente video se demuestra el funcionamiento físico, destacando el cálculo de **8 + 8 = 10 (Hex)** y el cálculo con números negativos **2 - 3 = F (Complemento a 2)**.

https://youtube.com/shorts/LxH36fbgzMo?si=gPjkB2uceovovAQT
