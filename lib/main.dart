import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/portfolio/presentation/pages/portfolio_page.dart';

void main() => runApp(MaterialApp(
    title: 'Doaa ABDALLAH',
    debugShowCheckedModeBanner: false,
    theme: appTheme,
    home: const PortfolioPage()));
