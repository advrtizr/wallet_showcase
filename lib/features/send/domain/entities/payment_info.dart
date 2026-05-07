class PaymentInfo {
  final double amountToPay;
  final double balance;
  final double fee;
  final bool canPay;

  const PaymentInfo(this.fee, this.amountToPay, this.balance, this.canPay);
}
