# ez-vcard: optional dependencies are excluded (see build.gradle.kts)
-dontwarn ezvcard.io.json.**            # JSON serializer (for jCards) not used
-dontwarn com.fasterxml.jackson.**      # Jackson (for jCards) not used
-dontwarn freemarker.**                 # freemarker templating library (for creating hCards) not used
-dontwarn org.jsoup.**                  # jsoup library (for hCard parsing) not used
-keep class ezvcard.property.** { *; }  # keep all vCard properties (created at runtime)
# Parameter values (TelephoneType, EmailType, ImageType, …) are created by their constructors through
# reflection (VCardParameterCaseClasses, MediaTypeCaseClasses); without this R8 removes the private
# constructors and parsing a vCard with e.g. a phone number fails
-keepclassmembers class * extends ezvcard.parameter.VCardParameter { <init>(...); }
