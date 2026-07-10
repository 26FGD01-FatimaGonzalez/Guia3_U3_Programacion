Algoritmo Problema1_Inventario
	
    Dimension productos[10, 3]
    Definir opcion Como Entero
    
    Para i <- 1 Hasta 10 Hacer
        productos[i, 1] <- ""
        productos[i, 2] <- ""
        productos[i, 3] <- ""
    FinPara
    
    Repetir
        Limpiar Pantalla
        Escribir "===== MENU INVENTARIO ====="
        Escribir "1. Registrar producto"
        Escribir "2. Mostrar productos"
        Escribir "3. Actualizar producto"
        Escribir "4. Eliminar producto"
        Escribir "5. Salir"
        Escribir "Seleccione una opción:"
        Leer opcion
        
        Segun opcion Hacer
            1:
                Limpiar Pantalla
                Escribir "=== REGISTRAR PRODUCTO ==="
                RegistrarProducto(productos)
                Escribir "Presione cualquier tecla para continuar..."
                Esperar Tecla
            2:
                Limpiar Pantalla
                Escribir "=== MOSTRAR PRODUCTOS ==="
                MostrarProductos(productos)
                Escribir "Presione cualquier tecla para continuar..."
                Esperar Tecla
            3:
                Limpiar Pantalla
                Escribir "=== ACTUALIZAR PRODUCTO ==="
                ActualizarProducto(productos)
                Escribir "Presione cualquier tecla para continuar..."
                Esperar Tecla
            4:
                Limpiar Pantalla
                Escribir "=== ELIMINAR PRODUCTO ==="
                EliminarProducto(productos)
                Escribir "Presione cualquier tecla para continuar..."
                Esperar Tecla
            5:
                Escribir "Saliendo del sistema..."
            De Otro Modo:
                Escribir "Opción inválida."
                Esperar Tecla
        FinSegun
    Hasta Que opcion = 5
FinAlgoritmo

SubProceso RegistrarProducto(productos)
    Definir i Como Entero
    Definir registrado Como Logico
    registrado <- Falso
    
    Para i <- 1 Hasta 10 Hacer
        Si productos[i, 1] = "" Y registrado = Falso Entonces
            Escribir "Código del producto:"
            Leer productos[i, 1]
            Escribir "Nombre del producto:"
            Leer productos[i, 2]
            Escribir "Cantidad en existencia:"
            Leer productos[i, 3]
            Escribir "Producto registrado con éxito."
            registrado <- Verdadero 
        FinSi
    FinPara
    
    Si registrado = Falso Entonces
        Escribir "El inventario está lleno (Máximo 10 productos)."
    FinSi
FinSubProceso

	
SubProceso MostrarProductos(productos)
    Definir i Como Entero
    Escribir "CODIGO" , "    " , "NOMBRE" , "    " , "CANTIDAD"
    Escribir "---------------------------------------"
    Para i <- 1 Hasta 10 Hacer
		
        Si productos[i, 1] <> "" Entonces
            Escribir productos[i, 1], "    ", productos[i, 2], "    ", productos[i, 3]
        FinSi
    FinPara
FinSubProceso

SubProceso ActualizarProducto(productos)
    Definir i Como Entero
    Definir codigo Como Cadena
    Definir encontrado Como Logico
    encontrado <- Falso
    
    Escribir "Ingrese el código del producto a buscar:"
    Leer codigo
    
    Para i <- 1 Hasta 10 Hacer
        Si productos[i, 1] = codigo Entonces
            Escribir "Nuevo Nombre:"
            Leer productos[i, 2]
            Escribir "Nueva Cantidad:"
            Leer productos[i, 3]
            Escribir "Producto actualizado correctamente."
            encontrado <- Verdadero
        FinSi
    FinPara
    
    Si encontrado = Falso Entonces
        Escribir "Código no encontrado."
    FinSi
FinSubProceso

SubProceso EliminarProducto(productos)
    Definir i Como Entero
    Definir codigo Como Cadena
    Definir encontrado Como Logico
    encontrado <- Falso
    
    Escribir "Ingrese el código del producto a eliminar:"
    Leer codigo
    
    Para i <- 1 Hasta 10 Hacer
        Si productos[i, 1] = codigo Entonces
            productos[i, 1] <- ""
            productos[i, 2] <- ""
            productos[i, 3] <- ""
            Escribir "Producto eliminado del inventario."
            encontrado <- Verdadero
        FinSi
    FinPara
    
    Si encontrado = Falso Entonces
        Escribir "Código no encontrado."
    FinSi
FinSubProceso