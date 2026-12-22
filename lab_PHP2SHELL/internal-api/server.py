#!/usr/bin/env python3
import json, os
from http.server import BaseHTTPRequestHandler, HTTPServer

QUEUE='/var/lib/report-worker/jobs'

class H(BaseHTTPRequestHandler):
    def sendj(self, code, obj):
        raw=json.dumps(obj).encode()
        self.send_response(code)
        self.send_header('Content-Type','application/json')
        self.send_header('Content-Length',str(len(raw)))
        self.end_headers(); self.wfile.write(raw)
    def do_GET(self):
        p=self.path.split('?',1)[0].rstrip('/')
        if p=='/api/internal/health':
            return self.sendj(200,{'service':'reporting-api','version':'1.3','status':'ok'})
        if p=='/api/internal/jobs':
            return self.sendj(200,{'queue':QUEUE,'worker':'/opt/report-worker/worker.sh'})
        if p=='/api/internal/config':
            return self.sendj(200,{'worker':'report-worker','queue':QUEUE,'mode':'legacy'})
        return self.sendj(404,{'error':'not found'})
    def do_POST(self):
        p=self.path.split('?',1)[0].rstrip('/')
        if p!='/api/internal/jobs':
            return self.sendj(404,{'error':'not found'})
        n=int(self.headers.get('Content-Length','0'))
        try: job=json.loads(self.rfile.read(n))
        except Exception: return self.sendj(400,{'error':'invalid json'})
        jid=str(job.get('id') or __import__('time').time_ns())
        fn=os.path.join(QUEUE,jid+'.json')
        with open(fn,'w') as f: json.dump(job,f)
        return self.sendj(202,{'queued':'job'})
    def log_message(self,*a): pass

HTTPServer(('127.0.0.1',8081),H).serve_forever()
