const double photoAspectRatio = 2 / 3;

enum CameraRotation {
  deg0(0),
  deg90(90),
  deg180(180),
  deg270(270);

  const CameraRotation(this.degrees);

  final int degrees;

  static CameraRotation? fromDegrees(int deg) {
    // Normalize degrees to be within 0-359 if needed, though for these specific values it's direct
    int normalizedDeg = deg % 360;
    for (var rotation in values) {
      if (rotation.degrees == normalizedDeg) {
        return rotation;
      }
    }
    // Return null or throw an exception if no match is found
    // throw ArgumentError('Invalid degree value for CameraRotation: $deg');
    return null;
  }
}
