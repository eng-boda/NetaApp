import 'package:flutter/material.dart';
import 'themes/app_color.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _lastController = TextEditingController();
  String _gender = 'Male';

  int _day = 1;
  String _month = 'January';
  int _year = DateTime.now().year;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;

  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();

  final int stepsCount = 7;

  bool _validateStep(int step) {
    switch (step) {
      case 0:
        return _firstController.text.trim().isNotEmpty &&
            _lastController.text.trim().isNotEmpty;
      case 1:
        return _day >= 1 && _day <= 31 && _month.isNotEmpty;
      case 2:
        return _emailController.text.contains('@') &&
            _emailController.text.contains('.');
      case 3:
        return _passwordController.text.length >= 6 && _confirmPasswordController.text == _passwordController.text;
      case 4:
        return _phoneController.text.trim().length >= 7;
      case 5:
        return _usernameController.text.trim().isNotEmpty;
      default:
        return true;
    }
  }

  void _nextStep() {
    if (_currentStep < stepsCount - 1) {
      if (!_validateStep(_currentStep)) {
        _showSnack('Please fill required fields correctly for this step.');
        return;
      }
      setState(() => _currentStep++);
      _pageController.nextPage(
          duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    } else {
      setState(() => _currentStep = stepsCount - 1);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }


  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  List<int> _yearsList() {
    int start = 1900;
    int end = DateTime.now().year;
    return List<int>.generate(end - start + 1, (i) => start + i).reversed.toList();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _firstController.dispose();
    _lastController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = true;

    final gradientColors =
        isDark ? AppColors.darkGradient : AppColors.lightGradient;

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Column(
              children: [
                _buildStepsIndicator(),
                const SizedBox(height: 20),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _step1NameGender(),
                      _step2Birthday(),
                      _step3Email(),
                      _step4Password(),
                      _step5Phone(),
                      _step6Username(),
                      _step7Success(),
                    ],
                  ),
                ),
                Row(
                  children: [
                    if (_currentStep > 0)
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white24),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: _prevStep,
                          child: const Text('Back'),
                        ),
                      )
                    else
                      const Expanded(child: SizedBox()),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.buttonLight,
                          foregroundColor: AppColors.buttonTextDark,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          if (_currentStep < stepsCount - 2) {
                            _nextStep();
                          } else if (_currentStep == stepsCount - 2) {
                            if (!_validateStep(_currentStep)) {
                              _showSnack('Please fill required fields correctly for this step.');
                              return;
                            }
                            setState(() => _currentStep = stepsCount - 1);
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: Text(
                          _currentStep < stepsCount - 2
                              ? 'ηext'
                              : (_currentStep == stepsCount - 2 ? 'Finish' : 'Done'),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildStepsIndicator() {
    const labels = [
      'Name',
      'Birthday',
      'Email',
      'Password',
      'Phone',
      'Username',
      'Done'
    ];
    return Column(
      children: [
        Row(
          children: List.generate(labels.length, (i) {
            final isActive = i == _currentStep;
            final isCompleted = i < _currentStep;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 4,
                      decoration: BoxDecoration(
                        gradient: (isActive || isCompleted)
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF2995EF),
                                  Color(0xFF8456F6),
                                  Color(0xFFEB0EFC)
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              )
                            : const LinearGradient(
                                colors: [
                                  Colors.white24,
                                  Colors.white24,
                                ],
                              ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      labels[i],
                      style: TextStyle(
                        color: isActive || isCompleted ? Colors.white : Colors.white60,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _step1NameGender() {
    return _stepCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Your name', style: _titleStyle()),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildTextField(_firstController, 'First name'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(_lastController, 'Last name'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Gender', style: _labelStyle()),
          const SizedBox(height: 8),
          _genderToggle(),
        ],
      ),
    );
  }

  Widget _step2Birthday() {
    final months = [
      'January','February','March','April','May','June',
      'July','August','September','October','November','December'
    ];
    return _stepCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Birthday', style: _titleStyle()),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildDropdown<int>(
                  value: _day,
                  items: List<int>.generate(31, (i) => i + 1),
                  onChanged: (v) => setState(() => _day = v ?? 1),
                  hint: 'Day',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildDropdown<String>(
                  value: _month,
                  items: months,
                  onChanged: (v) => setState(() => _month = v ?? months[0]),
                  hint: 'Month',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildDropdown<int>(
                  value: _year,
                  items: _yearsList(),
                  onChanged: (v) => setState(() => _year = v ?? DateTime.now().year),
                  hint: 'Year',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _step3Email() {
    return _stepCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Email address', style: _titleStyle()),
          const SizedBox(height: 16),
          _buildTextField(_emailController, 'Email', keyboardType: TextInputType.emailAddress),
        ],
      ),
    );
  }

  Widget _step4Password() {
    return _stepCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Password', style: _titleStyle()),
          const SizedBox(height: 16),
          _buildTextField(
            _passwordController,
            'Password (min 6 chars)',
            obscure: _obscurePassword,
            suffix: IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility_off : Icons.visibility,
                color: Colors.white70,
              ),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
          const SizedBox(height: 16),
          _buildTextField(
            _confirmPasswordController,
            'Confirm Password',
            obscure: _obscurePassword,
            suffix: IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility_off : Icons.visibility,
                color: Colors.white70,
              ),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
        ],
      ),
    );
  }

  Widget _step5Phone() {
    final countryCodes = {
      '🇪🇬 Egypt (+20)': '+20',
      '🇸🇦 Saudi Arabia (+966)': '+966',
      '🇦🇪 UAE (+971)': '+971',
      '🇯🇴 Jordan (+962)': '+962',
      '🇶🇦 Qatar (+974)': '+974',
      '🇰🇼 Kuwait (+965)': '+965',
    };

    String? _selectedCountry = countryCodes.keys.first;

    return StatefulBuilder(
      builder: (context, setStateInner) {
        return _stepCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Phone number', style: _titleStyle()),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButton<String>(
                  value: _selectedCountry,
                  isExpanded: true,
                  underline: const SizedBox(),
                  dropdownColor: const Color(0xFF203A43),
                  style: const TextStyle(color: Colors.white),
                  iconEnabledColor: Colors.white70,
                  onChanged: (val) => setStateInner(() {
                    _selectedCountry = val;
                  }),
                  items: countryCodes.keys
                      .map((country) => DropdownMenuItem(
                            value: country,
                            child: Text(country),
                          ))
                      .toList(),
                ),
              ),
              const SizedBox(height: 16),

              _buildTextField(
                _phoneController,
                'Enter phone number (without country code)',
                keyboardType: TextInputType.phone,
                onChanged: (value) {
                  setState(() {});
                }
              ),
              const SizedBox(height: 12),

              Text(
                'Full number: ${countryCodes[_selectedCountry]!}${_phoneController.text}',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        );
      },
    );
  }


  Widget _step6Username() {
    return _stepCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Pick a username', style: _titleStyle()),
          const SizedBox(height: 16),
          _buildTextField(_usernameController, 'Username'),
        ],
      ),
    );
  }

  Widget _step7Success() {
    return _stepCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle_outline, size: 110, color: Colors.white),
          const SizedBox(height: 16),
          Text('All done!', style: _titleStyle()),
          const SizedBox(height: 12),
          Text(
            'Your account is ready. Welcome, ${_firstController.text.isEmpty ? '' : _firstController.text}!',
            style: const TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF203A43),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
            ),
            onPressed: () {
              _showSnack('Signup completed — implement navigation.');
            },
            child: const Text('Continue', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _stepCard({required Widget child}) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Container(
        constraints: const BoxConstraints(minHeight: 300),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white12),
        ),
        child: child,
      ),
    );
  }

  TextStyle _titleStyle() => const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold);
  TextStyle _labelStyle() => const TextStyle(color: Colors.white70);

  Widget _buildTextField(TextEditingController controller, String hint,
      {bool obscure = false, Widget? suffix, TextInputType? keyboardType, void Function(String)? onChanged,}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withOpacity(0.06),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );
  }

  Widget _buildDropdown<T>({
    required T value,
    required List<T> items,
    required void Function(T?) onChanged,
    required String hint,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButton<T>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: const Color(0xFF203A43),
        style: const TextStyle(color: Colors.white),
        iconEnabledColor: Colors.white70,
        onChanged: onChanged,
        items: items.map((e) {
          return DropdownMenuItem<T>(
            value: e,
            child: Text(e.toString()),
          );
        }).toList(),
      ),
    );
  }

  Widget _genderToggle() {
    return Container(
      width: 220,
      height: 46,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 260),
            alignment: _gender == 'Male' ? Alignment.centerLeft : Alignment.centerRight,
            child: Container(
              width: 104,
              height: 38,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _genderOption('Male', Icons.male),
              _genderOption('Female', Icons.female),
            ],
          ),
        ],
      ),
    );
  }

  Widget _genderOption(String value, IconData icon) {
    final active = _gender == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _gender = value),
        child: SizedBox(
          height: 46,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: active ? const Color(0xFF203A43) : Colors.white),
              const SizedBox(width: 8),
              Text(
                value,
                style: TextStyle(color: active ? const Color(0xFF203A43) : Colors.white),
              )
            ],
          ),
        ),
      ),
    );
  }
}
