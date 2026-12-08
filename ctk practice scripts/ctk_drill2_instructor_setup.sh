#!/bin/bash
# Round 2 King-of-the-Hill Lab Provisioner (Run as root on isolated lab VM)

# 1. Create low-privilege service account
useradd -m -s /bin/bash webops
echo "webops:P@ssword2026!" | chpasswd

# 2. Deploy non-root status portal on port 8080 (proxied or bound via authbind/iptables)
mkdir -p /opt/throne2
cat << 'EOF' > /opt/throne2/portal.py
from http.server import BaseHTTPRequestHandler, HTTPServer
import base64

VALID_AUTH = base64.b64encode(b"admin:admin123").decode()

class PortalHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        auth = self.headers.get("Authorization", "")
        if self.path == "/":
            self.send_response(200); self.end_headers()
            self.wfile.write(b"<h1>TRON Throne-02 Gateway: ONLINE</h1><p><a href='/admin'>Admin Console</a></p>")
        elif self.path == "/admin":
            if auth == f"Basic {VALID_AUTH}":
                self.send_response(200); self.end_headers()
                self.wfile.write(b"<h2>Maintenance Diagnostics</h2><p>Service Account: webops | Note: SSH enabled for local maintenance.</p>")
            else:
                self.send_response(401)
                self.send_header("WWW-Authenticate", 'Basic realm="Throne-02 Admin"')
                self.end_headers()
        else:
            self.send_response(404); self.end_headers()

HTTPServer(('0.0.0.0', 8080), PortalHandler).serve_forever()
EOF

chown -R webops:webops /opt/throne2
su - webops -c "nohup python3 /opt/throne2/portal.py >/dev/null 2>&1 &"

# 3. Create a root-owned SUID maintenance wrapper with relative-path invocation
cat << 'EOF' > /tmp/sys_health.c
#include <stdlib.h>
#include <unistd.h>
int main() {
    setuid(0);
    setgid(0);
    system("ps -ef | grep portal.py");
    return 0;
}
EOF
gcc /tmp/sys_health.c -o /usr/local/bin/sys_health
rm -f /tmp/sys_health.c
chown root:root /usr/local/bin/sys_health
chmod 4755 /usr/local/bin/sys_health

# 4. Initialize scoring beacon
echo "UNCLAIMED" > /root/king.txt
chmod 644 /root/king.txt
