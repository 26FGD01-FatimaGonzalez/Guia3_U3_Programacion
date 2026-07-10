internal class Program
{

    static string[,] productos = new string[10, 3];
    private static void Main(string[] args)
    {

        {
            int opcion;
            do
            {
                Console.Clear();
                Console.WriteLine("===== MENU INVENTARIO =====");
                Console.WriteLine("1. Registrar producto");
                Console.WriteLine("2. Mostrar productos");
                Console.WriteLine("3. Actualizar producto");
                Console.WriteLine("4. Eliminar producto");
                Console.WriteLine("5. Salir");
                Console.Write("Seleccione una opción: ");

                if (int.TryParse(Console.ReadLine(), out opcion))
                {
                    switch (opcion)
                    {
                        case 1:
                            Console.Clear();
                            Console.WriteLine("=== REGISTRAR PRODUCTO ===");
                            RegistrarProducto();
                            Pausa();
                            break;
                        case 2:
                            Console.Clear();
                            Console.WriteLine("=== MOSTRAR PRODUCTOS ===");
                            MostrarProductos();
                            Pausa();
                            break;
                        case 3:
                            Console.Clear();
                            Console.WriteLine("=== ACTUALIZAR PRODUCTO ===");
                            ActualizarProducto();
                            Pausa();
                            break;
                        case 4:
                            Console.Clear();
                            Console.WriteLine("=== ELIMINAR PRODUCTO ===");
                            EliminarProducto();
                            Pausa();
                            break;
                        case 5:
                            Console.WriteLine("Saliendo del sistema de inventario...");
                            break;
                        default:
                            Console.WriteLine("Opción inválida.");
                            Pausa();
                            break;
                    }
                }
                else
                {
                    opcion = 0;
                    Console.WriteLine("Por favor, ingrese un número válido.");
                    Pausa();
                }

            } while (opcion != 5);
        }

        static void RegistrarProducto()
        {
            bool registrado = false;
            for (int i = 0; i < 10; i++)
            {

                if (string.IsNullOrEmpty(productos[i, 0]))
                {
                    Console.Write("Código del producto: ");
                    productos[i, 0] = Console.ReadLine();
                    Console.Write("Nombre del producto: ");
                    productos[i, 1] = Console.ReadLine();
                    Console.Write("Cantidad en existencia: ");
                    productos[i, 2] = Console.ReadLine();

                    Console.WriteLine("\n¡Producto registrado con éxito!");
                    registrado = true;
                    break; 
                }
            }
            if (!registrado)
            {
                Console.WriteLine("\nError: El inventario está lleno.");
            }
        }

        static void MostrarProductos()
        {
            Console.WriteLine("\nCODIGO\t\tNOMBRE\t\tCANTIDAD");
            Console.WriteLine("--------------------------------------------");
            for (int i = 0; i < 10; i++)
            {
                if (!string.IsNullOrEmpty(productos[i, 0]))
                {
                    Console.WriteLine($"{productos[i, 0]}\t\t{productos[i, 1]}\t\t{productos[i, 2]}");
                }
            }
        }

        static void ActualizarProducto()
        {
            Console.Write("Ingrese el código del producto a buscar: ");
            string codigo = Console.ReadLine();
            bool encontrado = false;

            for (int i = 0; i < 10; i++)
            {
                if (productos[i, 0] == codigo)
                {
                    Console.Write("Nuevo nombre del producto: ");
                    productos[i, 1] = Console.ReadLine();
                    Console.Write("Nueva cantidad en existencia: ");
                    productos[i, 2] = Console.ReadLine();

                    Console.WriteLine("\n¡Registro actualizado correctamente!");
                    encontrado = true;
                    break;
                }
            }
            if (!encontrado)
            {
                Console.WriteLine("\nCódigo no encontrado.");
            }
        }

        static void EliminarProducto()
        {
            Console.Write("Ingrese el código del producto a eliminar: ");
            string codigo = Console.ReadLine();
            bool encontrado = false;

            for (int i = 0; i < 10; i++)
            {
                if (productos[i, 0] == codigo)
                {
                    productos[i, 0] = null;
                    productos[i, 1] = null;
                    productos[i, 2] = null;

                    Console.WriteLine("\n¡Producto eliminado con éxito!");
                    encontrado = true;
                    break;
                }
            }
            if (!encontrado)
            {
                Console.WriteLine("\nCódigo no encontrado.");
            }
        }
        static void Pausa()
        {
            Console.WriteLine("\nPresione cualquier tecla para continuar...");
            Console.ReadKey();
        }
    }
}