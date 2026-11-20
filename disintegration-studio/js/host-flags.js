/* Disintegration Studio — settings read by the scripts that load after this one. */
// engine-wasm.js: don't compile the WebAssembly engine as the script loads; main.js calls
// Disintegration.loadWasm() once it has recorded that step, so a crash there is caught next time.
window.DISINTEGRATION_WASM_DEFER = true;
