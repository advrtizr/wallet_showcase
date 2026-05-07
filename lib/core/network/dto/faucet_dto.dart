/// Keeps sessionId and faucet state.
class FaucetDto {
  final bool isActive;
  final String networkId;
  final List<int> nodes;

  FaucetDto(
      {this.nodes = const [], this.isActive = false, this.networkId = ''});

  factory FaucetDto.fromMap(Map<String, dynamic> map) {
    var nodes = map['nodes'];
    if (nodes != null) {
      nodes = List<int>.from(
          map['nodes']?.map((node) => int.parse(node['port']))?.toList());
    }
    return FaucetDto(
      isActive: map['isActive'],
      networkId: map['networkId'],
      nodes: nodes ?? [],
    );
  }

  Map<String, dynamic> toMap() => {
        'isActive': isActive,
        'networkId': networkId,
        'nodes': nodes,
      };

  FaucetDto copyWith({List<int>? nodes, bool? isActive, String? networkId}) =>
      FaucetDto(
          nodes: nodes ?? this.nodes,
          isActive: isActive ?? this.isActive,
          networkId: networkId ?? this.networkId);

  @override
  String toString() {
    return 'FaucetData{isActive: $isActive, nodes: $nodes, networkId: $networkId}';
  }
}
