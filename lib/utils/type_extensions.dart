extension Format on Type {
  String formatString() {
    // ignore: unnecessary_this
    final String common = this.toString();
    return common.replaceAll(':', '_');
  }
}
