#!/bin/bash
#Menu script for interaction with inquiry, restocking, and sales functions
while true
do
    echo -e "\nSeleccione una opción:"
    echo "1. Consultar productos"
    echo "2. Reabastecer productos"
    echo "3. Vender productos (venta rápida)"
    echo "4. Venta múltiple (Carrito)"
    echo "5. Salir"
    read -r OPTION
    case "$OPTION" in
        1)
        ./queries.sh
        sleep 5
        ;;
        2)
        ./restock.sh
        sleep 2.5
        ;;
        3)
        ./sell.sh
        sleep 2.5
        ;;
        4)
        ./batch_sell.sh
        sleep 2.5
        ;;
        5)
        echo -e "\nSaliendo del programa..."
        exit 0
        ;;
        *)
        echo -e "\nOpción inválida, por favor seleccione una opción válida."
        ;;
    esac
done

