import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

// 7 nốt: Do Re Mi Fa Sol La Si
const freqs = [261.63, 293.66, 329.63, 349.23, 392.00, 440.00, 493.88];
const sampleRate = 44100;
const seconds = 1.5;

void main() {
  Directory('assets').createSync();

  for (var i = 0; i < freqs.length; i++) {
    final f = freqs[i];
    final n = (sampleRate * seconds).toInt();
    final dataSize = n * 2;
    final bytes = ByteData(44 + dataSize);

    void writeStr(int offset, String s) {
      for (var k = 0; k < s.length; k++) {
        bytes.setUint8(offset + k, s.codeUnitAt(k));
      }
    }

    // Header của file WAV
    writeStr(0, 'RIFF');
    bytes.setUint32(4, 36 + dataSize, Endian.little);
    writeStr(8, 'WAVE');
    writeStr(12, 'fmt ');
    bytes.setUint32(16, 16, Endian.little);
    bytes.setUint16(20, 1, Endian.little);          // PCM
    bytes.setUint16(22, 1, Endian.little);          // mono
    bytes.setUint32(24, sampleRate, Endian.little);
    bytes.setUint32(28, sampleRate * 2, Endian.little);
    bytes.setUint16(32, 2, Endian.little);
    bytes.setUint16(34, 16, Endian.little);
    writeStr(36, 'data');
    bytes.setUint32(40, dataSize, Endian.little);

    // Dữ liệu âm thanh: sóng sin tắt dần
    for (var j = 0; j < n; j++) {
      final t = j / sampleRate;
      final env = exp(-3 * t) * min(1.0, t * 200);
      final v = (sin(2 * pi * f * t) + 0.3 * sin(4 * pi * f * t)) * env;
      bytes.setInt16(44 + j * 2, (v * 0.6 * 32767).toInt(), Endian.little);
    }

    File('assets/note${i + 1}.wav').writeAsBytesSync(bytes.buffer.asUint8List());
  }
  print('Da tao xong 7 file trong thu muc assets/');
}