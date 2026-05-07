import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/send/domain/services/invoice_pub_key_provider.dart';

class InvoicePubKeyCubit extends Cubit<String> {
  final InvoicePubKeyProvider _pubKeyProvider;

  InvoicePubKeyCubit(this._pubKeyProvider) : super('');

  void retrievePubKey(String invoiceBase64) {
    String pubKeyStr = _pubKeyProvider.getPubKeyBase64(invoiceBase64);
    emit(pubKeyStr);
  }
}
