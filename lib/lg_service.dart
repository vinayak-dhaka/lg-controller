import 'package:lg_task2_basic/ssh_service.dart';

class LGService {
  final SSHService ssh;
  LGService(this.ssh);
  Future<void> uploadLogoFromFlutter() async {
    await ssh.execute("""
mkdir -p /var/www/html/assets

touch /var/www/html/assets/lg_logo.png
chmod 644 /var/www/html/assets/lg_logo.png
""");
  }

  Future<void> showLogo() async {
    String overlayUrl = "http://192.168.1.8:81/assets/lg_logo.png";

    await ssh.execute("""
mkdir -p /var/www/html/kml
cat << 'EOF' > /var/www/html/kml/slave_3.kml
<?xml version="1.0" encoding="UTF-8"?>
<kml xmlns="http://www.opengis.net/kml/2.2">
<Document>
  <ScreenOverlay>
    <name>LG Logo</name>
    <Icon>
      <href>${overlayUrl}</href>
    </Icon>

    <overlayXY x="0" y="0.5" xunits="fraction" yunits="fraction"/>
    <screenXY x="0" y="0.5" xunits="fraction" yunits="fraction"/>

    <size x="0.35" y="0.35" xunits="fraction" yunits="fraction"/>
  </ScreenOverlay>
</Document>
</kml>
EOF

touch /var/www/html/kml/slave_3.kml

""");
  }

  Future<void> writeLogoOverlayPortable() async {
    String servedUrl = "http://192.168.1.8:81/assets/lg_logo.png";

    await ssh.execute("""
cat << 'EOF' > /var/www/html/kml/slave_3.kml
<?xml version="1.0" encoding="UTF-8"?>
<kml xmlns="http://www.opengis.net/kml/2.2">
<Document>
  <ScreenOverlay>
    <name>LG Logo</name>
    <Icon>
      <href>${servedUrl}</href>
    </Icon>

    <overlayXY x="0" y="0.5" xunits="fraction" yunits="fraction"/>
    <screenXY  x="0" y="0.5" xunits="fraction" yunits="fraction"/>

    <size x="0.35" y="0.35" xunits="fraction" yunits="fraction"/>
  </ScreenOverlay>
</Document>
</kml>
EOF

touch /var/www/html/kml/slave_3.kml
""");
  }

  Future<void> clearLogo() async {
    await ssh.execute("""
mkdir -p /var/www/html/kml/slave_3.kml

cat << 'EOF' > /var/www/html/assets/kml/slave_3.kml
<?xml version="1.0" encoding="UTF-8"?>
<kml xmlns="http://www.opengis.net/kml/2.2">
<Document></Document>
</kml>
EOF
""");
  }

  Future<void> uploadKml1Asset(String content) async {
    await ssh.execute("""
mkdir -p /var/www/html/assets/kml
cat << 'EOF' > /var/www/html/assets/kml/kml1.kml
${content}
EOF
touch /var/www/html/assets/kml/kml1.kml
""");
  }

  Future<void> uploadKml2Asset(String content) async {
    await ssh.execute("""
mkdir -p /var/www/html/assets/kml
cat << 'EOF' > /var/www/html/assets/kml/kml2.kml
${content}
EOF
touch /var/www/html/assets/kml/kml2.kml
""");
  }

  Future<void> uploadPyramidAsset(String content) async {
    await ssh.execute("""
mkdir -p /var/www/html/assets/pyramid
cat << 'EOF' > /var/www/html/assets/pyramid/pyramid.kml
${content}
EOF
touch /var/www/html/assets/pyramid/pyramid.kml
""");
  }

  Future<void> flyDelhi() async {
    String url1 = "http://192.168.1.8:81/assets/kml/kml1.kml";

    await ssh.execute("""
echo "$url1" | sudo tee /var/www/html/kmls.txt
touch /var/www/html/kmls.txt
""");

    await ssh.execute(
        "echo \"flytoview=<LookAt><latitude>28.6139</latitude><longitude>77.2090</longitude><range>3000000</range><tilt>60</tilt><heading>0</heading></LookAt>\" > /tmp/query.txt");
  }

  Future<void> flyNewYork() async {
    String url2 = "http://192.168.1.8:81/assets/kml/kml2.kml";

    await ssh.execute("""
echo "$url2" | sudo tee /var/www/html/kmls.txt
touch /var/www/html/kmls.txt
""");

    await ssh.execute(
        "echo \"flytoview=<LookAt><latitude>40.7128</latitude><longitude>-74.0060</longitude><range>3000000</range><tilt>60</tilt><heading>0</heading></LookAt>\" > /tmp/query.txt");
  }

  Future<void> clearView() async {
    await ssh.execute(
        "echo \"flytoview=<LookAt><latitude>0</latitude><longitude>0</longitude><range>20000000</range><tilt>0</tilt><heading>0</heading></LookAt>\" > /tmp/query.txt");
  }

  Future<void> showPyramid() async {
    String pUrl = "http://192.168.1.8:81/assets/pyramid/pyramid.kml";

    await ssh.execute("""
echo "$pUrl" | sudo tee /var/www/html/kmls.txt
touch /var/www/html/kmls.txt
""");
  }
}
