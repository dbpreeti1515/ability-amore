# General keep rules for Flutter and Dart
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-dontwarn io.flutter.**

# Keep Firebase classes
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Keep AndroidX classes
-keep class androidx.** { *; }
-dontwarn androidx.**

# Keep classes for libraries that use reflection
-keepattributes Signature, Exceptions, InnerClasses, Annotation, EnclosingMethod

# Zego SDK - Preserve TypeToken for FCM
-keep class im.zego.zpns_flutter.internal.** { *; }
-keep class com.google.gson.internal.** { *; }
-keep class com.zego.zpns.** { *; }
-keep class com.zego.zpns_flutter.** { *; }

## General keep rules for Flutter and Dart
#-keep class io.flutter.app.** { *; }
#-keep class io.flutter.plugin.** { *; }
#-keep class io.flutter.util.** { *; }
#-keep class io.flutter.view.** { *; }
#-keep class io.flutter.** { *; }
#-dontwarn io.flutter.**
#
## Keep Firebase classes
#-keep class com.google.firebase.** { *; }
#-dontwarn com.google.firebase.**
#
## Keep AndroidX classes
#-keep class androidx.** { *; }
#-dontwarn androidx.**
#
## Keep classes for libraries that use reflection
#-keepattributes Signature, Exceptions, InnerClasses, Annotation, EnclosingMethod


## Keep all classes from the package com.*
#-keep class com.** { *; }
#
## Keep all classes from AndroidX
#-keep class androidx.** { *; }
#
## General rule to keep all Flutter plugins, including SharedPreferences
#-keep class io.flutter.plugins.** { *; }
#
## Keep classes used by awesome_notifications
#-keep class me.carda.awesome_notifications.** { *; }
# Keep all classes from the package com.*
# Keep Java Beans classes
#-keep class java.beans.** { *; }
#-dontwarn java.beans.**
#
## Keep all Jackson classes and avoid warnings
#-keep class com.fasterxml.jackson.** { *; }
#-dontwarn com.fasterxml.jackson.**
#
## Keep annotations used by Jackson
#-keepattributes *Annotation*
#
## Prevent removal of classes used by Jackson's data-binding
#-keep class com.fasterxml.jackson.databind.** { *; }
#-dontwarn com.fasterxml.jackson.databind.**
#
## General rule to keep all classes related to serialization/deserialization
#-keep class **.databind.** { *; }
#
## Prevent obfuscation of XML-related classes (if used by Jackson)
#-keep class org.w3c.dom.** { *; }
#-dontwarn org.w3c.dom.**
#
## Keep all classes from core libraries that might be referenced
#-keep class javax.** { *; }
#-dontwarn javax.**
#
## Prevent removal of classes used by reflection
#-keepattributes Signature
#-keepattributes Exceptions
