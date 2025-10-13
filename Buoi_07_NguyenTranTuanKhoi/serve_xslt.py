# serve_xslt.py
import http.server, socketserver, mimetypes
mimetypes.add_type('text/xsl; charset=UTF-8', '.xsl')
mimetypes.add_type('application/xml; charset=UTF-8', '.xml')

class Handler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        # Force UTF-8 for all responses to avoid mojibake
        if 'Content-Type' in self._headers_buffer[0].decode('iso-8859-1'):
            # already has a content-type from mimetypes above with charset
            pass
        else:
            self.send_header('Content-Type', 'text/html; charset=UTF-8')
        http.server.SimpleHTTPRequestHandler.end_headers(self)
with socketserver.TCPServer(('', 8000), Handler) as httpd:
    print('Serving at http://localhost:8000')
    httpd.serve_forever()