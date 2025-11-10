import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Utils/error_boundry.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/BottomContainer.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/UserImage.dart';
import 'package:intern_bevis_kvarteret/theme.dart';
import 'package:provider/provider.dart';
import '../../Providers/UserProvider.dart';
import '../NotRegisteredView/NotRegisteredView.dart';
import 'Components/Header.dart';
import 'Components/UserInfo.dart';

class LoggedInView extends StatefulWidget {
  const LoggedInView({Key? key}) : super(key: key);

  @override
  State<LoggedInView> createState() => _LoggedInViewState();
}

class _LoggedInViewState extends State<LoggedInView> {
  bool _animate = false;
  int _selectedIndex = 0;

  void _triggerAnimation() {
    setState(() {
      _animate = true;
    });
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _animate = false;
        });
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _getSelectedScreen(UserProvider userProvider, bool isSmallScreen) {
    switch (_selectedIndex) {
      case 0:
        return Column(
          children: [
            const SizedBox(
              height: 56,
              child: Header(),
            ),
            Expanded(
              flex: isSmallScreen ? 30 : 35,
              child: Container(
                child: UserImage(
                  userProvider.user!.bildeUrl ?? '',
                  animate: _animate,
                ),
              ),
            ),
            Expanded(
              flex: isSmallScreen ? 25 : 25,
              child: Container(
                child: UserInfo(
                  userProvider.user!.fornavn,
                  userProvider.user!.etternavn,
                  userProvider.user!.fodselsdato,
                  userProvider.user!.pingvinPoengSum,
                  userProvider.user!.dagensOrd,
                ),
              ),
            ),
            Expanded(
              flex: isSmallScreen ? 45 : 40,
              child: BottomContainer(
                userProvider.user!,
                onSemesterBoxTap: _triggerAnimation,
              ),
            ),
          ],
        );
      case 1:
        return Center(
          child: Text(
            'Events Screen',
            style: TextStyle(fontSize: 24),
          ),
        );
      case 2:
        return Center(
          child: Text(
            'Announcements Screen',
            style: TextStyle(fontSize: 24),
          ),
        );
      default:
        return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 600;

    return ErrorBoundary(
      child: Scaffold(
        body: Container(
          color: AppTheme.theme.scaffoldBackgroundColor,
          child: userProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : userProvider.user != null
                  ? SafeArea(
                      child: _getSelectedScreen(userProvider, isSmallScreen),
                    )
                  : const NotRegisteredView(),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.event),
              label: 'Events',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.announcement),
              label: 'Announcements',
            ),
          ],
        ),
      ),
    );
  }
}
