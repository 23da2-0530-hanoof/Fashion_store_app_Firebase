{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  serviceWorkerSettings: {
    serviceWorkerVersion: {{flutter_service_worker_version}},
  },
  onEntrypointLoaded: async function(engineInitializer) {
    let appRunner = await engineInitializer.initializeEngine({
      // Use unpkg CDN for CanvasKit instead of gstatic.com (which may be blocked)
      canvasKitBaseUrl: "https://unpkg.com/canvaskit-wasm@0.39.1/bin/",
    });
    await appRunner.runApp();
  }
});
