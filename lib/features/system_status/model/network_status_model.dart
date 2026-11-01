class NetworkStatusModel {
  const NetworkStatusModel({
    required this.isConnected,
    this.latency,
  });

  final bool isConnected;
  final int? latency;
}
