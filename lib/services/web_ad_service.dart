// Facade: native builds get the no-op stub; web gets the H5 Games Ads impl.
// This keeps `dart:js_interop` out of the native (Android) compile graph.
export 'web_ad_service_stub.dart'
    if (dart.library.html) 'web_ad_service_web.dart';
