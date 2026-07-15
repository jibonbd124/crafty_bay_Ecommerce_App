import 'package:crafty_bay/app/crafty_bay_app.dart'; 
import 'package:firebase_analytics/firebase_analytics.dart'; 
import 'package:firebase_core/firebase_core.dart'; 
import 'package:flutter/foundation.dart'; 
import 'package:flutter/material.dart'; 
import 'firebase_options.dart'; 

Future<void> main() async { 
  WidgetsFlutterBinding.ensureInitialized(); 
  
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform); 

  FlutterError.onError = (errorDetails) { 
    FirebaseAnalytics.instance.logEvent( 
      name: 'flutter_error', 
      parameters: { 
        'error': errorDetails.exception.toString(), 
        'stack_trace': errorDetails.stack?.toString() ?? '', 
        'fatal': 'true', // FIX: Changed from true to 'true'
      }, 
    ); 
  }; 

  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Analytics 
  PlatformDispatcher.instance.onError = (error, stack) { 
    FirebaseAnalytics.instance.logEvent( 
      name: 'flutter_error', 
      parameters: { 
        'error': error.toString(), 
        'stack_trace': stack.toString(), 
        'fatal': '1', // This one is already correct!
      }, 
    ); 
    return true; 
  }; 

  runApp(const CraftyBayApp()); 
}
