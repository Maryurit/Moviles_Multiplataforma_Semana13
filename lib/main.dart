import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Modelo de Producto
class Producto {
  String id;
  String nombre;
  String precio;

  Producto({required this.id, required this.nombre, required this.precio});
}

// Lista global de productos para simular una base de datos
class ProductosData {
  static final List<Producto> productos = [];
}

// Modelo de Usuario
class Usuario {
  String nombre;
  String email;
  String telefono;
  String password;

  Usuario({
    required this.nombre,
    required this.email,
    required this.telefono,
    required this.password,
  });
}

// Datos del usuario (simulando base de datos)
class UsuarioData {
  static Usuario usuario = Usuario(
    nombre: 'Administrador',
    email: 'admin@example.com',
    telefono: '+51 999 999 999',
    password: '1234',
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Gestión de Productos',
      theme: CupertinoThemeData(
        primaryColor: CupertinoColors.activeBlue,
        scaffoldBackgroundColor: CupertinoColors.systemBackground,
      ),
      home: WelcomePage(),
    );
  }
}

// Marco de dispositivo adaptado al estilo iOS
class DeviceFrame extends StatelessWidget {
  final Widget child;
  const DeviceFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(
          maxWidth: 400,
          maxHeight: 750,
          minWidth: 350,
          minHeight: 650,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.black.withOpacity(0.3),
              blurRadius: 40,
              offset: const Offset(0, 16),
            ),
          ],
          gradient: const LinearGradient(
            colors: [Color(0xFFa3c4f3), Color(0xFF6e8efb)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        clipBehavior: Clip.hardEdge,
        child: child,
      ),
    );
  }
}

// Pantalla de Bienvenida con Login integrado
class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  bool _showLogin = false;

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        child: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: _showLogin
                ? _buildLoginView()
                : _buildWelcomeView(),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeView() {
    return Center(
      key: const ValueKey('welcome'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo/Icono principal
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: CupertinoColors.white.withOpacity(0.95),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: CupertinoColors.black.withOpacity(0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                CupertinoIcons.cube_box_fill,
                size: 80,
                color: CupertinoColors.activeBlue,
              ),
            ),
            const SizedBox(height: 40),
            
            // Título principal
            const Text(
              'GESTIÓN DE',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w300,
                color: CupertinoColors.white,
                letterSpacing: 2,
              ),
            ),
            const Text(
              'PRODUCTOS',
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
                color: CupertinoColors.white,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 16),
            
            // Subtítulo
            Text(
              'Administra tu inventario de manera\nsimple y eficiente',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: CupertinoColors.white.withOpacity(0.9),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 80),
            
            // Botón de Entrar
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                setState(() {
                  _showLogin = true;
                });
              },
              child: Container(
                width: double.infinity,
                height: 65,
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(35),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'ENTRAR',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.activeBlue,
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(width: 12),
                    Icon(
                      CupertinoIcons.arrow_right_circle_fill,
                      color: CupertinoColors.activeBlue,
                      size: 28,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Versión o info adicional
            Text(
              'Versión 1.0',
              style: TextStyle(
                fontSize: 14,
                color: CupertinoColors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginView() {
    return LoginContent(
      key: const ValueKey('login'),
      onBack: () {
        setState(() {
          _showLogin = false;
        });
      },
    );
  }
}

// Contenido del Login extraído como widget separado
class LoginContent extends StatefulWidget {
  final VoidCallback onBack;
  const LoginContent({super.key, required this.onBack});

  @override
  State<LoginContent> createState() => _LoginContentState();
}

class _LoginContentState extends State<LoginContent> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email == 'admin@example.com' && password == '1234') {
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(builder: (context) => const MenuPage()),
      );
    } else {
      showCupertinoDialog(
        context: context,
        builder: (BuildContext dialogContext) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('Email o contraseña incorrectos'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Botón para regresar
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 24, bottom: 20),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: widget.onBack,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        CupertinoIcons.back,
                        color: CupertinoColors.white,
                        size: 28,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Volver',
                        style: TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: CupertinoColors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: CupertinoColors.black.withOpacity(0.1),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              width: 320,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'LOGIN',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.activeBlue,
                    ),
                  ),
                  const SizedBox(height: 20),
                  CupertinoTextField(
                    controller: _emailController,
                    placeholder: 'Email',
                    prefix: const Padding(
                      padding: EdgeInsets.only(left: 8),
                      child: Icon(CupertinoIcons.mail, 
                        color: CupertinoColors.systemGrey),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemGrey6,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  CupertinoTextField(
                    controller: _passwordController,
                    obscureText: true,
                    placeholder: 'Password',
                    prefix: const Padding(
                      padding: EdgeInsets.only(left: 8),
                      child: Icon(CupertinoIcons.lock, 
                        color: CupertinoColors.systemGrey),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemGrey6,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 32),
                  CupertinoButton.filled(
                    onPressed: _login,
                    borderRadius: BorderRadius.circular(30),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: const SizedBox(
                      width: double.infinity,
                      child: Text(
                        'LOGIN',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20, 
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email == 'admin@example.com' && password == '1234') {
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(builder: (context) => const MenuPage()),
      );
    } else {
      showCupertinoDialog(
        context: context,
        builder: (_) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('Email o contraseña incorrectos'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: CupertinoColors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.black.withOpacity(0.1),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                width: 320,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'LOGIN',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.activeBlue,
                      ),
                    ),
                    const SizedBox(height: 20),
                    CupertinoTextField(
                      controller: _emailController,
                      placeholder: 'Email',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.mail, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    CupertinoTextField(
                      controller: _passwordController,
                      obscureText: true,
                      placeholder: 'Password',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.lock, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 32),
                    CupertinoButton.filled(
                      onPressed: _login,
                      borderRadius: BorderRadius.circular(30),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: const SizedBox(
                        width: double.infinity,
                        child: Text(
                          'LOGIN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20, 
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        navigationBar: const CupertinoNavigationBar(
          backgroundColor: CupertinoColors.activeBlue,
          middle: Text(
            'MENÚ',
            style: TextStyle(color: CupertinoColors.white),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                _menuButton(
                  context,
                  'Home',
                  CupertinoIcons.home,
                  () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (_) => const ItemsPage()),
                    );
                  },
                ),
                const SizedBox(height: 24),
                _menuButton(
                  context,
                  'Registrar Producto',
                  CupertinoIcons.pencil_circle,
                  () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (_) => const RegistroProductoPage()),
                    );
                  },
                ),
                const SizedBox(height: 24),
                _menuButton(
                  context,
                  'Perfil',
                  CupertinoIcons.person_circle,
                  () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (_) => const PerfilPage()),
                    );
                  },
                ),
                const SizedBox(height: 24),
                _menuButton(
                  context,
                  'Logout',
                  CupertinoIcons.arrow_right_square,
                  () {
                    Navigator.pushReplacement(
                      context,
                      CupertinoPageRoute(builder: (_) => const WelcomePage()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context, String label, IconData icon, 
    VoidCallback onTap) {
    return CupertinoButton(
      onPressed: onTap,
      padding: EdgeInsets.zero,
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          color: CupertinoColors.activeBlue,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.activeBlue.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: CupertinoColors.white),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: CupertinoColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemsPage extends StatefulWidget {
  const ItemsPage({super.key});

  @override
  State<ItemsPage> createState() => _ItemsPageState();
}

class _ItemsPageState extends State<ItemsPage> {
  void _eliminarProducto(String id) {
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Confirmar eliminación'),
        content: const Text('¿Estás seguro de eliminar este producto?'),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Eliminar'),
            onPressed: () {
              setState(() {
                ProductosData.productos.removeWhere((p) => p.id == id);
              });
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  void _editarProducto(Producto producto) {
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (_) => EditarProductoPage(producto: producto),
      ),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        navigationBar: CupertinoNavigationBar(
          backgroundColor: CupertinoColors.activeBlue,
          middle: const Text(
            'Lista de Productos',
            style: TextStyle(color: CupertinoColors.white),
          ),
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.back, 
              color: CupertinoColors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: SafeArea(
          child: ProductosData.productos.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        CupertinoIcons.cube_box,
                        size: 80,
                        color: CupertinoColors.systemGrey.withOpacity(0.5),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No hay productos registrados',
                        style: TextStyle(
                          fontSize: 18,
                          color: CupertinoColors.systemGrey.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: ProductosData.productos.length,
                  itemBuilder: (_, index) {
                    final producto = ProductosData.productos[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: CupertinoColors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: CupertinoListTile(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: CupertinoColors.activeBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            CupertinoIcons.cube_box_fill,
                            color: CupertinoColors.activeBlue,
                          ),
                        ),
                        title: Text(
                          producto.nombre,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: CupertinoColors.black,
                          ),
                        ),
                        subtitle: Text(
                          '\$${producto.precio}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: CupertinoColors.activeGreen,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              minSize: 40,
                              child: const Icon(
                                CupertinoIcons.pencil,
                                color: CupertinoColors.activeBlue,
                                size: 24,
                              ),
                              onPressed: () => _editarProducto(producto),
                            ),
                            const SizedBox(width: 4),
                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              minSize: 40,
                              child: const Icon(
                                CupertinoIcons.trash,
                                color: CupertinoColors.destructiveRed,
                                size: 24,
                              ),
                              onPressed: () => _eliminarProducto(producto.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

class RegistroProductoPage extends StatefulWidget {
  const RegistroProductoPage({super.key});

  @override
  State<RegistroProductoPage> createState() => _RegistroProductoPageState();
}

class _RegistroProductoPageState extends State<RegistroProductoPage> {
  final _nombreController = TextEditingController();
  final _precioController = TextEditingController();

  void _guardarProducto() {
    final nombre = _nombreController.text.trim();
    final precio = _precioController.text.trim();

    if (nombre.isEmpty || precio.isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (_) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('Por favor completa todos los campos'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
      return;
    }

    // Crear nuevo producto
    final nuevoProducto = Producto(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nombre: nombre,
      precio: precio,
    );

    ProductosData.productos.add(nuevoProducto);

    // Mostrar mensaje de éxito y regresar al menú principal
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('¡Éxito!'),
        content: Text('Producto "${nombre}" guardado correctamente'),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () {
              Navigator.pop(context); // Cerrar diálogo
              Navigator.pop(context); // Volver al menú
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        navigationBar: CupertinoNavigationBar(
          backgroundColor: CupertinoColors.activeBlue,
          middle: const Text(
            'Registrar Producto',
            style: TextStyle(color: CupertinoColors.white),
          ),
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.back, 
              color: CupertinoColors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Container(
                width: 320,
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: CupertinoColors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Nuevo Producto',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.activeBlue,
                      ),
                    ),
                    const SizedBox(height: 24),
                    CupertinoTextField(
                      controller: _nombreController,
                      placeholder: 'Nombre del producto',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.cube_box, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 16),
                    CupertinoTextField(
                      controller: _precioController,
                      placeholder: 'Precio',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.money_dollar, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true),
                    ),
                    const SizedBox(height: 32),
                    CupertinoButton.filled(
                      onPressed: _guardarProducto,
                      borderRadius: BorderRadius.circular(30),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: const SizedBox(
                        width: double.infinity,
                        child: Text(
                          'Guardar',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EditarProductoPage extends StatefulWidget {
  final Producto producto;
  const EditarProductoPage({super.key, required this.producto});

  @override
  State<EditarProductoPage> createState() => _EditarProductoPageState();
}

class _EditarProductoPageState extends State<EditarProductoPage> {
  late TextEditingController _nombreController;
  late TextEditingController _precioController;

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: widget.producto.nombre);
    _precioController = TextEditingController(text: widget.producto.precio);
  }

  void _actualizarProducto() {
    final nombre = _nombreController.text.trim();
    final precio = _precioController.text.trim();

    if (nombre.isEmpty || precio.isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (_) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('Por favor completa todos los campos'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
      return;
    }

    // Actualizar el producto
    widget.producto.nombre = nombre;
    widget.producto.precio = precio;

    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('¡Éxito!'),
        content: const Text('Producto actualizado correctamente'),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () {
              Navigator.pop(context); // Cerrar diálogo
              Navigator.pop(context); // Volver a la lista
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        navigationBar: CupertinoNavigationBar(
          backgroundColor: CupertinoColors.activeBlue,
          middle: const Text(
            'Editar Producto',
            style: TextStyle(color: CupertinoColors.white),
          ),
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.back, 
              color: CupertinoColors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Container(
                width: 320,
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: CupertinoColors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Editar Producto',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.activeBlue,
                      ),
                    ),
                    const SizedBox(height: 24),
                    CupertinoTextField(
                      controller: _nombreController,
                      placeholder: 'Nombre del producto',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.cube_box, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 16),
                    CupertinoTextField(
                      controller: _precioController,
                      placeholder: 'Precio',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.money_dollar, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true),
                    ),
                    const SizedBox(height: 32),
                    CupertinoButton.filled(
                      onPressed: _actualizarProducto,
                      borderRadius: BorderRadius.circular(30),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: const SizedBox(
                        width: double.infinity,
                        child: Text(
                          'Actualizar',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _precioController.dispose();
    super.dispose();
  }
}

// Página de Perfil
class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        navigationBar: CupertinoNavigationBar(
          backgroundColor: CupertinoColors.activeBlue,
          middle: const Text(
            'Mi Perfil',
            style: TextStyle(color: CupertinoColors.white),
          ),
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.back, 
              color: CupertinoColors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Avatar
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: CupertinoColors.white.withOpacity(0.95),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: CupertinoColors.black.withOpacity(0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      CupertinoIcons.person_fill,
                      size: 60,
                      color: CupertinoColors.activeBlue,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Tarjeta de información
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: CupertinoColors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: CupertinoColors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildInfoRow(
                          CupertinoIcons.person_fill,
                          'Nombre',
                          UsuarioData.usuario.nombre,
                        ),
                        const Divider(height: 32),
                        _buildInfoRow(
                          CupertinoIcons.mail_solid,
                          'Email',
                          UsuarioData.usuario.email,
                        ),
                        const Divider(height: 32),
                        _buildInfoRow(
                          CupertinoIcons.phone_fill,
                          'Teléfono',
                          UsuarioData.usuario.telefono,
                        ),
                        const Divider(height: 32),
                        _buildInfoRow(
                          CupertinoIcons.lock_fill,
                          'Contraseña',
                          '••••••••',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Botón de editar
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) => const EditarPerfilPage(),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      height: 60,
                      decoration: BoxDecoration(
                        color: CupertinoColors.activeBlue,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: CupertinoColors.activeBlue.withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            CupertinoIcons.pencil_circle_fill,
                            color: CupertinoColors.white,
                            size: 26,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Editar Perfil',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: CupertinoColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: CupertinoColors.activeBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: CupertinoColors.activeBlue,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: CupertinoColors.systemGrey.withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 17,
                  color: CupertinoColors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Página de Editar Perfil
class EditarPerfilPage extends StatefulWidget {
  const EditarPerfilPage({super.key});

  @override
  State<EditarPerfilPage> createState() => _EditarPerfilPageState();
}

class _EditarPerfilPageState extends State<EditarPerfilPage> {
  late TextEditingController _nombreController;
  late TextEditingController _emailController;
  late TextEditingController _telefonoController;
  late TextEditingController _passwordController;
  bool _mostrarPassword = false;

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: UsuarioData.usuario.nombre);
    _emailController = TextEditingController(text: UsuarioData.usuario.email);
    _telefonoController = TextEditingController(text: UsuarioData.usuario.telefono);
    _passwordController = TextEditingController(text: UsuarioData.usuario.password);
  }

  void _guardarCambios() {
    final nombre = _nombreController.text.trim();
    final email = _emailController.text.trim();
    final telefono = _telefonoController.text.trim();
    final password = _passwordController.text.trim();

    if (nombre.isEmpty || email.isEmpty || telefono.isEmpty || password.isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (BuildContext dialogContext) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('Por favor completa todos los campos'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      );
      return;
    }

    if (password.length < 4) {
      showCupertinoDialog(
        context: context,
        builder: (BuildContext dialogContext) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('La contraseña debe tener al menos 4 caracteres'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      );
      return;
    }

    // Actualizar datos del usuario
    setState(() {
      UsuarioData.usuario.nombre = nombre;
      UsuarioData.usuario.email = email;
      UsuarioData.usuario.telefono = telefono;
      UsuarioData.usuario.password = password;
    });

    showCupertinoDialog(
      context: context,
      builder: (BuildContext dialogContext) => CupertinoAlertDialog(
        title: const Text('¡Éxito!'),
        content: const Text('Perfil actualizado correctamente'),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () {
              Navigator.pop(dialogContext); // Cerrar diálogo
              Navigator.pop(context); // Volver al perfil
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        navigationBar: CupertinoNavigationBar(
          backgroundColor: CupertinoColors.activeBlue,
          middle: const Text(
            'Editar Perfil',
            style: TextStyle(color: CupertinoColors.white),
          ),
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.back, 
              color: CupertinoColors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Container(
                width: 320,
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: CupertinoColors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      CupertinoIcons.person_crop_circle_fill,
                      size: 70,
                      color: CupertinoColors.activeBlue,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Editar mi información',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.activeBlue,
                      ),
                    ),
                    const SizedBox(height: 24),
                    CupertinoTextField(
                      controller: _nombreController,
                      placeholder: 'Nombre completo',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.person, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 16),
                    CupertinoTextField(
                      controller: _emailController,
                      placeholder: 'Email',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.mail, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    CupertinoTextField(
                      controller: _telefonoController,
                      placeholder: 'Teléfono',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.phone, 
                          color: CupertinoColors.systemGrey),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
                    CupertinoTextField(
                      controller: _passwordController,
                      placeholder: 'Contraseña',
                      obscureText: !_mostrarPassword,
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(CupertinoIcons.lock, 
                          color: CupertinoColors.systemGrey),
                      ),
                      suffix: CupertinoButton(
                        padding: const EdgeInsets.only(right: 8),
                        minSize: 0,
                        child: Icon(
                          _mostrarPassword 
                            ? CupertinoIcons.eye_slash_fill
                            : CupertinoIcons.eye_fill,
                          color: CupertinoColors.systemGrey,
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            _mostrarPassword = !_mostrarPassword;
                          });
                        },
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 32),
                    CupertinoButton.filled(
                      onPressed: _guardarCambios,
                      borderRadius: BorderRadius.circular(30),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: const SizedBox(
                        width: double.infinity,
                        child: Text(
                          'Guardar Cambios',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    _telefonoController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}