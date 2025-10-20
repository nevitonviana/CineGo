import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/themes/resource.dart';
import '../core/widgets/loader_messages.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with LoaderMessages {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Splash Screen'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showLoader();
          Future.delayed(const Duration(seconds: 2), () {
            hideLoader();
            showSuccessSnackBar('Splash carregado com sucesso!');
            showErrorSnackBar('Este é um erro de exemplo.');
            showInfoSnackBar('Esta é uma mensagem informativa.');
          });
        },
        child: const Icon(
          Icons.refresh,
          color: Colors.amber,
        ),
      ),
      body: Center(
        child: Image.asset(
          R.ASSETS_IMAGES_ICON_FILME_NAV_BAR_INATIVO_PNG,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
