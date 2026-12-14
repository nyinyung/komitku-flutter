import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:komitku/core/constants/app_colors.dart';

import '../../../../core/notifiers/background_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../checklist/presentation/screens/home_screen.dart';

class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  late final AnimationController _shakeController;

  static const String _pin = '2578';

  String? _error;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
  }

  void _unlock() {
    if (_controller.text == _pin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      setState(() {
        _error = 'Incorrect PIN. Try again.';
        _controller.clear();
      });
      _shakeController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 24,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // 1. Ikon besar di atas
                        Container(
                          width: 92,
                          height: 92,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.transparent,
                            border: Border.all(
                              color: AppColors.foliageHighlight.withValues(
                                alpha: 0.35,
                              ),
                              width: 1.2,
                            ),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Decorative outer ring
                              Container(
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.glassBorder,
                                    width: 0.8,
                                  ),
                                ),
                              ),

                              // Letter K
                              SizedBox(
                                width: 46,
                                height: 50,
                                child: Stack(
                                  children: [
                                    // Vertical stroke
                                    Positioned(
                                      left: 11,
                                      top: 3,
                                      child: Container(
                                        width: 7,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          gradient: const LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              Color(0xFFB5E8C2),
                                              AppColors.foliageHighlight,
                                              AppColors.accentSolid,
                                            ],
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.accentGreen
                                                  .withValues(alpha: 0.22),
                                              blurRadius: 10,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Upper diagonal
                                    Positioned(
                                      left: 15,
                                      top: 2,
                                      child: Transform.rotate(
                                        angle: 0.72,
                                        alignment: Alignment.bottomCenter,
                                        child: Container(
                                          width: 7,
                                          height: 27,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFFB5E8C2),
                                                AppColors.foliageHighlight,
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                    // Lower diagonal
                                    Positioned(
                                      left: 15,
                                      bottom: 2,
                                      child: Transform.rotate(
                                        angle: -0.72,
                                        alignment: Alignment.topCenter,
                                        child: Container(
                                          width: 7,
                                          height: 27,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            gradient: const LinearGradient(
                                              colors: [
                                                AppColors.foliageHighlight,
                                                AppColors.accentSolid,
                                              ],
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColors.accentGreen
                                                    .withValues(alpha: 0.2),
                                                blurRadius: 8,
                                              ),
                                            ],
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

                        const SizedBox(height: 22),

                        // 2. Judul aplikasi
                        Text.rich(
                          TextSpan(
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.8,
                              height: 1.0,
                            ),
                            children: [
                              TextSpan(
                                text: 'Komit',
                                style: TextStyle(color: AppColors.textPrimary),
                              ),
                              TextSpan(
                                text: 'ku',
                                style: TextStyle(color: AppColors.accentGreen),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 8),

                        // 3. Deskripsi singkat
                        const Text(
                          'Enter your 4-digit PIN to unlock\nyour workspace.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 28),

                        // 4. TextField PIN kecil + animasi getar saat salah
                        AnimatedBuilder(
                          animation: _shakeController,
                          builder: (context, child) {
                            final offset =
                                math.sin(_shakeController.value * math.pi * 6) *
                                7 *
                                (1 - _shakeController.value);
                            return Transform.translate(
                              offset: Offset(offset, 0),
                              child: child,
                            );
                          },
                          child: SizedBox(
                            width: 124,
                            child: TextField(
                              controller: _controller,
                              autofocus: true,
                              obscureText: true,
                              obscuringCharacter: '●',
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(4),
                              ],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 11,
                              ),
                              decoration: const InputDecoration(
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                hintText: '••••',
                                hintStyle: TextStyle(
                                  color: Colors.white24,
                                  fontSize: 17,
                                  letterSpacing: 9,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.white24),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.white),
                                ),
                              ),
                              onChanged: (value) {
                                if (_error != null) {
                                  setState(() => _error = null);
                                }

                                if (value.length == 4) {
                                  _unlock();
                                }
                              },
                              onSubmitted: (_) => _unlock(),
                            ),
                          ),
                        ),

                        SizedBox(
                          height: 24,
                          child: Center(
                            child: _error == null
                                ? const SizedBox.shrink()
                                : Text(
                                    _error!,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Color(0xFFFF8A8A),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // 5. Button di bawah
                        SizedBox(
                          width: 160,
                          child: FilledButton(
                            onPressed: _unlock,
                            child: const Text('Unlock'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Background Settings Button
            Positioned(
              top: 12,
              right: 20,
              child: Material(
                color: AppColors.glassSurface,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () async {
                    await ref.read(backgroundProvider.notifier).pickImage();
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.glassBorder),
                    ),
                    child: const Icon(
                      Icons.wallpaper_outlined,
                      color: Colors.white70,
                      size: 21,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
