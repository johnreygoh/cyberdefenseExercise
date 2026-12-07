from http.server import BaseHTTPRequestHandler, HTTPServer
import sqlite3, urllib.parse
conn = sqlite3.connect(':memory:')
conn.execute("CREATE TABLE users (id INT, username TEXT, role TEXT, flag TEXT)")
conn.execute("INSERT INTO users VALUES (1, 'admin', 'superuser', 'TRON{sql1_4nd_1d0r_pwn3d}')")
conn.execute("INSERT INTO users VALUES (2, 'cadet', 'guest', 'No flag here')")
class Handler(BaseHTTPRequestHandler):
 def do_GET(self):
    parsed = urllib.parse.urlparse(self.path)
    qs = urllib.parse.parse_qs(parsed.query)
    if parsed.path == "/":
        self.send_response(200); self.end_headers()
        self.wfile.write(b"<h1>Army Logistics Portal</h1><!-- TODO: remove /debug_status -->")
    elif parsed.path == "/debug_status":
        self.send_response(200); self.end_headers()
        self.wfile.write(b"Endpoints: /profile?id=2 | /search?user=cadet")
    elif parsed.path == "/profile":
        uid = qs.get("id", ["2"])[0]
        row = conn.execute(f"SELECT username, role, flag FROM users WHERE id={uid}").fetchone()
        self.send_response(200); self.end_headers()
        self.wfile.write(str(row).encode())
    elif parsed.path == "/sear":
        u = qs.get("user", [""])[0]
        rows = conn.execute(f"SELECT username, flag FROM users WHERE username='{u}'").fetchall()
        self.send_response(200); self.end_headers()
        self.wfile.write(str(rows).encode())
    else:
        self.send_response(404); self.end_headers()

HTTPServer(('127.0.0.1', 8080), Handler).serve_forever()