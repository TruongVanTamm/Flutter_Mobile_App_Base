class AppPermission {
  final bool isGpsEnabled;
  final bool hasGpsPermission;
  final bool hasCameraPermission;
  final bool hasMicrophonePermission;
  final bool hasMediaPermission;

  const AppPermission({
    required this.isGpsEnabled,
    required this.hasGpsPermission,
    this.hasCameraPermission = false,
    this.hasMicrophonePermission = false,
    this.hasMediaPermission = false,
  });

  bool get isGpsDisabled => isGpsEnabled == false;
  bool get notHasGpsPermission => hasGpsPermission == false;
  bool get hasGpsAndLocationPermission => isGpsEnabled && hasGpsPermission;
  bool get notHasGpsOrLocationPermission => !hasGpsAndLocationPermission;

  bool get hasFullCameraVideoPermission =>
      hasCameraPermission && hasMicrophonePermission;
  bool get notHasFullCameraVideoPermission => !hasFullCameraVideoPermission;
  bool get notHasCameraPermission => !hasCameraPermission;
  bool get notHasMicrophonePermission => !hasMicrophonePermission;
  bool get notHasMediaPermission => !hasMediaPermission;

  AppPermission copyWith({
    bool? isGpsEnabled,
    bool? hasGpsPermission,
    bool? hasCameraPermission,
    bool? hasMicrophonePermission,
    bool? hasMediaPermission,
  }) {
    return AppPermission(
      isGpsEnabled: isGpsEnabled ?? this.isGpsEnabled,
      hasGpsPermission: hasGpsPermission ?? this.hasGpsPermission,
      hasCameraPermission: hasCameraPermission ?? this.hasCameraPermission,
      hasMicrophonePermission:
          hasMicrophonePermission ?? this.hasMicrophonePermission,
      hasMediaPermission: hasMediaPermission ?? this.hasMediaPermission,
    );
  }

  toJson() {
    return {
      'isGpsEnabled': isGpsEnabled,
      'hasGpsPermission': hasGpsPermission,
      'hasCameraPermission': hasCameraPermission,
      'hasMicrophonePermission': hasMicrophonePermission,
      'hasMediaPermission': hasMediaPermission,
    };
  }

  @override
  String toString() {
    return toJson().toString();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AppPermission &&
        other.isGpsEnabled == isGpsEnabled &&
        other.hasGpsPermission == hasGpsPermission &&
        other.hasCameraPermission == hasCameraPermission &&
        other.hasMicrophonePermission == hasMicrophonePermission &&
        other.hasMediaPermission == hasMediaPermission;
  }

  @override
  int get hashCode => Object.hash(
        isGpsEnabled,
        hasGpsPermission,
        hasCameraPermission,
        hasMicrophonePermission,
        hasMediaPermission,
      );
}
