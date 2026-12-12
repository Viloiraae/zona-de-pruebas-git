#!/bin/bash
PSQL="psql -X --username=postgres --dbname=my_database --no-align --tuples-only -c"

# 1. Declara aquí los 3 arrays vacíos: CART_NAMES, CART_QTYS, CART_PRICES
CART_NAMES=()
CART_QTYS=()
CART_PRICES=()
# 2. Bucle principal del carrito (while true)
while true; do
    # Pide PRODUCT_NAME y valídalo (igual que en sell.sh)
    read -rp "
    Ingrese el nombre del producto que desea añadir al carrito: " PRODUCT_NAME
    #validacion del formato de nombre de producto
    while [[ ! $PRODUCT_NAME =~ ^[a-zA-Z0-9_.-]+( [a-zA-Z0-9_.-]+)*$ ]]; do
        read -rp "
        Por favor, ingrese un nombre de producto válido" PRODUCT_NAME
    done
    # Busca en PostgreSQL (ILIKE con menú numérico) si aparece uno o mas productos
    EXISTING_PRODUCT=$($PSQL "SELECT name FROM products WHERE name ILIKE '%$PRODUCT_NAME%';" | tr -d '\r')
    
    if [[ -n "$EXISTING_PRODUCT" ]]; then
        COUNT=$(echo "$EXISTING_PRODUCT" | wc -l)
        
        # CASO 1: Aparece un solo producto
        if [[ $COUNT -eq 1 ]]; then
            read -rp $'\n¿Te refieres a '"'$EXISTING_PRODUCT'"'? (s/n): ' RESPONSE
            if [[ $RESPONSE =~ ^[Ss]$ ]]; then
                PRODUCT_NAME="$EXISTING_PRODUCT"
            else
                echo -e "\nOperación cancelada. Puedes buscar otro producto."
                continue
            fi
            
        # CASO 2: Aparecen varios productos similares
        else
            echo -e "\nSe encontraron varios productos similares:"
            mapfile -t OPTIONS <<< "$EXISTING_PRODUCT"
            
            # Mostramos la lista numerada empezando por 1
            for i in "${!OPTIONS[@]}"; do
                echo "$((i+1))) ${OPTIONS[$i]}"
            done
            echo "0) Cancelar y buscar otro"
            
            read -rp $'\nSelecciona el número del producto: ' CHOICE
            
            # Si elige 0, volvemos al inicio del carrito sin perder lo acumulado
            if [[ "$CHOICE" == "0" ]]; then
                echo -e "\nBúsqueda cancelada."
                continue
            fi
            
            # Validamos que sea un número entero dentro del rango disponible
            if [[ ! "$CHOICE" =~ ^[0-9]+$ ]] || [[ "$CHOICE" -lt 1 ]] || [[ "$CHOICE" -gt ${#OPTIONS[@]} ]]; then
                echo -e "\nOpción no válida. Volviendo al inicio de la búsqueda..."
                continue
            fi
            
            # Guardamos el producto elegido (restando 1 porque los arrays empiezan en 0)
            PRODUCT_NAME="${OPTIONS[$((CHOICE-1))]}"
        fi
        
    # CASO 3: No hay ninguna coincidencia en la base de datos
    else
        echo -e "\nNo se encontró ningún producto con '$PRODUCT_NAME'. Inténtalo de nuevo."
        continue
    fi
    # 1. Consultamos el stock actual en la base de datos
    DB_STOCK=$($PSQL "SELECT stock FROM products WHERE name = '$PRODUCT_NAME';" | tr -d '\r')

    # Calculamos cuántas unidades de este producto ya están en el carrito actual
    ALREADY_IN_CART=0
    for i in "${!CART_NAMES[@]}"; do
        if [[ "${CART_NAMES[$i]}" == "$PRODUCT_NAME" ]]; then
            ALREADY_IN_CART=$((ALREADY_IN_CART + CART_QTYS[i]))
        fi
    done

    # El stock realmente disponible es el de la BD menos lo que ya está en el carrito
    AVAILABLE_STOCK=$((DB_STOCK - ALREADY_IN_CART))

    # Si no queda stock disponible, avisamos y volvemos arriba del carrito
    if [[ $AVAILABLE_STOCK -le 0 ]]; then
        echo -e "\nNo queda stock disponible de '$PRODUCT_NAME' (Stock en almacén: $DB_STOCK | Ya en carrito: $ALREADY_IN_CART)."
        continue
    fi

    # 2. Pedimos la cantidad y validamos que sea un número entero positivo y no supere el stock
    echo -e "\nStock disponible de '$PRODUCT_NAME': $AVAILABLE_STOCK unidades."
    read -rp "Ingrese la cantidad que desea añadir (0 para cancelar): " SELL_AMOUNT

    while [[ ! "$SELL_AMOUNT" =~ ^[0-9]+$ ]] || [[ "$SELL_AMOUNT" -gt $AVAILABLE_STOCK ]]; do
        if [[ ! "$SELL_AMOUNT" =~ ^[0-9]+$ ]]; then
            read -rp "Cantidad no válida. Introduce un número entero (0 para cancelar): " SELL_AMOUNT
        else
            read -rp "Stock insuficiente (máximo disponible: $AVAILABLE_STOCK). Introduce una cantidad menor (0 para cancelar): " SELL_AMOUNT
        fi
    done

    # Si el usuario introduce 0, cancelamos este producto y volvemos a pedir otro
    if [[ "$SELL_AMOUNT" -eq 0 ]]; then
        echo -e "\nProducto descartado."
        continue
    fi

    # 3. Obtenemos el precio unitario de la base de datos
    UNIT_PRICE=$($PSQL "SELECT price FROM products WHERE name = '$PRODUCT_NAME';" | tr -d '\r')

    # Añadimos los datos a los 3 arrays paralelos
    CART_NAMES+=("$PRODUCT_NAME")
    CART_QTYS+=("$SELL_AMOUNT")
    CART_PRICES+=("$UNIT_PRICE")

    echo -e "\nAñadido al carrito: $SELL_AMOUNT x '$PRODUCT_NAME' ($UNIT_PRICE €/ud)."

    # 4. Preguntamos si quiere añadir otro producto
    read -rp $'\n¿Desea añadir otro producto al carrito? (s/n): ' ADD_MORE
    if [[ ! "$ADD_MORE" =~ ^[Ss]$ ]]; then
        break
    fi
done
# ==============================================================================
# FASE FINAL: RESUMEN DEL CARRITO, CONFIRMACIÓN Y ACTUALIZACIÓN DE STOCK
# ==============================================================================

# Comprobamos por seguridad que el carrito no esté vacío
if [[ ${#CART_NAMES[@]} -eq 0 ]]; then
    echo -e "\nEl carrito está vacío. No se ha realizado ninguna venta."
    exit 0
fi

echo -e "\n=========================================="
echo "           RESUMEN DEL CARRITO            "
echo "=========================================="

TOTAL_BILL=0

# Recorremos los 3 arrays paralelos por índice
for i in "${!CART_NAMES[@]}"; do
    ITEM_NAME="${CART_NAMES[$i]}"
    ITEM_QTY="${CART_QTYS[$i]}"
    ITEM_PRICE="${CART_PRICES[$i]}"

    # Calculamos el subtotal de la línea con awk (admite decimales)
    SUBTOTAL=$(awk -v q="$ITEM_QTY" -v p="$ITEM_PRICE" 'BEGIN { printf "%.2f", q * p }')
    
    # Sumamos el subtotal al total acumulado
    TOTAL_BILL=$(awk -v t="$TOTAL_BILL" -v s="$SUBTOTAL" 'BEGIN { printf "%.2f", t + s }')

    echo "$((i+1)). $ITEM_NAME | Cant: $ITEM_QTY x $ITEM_PRICE € = $SUBTOTAL €"
done

echo "------------------------------------------"
echo "TOTAL A PAGAR: $TOTAL_BILL €"
echo "=========================================="

# Pedimos confirmación antes de modificar la base de datos
read -rp $'\n¿Desea confirmar y procesar esta venta? (s/n): ' CONFIRM

if [[ "$CONFIRM" =~ ^[Ss]$ ]]; then
    echo -e "\nProcesando venta y actualizando inventario..."
    
    for i in "${!CART_NAMES[@]}"; do
        ITEM_NAME="${CART_NAMES[$i]}"
        ITEM_QTY="${CART_QTYS[$i]}"
        
        # Ejecutamos el UPDATE en PostgreSQL
        UPDATE_RESULT=$($PSQL "UPDATE products SET stock = stock - $ITEM_QTY WHERE name = '$ITEM_NAME';")
        
        # Consultamos el stock restante para mostrarlo en pantalla
        NEW_STOCK=$($PSQL "SELECT stock FROM products WHERE name = '$ITEM_NAME';" | tr -d '\r')
        echo " - '$ITEM_NAME': -$ITEM_QTY uds. (Stock restante en almacén: $NEW_STOCK)"
    done
    
    echo -e "\n¡Venta completada con éxito!"
else
    echo -e "\nVenta cancelada. No se ha modificado el stock en el almacén."
fi