import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

class ControlScreen extends StatefulWidget {
  final City city;
  final GateObject object;
  final Gate gate;

  const ControlScreen({
    super.key,
    required this.city,
    required this.object,
    required this.gate,
  });

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

enum ButtonState { idle, loading, success }

class _ControlScreenState extends State<ControlScreen>
    with TickerProviderStateMixin {
  ButtonState _state = ButtonState.idle;
  late AnimationController _pulseCtrl;
  late AnimationController _successCtrl;
  late Animation<double> _pulseAnim;
  late Animation<double> _successAnim;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _successCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _pulseAnim = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );
    _successAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _successCtrl, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _successCtrl.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    if (_state != ButtonState.idle) return;
    HapticFeedback.mediumImpact();
    setState(() => _state = ButtonState.loading);

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;

    HapticFeedback.heavyImpact();
    setState(() => _state = ButtonState.success);
    _successCtrl.forward(from: 0);

    await Future.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;
    _successCtrl.reverse();
    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() => _state = ButtonState.idle);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        title: Text(widget.gate.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _OnlineBadge(),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Breadcrumb
              _Breadcrumb(
                city: widget.city.name,
                object: widget.object.name,
                gate: widget.gate.name,
              ),

              const Spacer(),

              // Gate icon + status
              _GateStatus(gate: widget.gate, state: _state),

              const SizedBox(height: 52),

              // Big open button
              _OpenButton(
                state: _state,
                pulseAnim: _pulseAnim,
                successAnim: _successAnim,
                onTap: _open,
              ),

              const SizedBox(height: 20),

              // Status text
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  _statusText,
                  key: ValueKey(_state),
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const Spacer(),

              // Log / last action
              _LastActionCard(),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  String get _statusText {
    switch (_state) {
      case ButtonState.loading:
        return 'Отправка команды…';
      case ButtonState.success:
        return 'Команда выполнена';
      case ButtonState.idle:
        return 'Нажмите, чтобы открыть';
    }
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _OnlineBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: AppTheme.successGlow,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.success.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: AppTheme.success,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Онлайн',
              style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.success,
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      );
}

class _Breadcrumb extends StatelessWidget {
  final String city;
  final String object;
  final String gate;

  const _Breadcrumb(
      {required this.city, required this.object, required this.gate});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Text(city,
              style:
                  const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Icon(Icons.chevron_right_rounded,
                color: AppTheme.textSecondary, size: 16),
          ),
          Text(object,
              style:
                  const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Icon(Icons.chevron_right_rounded,
                color: AppTheme.textSecondary, size: 16),
          ),
          Text(gate,
              style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
        ],
      );
}

class _GateStatus extends StatelessWidget {
  final Gate gate;
  final ButtonState state;

  const _GateStatus({required this.gate, required this.state});

  IconData get _icon {
    switch (gate.type) {
      case 'barrier':
        return Icons.block_outlined;
      case 'garage':
        return Icons.garage_outlined;
      default:
        return Icons.door_sliding_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSuccess = state == ButtonState.success;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        color: isSuccess ? AppTheme.successGlow : AppTheme.surfaceHigh,
        shape: BoxShape.circle,
        border: Border.all(
          color:
              isSuccess ? AppTheme.success.withOpacity(0.4) : AppTheme.border,
          width: 2,
        ),
      ),
      child: Icon(
        isSuccess ? Icons.check_rounded : _icon,
        size: 52,
        color: isSuccess ? AppTheme.success : AppTheme.textSecondary,
      ),
    );
  }
}

class _OpenButton extends StatelessWidget {
  final ButtonState state;
  final Animation<double> pulseAnim;
  final Animation<double> successAnim;
  final VoidCallback onTap;

  const _OpenButton({
    required this.state,
    required this.pulseAnim,
    required this.successAnim,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (state == ButtonState.success) {
      return ScaleTransition(
        scale: successAnim,
        child: _ButtonShell(
          color: AppTheme.success,
          glowColor: AppTheme.successGlow,
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 32),
        ),
      );
    }

    if (state == ButtonState.loading) {
      return _ButtonShell(
        color: AppTheme.accent.withOpacity(0.7),
        glowColor: AppTheme.accentGlow,
        child: const SizedBox(
          width: 32,
          height: 32,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: Colors.white,
          ),
        ),
      );
    }

    // Idle — pulsing
    return AnimatedBuilder(
      animation: pulseAnim,
      builder: (_, child) => Transform.scale(
        scale: pulseAnim.value,
        child: child,
      ),
      child: GestureDetector(
        onTap: onTap,
        child: _ButtonShell(
          color: AppTheme.accent,
          glowColor: AppTheme.accentGlow,
          child: const Text(
            'ОТКРЫТЬ',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}

class _ButtonShell extends StatelessWidget {
  final Color color;
  final Color glowColor;
  final Widget child;

  const _ButtonShell({
    required this.color,
    required this.glowColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Container(
        width: 180,
        height: 180,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.35),
              blurRadius: 40,
              spreadRadius: 8,
            ),
          ],
        ),
        child: Center(child: child),
      );
}

class _LastActionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.history_rounded,
              color: AppTheme.textSecondary, size: 18),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Последнее действие',
                style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
              ),
              SizedBox(height: 2),
              Text(
                'Открытие · сегодня, 09:42',
                style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
