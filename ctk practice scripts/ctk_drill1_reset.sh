sudo bash -c 'pkill -f throne_app.py 2>/dev/null; rm -f /root/.ssh/authorized_keys; cat << '\''EOF'\'' > /opt/throne_app.py
from http.server import BaseHTTPRequestHandler, HTTPServer
import urllib.parse, subprocess

class ThroneHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        parsed = urllib.parse.urlparse(self.path)
        qs = urllib.parse.parse_qs(parsed.query)
        if parsed.path == "/":
            self.send_response(200); self.end_headers()
            self.wfile.write(b"<h1>TRON Throne-01 Status: ONLINE</h1><!-- Diagnostic tool: /ping?host=127.0.0.1 -->")
        elif parsed.path == "/ping":
            target = qs.get("host", ["127.0.0.1"])[0]
            try:
                out = subprocess.check_output(f"ping -c 1 {target}", shell=True, stderr=subprocess.STDOUT)
            except subprocess.CalledProcessError as e:
                out = e.output
            self.send_response(200); self.end_headers()
            self.wfile.write(out)
        else:
            self.send_response(404); self.end_headers()

HTTPServer(("0.0.0.0", 8080), ThroneHandler).serve_forever()
EOF
echo "UNCLAIMED" > /root/king.txt && chmod 644 /root/king.txt; nohup python3 /opt/throne_app.py >/dev/null 2>&1 &'