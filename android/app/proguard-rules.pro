# Keep all classes from the package com.*
-keep class com.** { *; }

# Keep all classes from AndroidX
-keep class androidx.** { *; }

# General rule to keep all Flutter plugins, including SharedPreferences
-keep class io.flutter.plugins.** { *; }

# Keep classes used by awesome_notifications
-keep class me.carda.awesome_notifications.** { *; }
