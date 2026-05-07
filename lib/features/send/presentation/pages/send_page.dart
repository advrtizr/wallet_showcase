import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/send/presentation/bloc/request_validation_bloc.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/core/models/payload/invoice_payload.dart';
import 'package:justpay/features/send/domain/services/ota_validation_util.dart';
import 'package:justpay/core/utils/route_in_stack_util.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/core/icons/app_icons.dart';
import 'package:justpay/core/theme/app_text_styles.dart';
import 'package:justpay/core/localization/app_localizations.dart';
import 'package:justpay/core/services/permission_handler_service.dart';
import 'package:justpay/core/theme/app_theme.dart';
import 'package:justpay/core/widgets/feedback/loader.dart';
import 'package:justpay/core/widgets/buttons/back_icon_button.dart';
import 'package:justpay/core/widgets/forms/text_field_widget.dart';
import 'package:justpay/core/widgets/navigation/top_bar.dart';
import 'package:justpay/features/send/presentation/models/recipient_dto.dart';
import 'package:justpay/app/router/app_router.dart';
import 'package:justpay/features/wallet/presentation/widgets/scan_button.dart';
import 'package:justpay/core/constants/widget_keys.dart';

@RoutePage()
class SendPage extends StatefulWidget {
  const SendPage({
    Key? key,
    this.invoicePayload,
    required this.walletId,
  }) : super(key: key);

  final InvoicePayload? invoicePayload;
  final String walletId;

  @override
  State<SendPage> createState() => _SendPageState();
}

class _SendPageState extends State<SendPage> {
  late final RequestValidationBloc _validationBloc;
  late final TextEditingController _textController;
  late final FocusNode _focusNode;

  @override
  void initState() {
    _textController = TextEditingController(text: widget.invoicePayload?.recipientOTA);
    _focusNode = FocusNode();
    _validationBloc = RequestValidationBloc(OTAValidationUtil());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.invoicePayload != null) {
        _validateRequest(widget.invoicePayload?.recipientOTA);
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _validationBloc.close();
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _resetValidation() {
    _validationBloc.add(const ResetValidation());
  }

  void _validateRequest(String? request) {
    final normalizedRequest = request?.trim();
    if (normalizedRequest == null || normalizedRequest.isEmpty) {
      _resetValidation();
      return;
    }

    _validationBloc.add(RequestValidate(
      walletId: widget.walletId,
      request: normalizedRequest,
      restrictLocalPayment: true,
    ));
  }

  void _applyRequest(String? request) {
    final normalizedRequest = request?.trim() ?? '';
    _textController.text = normalizedRequest;
    _validateRequest(normalizedRequest);
  }

  Widget _buildSuffix(RequestValidationState state) {
    if (state is RequestValidating) {
      return Loader(
        icon: AppIcons.queue,
        color: context.appColors.borderPrimary,
        iconSize: 20,
      );
    }
    IconData? iconData;
    void Function()? onPressed;
    if (state is RequestValidationInitial || state is RequestInvalid) {
      if (_textController.text.isNotEmpty) {
        iconData = AppIcons.cross;
        onPressed = () {
          _textController.clear();
          _focusNode.unfocus();
          _resetValidation();
        };
      }
    }
    return GestureDetector(
      onTap: onPressed,
      child: Icon(
        iconData,
        color: context.appColors.borderPrimary,
        size: 24.0,
      ),
    );
  }

  String? _provideErrorText(RequestValidationState state) {
    String? errorText;
    if (state is RequestInvalid) {
      errorText = state.cause;
    }
    return errorText;
  }

  void _goToRecipient(String ota) {
    if (!RouteInStackUtil.routeInStack(RecipientRoute.name))
      locator<AppRouter>().replace(
        RecipientRoute(
          walletId: widget.walletId,
          recipient: RecipientDto(ota: ota),
        ),
      );
  }

  Future<void> _validateClipboard() async {
    if (_textController.text.trim().isNotEmpty) {
      return;
    }

    ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
    final clipboardText = data?.text?.trim();
    if (clipboardText != null && clipboardText.isNotEmpty) {
      _applyRequest(clipboardText);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: FocusManager.instance.primaryFocus?.unfocus,
      child: Scaffold(
        backgroundColor: context.appColors.background,
        appBar: TopBar(
          isUnderlined: false,
          leading: const BackIconButton(),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: ScanButton(
          onPressed: () {
            PermissionHandlerService.handleCameraPermissions(
              context,
              walletId: widget.walletId,
              onGranted: () async {
                final result = await locator<AppRouter>().push(
                  ScannerRoute(walletId: widget.walletId),
                );

                if (result != null) {
                  final recipientOTA = (result as InvoicePayload).recipientOTA;
                  _applyRequest(recipientOTA);
                }
              },
            );
          },
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: kHorizontalPadding,
            vertical: 24.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SliverToBoxAdapter(),
              Text(
                AppLocalizations.of(context)!.translate('send_page/&/title'),
                style: AppTextStyles.headline2,
              ),
              const SizedBox(height: 8.0),
              Text(
                AppLocalizations.of(context)!.translate('send_page/&/ask_address'),
                style: AppTextStyles.body.copyWith(color: context.appColors.textSecondary),
              ),
              const SizedBox(height: 24.0),
              BlocConsumer<RequestValidationBloc, RequestValidationState>(
                bloc: _validationBloc,
                listener: (_, state) {
                  if (state is RequestValid) {
                    _focusNode.unfocus();
                    _goToRecipient(state.request);
                  }
                },
                builder: (_, state) => TextFieldWidget(
                  key: WidgetKeys.addressField,
                  label: AppLocalizations.of(context)!.translate('send_page/&/recipient_field_label'),
                  hint: AppLocalizations.of(context)!.translate('send_page/&/recipient_field_hint'),
                  keyboardType: TextInputType.text,
                  controller: _textController,
                  focusNode: _focusNode,
                  suffixIcon: _buildSuffix(state),
                  onChanged: _validateRequest,
                  onFocus: () async {
                    await _validateClipboard();
                  },
                  errorText: _provideErrorText(state),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class TestOne extends StatefulWidget {
  const TestOne({super.key});

  @override
  State <TestOne> createState() =>  TestOneState();
}

class  TestOneState extends State <TestOne> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(

      slivers: [
        NestedScrollView(headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverPadding(padding:  const EdgeInsets.all(8.0)),
            SliverAppBar(
              title: Text('Nested Scroll View'),
              pinned: true,
              expandedHeight: 200.0,
              flexibleSpace: const FlexibleSpaceBar(
                background: Image(
                  image: NetworkImage('https://via.placeholder.com/350x150'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ];
        }, body: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) => ListTile(
            title: Text('Item $index'),
          ),
        )),
        SliverToBoxAdapter(
          child: Container(
            height: 150,
            color: Colors.amber,
            child: Center(child: Text('SliverToBoxAdapter')),
          ),
        ),
        SliverFillViewport(delegate: SliverChildBuilderDelegate(
          (context, index) => Container(
            color: Colors.primaries[index % Colors.primaries.length],
            child: Center(
              child: Text(
                'Item $index',
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),
          childCount: 5,
        )),
        SliverFillRemaining(
          child: Container(
            color: Colors.blueGrey,
            child: Center(
              child: Text(
                'SliverFillRemaining',
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),
        ),
        SliverFixedExtentList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Container(
              color: Colors.primaries[index % Colors.primaries.length],
              child: Center(
                child: Text(
                  'Fixed Item $index',
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
              ),
            ),
            childCount: 5,
          ),
          itemExtent: 100.0,
        ),
        SliverPrototypeExtentList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Container(
              color: Colors.primaries[index % Colors.primaries.length],
              child: Center(
                child: Text(
                  'Prototype Item $index',
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
              ),
            ),
            childCount: 5,
          ),
          prototypeItem: Container(
            color: Colors.blueGrey,
            child: Center(
              child: Text(
                'Prototype Item',
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
