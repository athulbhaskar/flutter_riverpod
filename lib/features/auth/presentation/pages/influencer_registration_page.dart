import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../domain/entities/auth_user.dart';
import '../providers/auth_providers.dart';
import '../../../../core/widgets/glass_container.dart';

class InfluencerRegistrationPage extends ConsumerStatefulWidget {
  const InfluencerRegistrationPage({super.key});

  @override
  ConsumerState<InfluencerRegistrationPage> createState() =>
      _InfluencerRegistrationPageState();
}

class _InfluencerRegistrationPageState
    extends ConsumerState<InfluencerRegistrationPage> {
  final _formKeyDetails = GlobalKey<FormState>(); // Step 1 form
  final _formKeySocial =
      GlobalKey<FormState>(); // Step 3 form (Step 2 is selection)

  final PageController _pageController = PageController();
  int _currentStep = 0;

  // Step 1 Controllers
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _obscurePassword = true;

  // Step 2 & 3 State
  final Set<String> _selectedPlatforms = {};
  final Map<String, TextEditingController> _handleControllers = {};
  final Map<String, TextEditingController> _followerControllers = {};

  final List<Map<String, dynamic>> _platforms = [
    {
      'id': 'instagram',
      'name': 'Instagram',
      'icon': FontAwesomeIcons.instagram,
      'color': Colors.pinkAccent,
    },
    {
      'id': 'x',
      'name': 'X (Twitter)',
      'icon': FontAwesomeIcons.xTwitter,
      'color': Colors.white,
    }, // Or FontAwesomeIcons.twitter if X unavailable
    {
      'id': 'tiktok',
      'name': 'TikTok',
      'icon': FontAwesomeIcons.tiktok,
      'color': Colors.cyanAccent,
    },
    {
      'id': 'youtube',
      'name': 'YouTube',
      'icon': FontAwesomeIcons.youtube,
      'color': Colors.redAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    ref.listen<AsyncValue<AuthUser?>>(authStateProvider, (previous, next) {
      next.when(
        data: (user) {
          if (user != null) {
            context.go('/influencer/dashboard');
          }
        },
        loading: () {},
        error: (error, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Registration failed: $error'),
              backgroundColor: Colors.red[600],
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
      );
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Influencer Registration',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: _currentStep > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: _prevStep,
              )
            : IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: () => context.pop(),
              ),
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF240b36), Color(0xFFc31432)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Progress Indicator
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 10,
                ),
                child: Row(
                  children: List.generate(3, (index) {
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 4,
                        decoration: BoxDecoration(
                          color: index <= _currentStep
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildStep1Personal(),
                    _buildStep2SelectPlatforms(),
                    _buildStep3SocialDetails(authState),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep1Personal() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Personal Details',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn().slideY(begin: -0.2),
          const SizedBox(height: 24),
          GlassContainer(
            padding: const EdgeInsets.all(24),
            opacity: 0.15,
            child: Form(
              key: _formKeyDetails,
              child: Column(
                children: [
                  _buildTextField(
                    controller: _nameController,
                    label: 'Full Name',
                    icon: Icons.person_outline,
                    validator: _validateRequired,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _emailController,
                    label: 'Email Address',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: _validateEmail,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _passwordController,
                    label: 'Password',
                    icon: Icons.lock_outline,
                    obscureText: _obscurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Colors.white70,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    validator: _validatePassword,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _categoryController,
                    label: 'Content Category',
                    icon: Icons.category_outlined,
                    hint: 'e.g., Tech, Fashion, Gaming',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _phoneController,
                    label: 'Phone Number',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),
            ),
          ).animate().fadeIn().slideY(begin: 0.2),
          const SizedBox(height: 32),
          _buildNextButton(onPressed: _validateAndNextStep1),
        ],
      ),
    );
  }

  Widget _buildStep2SelectPlatforms() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Select Platforms',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Choose the platforms you are active on',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _platforms.length,
              itemBuilder: (context, index) {
                final platform = _platforms[index];
                final isSelected = _selectedPlatforms.contains(platform['id']);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _selectedPlatforms.remove(platform['id']);
                      } else {
                        _selectedPlatforms.add(platform['id']);
                      }
                    });
                  },
                  child: GlassContainer(
                    opacity: isSelected ? 0.25 : 0.1,
                    border: isSelected
                        ? Border.all(color: Colors.purpleAccent, width: 2)
                        : null,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FaIcon(
                          platform['icon'],
                          size: 40,
                          color: platform['color'],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          platform['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (isSelected)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: const Icon(
                              Icons.check_circle,
                              color: Colors.purpleAccent,
                              size: 20,
                            ).animate().scale(),
                          ),
                      ],
                    ),
                  ),
                ).animate().scale(delay: (index * 100).ms);
              },
            ),
          ),
          _buildNextButton(onPressed: _validateAndNextStep2),
        ],
      ),
    );
  }

  Widget _buildStep3SocialDetails(AsyncValue<AuthUser?> authState) {
    // Only show fields for selected platforms
    final selectedList = _platforms
        .where((p) => _selectedPlatforms.contains(p['id']))
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Platform Details',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn().slideY(begin: -0.2),
          const SizedBox(height: 24),
          GlassContainer(
            padding: const EdgeInsets.all(24),
            opacity: 0.15,
            child: Form(
              key: _formKeySocial,
              child: Column(
                children: [
                  if (selectedList.isEmpty)
                    const Text(
                      'No platforms selected',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ...selectedList.map((platform) {
                    final id = platform['id'] as String;
                    // Initialize controllers if needed
                    _handleControllers.putIfAbsent(
                      id,
                      () => TextEditingController(),
                    );
                    _followerControllers.putIfAbsent(
                      id,
                      () => TextEditingController(),
                    );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            FaIcon(
                              platform['icon'],
                              color: platform['color'],
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              platform['name'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _buildTextField(
                          controller: _handleControllers[id]!,
                          label: 'Username / Handle',
                          icon: Icons.alternate_email,
                          validator: _validateRequired,
                        ),
                        const SizedBox(height: 8),
                        _buildTextField(
                          controller: _followerControllers[id]!,
                          label: 'Follower Count',
                          icon: Icons.people_outline,
                          keyboardType: TextInputType.number,
                          hint: 'e.g. 10k',
                          validator: _validateRequired,
                        ),
                        const SizedBox(height: 24),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ).animate().fadeIn().slideY(begin: 0.2),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: authState.isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: Colors.purpleAccent,
                    ),
                  )
                : Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.purpleAccent, Colors.deepPurple],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purpleAccent.withValues(alpha: 0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: _register,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'SUBMIT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton({required VoidCallback onPressed}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          'NEXT',
          style: TextStyle(
            color: Colors.purple,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    String? hint,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
        prefixIcon: Icon(icon, color: Colors.purpleAccent),
        suffixIcon: suffixIcon,
        labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.purpleAccent),
        ),
        filled: true,
        fillColor: Colors.black.withValues(alpha: 0.2),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  // Navigation Logic
  void _validateAndNextStep1() {
    if (_formKeyDetails.currentState!.validate()) {
      _nextStep();
    }
  }

  void _validateAndNextStep2() {
    if (_selectedPlatforms.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one platform')),
      );
      return;
    }
    _nextStep();
  }

  void _nextStep() {
    setState(() {
      _currentStep++;
    });
    _pageController.animateToPage(
      _currentStep,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _prevStep() {
    setState(() {
      _currentStep--;
    });
    _pageController.animateToPage(
      _currentStep,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // Validators
  String? _validateEmail(String? value) {
    if (value?.isEmpty == true) return 'Email is required';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value!)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value?.isEmpty == true) return 'Password is required';
    if (value!.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? _validateRequired(String? value) {
    return value?.isEmpty == true ? 'Required' : null;
  }

  void _register() {
    if (_formKeySocial.currentState!.validate()) {
      // Collect map data
      final Map<String, String> socialHandles = {};
      final Map<String, String> followerCounts = {};

      for (var id in _selectedPlatforms) {
        socialHandles[id] = _handleControllers[id]?.text.trim() ?? '';
        followerCounts[id] = _followerControllers[id]?.text.trim() ?? '';
      }

      ref
          .read(authStateProvider.notifier)
          .register(
            email: _emailController.text.trim(),
            password: _passwordController.text,
            name: _nameController.text.trim(),
            userType: UserType.influencer,
            category: _categoryController.text.trim().isEmpty
                ? null
                : _categoryController.text.trim(),
            phone: _phoneController.text.trim().isEmpty
                ? null
                : _phoneController.text.trim(),
            socialHandles: socialHandles,
            followerCounts: followerCounts,
          );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _categoryController.dispose();
    _phoneController.dispose();
    _pageController.dispose();
    for (var c in _handleControllers.values) {
      c.dispose();
    }
    for (var c in _followerControllers.values) {
      c.dispose();
    }
    super.dispose();
  }
}
