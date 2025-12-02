import 'dart:async';

import 'package:app_cidadao_digital/screens/about_screen.dart';
import 'package:app_cidadao_digital/screens/account_screen.dart';
import 'package:app_cidadao_digital/screens/services_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoading = false;

  String selectedScreen = "HOME";

  @override
  void initState() {
    _fetchData();
    super.initState();
  }

  void _fetchData() {
    setState(() {
      isLoading = true;
    });
    Timer(Duration(seconds: 2), () {
      setState(() {
        setState(() {
          isLoading = false;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    if (isLoading) {
      return Scaffold(
        backgroundColor: theme.surface,
        body: Center(
          child: CircularProgressIndicator(
            color: theme.primary,
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: theme.surface,
      appBar: AppBar(
        backgroundColor: theme.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Text(
          "Cidadão Digital",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
          )
        ),
      ),
      body: _buildScreen(),
      bottomNavigationBar: Container(
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(
          color: theme.primary,
          boxShadow: [
            BoxShadow(color: Colors.black, blurRadius: 3.0, spreadRadius: 0.5)
          ]
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: MediaQuery.sizeOf(context).width / 8,
            children: [
              _buildNavbarIcon(Icons.person, "Minha Área", "ACCOUNT"),
              _buildNavbarIcon(Icons.home, "Início", "HOME"),
              _buildNavbarIcon(Icons.info_outline, "Sobre Nós", "ABOUT"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavbarIcon(IconData icon, String label, String value) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedScreen = value;
        });
      },
      child: Column(
        children: [
          Icon(
            icon,
            size: 30,
            color: Colors.white,
          ),
          SizedBox(height: 4.0),
          Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16
            ),
          )
        ],
      ),
    );
  }

  Widget _buildScreen() {
    switch (selectedScreen) {
      case "ACCOUNT":
        return AccountScreen();
      case "ABOUT":
        return AboutScreen();
      case "HOME":
      default:
        return ServicesScreen();
    }
  }


}
