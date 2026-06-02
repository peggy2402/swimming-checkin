import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../logic/blocs/check_in/check_in_bloc.dart';
import '../../../../logic/blocs/check_in/check_in_event.dart';
import '../../../../logic/blocs/check_in/check_in_state.dart';
import '../../../../core/utils/toast_utils.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pinController = TextEditingController();

    return BlocListener<CheckInBloc, CheckInState>(
      listenWhen: (previous, current) => 
          previous.errorMessage != current.errorMessage ||
          previous.isAuthenticated != current.isAuthenticated,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ToastUtil.showError(context, state.errorMessage!);
        } else if (state.isAuthenticated) {
          ToastUtil.showSuccess(context, 'Đăng nhập thành công!');
        }
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.lightBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(LucideIcons.droplet, size: 64, color: Colors.blueAccent),
                      const SizedBox(height: 16),
                      Text(
                        'Pool Check-in',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueGrey[900]),
                      ),
                      const SizedBox(height: 32),
                      TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          labelText: 'Mã nhân viên',
                          hintText: 'EMP-001',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          filled: true,
                          fillColor: Colors.grey[100],
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: pinController,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Mã PIN',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () {
                            context.read<CheckInBloc>().add(LoginRequested(pinController.text));
                          },
                          child: const Text('Đăng nhập', style: TextStyle(fontSize: 16)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () => context.read<CheckInBloc>().add(SkipLoginDemo()),
                        child: const Text('Bỏ qua (Demo)'),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
