# Preserve Data Models for Firebase Firestore & Gson Serialization
-keep class com.example.e_commerceapplication.models.** { *; }
-keep class com.example.e_commerceapplication.network.** { *; }
-keep class com.example.e_commerceapplication.database.** { *; }

# Keep Retrofit & OkHttp
-dontwarn okhttp3.**
-dontwarn retrofit2.**
-keep class retrofit2.** { *; }

# Keep Room generated classes
-keep class * extends androidx.room.RoomDatabase

# Security Hardening & Bytecode Obfuscation Rules
-repackageclasses 'com.example.e_commerceapplication.secure'
-allowaccessmodification
-optimizationpasses 5

# Strip sensitive debug logging statements from production release APK
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}