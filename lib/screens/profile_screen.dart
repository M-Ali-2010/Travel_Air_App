import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// ===================== DATA MODELS =====================

class ProfileData {
  final String name;
  final String role;
  final String avatarAsset;
  final bool isVerified;
  final List<ProfileField> fields;

  const ProfileData({
    required this.name,
    required this.role,
    required this.avatarAsset,
    this.isVerified = false,
    required this.fields,
  });
}

class ProfileField {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  const ProfileField({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });
}

/// ===================== THEME =====================

class ProfileTheme {
  final Color primary;
  final Color secondary;
  final Color background;
  final Color textDark;
  final Color textGrey;
  final Color success;
  final Color successDark;

  const ProfileTheme({
    this.primary = const Color(0xFF5B9FFF),
    this.secondary = const Color(0xFF89BCFF),
    this.background = const Color(0xFFF5F7FA),
    this.textDark = const Color(0xFF1A1A1A),
    this.textGrey = const Color(0xFF718096),
    this.success = const Color(0xFF2ECC71),
    this.successDark = const Color(0xFF27AE60),
  });
}

/// ===================== SCREEN =====================

class ProfileScreen extends StatefulWidget {
  final ProfileData? profileData;
  final ProfileTheme? theme;
  final Function(ProfileData)? onProfileUpdated;

  const ProfileScreen({
    super.key,
    this.profileData,
    this.theme,
    this.onProfileUpdated,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late ProfileData _currentProfileData;

  ProfileTheme get theme => widget.theme ?? const ProfileTheme();

  static const _defaultProfileData = ProfileData(
    name: 'CATHERINE JOHNSON',
    role: 'Passenger',
    avatarAsset: 'assets/avatar.png',
    isVerified: true,
    fields: [
      ProfileField(icon: Icons.badge, title: 'Passport Number', value: 'AB1234567'),
      ProfileField(icon: Icons.calendar_today, title: 'Passport Expiry Date', value: '15 Jun 2028'),
      ProfileField(icon: Icons.flag, title: 'Nationality', value: 'Canada'),
      ProfileField(icon: Icons.cake, title: 'Date of birth', value: '12 Mar 1998'),
      ProfileField(icon: Icons.phone, title: 'Phone', value: '+1 514 000 1122'),
      ProfileField(icon: Icons.email, title: 'Email', value: 'catherine@mail.com'),
    ],
  );

  @override
  void initState() {
    super.initState();
    _currentProfileData = widget.profileData ?? _defaultProfileData;

    _animationController =
    AnimationController(vsync: this, duration: const Duration(milliseconds: 800))
      ..forward();

    _fadeAnimation =
        CurvedAnimation(parent: _animationController, curve: Curves.easeOut);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _openEditDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _EditProfileSheet(
        profileData: _currentProfileData,
        theme: theme,
        onSave: (data) {
          setState(() => _currentProfileData = data);
          widget.onProfileUpdated?.call(data);
        },
      ),
    );
  }

  /// ===================== BUILD =====================

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: theme.background,
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            /// CONTENT
            CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(20, topInset + 80, 20, 140),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: SlideTransition(
                          position: _slideAnimation,
                          child: Column(
                            children: [
                              _buildProfileHeader(),
                              const SizedBox(height: 36),
                              _buildInfoCard(),
                            ],
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
            /// BACK BUTTON
            Positioned(
              top: MediaQuery.of(context).padding.top + 12,
              left: 16,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 18,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            /// СТЕКЛЯННЫЙ БЛЮР ВВЕРХУ (iOS-STYLE)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    height: topInset + 12,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          theme.background.withOpacity(0.8),
                          theme.background.withOpacity(0.6),
                          theme.background.withOpacity(0.0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            /// BUTTON
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: SizedBox(
                  width: 220,
                  height: 56,
                  child: _AnimatedGradientButton(
                    onPressed: _openEditDialog,
                    label: 'EDIT PROFILE',
                    theme: theme,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ===================== UI =====================

  Widget _buildProfileHeader() {
    return Column(
      children: [
        _buildAvatar(),
        const SizedBox(height: 16),
        Text(
          _currentProfileData.name,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.4,
            color: theme.textDark,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _currentProfileData.role,
          style: TextStyle(
            fontSize: 14,
            color: theme.textGrey,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (_currentProfileData.isVerified) ...[
          const SizedBox(height: 12),
          _VerifiedChip(theme: theme),
        ],
      ],
    );
  }

  Widget _buildAvatar() {
    return Hero(
      tag: 'avatar',
      child: Container(
        width: 128,
        height: 128,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: theme.primary.withOpacity(0.35),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            _currentProfileData.avatarAsset,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [theme.primary, theme.secondary]),
              ),
              child: const Icon(Icons.person, size: 64, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }

  /// INFO CARD — GLASS EFFECT
  Widget _buildInfoCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withOpacity(0.88),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withOpacity(0.45),
              width: 1.2,
            ),
          ),
          child: Column(
            children: List.generate(
              _currentProfileData.fields.length * 2 - 1,
                  (i) {
                if (i.isOdd) return const _Divider();
                final field = _currentProfileData.fields[i ~/ 2];
                return _ProfileRow(field: field, theme: theme);
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// ===================== ANIMATED BUTTON =====================

class _AnimatedGradientButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final ProfileTheme theme;

  const _AnimatedGradientButton({
    required this.onPressed,
    required this.label,
    required this.theme,
  });

  @override
  State<_AnimatedGradientButton> createState() => _AnimatedGradientButtonState();
}

class _AnimatedGradientButtonState extends State<_AnimatedGradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ElevatedButton(
          onPressed: widget.onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            elevation: 0,
            shadowColor: Colors.transparent,
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(-1 + 2 * _animation.value, -0.5),
                end: Alignment(1 + 2 * _animation.value, 0.5),
                colors: [
                  widget.theme.primary,
                  widget.theme.secondary,
                  widget.theme.primary,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Container(
              height: 56,
              alignment: Alignment.center,
              child: Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// ===================== EDIT SHEET =====================

class _EditProfileSheet extends StatefulWidget {
  final ProfileData profileData;
  final ProfileTheme theme;
  final Function(ProfileData) onSave;

  const _EditProfileSheet({
    required this.profileData,
    required this.theme,
    required this.onSave,
  });

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  late TextEditingController _nameController;
  late TextEditingController _roleController;
  late List<TextEditingController> _fieldControllers;
  bool _isVerified = false;
  DateTime? _expiryDate;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profileData.name);
    _roleController = TextEditingController(text: widget.profileData.role);
    _isVerified = widget.profileData.isVerified;

    _fieldControllers = widget.profileData.fields
        .map((f) => TextEditingController(text: f.value))
        .toList();

    final expiryIndex = widget.profileData.fields
        .indexWhere((f) => f.title == 'Passport Expiry Date');
    if (expiryIndex != -1) {
      try {
        _expiryDate = DateFormat('dd MMM yyyy')
            .parse(_fieldControllers[expiryIndex].text);
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _roleController.dispose();
    for (var c in _fieldControllers) c.dispose();
    super.dispose();
  }

  void _saveChanges() {
    final updatedFields = <ProfileField>[];
    for (int i = 0; i < widget.profileData.fields.length; i++) {
      updatedFields.add(ProfileField(
        icon: widget.profileData.fields[i].icon,
        title: widget.profileData.fields[i].title,
        value: _fieldControllers[i].text,
      ));
    }

    final updatedProfile = ProfileData(
      name: _nameController.text,
      role: _roleController.text,
      avatarAsset: widget.profileData.avatarAsset,
      isVerified: _isVerified,
      fields: updatedFields,
    );

    widget.onSave(updatedProfile);
    Navigator.pop(context);
  }

  Future<void> _selectExpiryDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _expiryDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: widget.theme.primary),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _expiryDate = picked;
        final index = widget.profileData.fields
            .indexWhere((f) => f.title == 'Passport Expiry Date');
        if (index != -1) {
          _fieldControllers[index].text =
              DateFormat('dd MMM yyyy').format(picked);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        decoration: BoxDecoration(
          color: widget.theme.background.withOpacity(0.95),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Icon(Icons.edit, color: widget.theme.primary, size: 28),
                    const SizedBox(width: 12),
                    Text(
                      'Edit Profile',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: widget.theme.textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                TextField(
                  controller: _nameController,
                  inputFormatters: [UpperCaseTextFormatter()],
                  style: TextStyle(
                    color: widget.theme.textDark,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    labelStyle: TextStyle(color: widget.theme.textGrey),
                    prefixIcon: Icon(Icons.person, color: widget.theme.primary),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide:
                      BorderSide(color: widget.theme.primary, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _roleController,
                  label: 'Role',
                  icon: Icons.work,
                ),
                const SizedBox(height: 16),
                _buildVerifiedSwitch(),
                const SizedBox(height: 24),
                const Divider(color: Colors.black12),
                const SizedBox(height: 16),

                ...List.generate(widget.profileData.fields.length, (index) {
                  final field = widget.profileData.fields[index];
                  if (field.title == 'Passport Expiry Date') {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: TextField(
                        controller: _fieldControllers[index],
                        readOnly: true,
                        onTap: () => _selectExpiryDate(context),
                        decoration: InputDecoration(
                          labelText: field.title,
                          labelStyle: TextStyle(color: widget.theme.textGrey),
                          prefixIcon:
                          Icon(field.icon, color: widget.theme.primary),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide:
                            BorderSide(color: widget.theme.primary, width: 2),
                          ),
                          suffixIcon: const Icon(Icons.calendar_today),
                        ),
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildTextField(
                      controller: _fieldControllers[index],
                      label: field.title,
                      icon: field.icon,
                    ),
                  );
                }),

                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: widget.theme.textGrey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            color: widget.theme.textGrey,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _AnimatedGradientButton(
                        onPressed: _saveChanges,
                        label: 'Save',
                        theme: widget.theme,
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: TextStyle(
        color: widget.theme.textDark,
        fontWeight: FontWeight.w600,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: widget.theme.textGrey),
        prefixIcon: Icon(icon, color: widget.theme.primary),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: widget.theme.primary, width: 2),
        ),
      ),
    );
  }

  Widget _buildVerifiedSwitch() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.verified, color: widget.theme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Verified Status',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: widget.theme.textDark,
                  ),
                ),
                Text(
                  'Show verification badge',
                  style: TextStyle(fontSize: 12, color: widget.theme.textGrey),
                ),
              ],
            ),
          ),
          Switch(
            value: _isVerified,
            onChanged: (v) => setState(() => _isVerified = v),
            activeColor: widget.theme.success,
          ),
        ],
      ),
    );
  }
}

/// ===================== HELPERS =====================

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}

class _VerifiedChip extends StatelessWidget {
  final ProfileTheme theme;
  const _VerifiedChip({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.success, theme.successDark],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: theme.success.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified, size: 16, color: Colors.white),
          SizedBox(width: 6),
          Text(
            'Verified',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 12,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileRow extends StatefulWidget {
  final ProfileField field;
  final ProfileTheme theme;

  const _ProfileRow({required this.field, required this.theme});

  @override
  State<_ProfileRow> createState() => _ProfileRowState();
}

class _ProfileRowState extends State<_ProfileRow> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      transform: Matrix4.translationValues(_isPressed ? 2 : 0, 0, 0),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: widget.field.onTap,
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: widget.theme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    widget.field.icon,
                    size: 20,
                    color: widget.theme.primary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    widget.field.title,
                    style: TextStyle(
                      fontSize: 13,
                      color: widget.theme.textGrey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  widget.field.value,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: widget.theme.textDark,
                    letterSpacing: -0.2,
                  ),
                ),
                if (widget.field.onTap != null) ...[
                  const SizedBox(width: 8),
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: widget.theme.textGrey.withOpacity(0.5),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.transparent, Colors.black12, Colors.transparent],
        ),
      ),
    );
  }
}