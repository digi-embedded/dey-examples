#!/usr/bin/env python3
# -*- coding: utf-8 -*-

#
# Manage a single browser NPU demo session, its preview frames and face-name
# registration requests. Stop the demo when the browser leaves the viewer.
#

import atexit
import json
import os
import re
import signal
import subprocess
import threading
import time


class BrowserDemo:
    def __init__(self):
        self.lock = threading.RLock()
        self.process = None
        self.token = None
        self.demo_id = None
        self.touched = 0
        self.enrollment_id = None
        self.enrollment_started = 0
        self.directory = '/run/npu-demo-browser'
        os.makedirs(self.directory, mode=0o700, exist_ok=True)
        self.frame = os.path.join(self.directory, 'frame.jpg')
        threading.Thread(target=self.watch, daemon=True).start()
        atexit.register(self.close)

    def start(self, demo_id, script):
        with self.lock:
            if self.process is not None and self.process.poll() is None:
                return {'error': 'Another ML demo is already running. Close it first.'}
            self.close()
            self.token = os.urandom(16).hex()
            self.demo_id = demo_id
            env = os.environ.copy()
            env.update(NPU_DEMO_BROWSER='1', NPU_DEMO_FRAME=str(self.frame),
                       NPU_DEMO_CONTROL=self.directory)
            with open(os.path.join(self.directory, 'demo.log'), 'wb') as log:
                self.process = subprocess.Popen([script], stdin=subprocess.DEVNULL,
                    stdout=log, stderr=subprocess.STDOUT, env=env,
                    start_new_session=True)
            self.touched = time.monotonic()
            return {'id': demo_id, 'session': self.token, 'display_mode': 'browser'}

    def status(self, demo_id, token):
        with self.lock:
            if token != self.token or demo_id != self.demo_id:
                return {'id': demo_id, 'is_running': False}
            self.touched = time.monotonic()
            running = self.process is not None and self.process.poll() is None
            return {'id': demo_id, 'is_running': running,
                    'enrollment': self.enrollment_result(),
                    'exit_code': None if running else self.process.returncode if self.process else 0}

    def enrollment_result(self):
        try:
            with open(os.path.join(self.directory, 'enroll-result.json')) as result:
                data = json.load(result)
            if data.get('id') == self.enrollment_id:
                return data
        except FileNotFoundError:
            pass
        return None

    def enroll(self, token, name):
        with self.lock:
            if not token or token != self.token or self.demo_id != 'person_recognition':
                return {'error': 'Start Person Recognition before registering a name.'}
            if self.process is None or self.process.poll() is not None:
                return {'error': 'The person recognition demo is not running.'}
            if not isinstance(name, str) or not re.fullmatch(r'[A-Za-z0-9_-]{1,32}', name):
                return {'error': 'Use 1-32 letters, digits, underscores or hyphens.'}
            if (self.enrollment_id and not self.enrollment_result()
                    and time.monotonic() - self.enrollment_started < 10):
                return {'error': 'A registration is already in progress.'}
            self.enrollment_id = os.urandom(16).hex()
            self.enrollment_started = time.monotonic()
            self.touched = self.enrollment_started
            path = os.path.join(self.directory, 'enroll-request.json')
            with open(path + '.tmp', 'w') as request:
                json.dump({'id': self.enrollment_id, 'name': name}, request)
            os.replace(path + '.tmp', path)
            return {'id': self.enrollment_id}

    def read_frame(self, token):
        with self.lock:
            if not token or token != self.token or self.process is None or self.process.poll() is not None:
                return None
            self.touched = time.monotonic()
            try:
                with open(self.frame, 'rb') as frame:
                    return frame.read()
            except FileNotFoundError:
                return None

    def stop(self, token):
        with self.lock:
            if token != self.token:
                return {'error': 'This demo session is no longer active.'}
            self.close()
            return {'stopped': True}

    def close(self):
        with self.lock:
            if self.process is not None:
                # Signal the whole group, including shell wrappers and inference.
                for sig, timeout in ((signal.SIGINT, 3), (signal.SIGTERM, 2), (signal.SIGKILL, 2)):
                    try:
                        os.killpg(self.process.pid, sig)
                    except ProcessLookupError:
                        break
                    try:
                        self.process.wait(timeout=timeout)
                    except subprocess.TimeoutExpired:
                        continue
                    try:
                        os.killpg(self.process.pid, 0)
                    except ProcessLookupError:
                        break
                self.process.wait(timeout=2)
            self.process = None
            self.enrollment_id = None
            paths = [self.frame, self.frame + '.tmp']
            paths += [os.path.join(self.directory, name + suffix)
                      for name in ('enroll-request.json', 'enroll-result.json')
                      for suffix in ('', '.tmp')]
            for path in paths:
                try:
                    os.unlink(path)
                except FileNotFoundError:
                    pass

    def watch(self):
        while True:
            time.sleep(2)
            with self.lock:
                if self.process is not None and (self.process.poll() is not None or time.monotonic() - self.touched > 30):
                    self.close()


browser_demo = BrowserDemo()
