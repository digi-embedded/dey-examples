/* Copyright (C) 2026, Digi International Inc. */
// Annotated NPU output inside the existing Multimedia viewer iframe.
const parameters = new URLSearchParams(location.search);
const session = parameters.get('session');
const demoID = parameters.get('demo_id');
const base = 'http://' + parent.getServerAddress();
const video = document.getElementById('video');
const statusText = document.getElementById('status');
let stopped = false;
let frameTimer;
let pollTimer;
let objectURL;
let request;
let lastFrame = 0;
const started = Date.now();
let enrollmentID = null;
let enrollmentStarted = 0;
const enrollmentForm = document.getElementById('enroll');
const enrollmentResult = document.getElementById('enroll-result');
const enrollmentButton = document.getElementById('register-face');

if (demoID === 'person_recognition') enrollmentForm.hidden = false;
enrollmentForm.addEventListener('submit', function(event) {
    event.preventDefault();
    if (enrollmentButton.disabled || stopped) return;
    enrollmentButton.disabled = true;
    enrollmentResult.textContent = 'Registering...';
    enrollmentStarted = Date.now();
    fetch(base + '/ajax/enroll_npu_face', {method: 'POST', body: JSON.stringify({
        session: session, name: document.getElementById('face-name').value.trim()})})
        .then(response => response.json()).then(function(result) {
            if (result.error) throw new Error(result.error);
            enrollmentID = result.id;
        }).catch(function(error) {
            enrollmentResult.textContent = error.message;
            enrollmentButton.disabled = false;
        });
});

function showStatus(text) {
    statusText.textContent = text;
    statusText.style.display = 'block';
}

function nextFrame() {
    if (stopped) return;
    request = new AbortController();
    fetch(base + '/ajax/npu_frame?session=' + encodeURIComponent(session),
          {cache: 'no-store', signal: request.signal})
        .then(function(response) {
            if (response.status !== 200) throw new Error('Frame not ready');
            return response.blob();
        }).then(function(blob) {
            if (stopped) return;
            const url = URL.createObjectURL(blob);
            const pending = new Image();
            pending.onload = function() {
                if (stopped) { URL.revokeObjectURL(url); return; }
                video.src = url;
                if (objectURL) URL.revokeObjectURL(objectURL);
                objectURL = url;
                lastFrame = Date.now();
                video.style.display = 'block';
                statusText.style.display = 'none';
                frameTimer = setTimeout(nextFrame, 100);
            };
            pending.onerror = function() {
                URL.revokeObjectURL(url);
                if (!stopped) frameTimer = setTimeout(nextFrame, 300);
            };
            pending.src = url;
        }).catch(function() {
            if (!stopped) frameTimer = setTimeout(nextFrame, 300);
        });
}

function poll() {
    if (stopped) return;
    fetch(base + '/ajax/is_npu_demo_running', {method: 'POST',
        body: JSON.stringify({demo_id: demoID, session: session})})
        .then(response => response.json()).then(function(result) {
            if (stopped) return;
            if (enrollmentID && result.enrollment && result.enrollment.id === enrollmentID) {
                enrollmentResult.textContent = result.enrollment.message;
                enrollmentButton.disabled = false;
                enrollmentID = null;
            } else if (enrollmentButton.disabled && Date.now() - enrollmentStarted > 10000) {
                enrollmentResult.textContent = 'No registration response. Please try again.';
                enrollmentButton.disabled = false;
                enrollmentID = null;
            }
            if (!result.is_running) {
                enrollmentButton.disabled = true;
                stopped = true;
                clearTimeout(frameTimer);
                if (request) request.abort();
                showStatus('The demo has stopped. Use BACK to return to Machine Learning.');
                return;
            }
            if (Date.now() - (lastFrame || started) > 20000)
                showStatus('No video received. Use BACK to close the demo and try again.');
            pollTimer = setTimeout(poll, 1000);
        }).catch(function() {
            if (stopped) return;
            showStatus('Connection lost. Use BACK to return to the menu.');
            pollTimer = setTimeout(poll, 2000);
        });
}

window.addEventListener('pagehide', function() {
    stopped = true;
    clearTimeout(frameTimer);
    clearTimeout(pollTimer);
    if (request) request.abort();
    if (objectURL) URL.revokeObjectURL(objectURL);
    navigator.sendBeacon(base + '/ajax/stop_npu_demo', JSON.stringify({session: session}));
});
document.addEventListener('keydown', function(event) {
    if (event.key === 'Escape') parent.document.getElementById('back-button').click();
});

if (session && demoID) {
    nextFrame();
    pollTimer = setTimeout(poll, 1000);
} else {
    showStatus('Missing demo session. Use BACK to return to Machine Learning.');
}
