import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/features/signup/data/services/user_service.dart';
import '/core/shared/repositories/user_repository.dart';
import '/core/shared/models/user_model.dart';
import '/core/shared/utils/password_hashing.dart';
import '/core/shared/utils/validators.dart';
import '/core/theme/colours.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final UserService _userService = UserService();
  final UserRepository _userRepository = UserRepository();

  bool _isEmailTaken = false;
  bool _obscurePassword = true;
  bool _hasMinLength = false;
  bool _hasLowerAndUpper = false;
  bool _hasNumber = false;
  bool _hasSpecialChar = false;

  final _key = GlobalKey<FormState>();

  final TextEditingController _emailControl = TextEditingController();
  final TextEditingController _dayControl = TextEditingController();
  final TextEditingController _monthControl = TextEditingController();
  final TextEditingController _yearControl = TextEditingController();
  final TextEditingController _pwControl = TextEditingController();

  final FocusNode _emailNode = FocusNode();
  final FocusNode _dayNode = FocusNode();
  final FocusNode _monthNode = FocusNode();
  final FocusNode _yearNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _emailControl.addListener(_validateEmail);
    _pwControl.addListener(_validatePassword);
  }

  void _validateEmail() async {
    if (!_emailNode.hasFocus) {
      final email = _emailControl.text;

      if (Validators.validateEmail(email) != null) return;

      final user = await _userRepository.searchUser(email);
      setState(() {
        _isEmailTaken = (user != null);
      });
    }
  }

  void _validatePassword() {
    final pw = _pwControl.text;

    setState(() {
      _hasMinLength = Validators.hasMinLength(pw);
      _hasLowerAndUpper = Validators.hasLowerAndUpper(pw);
      _hasNumber = Validators.hasNumber(pw);
      _hasSpecialChar = Validators.hasSpecialChar(pw);
    });
  }

  void _submitForm() async {
    final bool isEmailValid = _key.currentState?.validate() ?? false;
    final String password = _pwControl.text;

    final bool isCredentialsValid = Validators.validateCredentials(
      isEmailValid,
      password,
    );

    if (isCredentialsValid && !_isEmailTaken) {
      final String dob =
          '${_dayControl.text}-${_monthControl.text}-${_yearControl.text}';

      final newUser = UserModel(
        email: _emailControl.text,
        dob: dob,
        password: PasswordHashing.hash(_pwControl.text),
        createdAt: DateTime.timestamp().toIso8601String(),
      );

      final String? callService = await _userService.createUser(newUser);

      if (mounted && callService == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Success!")));
      }
    }
  }

  @override
  void dispose() {
    _dayControl.dispose();
    _monthControl.dispose();
    _yearControl.dispose();
    _pwControl.dispose();

    _dayNode.dispose();
    _monthNode.dispose();
    _yearNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: 40,
        leading: Center(
          child: CircleAvatar(
            backgroundColor: AppColours.secondary,
            radius: 24,
            child: BackButton(
              color: AppColours.background,
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 32.0,
            ),

            child: Form(
              key: _key,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  const Text(
                    'CREATE NEW ACCOUNT',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColours.background,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Enter email:',
                    style: TextStyle(
                      color: AppColours.background,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextFormField(
                    controller: _emailControl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'example@gmail.com',
                      hintStyle: TextStyle(color: Colors.grey),
                      helperText: '',
                      errorText: _isEmailTaken
                          ? 'This email is already registered.'
                          : null,
                      errorStyle: TextStyle(fontWeight: FontWeight.bold),
                      prefixIcon: Icon(Icons.email_outlined),
                      border: UnderlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.zero),
                      ),
                      filled: true,
                      fillColor: AppColours.background,
                    ),
                    validator: Validators.validateEmail,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Enter date of birth (DD/MM/YYYY):',
                    style: TextStyle(
                      color: AppColours.background,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: dobField(
                          _dayControl,
                          _dayNode,
                          _monthNode,
                          2,
                          1,
                          31,
                          'Day',
                        ),
                      ),

                      Expanded(
                        child: dobField(
                          _monthControl,
                          _monthNode,
                          _yearNode,
                          2,
                          1,
                          12,
                          'Month',
                        ),
                      ),

                      Expanded(
                        child: dobField(
                          _yearControl,
                          _yearNode,
                          null,
                          4,
                          DateTime.now().year - 100,
                          DateTime.now().year,
                          'Year',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Enter password:',
                    style: TextStyle(
                      color: AppColours.background,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextFormField(
                    controller: _pwControl,
                    obscureText: _obscurePassword,
                    autofillHints: null,
                    autocorrect: false,
                    enableSuggestions: false,
                    enableInteractiveSelection: false,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      errorStyle: TextStyle(fontWeight: FontWeight.bold),
                      prefixIcon: Icon(Icons.lock_outlined),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      border: UnderlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.zero),
                      ),
                      filled: true,
                      fillColor: AppColours.background,
                    ),
                    validator: Validators.validatePassword,
                  ),

                  const SizedBox(height: 8),

                  passwordRule('Minimum 8 characters long', _hasMinLength),
                  passwordRule(
                    'Both lowercase and capital letters',
                    _hasLowerAndUpper,
                  ),
                  passwordRule('Includes numbers', _hasNumber),
                  passwordRule('Includes special characters', _hasSpecialChar),

                  const SizedBox(height: 24),

                  ElevatedButton(
                    onPressed: () {
                      _submitForm();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      backgroundColor: AppColours.secondary,
                      foregroundColor: AppColours.background,
                    ),
                    child: const Text(
                      "CREATE ACCOUNT",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      backgroundColor: AppColours.primary,
    );
  }

  DropdownMenuItem<String> dropdownItem(String item) =>
      DropdownMenuItem(value: item, child: Text(item));

  TextFormField dobField(
    TextEditingController ctrl,
    FocusNode node,
    FocusNode? next,
    int maxLen,
    int min,
    int max,
    String label,
  ) {
    node.addListener(() {
      if (!node.hasFocus) {
        Validators.validateDOB(ctrl, min, max);
      }
    });

    return TextFormField(
      controller: ctrl,
      focusNode: node,
      enableInteractiveSelection: false,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(maxLen),
      ],
      decoration: InputDecoration(
        labelText: label,
        helperText: '',
        errorStyle: TextStyle(fontWeight: FontWeight.bold),
        border: const UnderlineInputBorder(
          borderRadius: BorderRadius.all(Radius.zero),
        ),
        filled: true,
        fillColor: AppColours.background,
      ),
      onChanged: (value) {
        if (value.length == maxLen && next != null) {
          Validators.validateDOB(ctrl, min, max);
          next.requestFocus();
        }
      },
      onFieldSubmitted: (value) {
        Validators.validateDOB(ctrl, min, max);
        if (next != null) next.requestFocus();
      },
      validator: Validators.isEmpty,
    );
  }

  Row passwordRule(String text, bool isMet) => Row(
    children: [
      Icon(
        isMet ? Icons.check_circle : Icons.circle,
        size: 10,
        color: isMet ? Colors.greenAccent : AppColours.background,
      ),

      const SizedBox(width: 10),

      Expanded(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: isMet ? Colors.greenAccent : AppColours.background,
          ),
        ),
      ),
    ],
  );
}
