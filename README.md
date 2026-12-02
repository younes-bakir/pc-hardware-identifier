# Hardware Recognition — Teachable Machine demo

This app uses your original Google Teachable Machine image model (CPU, RAM, GPU, HDD, SSD, Motherboard).

## Easiest way to run

**macOS:** Double-click `start-mac.command`. If macOS blocks it, right-click it and choose Open. It starts a local web server and opens the app.

**Windows:** Double-click `start-windows.bat`.

Then wait for the status to say **Model ready**. The Start camera button becomes enabled only after the model has loaded.

## Manual method

Open a terminal in this folder and run:

```bash
python3 -m http.server 8000
```

On Windows, you can use:

```bat
py -m http.server 8000
```

Open http://localhost:8000 in Chrome or Edge.

## Troubleshooting

- Do not open `index.html` by double-clicking it. The model files are loaded by the browser from a local web server.
- Keep the `model` folder beside `index.html`; it must contain `model.json`, `metadata.json`, and `weights.bin`.
- An internet connection is needed to load TensorFlow.js and the Teachable Machine browser library from jsDelivr.
- If the status says **Model unavailable**, read the yellow error message in the app. It now distinguishes missing libraries from model-loading errors.
- Camera access requires permission in the browser. You can still use image uploads without granting camera access.
- The app processes selected images locally in your browser; it does not send them to an application server.
