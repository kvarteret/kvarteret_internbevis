import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/BottomContainer.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/UserImage.dart';
import 'package:intern_bevis_kvarteret/theme.dart';
import 'package:provider/provider.dart';
import '../../Providers/UserProvider.dart';
import '../NotRegisteredView/NotRegisteredView.dart';
import 'Components/Header.dart';
import 'Components/UserInfo.dart';

class LoggedInView extends StatelessWidget {
  const LoggedInView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      body: Container(
        color: AppTheme.theme.colorScheme.primary,
        child: userProvider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : userProvider.user != null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Header(),
                      UserImage(userProvider.user!.bildeUrl ?? ''),
                      UserInfo(
                        userProvider.user!.fornavn,
                        userProvider.user!.etternavn,
                        userProvider.user!.fodselsdato,
                        userProvider.user!.pingvinPoengSum,
                        userProvider.user!.dagensOrd,
                      ),
                      BottomContainer(
                        userProvider.user!.aktiveVerv.isNotEmpty
                            ? userProvider.user!.aktiveVerv.first.gruppe
                            : '',
                        userProvider.user!.aktiveVerv.isNotEmpty
                            ? userProvider.user!.aktiveVerv.first.navn
                            : '',
                        userProvider.user!.gyldigTil,
                        userProvider.user!.aktiveVerv.isNotEmpty,
                      )
                    ],
                  )
                : const NotRegisteredView(),
      ),
    );
  }
}
