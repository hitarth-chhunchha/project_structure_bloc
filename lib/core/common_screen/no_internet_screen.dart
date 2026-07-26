import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:project_setup/core/constants/text_styles.dart';
import '../../generated/assets.gen.dart';
import '../common_widgets/app_annotated_region_widget.dart';
import '../common_widgets/custom_button.dart';
import '../constants/app_color.dart';
import '../extension/context_extension.dart';
import '../extension/string_extension.dart';
import '../utils/utils.dart';

class NoInternetScreen extends StatefulWidget {
  final VoidCallback? onRetry;

  const NoInternetScreen({super.key, this.onRetry});

  static bool isDisplayed = false;

  @override
  State<NoInternetScreen> createState() => _NoInternetScreenState();
}

class _NoInternetScreenState extends State<NoInternetScreen> {
  @override
  void initState() {
    super.initState();
    NoInternetScreen.isDisplayed = true;
  }

  @override
  void dispose() {
    NoInternetScreen.isDisplayed = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppAnnotatedRegion(
      systemUiOverlayMode: SystemUiOverlayMode.light,
      child: PopScope(
        canPop: false,
        child: Container(
          color: AppColor.whiteColor,
          padding: const EdgeInsets.all(16),
          alignment: Alignment.center,
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 19),
                      child: SizedBox(
                        width: 200,
                        height: 200,
                        child: Lottie.asset(Assets.lottie.animNoInternet.path),
                      ),
                    ),
                    Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(top: 15),
                      child: Text(
                        context.tr.noInternetAvailable,
                        style: TextStyles.textLgMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(top: 15),
                      child: Text(
                        context.tr.pleaseConnectInternet,
                        textAlign: TextAlign.center,
                        style: TextStyles.textMdMedium.copyWith(
                          color: AppColor.blackColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              CustomButton.primary(
                text: context.tr.retry,
                addBottomPadding: true,
                onTap: () async {
                  if (await Utils.instance.isConnected()) {
                    // Navigator.pop(context);
                    widget.onRetry?.call();
                  } else {
                    context.tr.noInternetAvailable.toast();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
