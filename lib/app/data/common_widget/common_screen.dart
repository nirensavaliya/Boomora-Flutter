import 'dart:io';

import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

import '../../commons/all.dart';

class CommonScreen extends StatelessWidget {
  final Widget? body;
  final Widget? floatingActionButton;
  final String? title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget? titleWidget;
  final bool brandAppBar;
  final Color? scaffoldColor;
  final VoidCallback? onBack;
  final bool showBack;

  const CommonScreen({
    super.key,
    this.body,
    this.floatingActionButton,
    this.title,
    this.subtitle,
    this.titleWidget,
    this.actions,
    this.brandAppBar = false,
    this.scaffoldColor,
    this.onBack,
    this.showBack = true,
  });

  static const _navy = Color(0xFF1E2656);
  static const _blue = Color(0xFF1A6FD4);

  @override
  Widget build(BuildContext context) {
    if (brandAppBar) {
      return _buildBrandScreen(context);
    }
    return _buildNormalScreen(context);
  }

  Widget _buildNormalScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor ?? Colors.white,
      floatingActionButton: floatingActionButton,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Color(0xFF040A26),

        automaticallyImplyLeading: false,
        centerTitle: true,

        toolbarHeight: 65,

        leading: showBack
            ? Padding(
          padding: const EdgeInsets.only(
            left: 12,
            top: 8,
            bottom: 8,
          ),
          child: Material(
            color: Color(0xFF0C1A4A),
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: onBack ?? () => Get.back(),
              child: const Center(
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 19,
                ),
              ),
            ),
          ),
        )
            : null,

        title: titleWidget ??
            Text(
              title ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: FontSize.s20,
                fontFamily: FontFamily.semiBold,
                color: Colors.white,
              ),
            ),

        actions: actions ?? [],

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: Container(
            height: 3,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFF6A00),
                  Color(0xFF0C1A4A),
                  Color(0xFFFF6A00),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: Platform.isIOS ? 0 : 10),
        child: body ?? const SizedBox.shrink(),
      ),
    );
  }

  Widget _buildBrandScreen(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: scaffoldColor ?? Colors.white,
        floatingActionButton: floatingActionButton,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(78),
          child: Container(
            color: Colors.white,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Row(
                  children: [
                    if (showBack) ...[
                      GestureDetector(
                        onTap: onBack ?? () => Get.back(),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: _navy,
                            size: 18,
                          ),
                        ),
                      ),
                      const Gap(12),
                    ],
                    Expanded(
                      child: titleWidget ??
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: FontFamily.semiBold,
                                  fontSize: FontSize.s20,
                                  color: _navy,
                                  height: 1.15,
                                ),
                              ),
                              if ((subtitle ?? '').isNotEmpty) ...[
                                const Gap(2),
                                Text(
                                  subtitle!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: FontFamily.regular,
                                    fontSize: FontSize.s12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ],
                          ),
                    ),
                    const Gap(10),
                    if ((actions ?? []).isNotEmpty) ...[
                      ...actions!,
                    ],
                    Container(
                      width: 48,
                      height: 48,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/images/app_icon_foreground.png',
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.storefront_rounded,
                            color: _blue,
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        ),
        body: body ?? const SizedBox.shrink(),
      ),
    );
  }
}
