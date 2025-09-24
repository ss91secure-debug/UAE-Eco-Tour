'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "4ec3253928dc79f6abeb45e826313da4",
"assets/AssetManifest.bin.json": "78e3881dbd658b88809405d5f20e019a",
"assets/AssetManifest.json": "d6b48b8755df780bfd48b961eb400344",
"assets/assets/fonts/Poppins-Regular.ttf": "093ee89be9ede30383f39a899c485a82",
"assets/assets/fonts/Poppins-SemiBold.ttf": "6f1520d107205975713ba09df778f93f",
"assets/assets/images/al_maha.jpg": "89203fe0da229bd82637d6d041730aa9",
"assets/assets/images/emirates_bio_farm.jpg": "3db0dacb64bf9e41f41ba10088800dcf",
"assets/assets/images/karak.jpg": "20b205d9b37f2ded492a74429f4fcd79",
"assets/assets/images/logo.png": "b35c9edb9ad1081807359b4e1235ef4a",
"assets/assets/images/luqaimat.jpg": "3210a07f509ec45151e09ab4bcb5e3b5",
"assets/assets/images/machboos.jpg": "cfe653c7e9bd142259d103b0ec8c9785",
"assets/assets/images/mangrove_park.jpg": "6f403d3b626b93658b8844d59395597b",
"assets/assets/images/orange_juice.jpg": "2a45238d05e63af3f68f3fc56e7351da",
"assets/assets/images/splash.png": "bfdf7c87bf62584eb94758fb0e694c68",
"assets/assets/images/wadi_wurayah.jpg": "a962239f6c1138b8f5f75df2e54ba9de",
"assets/FontManifest.json": "6059f3e024a23dcb1bf02b6706d53d0d",
"assets/fonts/MaterialIcons-Regular.otf": "3e30d13c331aa424feb8ffd6b5fc3eb5",
"assets/NOTICES": "d135f47047426795773615568bd4ac04",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"flutter_bootstrap.js": "ec2b16bfe1273d6fd6656826e0c3f8c3",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "794448a05a8f05227d243f9dde7b78d3",
"/": "794448a05a8f05227d243f9dde7b78d3",
"main.dart.js": "9a862e09080024db048b9e34bb352c1e",
"manifest.json": "89ab50382a90d1f98014a1287332be3b",
"splash/img/branding-1x.png": "053e109893a3746db81b44349d817d1a",
"splash/img/branding-2x.png": "8eea7bddceaff61bb3a1052ae5880548",
"splash/img/branding-3x.png": "a64f7cdd36d8dac30113472b609df619",
"splash/img/branding-4x.png": "a6d24f2dc1f765ca23f96d880940efdf",
"splash/img/branding-dark-1x.png": "053e109893a3746db81b44349d817d1a",
"splash/img/branding-dark-2x.png": "8eea7bddceaff61bb3a1052ae5880548",
"splash/img/branding-dark-3x.png": "a64f7cdd36d8dac30113472b609df619",
"splash/img/branding-dark-4x.png": "a6d24f2dc1f765ca23f96d880940efdf",
"splash/img/dark-1x.png": "2123d897f91c5b192e496d8658bb375f",
"splash/img/dark-2x.png": "303c59cd5fb69e3fb5e8031878eb1d31",
"splash/img/dark-3x.png": "0b60a921bfd012565b4b51b3ce0897a4",
"splash/img/dark-4x.png": "c68fd1087dc863d5030b4ed64cbabb0d",
"splash/img/light-1x.png": "2123d897f91c5b192e496d8658bb375f",
"splash/img/light-2x.png": "303c59cd5fb69e3fb5e8031878eb1d31",
"splash/img/light-3x.png": "0b60a921bfd012565b4b51b3ce0897a4",
"splash/img/light-4x.png": "c68fd1087dc863d5030b4ed64cbabb0d",
"version.json": "c0b23bea67111b2bbc1dd75fadfeca58"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
