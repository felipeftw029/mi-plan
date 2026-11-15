#!/usr/bin/env bash
# Genera el proyecto Android (WebView) alrededor de index.html y compila el APK firmado.
# Lo ejecuta GitHub Actions; no tienes que correrlo tú.
set -euo pipefail
ROOT="$(pwd)"
P="$ROOT/android"
PKG_DIR="$P/app/src/main/java/com/miplan/tarjetas"
rm -rf "$P"
mkdir -p "$PKG_DIR" "$P/app/src/main/assets" "$P/app/src/main/res/mipmap-anydpi-v26" "$P/app/src/main/res/drawable" "$P/app/src/main/res/values"
cp "$ROOT/index.html" "$P/app/src/main/assets/index.html"

# Llave de firma fija: permite instalar actualizaciones sin perder tus datos.
echo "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" | base64 -d > "$P/app/miplan.jks"

VCODE="${GITHUB_RUN_NUMBER:-1}"

cat > "$P/settings.gradle" <<'G'
pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement { repositories { google(); mavenCentral() } }
rootProject.name = "MiPlan"
include ':app'
G

cat > "$P/build.gradle" <<'G'
plugins { id 'com.android.application' version '8.5.2' apply false }
G

cat > "$P/gradle.properties" <<'G'
org.gradle.jvmargs=-Xmx2g
android.useAndroidX=false
G

echo "sdk.dir=${ANDROID_HOME:-$ANDROID_SDK_ROOT}" > "$P/local.properties"

cat > "$P/app/build.gradle" <<G
plugins { id 'com.android.application' }
android {
    namespace 'com.miplan.tarjetas'
    compileSdk 34
    defaultConfig {
        applicationId 'com.miplan.tarjetas'
        minSdk 26
        targetSdk 34
        versionCode $VCODE
        versionName '1.$VCODE'
    }
    signingConfigs {
        fija {
            storeFile file('miplan.jks')
            storePassword 'miplan2026'
            keyAlias 'miplan'
            keyPassword 'miplan2026'
        }
    }
    buildTypes {
        release { minifyEnabled false; signingConfig signingConfigs.fija }
    }
    compileOptions { sourceCompatibility JavaVersion.VERSION_17; targetCompatibility JavaVersion.VERSION_17 }
    lint { checkReleaseBuilds false; abortOnError false }
}
G

cat > "$P/app/src/main/AndroidManifest.xml" <<'G'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:label="Mi Plan"
        android:icon="@mipmap/ic_launcher"
        android:allowBackup="true"
        android:theme="@style/Tema">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:configChanges="orientation|screenSize|keyboardHidden|uiMode"
            android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
G

cat > "$P/app/src/main/res/values/styles.xml" <<'G'
<resources>
    <style name="Tema" parent="android:Theme.Material.Light.NoActionBar">
        <item name="android:statusBarColor">#0f3d3e</item>
        <item name="android:navigationBarColor">#ffffff</item>
        <item name="android:windowBackground">@android:color/white</item>
    </style>
</resources>
G

cat > "$P/app/src/main/res/drawable/ic_fondo.xml" <<'G'
<vector xmlns:android="http://schemas.android.com/apk/res/android" android:width="108dp" android:height="108dp" android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#0f3d3e" android:pathData="M0,0h108v108h-108z"/>
</vector>
G
cat > "$P/app/src/main/res/drawable/ic_frente.xml" <<'G'
<vector xmlns:android="http://schemas.android.com/apk/res/android" android:width="108dp" android:height="108dp" android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#ffffff" android:pathData="M34,40h40a4,4 0 0 1 4,4v24a4,4 0 0 1 -4,4h-40a4,4 0 0 1 -4,-4v-24a4,4 0 0 1 4,-4z"/>
    <path android:fillColor="#0f3d3e" android:pathData="M30,48h48v6h-48z"/>
    <path android:fillColor="#e0a526" android:pathData="M58,60h12v5h-12z"/>
</vector>
G
cat > "$P/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml" <<'G'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_fondo"/>
    <foreground android:drawable="@drawable/ic_frente"/>
</adaptive-icon>
G

cat > "$PKG_DIR/MainActivity.java" <<'G'
package com.miplan.tarjetas;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.provider.MediaStore;
import android.content.res.Configuration;
import android.graphics.Color;
import android.view.View;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

public class MainActivity extends Activity {
    private static final int ELEGIR_ARCHIVO = 7;
    private WebView web;
    private ValueCallback<Uri[]> archivoCb;

    @Override
    protected void onCreate(Bundle estado) {
        super.onCreate(estado);
        web = new WebView(this);
        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setAllowFileAccess(true);
        s.setAllowContentAccess(true);
        web.addJavascriptInterface(new Puente(), "Android");
        web.setWebViewClient(new WebViewClient());
        web.setWebChromeClient(new WebChromeClient() {
            @Override
            public boolean onShowFileChooser(WebView v, ValueCallback<Uri[]> cb, FileChooserParams p) {
                if (archivoCb != null) archivoCb.onReceiveValue(null);
                archivoCb = cb;
                Intent i = new Intent(Intent.ACTION_GET_CONTENT);
                i.addCategory(Intent.CATEGORY_OPENABLE);
                i.setType("*/*");
                try {
                    startActivityForResult(Intent.createChooser(i, "Elegir respaldo"), ELEGIR_ARCHIVO);
                } catch (Exception e) {
                    archivoCb = null;
                    return false;
                }
                return true;
            }
        });
        setContentView(web);
        web.loadUrl("file:///android_asset/index.html");
    }

    @Override
    public void onConfigurationChanged(Configuration c) {
        super.onConfigurationChanged(c);
        if (web != null) web.evaluateJavascript("window.aplicarTema&&aplicarTema()", null);
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        if (req == ELEGIR_ARCHIVO && archivoCb != null) {
            Uri[] r = null;
            if (res == RESULT_OK && data != null && data.getData() != null) r = new Uri[]{data.getData()};
            archivoCb.onReceiveValue(r);
            archivoCb = null;
            return;
        }
        super.onActivityResult(req, res, data);
    }

    @Override
    @SuppressWarnings("deprecation")
    public void onBackPressed() {
        web.evaluateJavascript("(window.atras&&window.atras())?'si':'no'", v -> {
            if (v == null || !v.contains("si")) MainActivity.super.onBackPressed();
        });
    }

    private Uri guardarEnDescargas(String nombre, String mime, byte[] datos) throws Exception {
        if (Build.VERSION.SDK_INT >= 29) {
            ContentValues cv = new ContentValues();
            cv.put(MediaStore.MediaColumns.DISPLAY_NAME, nombre);
            cv.put(MediaStore.MediaColumns.MIME_TYPE, mime);
            cv.put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS);
            Uri uri = getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cv);
            if (uri == null) return null;
            OutputStream o = getContentResolver().openOutputStream(uri);
            if (o == null) return null;
            o.write(datos);
            o.close();
            return uri;
        }
        File dir = getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
        if (dir == null) return null;
        FileOutputStream o = new FileOutputStream(new File(dir, nombre));
        o.write(datos);
        o.close();
        return null;
    }

    private static byte[] leerTodo(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        in.close();
        return out.toByteArray();
    }

    class Puente {
        @JavascriptInterface
        public String leerEstado() {
            try {
                File f = new File(getFilesDir(), "estado.json");
                if (!f.exists()) return "";
                return new String(leerTodo(new FileInputStream(f)), StandardCharsets.UTF_8);
            } catch (Exception e) {
                return "";
            }
        }

        @JavascriptInterface
        public synchronized void guardarEstado(String json) {
            try {
                File tmp = new File(getFilesDir(), "estado.tmp");
                FileOutputStream o = new FileOutputStream(tmp);
                o.write(json.getBytes(StandardCharsets.UTF_8));
                o.getFD().sync();
                o.close();
                tmp.renameTo(new File(getFilesDir(), "estado.json"));
            } catch (Exception ignored) {
            }
        }

        @JavascriptInterface
        public boolean guardarArchivo(String nombre, String texto) {
            try {
                byte[] datos = texto.getBytes(StandardCharsets.UTF_8);
                if (Build.VERSION.SDK_INT >= 29) {
                    ContentValues cv = new ContentValues();
                    cv.put(MediaStore.MediaColumns.DISPLAY_NAME, nombre);
                    cv.put(MediaStore.MediaColumns.MIME_TYPE, "application/json");
                    cv.put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS);
                    Uri uri = getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cv);
                    if (uri == null) return false;
                    OutputStream o = getContentResolver().openOutputStream(uri);
                    if (o == null) return false;
                    o.write(datos);
                    o.close();
                } else {
                    File dir = getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
                    if (dir == null) return false;
                    FileOutputStream o = new FileOutputStream(new File(dir, nombre));
                    o.write(datos);
                    o.close();
                }
                return true;
            } catch (Exception e) {
                return false;
            }
        }

        @JavascriptInterface
        public boolean guardarPdf(String nombre, String b64) {
            try {
                byte[] datos = android.util.Base64.decode(b64, android.util.Base64.DEFAULT);
                Uri uri = guardarEnDescargas(nombre, "application/pdf", datos);
                if (uri != null) {
                    runOnUiThread(() -> {
                        try {
                            Intent i = new Intent(Intent.ACTION_VIEW);
                            i.setDataAndType(uri, "application/pdf");
                            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                            startActivity(Intent.createChooser(i, "Abrir informe"));
                        } catch (Exception ignored) {
                        }
                    });
                }
                return true;
            } catch (Exception e) {
                return false;
            }
        }

        @JavascriptInterface
        public boolean compartirPdf(String nombre, String b64) {
            try {
                byte[] datos = android.util.Base64.decode(b64, android.util.Base64.DEFAULT);
                Uri uri = guardarEnDescargas(nombre, "application/pdf", datos);
                if (uri == null) return false;
                runOnUiThread(() -> {
                    Intent i = new Intent(Intent.ACTION_SEND);
                    i.setType("application/pdf");
                    i.putExtra(Intent.EXTRA_STREAM, uri);
                    i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                    startActivity(Intent.createChooser(i, "Compartir informe"));
                });
                return true;
            } catch (Exception e) {
                return false;
            }
        }

        @JavascriptInterface
        public boolean modoOscuroSistema() {
            int m = getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
            return m == Configuration.UI_MODE_NIGHT_YES;
        }

        @JavascriptInterface
        @SuppressWarnings("deprecation")
        public void colorBarras(String hex, boolean oscuro) {
            runOnUiThread(() -> {
                try {
                    int c = Color.parseColor(hex);
                    getWindow().setNavigationBarColor(c);
                    getWindow().setStatusBarColor(oscuro ? c : Color.parseColor("#0f3d3e"));
                    View d = getWindow().getDecorView();
                    int f = d.getSystemUiVisibility();
                    f = oscuro ? (f & ~View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR) : (f | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
                    d.setSystemUiVisibility(f);
                    web.setBackgroundColor(c);
                } catch (Exception ignored) {
                }
            });
        }

        @JavascriptInterface
        public void copiar(String texto) {
            runOnUiThread(() -> {
                ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
                if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("respaldo", texto));
            });
        }

        @JavascriptInterface
        public void compartir(String nombre, String texto) {
            runOnUiThread(() -> {
                Intent i = new Intent(Intent.ACTION_SEND);
                i.setType("text/plain");
                i.putExtra(Intent.EXTRA_SUBJECT, nombre);
                i.putExtra(Intent.EXTRA_TITLE, nombre);
                i.putExtra(Intent.EXTRA_TEXT, texto);
                startActivity(Intent.createChooser(i, "Guardar respaldo en…"));
            });
        }
    }
}
G

cd "$P"
gradle --no-daemon assembleRelease
cp "$P/app/build/outputs/apk/release/app-release.apk" "$ROOT/MiPlan.apk"
echo "APK listo: MiPlan.apk"
