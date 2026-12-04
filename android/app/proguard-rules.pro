# Reglas de R8/ProGuard para la compilación release.
#
# flutter_local_notifications guarda las notificaciones programadas con Gson y
# usa TypeToken<...> con tipos genéricos. R8 borra esas firmas genéricas y la
# app falla al cancelar/leer recordatorios con:
#   "TypeToken must be created with a type argument ... make sure that generic
#    signatures are preserved"
# Ver: https://pub.dev/packages/flutter_local_notifications#release-build-configuration

-keepattributes Signature
-keepattributes *Annotation*
-keepattributes EnclosingMethod,InnerClasses

# flutter_local_notifications
-keep class com.dexterous.** { *; }

# Gson
-dontwarn sun.misc.**
-keep class com.google.gson.** { *; }
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken
-keep class * extends com.google.gson.TypeAdapter
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer
