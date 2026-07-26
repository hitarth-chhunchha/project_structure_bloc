import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_setup/core/common_widgets/custom_appbar.dart';
import 'package:project_setup/core/common_widgets/common_cupertino_Indicator.dart';
import 'package:project_setup/core/common_widgets/empty_widget.dart';
import 'package:project_setup/features/notifications/cubit/notifications_cubit.dart';
import 'package:project_setup/features/notifications/data/models/notification_records_extension.dart';
import 'package:project_setup/features/notifications/state/notifications_state.dart';

import '../../../core/basic_import.dart';
import '../../../core/common_widgets/app_widgets/widget_section_container.dart';
import '../../../generated/assets.gen.dart';
import '../../../core/service_locator/service_locator.dart';
import '../data/models/response/notification_list_response_entity.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final NotificationsCubit notificationsCubit = ServiceLocator.locator();
  final ScrollController _scrollController = ScrollController();

  final ValueNotifier<bool> showEmpty = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    notificationsCubit.fetchNotifications(refresh: true);
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      notificationsCubit.fetchNotifications();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: notificationsCubit,
      child: Scaffold(
        appBar: CustomAppBar.backActionAppBar(
          title: context.tr.notifications,
          isLeadingClose: true,
          customLeading: IconButton(
            icon: Assets.icons.icClose.svg(),
            onPressed: () {
              context.pop();
            },
            visualDensity: const VisualDensity(horizontal: -4),
            padding: EdgeInsets.zero,
          ),
        ),
        body: SafeArea(
          child: ValueListenableBuilder(
            valueListenable: showEmpty,
            builder: (context, value, child) {
              return BlocBuilder<NotificationsCubit, NotificationsState>(
                builder: (context, state) {
                  if (state is NotificationsLoading) {
                    return const Center(child: CommonCupertinoIndicator());
                  }

                  if (state is NotificationsError) {
                    return Center(
                      child: MyEmptyWidget(title: "", message: state.error
                          .message),
                    );
                  }

                  if (state is NotificationsLoaded) {
                    final notifications = state.notifications;

                    // if (notifications == null || notifications.isEmpty) {
                    if (value) {
                      return RefreshIndicator(
                        onRefresh: () => onRefresh(),
                        // onRefresh: () => notificationsCubit.fetchNotifications(refresh: true),
                        child: ListView(
                          children: [
                            SizedBox(height: context.height * 0.3),
                            MyEmptyWidget(
                              title: context.tr.noNotificationsYet,
                              message: context.tr.noNotificationsMsg,
                              imgPath: Assets.icons.icBell.path,
                              disableScroll: true,
                            ),
                          ],
                        ),
                      );
                    }

                    final groupedNotifications = notifications == null
                        ? <String, List<NotificationListResponseRecords>>{}
                        : notifications.groupedByDate;

                    return RefreshIndicator(
                      onRefresh: () => onRefresh(),
                      child: ListView.builder(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),

                        itemCount: groupedNotifications.length + (state
                            .isFetchingMore ? 1 : 0),
                        itemBuilder: (context, sectionIndex) {
                          if (sectionIndex == groupedNotifications.length) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: const CommonCupertinoIndicator(),
                            );
                          }

                          final sectionTitle = groupedNotifications.keys
                              .elementAt(sectionIndex);
                          final sectionItems = groupedNotifications[sectionTitle]!;

                          return Padding(
                            padding: EdgeInsetsDirectional.symmetric(
                                vertical: 8),
                            child: WidgetSectionContainer(
                              title: sectionTitle,
                              trailing: sectionIndex == 0 ? buildMarkAllBtn(
                                  context) : null,
                              child: ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: sectionItems.length,
                                itemBuilder: (context, index) {
                                  final notification = sectionItems[index];

                                  return Text("Data $index");
                                },
                                separatorBuilder: (context, index) =>
                                    Divider(height: 24,
                                        color: AppColor.borderColor,
                                        thickness: 0.5),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget buildMarkAllBtn(BuildContext context) {
    return TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(padding: EdgeInsets.zero,
          visualDensity: const VisualDensity(vertical: -4)),
      child: Text(context.tr.markAllAsRead,
          style: context.fontStyleSemiBold14?.copyWith(
              color: AppColor.titleText)),
    );
  }

  Future<void> onRefresh() async {
    showEmpty.value = !showEmpty.value;
  }
}
