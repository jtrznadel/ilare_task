class OutlierResult {}

class OutlierSuccess extends OutlierResult {
  final int outlier;

  OutlierSuccess(this.outlier);
}

class OutlierFailure extends OutlierResult {
  final String message;

  OutlierFailure(this.message);
}
