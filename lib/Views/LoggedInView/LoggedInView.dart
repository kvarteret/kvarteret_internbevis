import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Utils/error_boundry.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/BottomContainer.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/UserImage.dart';
import 'package:intern_bevis_kvarteret/theme.dart';
import 'package:intern_bevis_kvarteret/utils/responsive_helper.dart';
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

    return ErrorBoundary(
      child: Scaffold(
        body: Container(
          color: AppTheme.theme.colorScheme.primary,
          child: userProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : userProvider.user != null
                  ? SafeArea(
                      child: Column(
                        children: [
                          const Header(),
                          Expanded(
                            flex: ResponsiveHelper.isMobile(context) ? 4 : 3,
                            child: Center(
                              child: UserImage(
                                userProvider.user!.bildeUrl ?? '',
                                radius:
                                    ResponsiveHelper.getImageRadius(context),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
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
                            flex: 4,
                            child: BottomContainer(userProvider.user!),
                          ),
                        ],
                      ),
                    )
                  : const NotRegisteredView(),
        ),
      ),
    );
  }
}
