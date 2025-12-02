// O ObdParser é responsável por interpretar respostas OBD2 vindas do ELM327.
// Todas as respostas vêm como strings em hexadecimal.
// Ex: "410C1AF8" → onde 41 = resposta ao modo 01, 0C = PID RPM, 1A e F8 são bytes A e B.

class ObdParser {
  /// Remove espaços, \r, \n, '>' etc.
  static String _clean(String raw) {
    return raw
        .replaceAll('\r', '')
        .replaceAll('\n', '')
        .replaceAll('>', '')
        .replaceAll(' ', '')
        .trim()
        .toUpperCase();
  }

  /// Encontra o PID na resposta e retorna os bytes seguintes.
  /// Exemplo: response = "410C1AF8"
  /// PID = "410C" → retorna "1AF8"
  static String? _extractData(String response, String pid) {
    String cleaned = _clean(response);

    int index = cleaned.indexOf(pid);
    if (index == -1) return null;

    return cleaned.substring(index + pid.length);
  }

  /// RPM: 010C
  /// Resposta: "41 0C A B"
  /// Fórmula: RPM = ((A * 256) + B) / 4
  static double? parseRpm(String response) {
    final data = _extractData(response, "410C");
    if (data == null || data.length < 4) return null;

    final A = int.parse(data.substring(0, 2), radix: 16);
    final B = int.parse(data.substring(2, 4), radix: 16);

    return ((A * 256) + B) / 4;
  }

  /// Velocidade: 010D
  /// Resposta: "41 0D A"
  /// Fórmula: km/h = A
  static int? parseSpeed(String response) {
    final data = _extractData(response, "410D");
    if (data == null || data.length < 2) return null;

    final A = int.parse(data.substring(0, 2), radix: 16);

    return A;
  }

  /// Temperatura: 0105
  /// Resposta: "41 05 A"
  /// Fórmula: °C = A - 40
  static double? parseCoolantTemp(String response) {
    final data = _extractData(response, "4105");
    if (data == null || data.length < 2) return null;

    final A = int.parse(data.substring(0, 2), radix: 16);

    return A - 40;
  }

  /// Carga do motor: 0104
  /// Resposta: "41 04 A"
  /// Fórmula: % = (100 * A) / 255
  static double? parseEngineLoad(String response) {
    final data = _extractData(response, "4104");
    if (data == null || data.length < 2) return null;

    final A = int.parse(data.substring(0, 2), radix: 16);

    return (100 * A) / 255;
  }
}
