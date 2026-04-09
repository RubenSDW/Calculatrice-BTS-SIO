import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Outils Mathématiques',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade600),
          useMaterial3: true,
        ),
        home: MyHomePage(),
      ),
    );
  }
}

class MyAppState extends ChangeNotifier {
  // Vous pouvez ajouter la gestion d'état globale ici si nécessaire
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var selectedIndex = 0;

  void navigateToPage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget page;
    switch (selectedIndex) {
      case 0:
        page = HomePage(onNavigate: navigateToPage);
      case 1:
        page = ConverterPage();
      case 2:
        page = TruthTablePage();
      case 3:
        page = KarnaughMapPage();
      case 4:
        page = MatrixCalculatorPage();
      case 5:
        page = SettingsPage();
      default:
        throw UnimplementedError('pas de widget pour $selectedIndex');
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;

        return Scaffold(
          appBar: isMobile
              ? AppBar(toolbarHeight: 50, title: Text(_getPageTitle(selectedIndex)))
              : null,
          drawer: isMobile ? _buildDrawer() : null,
          body: Row(
            children: [
              if (!isMobile)
                SafeArea(
                  child: NavigationRail(
                    extended: constraints.maxWidth >= 600,
                    destinations: [
                      NavigationRailDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: Text('Accueil'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.transform_outlined),
                        selectedIcon: Icon(Icons.transform),
                        label: Text('Convertisseur'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.table_chart_outlined),
                        selectedIcon: Icon(Icons.table_chart),
                        label: Text('Table de vérité'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.grid_4x4_outlined),
                        selectedIcon: Icon(Icons.grid_4x4),
                        label: Text('Karnaugh'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.functions_outlined),
                        selectedIcon: Icon(Icons.functions),
                        label: Text('Matrices'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.settings_outlined),
                        selectedIcon: Icon(Icons.settings),
                        label: Text('Paramètres'),
                      ),
                    ],
                    selectedIndex: selectedIndex,
                    onDestinationSelected: (value) {
                      setState(() {
                        selectedIndex = value;
                      });
                    },
                  ),
                ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: page,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getPageTitle(int index) {
    switch (index) {
      case 0:
        return 'Accueil';
      case 1:
        return 'Convertisseur';
      case 2:
        return 'Table de vérité';
      case 3:
        return 'Karnaugh';
      case 4:
        return 'Matrices';
      case 5:
        return 'Paramètres';
      default:
        return 'Outils Mathématiques';
    }
  }

  Widget _buildDrawer() {
    final items = [
      {
        'icon': Icons.home_outlined,
        'selectedIcon': Icons.home,
        'label': 'Accueil',
        'index': 0,
      },
      {
        'icon': Icons.transform_outlined,
        'selectedIcon': Icons.transform,
        'label': 'Convertisseur',
        'index': 1,
      },
      {
        'icon': Icons.table_chart_outlined,
        'selectedIcon': Icons.table_chart,
        'label': 'Table de vérité',
        'index': 2,
      },
      {
        'icon': Icons.grid_4x4_outlined,
        'selectedIcon': Icons.grid_4x4,
        'label': 'Karnaugh',
        'index': 3,
      },
      {
        'icon': Icons.functions_outlined,
        'selectedIcon': Icons.functions,
        'label': 'Matrices',
        'index': 4,
      },
      {
        'icon': Icons.settings_outlined,
        'selectedIcon': Icons.settings,
        'label': 'Paramètres',
        'index': 5,
      },
    ];

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.calculate,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
                SizedBox(height: 8),
                Text(
                  'Outils Mathématiques',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ...items.map((item) {
            bool isSelected = selectedIndex == item['index'];
            return ListTile(
              leading: Icon(
                isSelected
                    ? item['selectedIcon'] as IconData
                    : item['icon'] as IconData,
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
              title: Text(
                item['label'] as String,
                style: TextStyle(
                  fontWeight: isSelected
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
              ),
              selected: isSelected,
              onTap: () {
                setState(() {
                  selectedIndex = item['index'] as int;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final Function(int) onNavigate;

  const HomePage({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Outils Mathématiques 🔢',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          SizedBox(height: 24),
          Text(
            'Bienvenue dans votre boîte à outils mathématiques ! Cette application fournit des outils essentiels pour l\'informatique et les mathématiques.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          SizedBox(height: 32),
          _buildAlgorithmCard(
            context,
            title: 'Conversion de systèmes numériques',
            description:
                'Convertissez entre les systèmes numériques hexadécimal, décimal et binaire. Ces conversions sont fondamentales en informatique pour comprendre comment les ordinateurs stockent et traitent les données.',
            algorithm:
                'Algorithme : Utilise la division/multiplication par base et les opérations de reste',
            icon: Icons.transform,
            color: Colors.green,
            onTap: () => onNavigate(1),
          ),
          SizedBox(height: 16),
          _buildAlgorithmCard(
            context,
            title: 'Générateur de table de vérité',
            description:
                'Créez des tables de vérité complètes pour des expressions logiques avec prise en charge de plusieurs variables et d\'opérations complexes. Essentiel pour comprendre la logique booléenne et la conception de circuits numériques.',
            algorithm:
                'Algorithme : Évalue les expressions booléennes pour toutes les combinaisons d\'entrée possibles',
            icon: Icons.table_chart,
            color: Colors.purple,
            onTap: () => onNavigate(2),
          ),
          SizedBox(height: 16),
          _buildAlgorithmCard(
            context,
            title: 'Générateur de table de Karnaugh',
            description:
                'Créez et simplifiez des tables de Karnaugh pour optimiser les expressions logiques. Permet la simplification visuelle des fonctions booléennes de 2 à 4 variables avec trois modes : expression, table de vérité, ou table interactive.',
            algorithm:
                'Algorithme : Groupement des 1 adjacents pour minimiser les expressions booléennes',
            icon: Icons.grid_3x3,
            color: Colors.blue,
            onTap: () => onNavigate(3),
          ),
          SizedBox(height: 16),
          _buildAlgorithmCard(
            context,
            title: 'Calculateur de matrices',
            description:
                'Effectuez des opérations sur les matrices incluant l\'addition, la soustraction et la multiplication. Supportez les matrices de taille 1x2 jusqu\'à 4x4 avec une interface intuitive pour saisir les valeurs.',
            algorithm:
                'Algorithme : Implémentation des opérations matricielles standard avec vérification des dimensions',
            icon: Icons.grid_4x4,
            color: Colors.orange,
            onTap: () => onNavigate(4),
          ),
        ],
      ),
    );
  }

  Widget _buildAlgorithmCard(
    BuildContext context, {
    required String title,
    required String description,
    required String algorithm,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        elevation: 2,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.3), width: 2),
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: color, size: 28),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: color.withOpacity(0.7),
                      size: 16,
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: 8),
                Text(
                  algorithm,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------- Convertisseur de systèmes numériques ----------------------------------- //
class ConverterPage extends StatefulWidget {
  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController _hexController = TextEditingController();
  final TextEditingController _decController = TextEditingController();
  final TextEditingController _binController = TextEditingController();

  @override
  void dispose() {
    _hexController.dispose();
    _decController.dispose();
    _binController.dispose();
    super.dispose();
  }

  void _convertFromHex(String value) {
    if (value.isEmpty) {
      _decController.clear();
      _binController.clear();
      return;
    }
    try {
      int decimal = int.parse(value, radix: 16);
      _decController.text = decimal.toString();
      _binController.text = decimal.toRadixString(2);
    } catch (e) {
      _decController.text = 'Invalide';
      _binController.text = 'Invalide';
    }
  }

  void _convertFromDec(String value) {
    if (value.isEmpty) {
      _hexController.clear();
      _binController.clear();
      return;
    }
    try {
      int decimal = int.parse(value);
      _hexController.text = decimal.toRadixString(16).toUpperCase();
      _binController.text = decimal.toRadixString(2);
    } catch (e) {
      _hexController.text = 'Invalide';
      _binController.text = 'Invalide';
    }
  }

  void _convertFromBin(String value) {
    if (value.isEmpty) {
      _hexController.clear();
      _decController.clear();
      return;
    }
    try {
      int decimal = int.parse(value, radix: 2);
      _hexController.text = decimal.toRadixString(16).toUpperCase();
      _decController.text = decimal.toString();
    } catch (e) {
      _hexController.text = 'Invalide';
      _decController.text = 'Invalide';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Convertisseur de systèmes numériques',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: 24),
          Text(
            'Saisissez une valeur dans n\'importe quel format pour voir son équivalent dans d\'autres systèmes numériques :',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 32),
          _buildConverterField(
            'Hexadécimal (Base 16)',
            _hexController,
            'Saisissez une valeur hexa (ex : FF, A1B2)',
            _convertFromHex,
          ),
          SizedBox(height: 20),
          _buildConverterField(
            'Décimal (Base 10)',
            _decController,
            'Saisissez une valeur décimale (ex : 255, 1024)',
            _convertFromDec,
          ),
          SizedBox(height: 20),
          _buildConverterField(
            'Binaire (Base 2)',
            _binController,
            'Saisissez une valeur binaire (ex : 11111111, 101010)',
            _convertFromBin,
          ),
          SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              _hexController.clear();
              _decController.clear();
              _binController.clear();
            },
            icon: Icon(Icons.clear),
            label: Text('Tout effacer'),
          ),
        ],
      ),
    );
  }

  Widget _buildConverterField(
    String title,
    TextEditingController controller,
    String hint,
    Function(String) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        TextField(
          controller: controller,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(),
            filled: true,
          ),
        ),
      ],
    );
  }
}

// ----------------------------------- Générateur de table de vérité ----------------------------------- //

class TruthTableExpression {
  static final Map<String, int> _operatorPrecedence = {
    '¬': 4, // NOT
    '∧': 3, // AND
    '∨': 2, // OR
    '⊕': 2, // XOR
    '→': 1, // IMPLIES
    '↔': 1, // BICONDITIONAL
    '(': 0,
    ')': 0,
  };

  static List<String> getVariables(String expression) {
    Set<String> variables = {};
    String cleanExpr = expression.replaceAll(RegExp(r'[¬∧∨⊕→↔()]'), ' ');
    List<String> tokens = cleanExpr
        .split(' ')
        .where((s) => s.isNotEmpty)
        .toList();

    for (String token in tokens) {
      if (token.length == 1 && RegExp(r'[A-Za-z]').hasMatch(token)) {
        variables.add(token.toUpperCase());
      }
    }

    List<String> result = variables.toList();
    result.sort();
    return result;
  }

  static List<String> getSubExpressions(
    String expression,
    List<String> variables,
  ) {
    List<String> subExpressions = [];

    // Add individual variables
    subExpressions.addAll(variables);

    // Find all meaningful sub-expressions by parsing the expression tree
    Set<String> foundSubExpressions = {};
    _findSubExpressions(expression, foundSubExpressions, variables);

    // Filter out invalid sub-expressions and ensure they can be evaluated
    List<String> validSubExpressions = [];
    for (String subExpr in foundSubExpressions) {
      if (subExpr.trim().isNotEmpty &&
          !variables.contains(subExpr) &&
          _isValidExpression(subExpr, variables)) {
        validSubExpressions.add(subExpr);
      }
    }

    // Sort by complexity (shorter first)
    validSubExpressions.sort((a, b) {
      int lengthCompare = a.length.compareTo(b.length);
      if (lengthCompare != 0) return lengthCompare;
      return a.compareTo(b);
    });

    // Add valid sub-expressions
    for (String subExpr in validSubExpressions) {
      if (!subExpressions.contains(subExpr)) {
        subExpressions.add(subExpr);
      }
    }

    // Add the main expression if it's not already included
    if (!subExpressions.contains(expression)) {
      subExpressions.add(expression);
    }

    return subExpressions;
  }

  static bool _isValidExpression(String expr, List<String> variables) {
    // Check if the expression contains at least one variable
    bool hasVariable = false;
    for (String variable in variables) {
      if (expr.contains(variable)) {
        hasVariable = true;
        break;
      }
    }
    if (!hasVariable) return false;

    // Check if expression has proper structure (not just operators)
    String cleanExpr = expr.replaceAll(RegExp(r'[¬∧∨⊕→↔()]'), '').trim();
    if (cleanExpr.isEmpty) return false;

    // Try to evaluate with sample values to ensure it's valid
    try {
      Map<String, bool> testValues = {};
      for (String variable in variables) {
        testValues[variable] = true;
      }
      evaluate(expr, testValues);
      return true;
    } catch (e) {
      return false;
    }
  }

  static void _findSubExpressions(
    String expression,
    Set<String> found,
    List<String> variables,
  ) {
    // Clean up the expression
    String cleanExpr = expression.trim();
    if (cleanExpr.isEmpty) return;

    // Add the current expression if it's not just a single variable
    if (cleanExpr.length > 1 && !variables.contains(cleanExpr)) {
      found.add(cleanExpr);
    }

    // Find negated variables and expressions
    for (int i = 0; i < cleanExpr.length; i++) {
      if (cleanExpr[i] == '¬') {
        // Find what comes after the negation
        int start = i;
        int end = i + 1;

        if (end < cleanExpr.length) {
          if (cleanExpr[end] == '(') {
            // Find matching closing parenthesis
            int parenCount = 1;
            end++;
            while (end < cleanExpr.length && parenCount > 0) {
              if (cleanExpr[end] == '(')
                parenCount++;
              else if (cleanExpr[end] == ')')
                parenCount--;
              end++;
            }
          } else {
            // Single character (variable)
            end++;
          }

          String negatedExpr = cleanExpr.substring(start, end);
          if (negatedExpr.length > 1) {
            found.add(negatedExpr);
          }
        }
      }
    }

    // Find parenthesized expressions
    for (int i = 0; i < cleanExpr.length; i++) {
      if (cleanExpr[i] == '(') {
        int parenCount = 1;
        int start = i + 1; // Skip the opening parenthesis
        int end = i + 1;

        while (end < cleanExpr.length && parenCount > 0) {
          if (cleanExpr[end] == '(')
            parenCount++;
          else if (cleanExpr[end] == ')')
            parenCount--;
          if (parenCount > 0) end++;
        }

        if (parenCount == 0) {
          String innerExpr = cleanExpr.substring(start, end);
          if (innerExpr.trim().isNotEmpty &&
              !variables.contains(innerExpr.trim())) {
            _findSubExpressions(innerExpr, found, variables);
          }
        }
      }
    }

    // Find binary operations and their operands
    List<String> operators = ['↔', '→', '∨', '⊕', '∧'];
    for (String op in operators) {
      for (int i = 0; i < cleanExpr.length - op.length + 1; i++) {
        if (cleanExpr.substring(i, i + op.length) == op) {
          // Make sure this operator is not inside parentheses at a deeper level
          int parenCount = 0;
          for (int j = 0; j < i; j++) {
            if (cleanExpr[j] == '(')
              parenCount++;
            else if (cleanExpr[j] == ')')
              parenCount--;
          }
          if (parenCount == 0) {
            // This is a top-level operator
            String leftPart = cleanExpr.substring(0, i).trim();
            String rightPart = cleanExpr.substring(i + op.length).trim();

            if (leftPart.isNotEmpty && rightPart.isNotEmpty) {
              _findSubExpressions(leftPart, found, variables);
              _findSubExpressions(rightPart, found, variables);
            }
          }
        }
      }
    }
  }

  static bool evaluate(String expression, Map<String, bool> values) {
    try {
      String processedExpr = expression;

      // Replace variables with their values
      values.forEach((variable, value) {
        processedExpr = processedExpr.replaceAll(
          RegExp(variable, caseSensitive: false),
          value ? 'V' : 'F',
        );
      });

      return _evaluateExpression(processedExpr);
    } catch (e) {
      return false;
    }
  }

  static bool _evaluateExpression(String expression) {
    List<String> postfix = _toPostfix(expression);
    Stack<bool> stack = Stack<bool>();

    for (String token in postfix) {
      if (token == 'V') {
        stack.push(true);
      } else if (token == 'F') {
        stack.push(false);
      } else {
        switch (token) {
          case '¬':
            bool operand = stack.pop();
            stack.push(!operand);
            break;
          case '∧':
            bool b = stack.pop();
            bool a = stack.pop();
            stack.push(a && b);
            break;
          case '∨':
            bool b = stack.pop();
            bool a = stack.pop();
            stack.push(a || b);
            break;
          case '⊕':
            bool b = stack.pop();
            bool a = stack.pop();
            stack.push(a != b);
            break;
          case '→':
            bool b = stack.pop();
            bool a = stack.pop();
            stack.push(!a || b);
            break;
          case '↔':
            bool b = stack.pop();
            bool a = stack.pop();
            stack.push(a == b);
            break;
        }
      }
    }

    return stack.isEmpty ? false : stack.pop();
  }

  static List<String> _toPostfix(String expression) {
    List<String> output = [];
    Stack<String> operators = Stack<String>();

    for (int i = 0; i < expression.length; i++) {
      String char = expression[i];

      if (char == ' ') continue;

      if (char == 'V' || char == 'F') {
        output.add(char);
      } else if (char == '(') {
        operators.push(char);
      } else if (char == ')') {
        while (!operators.isEmpty && operators.peek() != '(') {
          output.add(operators.pop());
        }
        if (!operators.isEmpty) operators.pop(); // Remove '('
      } else if (_operatorPrecedence.containsKey(char)) {
        while (!operators.isEmpty &&
            _operatorPrecedence[operators.peek()]! >=
                _operatorPrecedence[char]!) {
          output.add(operators.pop());
        }
        operators.push(char);
      }
    }

    while (!operators.isEmpty) {
      output.add(operators.pop());
    }

    return output;
  }
}

// Simple Stack implementation
class Stack<T> {
  final List<T> _items = [];

  void push(T item) => _items.add(item);
  T pop() => _items.removeLast();
  T peek() => _items.last;
  bool get isEmpty => _items.isEmpty;
}

class TruthTablePage extends StatefulWidget {
  @override
  State<TruthTablePage> createState() => _TruthTablePageState();
}

class _TruthTablePageState extends State<TruthTablePage> {
  final TextEditingController _expressionController = TextEditingController();
  bool _useBinaryFormat = false; // true pour 1/0, false pour V/F
  bool _showFullTable = false;
  List<Map<String, dynamic>>? _truthTable;
  List<String> _variables = [];
  String _expression = '';

  final Map<String, String> _gateSymbols = {
    'ET': '∧',
    'OU': '∨',
    'NON': '¬',
    'XOR': '⊕',
    'IMPLIQUE': '→',
    'BICONDITIONNELLE': '↔',
  };

  final FocusNode _expressionFocusNode = FocusNode();

  void _insertGate(String gate) {
    // Always ensure focus and valid selection
    _expressionFocusNode.requestFocus();

    // Wait a frame for focus to be established
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      // Ensure we have a valid selection
      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          _gateSymbols[gate]! +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + _gateSymbols[gate]!.length,
      );
    });
  }

  void _insertVariable(String variable) {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          variable +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + variable.length,
      );
    });
  }

  void _insertParenthesis(String paren) {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          paren +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + paren.length,
      );
    });
  }

  void _deleteCharacter() {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int deletePosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      if (deletePosition > 0) {
        final newText =
            text.substring(0, deletePosition - 1) +
            text.substring(
              selection.isValid && selection.end >= 0
                  ? selection.end
                  : deletePosition,
            );

        _expressionController.text = newText;
        _expressionController.selection = TextSelection.collapsed(
          offset: deletePosition - 1,
        );
      }
    });
  }

  void _clearExpression() {
    _expressionFocusNode.requestFocus();
    _expressionController.clear();
  }

  void _generateTruthTable() {
    String expression = _expressionController.text.trim();
    if (expression.isEmpty) return;

    setState(() {
      _expression = expression;
      _variables = TruthTableExpression.getVariables(expression);
      _truthTable = [];
    });

    if (_variables.isEmpty) return;

    int numRows = 1 << _variables.length; // 2^n combinations
    List<String> columns = _showFullTable
        ? TruthTableExpression.getSubExpressions(expression, _variables)
        : [..._variables, expression];

    for (int i = 0; i < numRows; i++) {
      Map<String, dynamic> row = {};

      // Set variable values
      for (int j = 0; j < _variables.length; j++) {
        bool value = (i & (1 << (_variables.length - 1 - j))) != 0;
        row[_variables[j]] = value;
      }

      // Calculate all column values
      for (String column in columns) {
        if (_variables.contains(column)) {
          // Already set above
          continue;
        } else {
          try {
            // Evaluate the expression/sub-expression
            bool result = TruthTableExpression.evaluate(
              column,
              Map.fromEntries(_variables.map((v) => MapEntry(v, row[v]))),
            );
            row[column] = result;
          } catch (e) {
            // If evaluation fails, set to false as default
            row[column] = false;
          }
        }
      }

      _truthTable!.add(row);
    }

    setState(() {});
  }

  String _formatValue(bool value) {
    if (_useBinaryFormat) {
      return value ? '1' : '0';
    } else {
      return value ? 'Vrai' : 'Faux';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Calculateur de table de vérité',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: 24),

          // Expression input
          TextField(
            controller: _expressionController,
            focusNode: _expressionFocusNode,
            decoration: InputDecoration(
              labelText: 'Expression logique',
              hintText:
                  'Saisissez l\'expression en utilisant les variables A, B, C, etc.',
              border: OutlineInputBorder(),
            ),
            maxLines: 2,
          ),

          SizedBox(height: 20),

          // Gate buttons
          Text(
            'Portes logiques :',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _gateSymbols.entries
                .map(
                  (entry) => ElevatedButton(
                    onPressed: () => _insertGate(entry.key),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade100,
                    ),
                    child: Text('${entry.value} ${entry.key}'),
                  ),
                )
                .toList(),
          ),

          SizedBox(height: 16),

          // Variable and parenthesis buttons
          Text(
            'Variables et Parenthèses:',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...['A', 'B', 'C', 'D', 'E', 'F']
                  .map(
                    (variable) => ElevatedButton(
                      onPressed: () => _insertVariable(variable),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade100,
                      ),
                      child: Text(variable),
                    ),
                  )
                  .toList(),
              ElevatedButton(
                onPressed: () => _insertParenthesis('('),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade100,
                ),
                child: Text('('),
              ),
              ElevatedButton(
                onPressed: () => _insertParenthesis(')'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade100,
                ),
                child: Text(')'),
              ),
              ElevatedButton(
                onPressed: _deleteCharacter,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade100,
                ),
                child: Icon(Icons.backspace),
              ),
              ElevatedButton(
                onPressed: _clearExpression,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade200,
                ),
                child: Icon(Icons.clear_all),
              ),
            ],
          ),

          SizedBox(height: 24),

          // Options
          Row(
            children: [
              Text('Format d\'affichage: '),
              SizedBox(width: 16),
              ToggleButtons(
                isSelected: [!_useBinaryFormat, _useBinaryFormat],
                onPressed: (index) {
                  setState(() {
                    _useBinaryFormat = index == 1;
                  });
                },
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Vrai/Faux'),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('1/0'),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 16),

          Row(
            children: [
              Checkbox(
                value: _showFullTable,
                onChanged: (value) {
                  setState(() {
                    _showFullTable = value!;
                  });
                },
              ),
              Text('Afficher les colonnes intermédiaires'),
            ],
          ),

          SizedBox(height: 24),

          // Generate button
          ElevatedButton.icon(
            onPressed: _generateTruthTable,
            icon: Icon(Icons.table_chart),
            label: Text('Générer la Table de Vérité'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
          ),

          SizedBox(height: 32),

          // Truth table display
          if (_truthTable != null && _truthTable!.isNotEmpty) ...[
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Table de Vérité pour: $_expression',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        border: TableBorder.all(color: Colors.grey),
                        columns: () {
                          List<String> columns = _showFullTable
                              ? TruthTableExpression.getSubExpressions(
                                  _expression,
                                  _variables,
                                )
                              : [..._variables, _expression];

                          return columns.map((column) {
                            bool isMainResult = column == _expression;
                            return DataColumn(
                              label: Text(
                                column,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isMainResult ? Colors.blue : null,
                                ),
                              ),
                            );
                          }).toList();
                        }(),
                        rows: _truthTable!.map((row) {
                          List<String> columns = _showFullTable
                              ? TruthTableExpression.getSubExpressions(
                                  _expression,
                                  _variables,
                                )
                              : [..._variables, _expression];

                          return DataRow(
                            cells: columns.map((column) {
                              bool isMainResult = column == _expression;
                              return DataCell(
                                Text(
                                  _formatValue(row[column] ?? false),
                                  style: TextStyle(
                                    fontFamily: 'monospace',
                                    fontWeight: isMainResult
                                        ? FontWeight.bold
                                        : null,
                                    color: isMainResult ? Colors.blue : null,
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  void dispose() {
    _expressionController.dispose();
    _expressionFocusNode.dispose();
    super.dispose();
  }
}

// Add this to your main.dart file after the TruthTablePage class

// ----------------------------------- Karnaugh Map Generator ----------------------------------- //

class KarnaughMap {
  final int numVariables;
  final List<String> variables;
  final Map<String, bool> cells;

  KarnaughMap({
    required this.numVariables,
    required this.variables,
    required this.cells,
  });

  static List<String> _getGrayCode(int bits) {
    if (bits == 0) return [''];
    if (bits == 1) return ['0', '1'];

    List<String> prev = _getGrayCode(bits - 1);
    List<String> result = [];

    // Add 0 prefix to original order
    for (String code in prev) {
      result.add('0$code');
    }

    // Add 1 prefix to reversed order
    for (String code in prev.reversed) {
      result.add('1$code');
    }

    return result;
  }

  static KarnaughMap fromExpression(String expression, List<String> variables) {
    Map<String, bool> cells = {};
    int numVariables = variables.length;

    // Generate all possible combinations
    int numRows = 1 << numVariables;
    for (int i = 0; i < numRows; i++) {
      Map<String, bool> values = {};
      for (int j = 0; j < numVariables; j++) {
        bool value = (i & (1 << (numVariables - 1 - j))) != 0;
        values[variables[j]] = value;
      }

      bool result = TruthTableExpression.evaluate(expression, values);
      String key = values.values.map((v) => v ? '1' : '0').join();
      cells[key] = result;
    }

    return KarnaughMap(
      numVariables: numVariables,
      variables: variables,
      cells: cells,
    );
  }

  static KarnaughMap fromTruthTable(
    List<Map<String, dynamic>> truthTable,
    List<String> variables,
    String resultColumn,
  ) {
    Map<String, bool> cells = {};

    for (var row in truthTable) {
      String key = variables.map((v) => (row[v] ?? false) ? '1' : '0').join();
      cells[key] = row[resultColumn] ?? false;
    }

    return KarnaughMap(
      numVariables: variables.length,
      variables: variables,
      cells: cells,
    );
  }

  String getMinimizedExpression() {
    if (numVariables < 2 || numVariables > 4) {
      return "Simplification not supported for ${numVariables} variables";
    }

    List<String> minterms = [];
    cells.forEach((key, value) {
      if (value) {
        minterms.add(key);
      }
    });

    if (minterms.isEmpty) return "0";
    if (minterms.length == (1 << numVariables)) return "1";

    // Simple grouping algorithm for basic cases
    return _findGroups(minterms);
  }

  String _findGroups(List<String> minterms) {
    if (minterms.isEmpty) return "0";

    List<String> groups = [];
    List<String> remaining = List.from(minterms);

    // Try to find pairs, quads, etc.
    for (
      int groupSize = (1 << (numVariables - 1));
      groupSize >= 1;
      groupSize ~/= 2
    ) {
      List<String> newGroups = _findGroupsOfSize(remaining, groupSize);
      groups.addAll(newGroups);

      // Remove covered terms
      for (String group in newGroups) {
        List<String> coveredTerms = _getTermsCoveredByGroup(group, groupSize);
        remaining.removeWhere((term) => coveredTerms.contains(term));
      }
    }

    if (groups.isEmpty) {
      // Fallback: individual minterms
      groups = minterms.map((m) => _mintermToExpression(m)).toList();
    }

    return groups.join(' ∨ ');
  }

  List<String> _findGroupsOfSize(List<String> terms, int groupSize) {
    List<String> groups = [];

    if (groupSize == 1) {
      return terms.map((t) => _mintermToExpression(t)).toList();
    }

    // For larger groups, implement proper grouping logic
    // This is a simplified version
    return groups;
  }

  List<String> _getTermsCoveredByGroup(String group, int groupSize) {
    // Implementation for getting all terms covered by a group
    return [];
  }

  String _mintermToExpression(String minterm) {
    List<String> terms = [];
    for (int i = 0; i < minterm.length; i++) {
      if (minterm[i] == '1') {
        terms.add(variables[i]);
      } else {
        terms.add('¬${variables[i]}');
      }
    }
    return terms.join(' ∧ ');
  }

  Widget buildKarnaughTable(
    BuildContext context, {
    Function(String)? onCellTap,
  }) {
    if (numVariables == 2) {
      return _build2VarTable(context, onCellTap);
    } else if (numVariables == 3) {
      return _build3VarTable(context, onCellTap);
    } else if (numVariables == 4) {
      return _build4VarTable(context, onCellTap);
    } else {
      return Text('Karnaugh maps only supported for 2-4 variables');
    }
  }

  Widget _build2VarTable(BuildContext context, Function(String)? onCellTap) {
    List<String> rowCodes = _getGrayCode(1); // [0, 1]
    List<String> colCodes = _getGrayCode(1); // [0, 1]

    return Column(
      children: [
        // Header
        Row(
          children: [
            Container(width: 60, height: 40), // Corner space
            Container(
              width: 60,
              height: 40,
              child: Center(child: Text('${variables[1]}=0')),
            ),
            Container(
              width: 60,
              height: 40,
              child: Center(child: Text('${variables[1]}=1')),
            ),
          ],
        ),
        // Rows
        ...rowCodes.asMap().entries.map((rowEntry) {
          return Row(
            children: [
              Container(
                width: 60,
                height: 60,
                child: Center(child: Text('${variables[0]}=${rowEntry.value}')),
              ),
              ...colCodes.asMap().entries.map((colEntry) {
                String key = rowEntry.value + colEntry.value;
                bool value = cells[key] ?? false;
                return GestureDetector(
                  onTap: onCellTap != null ? () => onCellTap(key) : null,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      color: value ? Colors.green.shade200 : Colors.white,
                    ),
                    child: Center(child: Text(value ? '1' : '0')),
                  ),
                );
              }).toList(),
            ],
          );
        }).toList(),
      ],
    );
  }

  Widget _build3VarTable(BuildContext context, Function(String)? onCellTap) {
    List<String> rowCodes = _getGrayCode(1); // [0, 1]
    List<String> colCodes = _getGrayCode(2); // [00, 01, 11, 10]

    return Column(
      children: [
        // Header
        Row(
          children: [
            Container(width: 80, height: 40), // Corner space
            ...colCodes
                .map(
                  (code) => Container(
                    width: 60,
                    height: 40,
                    child: Center(
                      child: Text('${variables[1]}${variables[2]}=$code'),
                    ),
                  ),
                )
                .toList(),
          ],
        ),
        // Rows
        ...rowCodes.asMap().entries.map((rowEntry) {
          return Row(
            children: [
              Container(
                width: 80,
                height: 60,
                child: Center(child: Text('${variables[0]}=${rowEntry.value}')),
              ),
              ...colCodes.map((colCode) {
                String key = rowEntry.value + colCode;
                bool value = cells[key] ?? false;
                return GestureDetector(
                  onTap: onCellTap != null ? () => onCellTap(key) : null,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      color: value ? Colors.green.shade200 : Colors.white,
                    ),
                    child: Center(child: Text(value ? '1' : '0')),
                  ),
                );
              }).toList(),
            ],
          );
        }).toList(),
      ],
    );
  }

  Widget _build4VarTable(BuildContext context, Function(String)? onCellTap) {
    List<String> rowCodes = _getGrayCode(2); // [00, 01, 11, 10]
    List<String> colCodes = _getGrayCode(2); // [00, 01, 11, 10]

    return Column(
      children: [
        // Header
        Row(
          children: [
            Container(width: 80, height: 40), // Corner space
            ...colCodes
                .map(
                  (code) => Container(
                    width: 60,
                    height: 40,
                    child: Center(
                      child: Text('${variables[2]}${variables[3]}=$code'),
                    ),
                  ),
                )
                .toList(),
          ],
        ),
        // Rows
        ...rowCodes.asMap().entries.map((rowEntry) {
          return Row(
            children: [
              Container(
                width: 80,
                height: 60,
                child: Center(
                  child: Text(
                    '${variables[0]}${variables[1]}=${rowEntry.value}',
                  ),
                ),
              ),
              ...colCodes.map((colCode) {
                String key = rowEntry.value + colCode;
                bool value = cells[key] ?? false;
                return GestureDetector(
                  onTap: onCellTap != null ? () => onCellTap(key) : null,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      color: value ? Colors.green.shade200 : Colors.white,
                    ),
                    child: Center(child: Text(value ? '1' : '0')),
                  ),
                );
              }).toList(),
            ],
          );
        }).toList(),
      ],
    );
  }
}

class KarnaughMapPage extends StatefulWidget {
  @override
  State<KarnaughMapPage> createState() => _KarnaughMapPageState();
}

class _KarnaughMapPageState extends State<KarnaughMapPage> {
  int _currentMode = 0; // 0: Expression, 1: Truth Table, 2: Karnaugh Map

  // Mode 1: Expression input
  final TextEditingController _expressionController = TextEditingController();
  final FocusNode _expressionFocusNode = FocusNode();

  // Mode 2: Truth table input
  List<String> _truthTableVariables = ['A', 'B'];
  List<Map<String, dynamic>> _truthTableData = [];

  // Mode 3: Karnaugh map input
  List<String> _karnaughVariables = ['A', 'B'];
  KarnaughMap? _editableKarnaughMap;

  // Results
  KarnaughMap? _resultKarnaughMap;
  String _minimizedExpression = '';
  List<Map<String, dynamic>>? _generatedTruthTable;

  final Map<String, String> _gateSymbols = {
    'ET': '∧',
    'OU': '∨',
    'NON': '¬',
    'XOR': '⊕',
    'IMPLIQUE': '→',
    'BICONDITIONNELLE': '↔',
  };

  @override
  void initState() {
    super.initState();
    _initializeTruthTable();
    _initializeKarnaughMap();
  }

  void _initializeTruthTable() {
    _truthTableData.clear();
    int numRows = 1 << _truthTableVariables.length;

    for (int i = 0; i < numRows; i++) {
      Map<String, dynamic> row = {};
      for (int j = 0; j < _truthTableVariables.length; j++) {
        bool value = (i & (1 << (_truthTableVariables.length - 1 - j))) != 0;
        row[_truthTableVariables[j]] = value;
      }
      row['Result'] = false; // Default result
      _truthTableData.add(row);
    }
  }

  void _initializeKarnaughMap() {
    Map<String, bool> cells = {};
    int numRows = 1 << _karnaughVariables.length;

    for (int i = 0; i < numRows; i++) {
      String key = '';
      for (int j = 0; j < _karnaughVariables.length; j++) {
        bool value = (i & (1 << (_karnaughVariables.length - 1 - j))) != 0;
        key += value ? '1' : '0';
      }
      cells[key] = false;
    }

    _editableKarnaughMap = KarnaughMap(
      numVariables: _karnaughVariables.length,
      variables: _karnaughVariables,
      cells: cells,
    );
  }

  void _insertGate(String gate) {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          _gateSymbols[gate]! +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + _gateSymbols[gate]!.length,
      );
    });
  }

  void _insertVariable(String variable) {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          variable +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + variable.length,
      );
    });
  }

  void _insertParenthesis(String paren) {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          paren +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + paren.length,
      );
    });
  }

  void _deleteCharacter() {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int deletePosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      if (deletePosition > 0) {
        final newText =
            text.substring(0, deletePosition - 1) +
            text.substring(
              selection.isValid && selection.end >= 0
                  ? selection.end
                  : deletePosition,
            );

        _expressionController.text = newText;
        _expressionController.selection = TextSelection.collapsed(
          offset: deletePosition - 1,
        );
      }
    });
  }

  void _clearExpression() {
    _expressionFocusNode.requestFocus();
    _expressionController.clear();
  }

  void _processExpressionMode() {
    String expression = _expressionController.text.trim();
    if (expression.isEmpty) return;

    List<String> variables = TruthTableExpression.getVariables(expression);
    if (variables.length < 2 || variables.length > 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Les tables de Karnaugh ne sont supportées que pour 2-4 variables',
          ),
        ),
      );
      return;
    }

    setState(() {
      _resultKarnaughMap = KarnaughMap.fromExpression(expression, variables);
      _minimizedExpression = _resultKarnaughMap!.getMinimizedExpression();
    });
  }

  void _processTruthTableMode() {
    if (_truthTableData.isEmpty) return;

    setState(() {
      _resultKarnaughMap = KarnaughMap.fromTruthTable(
        _truthTableData,
        _truthTableVariables,
        'Result',
      );
      _minimizedExpression = _resultKarnaughMap!.getMinimizedExpression();
    });
  }

  void _processKarnaughMapMode() {
    if (_editableKarnaughMap == null) return;

    setState(() {
      _resultKarnaughMap = _editableKarnaughMap;
      _minimizedExpression = _resultKarnaughMap!.getMinimizedExpression();

      // Generate truth table
      _generatedTruthTable = [];
      _resultKarnaughMap!.cells.forEach((key, value) {
        Map<String, dynamic> row = {};
        for (int i = 0; i < key.length; i++) {
          row[_karnaughVariables[i]] = key[i] == '1';
        }
        row['Result'] = value;
        _generatedTruthTable!.add(row);
      });

      // Sort truth table
      _generatedTruthTable!.sort((a, b) {
        String keyA = _karnaughVariables.map((v) => a[v] ? '1' : '0').join();
        String keyB = _karnaughVariables.map((v) => b[v] ? '1' : '0').join();
        return int.parse(keyA, radix: 2).compareTo(int.parse(keyB, radix: 2));
      });
    });
  }

  void _updateTruthTableVariables(int count) {
    setState(() {
      _truthTableVariables = List.generate(
        count,
        (i) => String.fromCharCode(65 + i),
      );
      _initializeTruthTable();
    });
  }

  void _updateKarnaughVariables(int count) {
    setState(() {
      _karnaughVariables = List.generate(
        count,
        (i) => String.fromCharCode(65 + i),
      );
      _initializeKarnaughMap();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Générateur de table de Karnaugh',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: 24),

          // Mode selection
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ToggleButtons(
              isSelected: [
                _currentMode == 0,
                _currentMode == 1,
                _currentMode == 2,
              ],
              onPressed: (index) {
                setState(() {
                  _currentMode = index;
                  _resultKarnaughMap = null;
                  _minimizedExpression = '';
                  _generatedTruthTable = null;
                });
              },
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text('Expression'),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text('Table de vérité'),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text('table de Karnaugh'),
                ),
              ],
            ),
          ),

          SizedBox(height: 24),

          // Mode-specific input
          if (_currentMode == 0) ...[
            _buildExpressionMode(),
          ] else if (_currentMode == 1) ...[
            _buildTruthTableMode(),
          ] else if (_currentMode == 2) ...[
            _buildKarnaughMapMode(),
          ],

          SizedBox(height: 32),

          // Results section
          if (_resultKarnaughMap != null) ...[
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Résultats',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),

                    // Karnaugh Map
                    Text(
                      'table de Karnaugh:',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: _resultKarnaughMap!.buildKarnaughTable(context),
                    ),

                    SizedBox(height: 24),

                    // Minimized Expression
                    Text(
                      'Expression simplifiée:',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    SelectableText(
                      _minimizedExpression.isNotEmpty
                          ? _minimizedExpression
                          : 'Aucune simplification trouvée',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontFamily: 'monospace',
                        backgroundColor: Colors.grey.shade100,
                      ),
                    ),

                    // Truth table for Karnaugh map mode
                    if (_currentMode == 2 && _generatedTruthTable != null) ...[
                      SizedBox(height: 24),
                      Text(
                        'Table de vérité correspondante:',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          border: TableBorder.all(color: Colors.grey),
                          columns: [
                            ..._karnaughVariables.map(
                              (v) => DataColumn(
                                label: Text(
                                  v,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            DataColumn(
                              label: Text(
                                'Résultat',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                          rows: _generatedTruthTable!.map((row) {
                            return DataRow(
                              cells: [
                                ..._karnaughVariables.map(
                                  (v) => DataCell(
                                    Text((row[v] ?? false) ? '1' : '0'),
                                  ),
                                ),
                                DataCell(
                                  Text((row['Result'] ?? false) ? '1' : '0'),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildExpressionMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mode 1: À partir d\'une expression logique',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),

        TextField(
          controller: _expressionController,
          focusNode: _expressionFocusNode,
          decoration: InputDecoration(
            labelText: 'Expression logique',
            hintText:
                'Saisissez l\'expression en utilisant les variables A, B, C, D',
            border: OutlineInputBorder(),
          ),
          maxLines: 2,
        ),

        SizedBox(height: 20),

        // Gate buttons (reusing the same design as TruthTablePage)
        Text(
          'Portes logiques :',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _gateSymbols.entries
              .map(
                (entry) => ElevatedButton(
                  onPressed: () => _insertGate(entry.key),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade100,
                  ),
                  child: Text('${entry.value} ${entry.key}'),
                ),
              )
              .toList(),
        ),

        SizedBox(height: 16),

        // Variable and parenthesis buttons (reusing the same design as TruthTablePage)
        Text(
          'Variables et Parenthèses:',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...['A', 'B', 'C', 'D', 'E', 'F']
                .map(
                  (variable) => ElevatedButton(
                    onPressed: () => _insertVariable(variable),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade100,
                    ),
                    child: Text(variable),
                  ),
                )
                .toList(),
            ElevatedButton(
              onPressed: () => _insertParenthesis('('),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade100,
              ),
              child: Text('('),
            ),
            ElevatedButton(
              onPressed: () => _insertParenthesis(')'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade100,
              ),
              child: Text(')'),
            ),
            ElevatedButton(
              onPressed: _deleteCharacter,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade100,
              ),
              child: Icon(Icons.backspace),
            ),
            ElevatedButton(
              onPressed: _clearExpression,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade200,
              ),
              child: Icon(Icons.clear_all),
            ),
          ],
        ),

        SizedBox(height: 24),

        ElevatedButton.icon(
          onPressed: _processExpressionMode,
          icon: Icon(Icons.grid_3x3),
          label: Text('Générer la table de Karnaugh'),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildTruthTableMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mode 2: À partir d\'une table de vérité',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),

        Row(
          children: [
            Text('Nombre de variables: '),
            DropdownButton<int>(
              value: _truthTableVariables.length,
              items: [2, 3, 4]
                  .map(
                    (count) => DropdownMenuItem(
                      value: count,
                      child: Text(count.toString()),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  _updateTruthTableVariables(value);
                }
              },
            ),
          ],
        ),

        SizedBox(height: 16),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            border: TableBorder.all(color: Colors.grey),
            columns: [
              ..._truthTableVariables.map(
                (v) => DataColumn(
                  label: Text(v, style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              DataColumn(
                label: Text(
                  'Résultat',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
            rows: _truthTableData.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> row = entry.value;

              return DataRow(
                cells: [
                  ..._truthTableVariables.map(
                    (v) => DataCell(Text((row[v] ?? false) ? '1' : '0')),
                  ),
                  DataCell(
                    Checkbox(
                      value: row['Result'] ?? false,
                      onChanged: (value) {
                        setState(() {
                          _truthTableData[index]['Result'] = value ?? false;
                        });
                      },
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),

        SizedBox(height: 20),

        ElevatedButton.icon(
          onPressed: _processTruthTableMode,
          icon: Icon(Icons.grid_3x3),
          label: Text('Générer la table de Karnaugh'),
        ),
      ],
    );
  }

  Widget _buildKarnaughMapMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mode 3: Compléter une table de Karnaugh',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),

        Row(
          children: [
            Text('Nombre de variables: '),
            DropdownButton<int>(
              value: _karnaughVariables.length,
              items: [2, 3, 4]
                  .map(
                    (count) => DropdownMenuItem(
                      value: count,
                      child: Text(count.toString()),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  _updateKarnaughVariables(value);
                }
              },
            ),
          ],
        ),

        SizedBox(height: 16),

        Text('Cliquez sur les cellules pour changer leur valeur:'),
        SizedBox(height: 12),

        if (_editableKarnaughMap != null)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: _editableKarnaughMap!.buildKarnaughTable(
              context,
              onCellTap: (key) {
                setState(() {
                  _editableKarnaughMap!.cells[key] =
                      !(_editableKarnaughMap!.cells[key] ?? false);
                });
              },
            ),
          ),

        SizedBox(height: 20),

        ElevatedButton.icon(
          onPressed: _processKarnaughMapMode,
          icon: Icon(Icons.table_chart),
          label: Text('Trouver l\'expression simplifiée'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _expressionController.dispose();
    _expressionFocusNode.dispose();
    super.dispose();
  }
}

// ----------------------------------- Calculateur de Matrices ----------------------------------- //

class Matrix {
  final List<List<double>> data;
  final int rows;
  final int cols;

  Matrix(this.rows, this.cols)
    : data = List.generate(rows, (_) => List.filled(cols, 0.0));

  Matrix.from(List<List<double>> input)
    : data = input,
      rows = input.length,
      cols = input.isEmpty ? 0 : input[0].length;

  double get(int row, int col) => data[row][col];
  void set(int row, int col, double value) => data[row][col] = value;

  Matrix operator +(Matrix other) {
    if (rows != other.rows || cols != other.cols) {
      throw ArgumentError(
        'Les matrices doivent avoir les mêmes dimensions pour l\'addition',
      );
    }
    Matrix result = Matrix(rows, cols);
    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        result.set(i, j, get(i, j) + other.get(i, j));
      }
    }
    return result;
  }

  Matrix operator -(Matrix other) {
    if (rows != other.rows || cols != other.cols) {
      throw ArgumentError(
        'Les matrices doivent avoir les mêmes dimensions pour la soustraction',
      );
    }
    Matrix result = Matrix(rows, cols);
    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        result.set(i, j, get(i, j) - other.get(i, j));
      }
    }
    return result;
  }

  Matrix operator *(Matrix other) {
    if (cols != other.rows) {
      throw ArgumentError(
        'Le nombre de colonnes de la première matrice doit égaler le nombre de lignes de la seconde',
      );
    }
    Matrix result = Matrix(rows, other.cols);
    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < other.cols; j++) {
        double sum = 0;
        for (int k = 0; k < cols; k++) {
          sum += get(i, k) * other.get(k, j);
        }
        result.set(i, j, sum);
      }
    }
    return result;
  }

  Matrix scalarMultiply(double scalar) {
    Matrix result = Matrix(rows, cols);
    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        result.set(i, j, get(i, j) * scalar);
      }
    }
    return result;
  }

  @override
  String toString() {
    return data
        .map((row) => row.map((e) => e.toStringAsFixed(2)).join('\t'))
        .join('\n');
  }
}

class MatrixExpressionParser {
  static final RegExp _variablePattern = RegExp(r'[A-Z]');

  static List<String> getVariables(String expression) {
    Set<String> variables = {};
    for (Match match in _variablePattern.allMatches(expression)) {
      variables.add(match.group(0)!);
    }
    return variables.toList()..sort();
  }

  static String? validateExpression(String expression) {
    if (expression.trim().isEmpty) {
      return 'L\'expression ne peut pas être vide';
    }

    // Vérifier les caractères autorisés
    if (!RegExp(r'^[A-Z\+\-\*\d\.\s\(\)]+$').hasMatch(expression)) {
      return 'Expression invalide: utilisez seulement des lettres majuscules, +, -, *, des nombres et des parenthèses';
    }

    // Vérifier l'équilibrage des parenthèses
    int openParens = 0;
    for (int i = 0; i < expression.length; i++) {
      if (expression[i] == '(') openParens++;
      if (expression[i] == ')') openParens--;
      if (openParens < 0) return 'Parenthèses non équilibrées';
    }
    if (openParens != 0) return 'Parenthèses non équilibrées';

    return null;
  }

  static Matrix? evaluateExpression(
    String expression,
    Map<String, Matrix> matrices,
  ) {
    try {
      return _evaluateRecursive(expression.replaceAll(' ', ''), matrices);
    } catch (e) {
      print('Erreur d\'évaluation: $e');
      return null;
    }
  }

  static Matrix? _evaluateRecursive(
    String expression,
    Map<String, Matrix> matrices,
  ) {
    // Cas de base : variable simple
    if (matrices.containsKey(expression)) {
      return matrices[expression];
    }

    // Gérer les parenthèses
    if (expression.contains('(')) {
      return _evaluateWithParentheses(expression, matrices);
    }

    // Gérer la multiplication scalaire (ex: 2*A ou 3*B)
    RegExp scalarPattern = RegExp(r'^(\d+(?:\.\d+)?)\*([A-Z])$');
    Match? scalarMatch = scalarPattern.firstMatch(expression);
    if (scalarMatch != null) {
      double scalar = double.parse(scalarMatch.group(1)!);
      String variable = scalarMatch.group(2)!;
      if (matrices.containsKey(variable)) {
        return matrices[variable]!.scalarMultiply(scalar);
      }
    }

    // Trouver l'opérateur principal (+ ou - avec la priorité la plus basse)
    int operatorIndex = _findMainOperator(expression);
    if (operatorIndex != -1) {
      String leftExpr = expression.substring(0, operatorIndex);
      String rightExpr = expression.substring(operatorIndex + 1);
      String operator = expression[operatorIndex];

      Matrix? leftMatrix = _evaluateRecursive(leftExpr, matrices);
      Matrix? rightMatrix = _evaluateRecursive(rightExpr, matrices);

      if (leftMatrix != null && rightMatrix != null) {
        switch (operator) {
          case '+':
            return leftMatrix + rightMatrix;
          case '-':
            return leftMatrix - rightMatrix;
          case '*':
            return leftMatrix * rightMatrix;
        }
      }
    }

    return null;
  }

  static Matrix? _evaluateWithParentheses(
    String expression,
    Map<String, Matrix> matrices,
  ) {
    // Trouver les parenthèses les plus internes
    int lastOpen = -1;
    int firstClose = -1;

    for (int i = 0; i < expression.length; i++) {
      if (expression[i] == '(') {
        lastOpen = i;
      } else if (expression[i] == ')' && lastOpen != -1) {
        firstClose = i;
        break;
      }
    }

    if (lastOpen != -1 && firstClose != -1) {
      String innerExpr = expression.substring(lastOpen + 1, firstClose);
      Matrix? innerResult = _evaluateRecursive(innerExpr, matrices);

      if (innerResult != null) {
        // Créer une variable temporaire pour le résultat
        String tempVar = '_TEMP${DateTime.now().millisecondsSinceEpoch}';
        Map<String, Matrix> newMatrices = Map.from(matrices);
        newMatrices[tempVar] = innerResult;

        // Remplacer l'expression entre parenthèses par la variable temporaire
        String newExpression =
            expression.substring(0, lastOpen) +
            tempVar +
            expression.substring(firstClose + 1);

        return _evaluateRecursive(newExpression, newMatrices);
      }
    }

    return null;
  }

  static int _findMainOperator(String expression) {
    int level = 0;
    int lastAddSub = -1;
    int lastMult = -1;

    for (int i = expression.length - 1; i >= 0; i--) {
      String c = expression[i];

      if (c == ')')
        level++;
      else if (c == '(')
        level--;
      else if (level == 0) {
        if (c == '+' || c == '-') {
          // Vérifier que ce n'est pas un signe unaire
          if (i == 0 || (i > 0 && '+-*('.contains(expression[i - 1]))) {
            continue; // Signe unaire, ignorer
          }
          lastAddSub = i;
          break; // Addition/soustraction a la priorité la plus basse
        } else if (c == '*' && lastMult == -1) {
          lastMult = i;
        }
      }
    }

    return lastAddSub != -1 ? lastAddSub : lastMult;
  }

  // Fonction utilitaire pour obtenir un caractère
  static String char(String str, int index) {
    return str[index];
  }
}

// Fonction d'extension pour obtenir un caractère
extension StringExtension on String {
  String char(int index) => this[index];
}

class MatrixCalculatorPage extends StatefulWidget {
  @override
  State<MatrixCalculatorPage> createState() => _MatrixCalculatorPageState();
}

class _MatrixCalculatorPageState extends State<MatrixCalculatorPage> {
  final TextEditingController _expressionController = TextEditingController();
  final Map<String, Matrix> _matrices = {};
  final Map<String, List<int>> _matrixDimensions = {};
  final Map<String, List<List<TextEditingController>>> _matrixControllers = {};
  Matrix? _result;
  String? _errorMessage;
  List<String> _variables = [];

  final Map<String, String> _operatorSymbols = {
    'ADDITION': '+',
    'SOUSTRACTION': '-',
    'MULTIPLICATION': '*',
  };

  final FocusNode _expressionFocusNode = FocusNode();

  @override
  void dispose() {
    _expressionController.dispose();
    _expressionFocusNode.dispose();
    _matrixControllers.values.forEach((matrix) {
      matrix.forEach((row) {
        row.forEach((controller) => controller.dispose());
      });
    });
    super.dispose();
  }

  void _insertOperator(String operator) {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          _operatorSymbols[operator]! +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + _operatorSymbols[operator]!.length,
      );
    });
  }

  void _insertVariable(String variable) {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          variable +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + variable.length,
      );
    });
  }

  void _insertParenthesis(String paren) {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      final newText =
          text.substring(0, insertPosition) +
          paren +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + paren.length,
      );
    });
  }

  void _insertScalarMultiplier() {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int insertPosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      // Insert "2*" as an example of scalar multiplication
      const scalarExample = '2*';
      final newText =
          text.substring(0, insertPosition) +
          scalarExample +
          text.substring(
            selection.isValid && selection.end >= 0
                ? selection.end
                : insertPosition,
          );

      _expressionController.text = newText;
      _expressionController.selection = TextSelection.collapsed(
        offset: insertPosition + scalarExample.length,
      );
    });
  }

  void _deleteCharacter() {
    _expressionFocusNode.requestFocus();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final text = _expressionController.text;
      final selection = _expressionController.selection;

      int deletePosition = selection.isValid && selection.start >= 0
          ? selection.start
          : text.length;

      if (deletePosition > 0) {
        final newText =
            text.substring(0, deletePosition - 1) +
            text.substring(
              selection.isValid && selection.end >= 0
                  ? selection.end
                  : deletePosition,
            );

        _expressionController.text = newText;
        _expressionController.selection = TextSelection.collapsed(
          offset: deletePosition - 1,
        );
      }
    });
  }

  void _clearExpression() {
    _expressionFocusNode.requestFocus();
    _expressionController.clear();
  }

  void _parseExpression() {
    String expression = _expressionController.text.trim();
    String? error = MatrixExpressionParser.validateExpression(expression);

    if (error != null) {
      setState(() {
        _errorMessage = error;
        _variables = [];
        _result = null;
      });
      return;
    }

    List<String> newVariables = MatrixExpressionParser.getVariables(expression);

    setState(() {
      _errorMessage = null;
      _variables = newVariables;
      _result = null;

      // Supprimer les matrices qui ne sont plus utilisées
      Set<String> currentVariables = Set.from(_variables);
      List<String> toRemove = _matrices.keys
          .where((key) => !currentVariables.contains(key))
          .toList();

      for (String key in toRemove) {
        _matrices.remove(key);
        _matrixDimensions.remove(key);
        if (_matrixControllers.containsKey(key)) {
          _matrixControllers[key]!.forEach((row) {
            row.forEach((controller) => controller.dispose());
          });
          _matrixControllers.remove(key);
        }
      }

      // Initialiser les nouvelles variables avec des dimensions par défaut
      for (String variable in _variables) {
        if (!_matrixDimensions.containsKey(variable)) {
          _matrixDimensions[variable] = [2, 2]; // Défaut: 2x2
          _createMatrixControllers(variable, 2, 2);
        }
      }
    });
  }

  void _createMatrixControllers(String variable, int rows, int cols) {
    // Supprimer les anciens contrôleurs
    if (_matrixControllers.containsKey(variable)) {
      _matrixControllers[variable]!.forEach((row) {
        row.forEach((controller) => controller.dispose());
      });
    }

    // Créer de nouveaux contrôleurs
    List<List<TextEditingController>> controllers = [];
    for (int i = 0; i < rows; i++) {
      List<TextEditingController> row = [];
      for (int j = 0; j < cols; j++) {
        row.add(TextEditingController(text: '0'));
      }
      controllers.add(row);
    }
    _matrixControllers[variable] = controllers;
  }

  void _updateMatrixDimensions(String variable, int rows, int cols) {
    setState(() {
      _matrixDimensions[variable] = [rows, cols];
      _createMatrixControllers(variable, rows, cols);
      _result = null; // Reset result when dimensions change
    });
  }

  void _calculateResult() {
    if (_variables.isEmpty) {
      setState(() {
        _errorMessage = 'Aucune variable trouvée dans l\'expression';
        _result = null;
      });
      return;
    }

    // Construire les matrices à partir des contrôleurs
    Map<String, Matrix> matrices = {};

    for (String variable in _variables) {
      List<int> dimensions = _matrixDimensions[variable]!;
      Matrix matrix = Matrix(dimensions[0], dimensions[1]);

      try {
        for (int i = 0; i < dimensions[0]; i++) {
          for (int j = 0; j < dimensions[1]; j++) {
            String value = _matrixControllers[variable]![i][j].text.trim();
            double numValue = value.isEmpty ? 0.0 : double.parse(value);
            matrix.set(i, j, numValue);
          }
        }
        matrices[variable] = matrix;
      } catch (e) {
        setState(() {
          _errorMessage =
              'Erreur dans les valeurs de la matrice $variable: ${e.toString()}';
          _result = null;
        });
        return;
      }
    }

    // Évaluer l'expression
    Matrix? result = MatrixExpressionParser.evaluateExpression(
      _expressionController.text.trim(),
      matrices,
    );

    setState(() {
      if (result != null) {
        _result = result;
        _errorMessage = null;
      } else {
        _errorMessage =
            'Impossible d\'évaluer l\'expression. Vérifiez les dimensions des matrices et la syntaxe.';
        _result = null;
      }
    });
  }

  Widget _buildMatrixInput(String variable) {
    List<int> dimensions = _matrixDimensions[variable] ?? [2, 2];
    int rows = dimensions[0];
    int cols = dimensions[1];

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Matrice $variable',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Text('Dimensions: '),
                SizedBox(width: 8),
                DropdownButton<int>(
                  value: rows,
                  items: List.generate(4, (i) => i + 1)
                      .map((i) => DropdownMenuItem(value: i, child: Text('$i')))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      _updateMatrixDimensions(variable, value, cols);
                    }
                  },
                ),
                Text(' × '),
                DropdownButton<int>(
                  value: cols,
                  items: List.generate(4, (i) => i + 1)
                      .map((i) => DropdownMenuItem(value: i, child: Text('$i')))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      _updateMatrixDimensions(variable, rows, value);
                    }
                  },
                ),
              ],
            ),
            SizedBox(height: 16),
            Table(
              border: TableBorder.all(),
              defaultColumnWidth: FixedColumnWidth(80),
              children: List.generate(rows, (i) {
                return TableRow(
                  children: List.generate(cols, (j) {
                    return Padding(
                      padding: EdgeInsets.all(4),
                      child: TextField(
                        controller: _matrixControllers[variable]![i][j],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.all(8),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^-?\d*\.?\d*$'),
                          ),
                        ],
                      ),
                    );
                  }),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultDisplay() {
    if (_result == null) return Container();

    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Résultat: ${_expressionController.text}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Table(
                border: TableBorder.all(color: Colors.blue.withOpacity(0.3)),
                defaultColumnWidth: FixedColumnWidth(100),
                children: List.generate(_result!.rows, (i) {
                  return TableRow(
                    children: List.generate(_result!.cols, (j) {
                      return Padding(
                        padding: EdgeInsets.all(12),
                        child: Text(
                          _result!.get(i, j).toStringAsFixed(2),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      );
                    }),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Calculateur de Matrices',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: 24),

          // Expression input
          TextField(
            controller: _expressionController,
            focusNode: _expressionFocusNode,
            decoration: InputDecoration(
              labelText: 'Expression matricielle',
              hintText:
                  'Saisissez l\'expression en utilisant les variables A, B, C, etc.',
              border: OutlineInputBorder(),
            ),
            maxLines: 2,
          ),

          SizedBox(height: 20),

          // Matrix operator buttons
          Text(
            'Opérateurs matriciels :',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                _operatorSymbols.entries
                    .map(
                      (entry) => ElevatedButton(
                        onPressed: () => _insertOperator(entry.key),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade100,
                        ),
                        child: Text('${entry.value} ${entry.key}'),
                      ),
                    )
                    .toList()
                  ..add(
                    ElevatedButton(
                      onPressed: _insertScalarMultiplier,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple.shade100,
                      ),
                      child: Text('2* SCALAIRE'),
                    ),
                  ),
          ),

          SizedBox(height: 16),

          // Variable and parenthesis buttons (reused from truth table)
          Text(
            'Variables et Parenthèses:',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...['A', 'B', 'C', 'D', 'E', 'F']
                  .map(
                    (variable) => ElevatedButton(
                      onPressed: () => _insertVariable(variable),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade100,
                      ),
                      child: Text(variable),
                    ),
                  )
                  .toList(),
              ElevatedButton(
                onPressed: () => _insertParenthesis('('),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade100,
                ),
                child: Text('('),
              ),
              ElevatedButton(
                onPressed: () => _insertParenthesis(')'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade100,
                ),
                child: Text(')'),
              ),
              ElevatedButton(
                onPressed: _deleteCharacter,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade100,
                ),
                child: Icon(Icons.backspace),
              ),
              ElevatedButton(
                onPressed: _clearExpression,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade200,
                ),
                child: Icon(Icons.clear_all),
              ),
            ],
          ),

          SizedBox(height: 24),

          // Parse button
          ElevatedButton.icon(
            onPressed: _parseExpression,
            icon: Icon(Icons.analytics),
            label: Text('Analyser l\'expression'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),

          SizedBox(height: 24),

          // Error display
          if (_errorMessage != null) ...[
            Card(
              color: Colors.red.shade50,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.error, color: Colors.red),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(color: Colors.red.shade700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
          ],

          // Matrix inputs
          if (_variables.isNotEmpty) ...[
            Text(
              'Matrices détectées:',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),

            ..._variables
                .map(
                  (variable) => Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: _buildMatrixInput(variable),
                  ),
                )
                .toList(),

            SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: _calculateResult,
              icon: Icon(Icons.calculate),
              label: Text('Calculer le résultat'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),

            SizedBox(height: 32),
          ],

          // Result display
          _buildResultDisplay(),
        ],
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Text(
          'Paramètres\n\nApplication Outils Mathématiques\nVersion : 2.0.0\n\nUne boîte à outils complète pour les opérations mathématiques, les conversions et la génération de tables de vérité.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
