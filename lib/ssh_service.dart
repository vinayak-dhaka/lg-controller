import 'package:dartssh2/dartssh2.dart';

class SSHService {
  SSHClient? _client;

  Future<void> connect({
    required String host,
    required String username,
    required String password,
    int port = 22,
  }) async {
    final socket = await SSHSocket.connect(
      host,
      port,
      timeout: const Duration(seconds: 5),
    );

    _client = SSHClient(
      socket,
      username: username,
      onPasswordRequest: () => password,
    );
  }

  Future<void> execute(String command) async {
    if (_client == null) throw Exception("SSH not connected");
    await _client!.execute("bash -lc '$command'");
  }
}
