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
    if [[ -n "$EXISTING_PRODUCT" ]] 
        then
            COUNT=$(echo "$EXISTING_PRODUCT" | wc -l)
            #Si aparece un solo producto
            if [[ $COUNT -eq 1 ]]
                then
                    read -rp "
                    ¿Te refieres a '$EXISTING_PRODUCT'?: (s/n)" RESPONSE
                    if [[ $RESPONSE =~ ^[Ss]$ ]]
                        then
                            PRODUCT_NAME=$EXISTING_PRODUCT
                        else
                        #El script continua para añadir un nuevo producto al carrito
                        echo -e "\nEl producto '$PRODUCT_NAME' no se encuentra registrado. Continue seleccionando un nuevo producto"
                        continue
                    fi
                else
                #Si hay mas de un producto similar, se muestran los productos y se solicita al usuario que seleccione uno de ellos
                mapfile -t OPTIONS < < (echo "&EXISTING_PRODUCT")
                
            fi    
    fi
    # Pide SELL_AMOUNT y valídalo contra CURRENT_STOCK
    
    # Si todo es correcto:
    # - Obtén UNIT_PRICE de la tabla products (limpiando \r con tr -d '\r')
    # - Añade PRODUCT_NAME, SELL_AMOUNT y UNIT_PRICE a los 3 arrays con +=
    
    # Pregunta si quiere añadir otro producto (s/n); si no es 's'/'S', sal con break
done