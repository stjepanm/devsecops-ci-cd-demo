import json
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path


def message():
    return json.loads(Path(__file__).with_name('config.json').read_text())['message']


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        body = b'ok' if self.path == '/health' else message().encode()
        self.send_response(200)
        self.end_headers()
        self.wfile.write(body)


if __name__ == '__main__':
    HTTPServer(('0.0.0.0', 8080), Handler).serve_forever()  # nosec B104
