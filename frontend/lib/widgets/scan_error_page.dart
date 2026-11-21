import 'package:flutter/material.dart';

import '../features/dish_scan/dish_widgets.dart';
import '../theme/app_colors.dart';
import 'app_header.dart';

const lowImageQualityError = (
  'Low Image Quality',
  'Image quality is insufficient. Please retake the photo.',
  Icon(Icons.blur_on),
);

class ScanErrorPage extends StatelessWidget {
  final String title;
  final String message;
  final Widget icon;
  final String actionLabel;
  final VoidCallback onAction;
  final VoidCallback onBack;
  final Widget? notice;
  final bool _connectionStyle;

  const ScanErrorPage({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
    required this.actionLabel,
    required this.onAction,
    required this.onBack,
    this.notice,
  }) : _connectionStyle = false;

  const ScanErrorPage.connection({
    super.key,
    required this.onAction,
    required this.onBack,
    this.notice,
  }) : title = 'Connection Error',
       message = 'Unable to complete the scan. Please check your connection and try again.',
       icon = const Icon(
         Icons.wifi_off,
         size: 36,
         color: AppColors.alertSoftRed,
       ),
       actionLabel = 'Try Again',
       _connectionStyle = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _connectionStyle ? AppColors.background : null,
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(onBack: onBack),
            if (notice != null) notice!,
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: _connectionStyle
                      ? EdgeInsets.zero
                      : const EdgeInsets.all(28),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight:
                          constraints.maxHeight - (_connectionStyle ? 0 : 56),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: _connectionStyle ? 80 : null,
                          height: _connectionStyle ? 80 : null,
                          padding: _connectionStyle
                              ? EdgeInsets.zero
                              : const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: _connectionStyle
                                ? AppColors.alertBg
                                : AppColors.tagBeigeBg,
                            shape: BoxShape.circle,
                          ),
                          child: IconTheme.merge(
                            data: const IconThemeData(
                              color: AppColors.tagOrange,
                              size: 40,
                            ),
                            child: icon,
                          ),
                        ),
                        SizedBox(height: _connectionStyle ? 24 : 26),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textDark,
                            fontWeight: FontWeight.w700,
                            fontSize: _connectionStyle ? 22 : 24,
                          ),
                        ),
                        SizedBox(height: _connectionStyle ? 12 : 16),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: _connectionStyle ? 40 : 0,
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: _connectionStyle
                                  ? double.infinity
                                  : 420,
                            ),
                            child: Text(
                              message,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                height: _connectionStyle ? 1.4 : 1.8,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        if (_connectionStyle)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                onPressed: onAction,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryGreen,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  actionLabel,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          )
                        else
                          DishPrimaryButton(
                            label: actionLabel,
                            onPressed: onAction,
                          ),
                        SizedBox(height: _connectionStyle ? 12 : 10),
                        TextButton(
                          onPressed: () => returnToScanHome(context),
                          child: Text(
                            'Back to Home',
                            style: TextStyle(
                              color: AppColors.primaryGreen,
                              fontWeight: _connectionStyle
                                  ? FontWeight.w600
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
