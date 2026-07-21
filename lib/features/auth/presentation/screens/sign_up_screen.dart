import 'package:crafty_bay/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:crafty_bay/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:crafty_bay/features/auth/presentation/widgets/app_logo.dart';
import 'package:flutter/material.dart';
import '../../../../app/extensions/utility_extension.dart';
import '../../../../app/providers/validators.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
  static const String name = '/sign-up';
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _fastNameTextController = TextEditingController();
  final TextEditingController _lastNameTextController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _cityTextController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24), 
          child: Center(
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: SingleChildScrollView(  
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const AppLogo(width: 100, height: 100),
                    const SizedBox(height: 16),
                    Text(
                      context.localizations.compliteYourProfile,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      context.localizations.signUpSubTitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16), 
                    TextFormField(
                      controller: _emailController,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(hintText: context.localizations.hintEmail),
                      validator: Validators.validateEmail,
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _fastNameTextController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(hintText: 'First name'),
                      validator: (input) => Validators.validateText(
                        input,
                        message: 'Enter your first name',
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _lastNameTextController,
                      textInputAction: TextInputAction.next, 
                      decoration: const InputDecoration(hintText: 'Last name'),
                      validator: (input) => Validators.validateText(
                        input,
                        message: 'Enter your last name',
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _mobileController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.phone, 
                      decoration: const InputDecoration(hintText: 'Mobile'),
                      validator: (input) => Validators.validatePhoneNumber(input),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _cityTextController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(hintText: 'City'),
                      validator: (input) => Validators.validateText(
                        input,
                        message: 'Enter your city',
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      obscuringCharacter: '*',
                      decoration: const InputDecoration(hintText: 'Password'),
                      validator: Validators.validatePassword,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _onTapSignUpButton,
                      child: const Text('Sign Up'),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center, 
                      children: [
                        Text(
                          context.localizations.alreadyHaveAnAccount,
                          style: context.textTheme.labelLarge,
                        ),
                        TextButton(
                          onPressed: _onTapSignInButton,
                          child: Text(context.localizations.signIn),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignInButton() {
    Navigator.pushNamed(context, SignInScreen.name);
  }

  void _onTapSignUpButton() {
   
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamed(context, VerifyOtpScreen.name);
    }
  }

  @override
  void dispose() {
    _fastNameTextController.dispose();
    _lastNameTextController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _cityTextController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
