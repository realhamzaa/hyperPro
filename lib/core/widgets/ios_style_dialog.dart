import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hyper_pro/core/constants/app_colors.dart';
import 'package:hyper_pro/core/constants/app_sizes.dart';

class IOSStyleDialog extends StatelessWidget {
  final String title;
  final String? content;
  final Widget? contentWidget;
  final List<IOSDialogAction> actions;

  const IOSStyleDialog({
    super.key,
    required this.title,
    this.content,
    this.contentWidget,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.surface.withOpacity(0.95),
                AppColors.surfaceLight.withOpacity(0.95),
              ],
            ),
            borderRadius: BorderRadius.circular(AppSizes.radius24),
            border: Border.all(
              color: AppColors.glassBorder,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radius24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title
                  Padding(
                    padding: const EdgeInsets.all(AppSizes.space20),
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'GeezaPro',
                        fontSize: AppSizes.fontSizeXLarge,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  // Content
                  if (content != null || contentWidget != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.space20,
                        0,
                        AppSizes.space20,
                        AppSizes.space20,
                      ),
                      child: contentWidget ??
                          Text(
                            content!,
                            style: const TextStyle(
                              fontFamily: 'GeezaPro',
                              fontSize: AppSizes.fontSizeMedium,
                              color: AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                    ),

                  // Divider
                  if (actions.isNotEmpty)
                    Container(
                      height: 1,
                      color: AppColors.glassBorder,
                    ),

                  // Actions
                  if (actions.isNotEmpty)
                    _buildActions(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    if (actions.length == 1) {
      return _buildSingleAction(context, actions.first);
    } else if (actions.length == 2) {
      return _buildTwoActions(context);
    } else {
      return _buildMultipleActions(context);
    }
  }

  Widget _buildSingleAction(BuildContext context, IOSDialogAction action) {
    return InkWell(
      onTap: () {
        if (action.onPressed != null) {
          action.onPressed!();
        }
        Navigator.of(context).pop();
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: AppSizes.space16),
        child: Text(
          action.text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'GeezaPro',
            fontSize: AppSizes.fontSizeLarge,
            fontWeight: action.isDefaultAction ? FontWeight.w600 : FontWeight.w500,
            color: action.isDestructive ? AppColors.error : AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildTwoActions(BuildContext context) {
    return Row(
      children: List.generate(
        actions.length,
        (index) {
          final action = actions[index];
          return Expanded(
            child: InkWell(
              onTap: () {
                if (action.onPressed != null) {
                  action.onPressed!();
                }
                Navigator.of(context).pop();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: AppSizes.space16),
                decoration: BoxDecoration(
                  border: index == 0
                      ? const Border(
                          right: BorderSide(
                            color: AppColors.glassBorder,
                            width: 1,
                          ),
                        )
                      : null,
                ),
                child: Text(
                  action.text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'GeezaPro',
                    fontSize: AppSizes.fontSizeLarge,
                    fontWeight: action.isDefaultAction ? FontWeight.w600 : FontWeight.w500,
                    color: action.isDestructive ? AppColors.error : AppColors.primary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMultipleActions(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        actions.length,
        (index) {
          final action = actions[index];
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (index > 0)
                Container(
                  height: 1,
                  color: AppColors.glassBorder,
                ),
              InkWell(
                onTap: () {
                  if (action.onPressed != null) {
                    action.onPressed!();
                  }
                  Navigator.of(context).pop();
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: AppSizes.space16),
                  child: Text(
                    action.text,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'GeezaPro',
                      fontSize: AppSizes.fontSizeLarge,
                      fontWeight: action.isDefaultAction ? FontWeight.w600 : FontWeight.w500,
                      color: action.isDestructive ? AppColors.error : AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    String? content,
    Widget? contentWidget,
    List<IOSDialogAction> actions = const [],
  }) {
    return showDialog<T>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      barrierDismissible: false,
      builder: (context) => IOSStyleDialog(
        title: title,
        content: content,
        contentWidget: contentWidget,
        actions: actions,
      ),
    );
  }
}

class IOSDialogAction {
  final String text;
  final VoidCallback? onPressed;
  final bool isDefaultAction;
  final bool isDestructive;

  const IOSDialogAction({
    required this.text,
    this.onPressed,
    this.isDefaultAction = false,
    this.isDestructive = false,
  });
}
