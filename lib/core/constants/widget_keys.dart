import 'package:flutter/material.dart';

abstract class WidgetKeys {
  static const Key recoveryPhraseContainer = Key('recoveryPhraseContainer');
  static const Key onboardingSkipButton = Key('onboardingSkipButton');
  static const Key createInstantWalletButton =
      Key('onboardingCreateWalletButton');
  static const Key zeroDigitButton = Key('zeroDigitButton');
  static const Key repeatPinText = Key('repeatPinText');
  static const Key sendButton = Key('sendButton');
  static const Key addressField = Key('addressField');
  static const Key copyAddressButton = Key('copyAddressButton');
  static const Key amountField = Key('amountField');
  static const Key executeSend = Key('confirmSend');
  static const Key sendSuccessScreen = Key('sendSuccessScreen');
}
