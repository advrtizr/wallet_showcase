import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/app/notifications/in_app_notification_bloc.dart';
import 'package:justpay/app/bloc/app_state_cubit.dart';
import 'package:justpay/core/services/periodic_task_service.dart';
import 'package:justpay/features/backup_sync/domain/usecases/export_backup_usecase.dart';
import 'package:justpay/features/transactions/domain/usecases/load_transaction_history_usecase.dart';
import 'package:justpay/features/wallet/presentation/bloc/wallet_sync_bloc.dart';
import 'package:justpay/features/wallet/domain/usecases/sync_wallet_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_wallet_state_usecase.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/widgets/animated/refresher/src/smart_refresher.dart';
import 'package:justpay/core/widgets/feedback/notification_bar.dart';
import 'package:justpay/features/transactions/presentation/widgets/history_view.dart';
import 'package:justpay/features/app_shell/presentation/widgets/home_page_tabs_wrapper.dart';
import 'package:justpay/features/wallet/presentation/widgets/refresh_header.dart';
import 'package:justpay/features/wallet/presentation/widgets/restrict_upscroll_physics.dart';
import 'package:justpay/features/wallet/presentation/widgets/sliding_header.dart';
import 'package:justpay/features/wallet/presentation/widgets/sliding_up_panel.dart';
import 'package:justpay/app/di/service_locator.dart';

import '../../../../app/router/app_router.dart';

@RoutePage()
class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _offsetNotifier = ValueNotifier<double>(0.0);
  final ValueNotifier<bool> _panelSlideNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _panelStateNotifier = ValueNotifier<bool>(false);
  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  String get _walletId => context.routeData.parent!.argsAs<HomeRouteArgs>().walletId;

  double get screenHeight => MediaQuery.of(context).size.height;
  double get safeAreaBottomInsetPlusNavBar =>
      MediaQueryData.fromView(View.of(context)).padding.bottom + kButtonStandartHeight;
  double get safeAreaTopInset => MediaQueryData.fromView(View.of(context)).padding.top;
  double get verticalInsets => safeAreaBottomInsetPlusNavBar + safeAreaTopInset;

  final double headerCollapsedHeight = 80;
  double get headerExpandedHeight => 350 - safeAreaTopInset;

  double get maxHistorySize => screenHeight - (headerCollapsedHeight + verticalInsets);
  double get minHistorySize => screenHeight - (headerExpandedHeight + verticalInsets);

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    _offsetNotifier.dispose();
    _panelSlideNotifier.dispose();
    _panelStateNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WalletSyncBloc>(
      create: (_) => WalletSyncBloc(
        locator<SyncWalletUseCase>(),
        locator<ExportBackupUseCase>(),
        locator<PersistWalletStateUseCase>(),
        locator<LoadTransactionHistoryUseCase>(),
        locator<PeriodicTaskService>(),
      ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<AppStateCubit, bool>(listener: (_, appIsActive) {
            final walletSyncBloc = context.read<WalletSyncBloc>();
            if (appIsActive) {
              walletSyncBloc.startPolling(_walletId);
            } else {
              walletSyncBloc.stopPolling();
            }
          }),
          BlocListener<WalletSyncBloc, WalletSyncState>(
            listener: (context, state) {
              if (state.status == WalletSyncStatus.success) {
                _refreshController.refreshCompleted();
              }
              if (state.status == WalletSyncStatus.failure) {
                sendNotification(
                  context,
                  text: AppLocalizations.of(context)!.translate('errors/&/error_try_again'),
                  type: NotificationType.error,
                  bloc: BlocProvider.of<InAppNotificationBloc>(context),
                );
                _refreshController.refreshFailed();
              }
            },
          ),
        ],
        child: HomePageTabsWrapper(
          child: RefreshConfiguration(
            enableBallisticLoad: false,
            dragSpeedRatio: 0.7,
            headerTriggerDistance: 60.0,
            child: Stack(
              children: [
                SlidingHeader(
                  walletId: _walletId,
                  offsetNotifier: _offsetNotifier,
                ),
                SlidingUpPanel(
                  color: Colors.transparent,
                  boxShadow: [],
                  onPanelClosed: () => _panelStateNotifier.value = false,
                  onPanelOpened: () => _panelStateNotifier.value = true,
                  onPanelSlide: (position) {
                    _offsetNotifier.value = position;
                    _panelSlideNotifier.value = position > 0.0;
                  },
                  minHeight: minHistorySize,
                  maxHeight: maxHistorySize,
                  panelBuilder: (scrollController) {
                    return ValueListenableBuilder(
                      valueListenable: _panelSlideNotifier,
                      builder: (context, bool isSliding, _) {
                        return SmartRefresher(
                          physics: isSliding ? const NeverScrollableScrollPhysics() : const RestrictUpScrollPhysics(),
                          header: RefreshHeader(),
                          scrollController: _scrollController,
                          controller: _refreshController,
                          onRefresh: () => context.read<WalletSyncBloc>().add(ManualWalletUpdate(walletId: _walletId)),
                          child: ValueListenableBuilder(
                            valueListenable: _panelStateNotifier,
                            builder: (context, bool isOpened, _) {
                              return HistoryView(
                                walletId: _walletId,
                                scrollController: scrollController,
                                scrollPhysics: isOpened
                                    ? Platform.isAndroid
                                        ? const ClampingScrollPhysics()
                                        : const BouncingScrollPhysics()
                                    : const NeverScrollableScrollPhysics(),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
