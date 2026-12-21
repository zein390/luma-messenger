package dev.zeinhaunted.lumachat;
import android.app.*;
import android.content.Intent;
import android.net.Uri;
import android.os.*;
import android.view.*;
import android.webkit.*;
import android.widget.*;
public final class MainActivity extends Activity {
 static final String HOME="https://luma-messenger.zeinhaunted.workers.dev/";
 static final String ALT="https://luma-production-76bf02eb.up.railway.app/";
 WebView page;
 ValueCallback<Uri[]> picker;
 @Override public void onCreate(Bundle state) {
  super.onCreate(state);
  FrameLayout root=new FrameLayout(this);
  page=new WebView(this);
  root.addView(page);
  setContentView(root);
  if(Build.VERSION.SDK_INT>=30) root.setOnApplyWindowInsetsListener((v,i)->{
   android.graphics.Insets in=i.getInsets(WindowInsets.Type.systemBars()|WindowInsets.Type.displayCutout()|WindowInsets.Type.ime());
   v.setPadding(in.left,in.top,in.right,in.bottom);return WindowInsets.CONSUMED;
  });
  WebSettings prefs=page.getSettings();
  prefs.setJavaScriptEnabled(true);
  prefs.setDomStorageEnabled(true);
  prefs.setAllowFileAccess(false);
  prefs.setAllowContentAccess(false);
  prefs.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
  CookieManager.getInstance().setAcceptThirdPartyCookies(page,false);
  page.setWebViewClient(new WebViewClient(){
   @Override public boolean shouldOverrideUrlLoading(WebView w,WebResourceRequest r){String url=r.getUrl().toString();return !url.startsWith(HOME)&&!url.startsWith(ALT);}
   @Override public void onReceivedError(WebView w,WebResourceRequest r,WebResourceError e){
    if(r.isForMainFrame()&&r.getUrl().toString().startsWith(HOME)&&!isFinishing()&&!isDestroyed()){page.loadUrl(ALT);return;}
    if(r.isForMainFrame()&&!isFinishing()&&!isDestroyed())
     new AlertDialog.Builder(MainActivity.this).setTitle("Нет связи с Soveliq").setMessage("Проверьте интернет и повторите попытку.").setPositiveButton("Повторить",(d,k)->page.loadUrl(HOME)).setNegativeButton("Закрыть",(d,k)->finish()).show();
   }
  });
  page.setWebChromeClient(new WebChromeClient(){
   @Override public boolean onJsConfirm(WebView view,String u,String msg,JsResult answer){
    new AlertDialog.Builder(MainActivity.this).setTitle("Soveliq").setMessage(msg).setPositiveButton("Да",(d,k)->answer.confirm()).setNegativeButton("Отмена",(d,k)->answer.cancel()).setOnCancelListener(d->answer.cancel()).show();
    return true;
   }
   @Override public boolean onShowFileChooser(WebView w,ValueCallback<Uri[]> callback,FileChooserParams args){
    if(picker!=null)picker.onReceiveValue(null);
    picker=callback;
    try{startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("image/*"),10);}
    catch(Exception e){picker=null;return false;}
    return true;
   }
  });
  page.loadUrl(HOME);
  if(Build.VERSION.SDK_INT>=33)getOnBackInvokedDispatcher().registerOnBackInvokedCallback(android.window.OnBackInvokedDispatcher.PRIORITY_DEFAULT,this::navigateBack);
 }
 void navigateBack(){
  page.evaluateJavascript("(()=>{const d=document.querySelector('dialog[open]');if(d){d.close();return true}const b=document.querySelector('#messenger.opened #back');if(b){b.click();return true}return false})()",r->{if(!"true".equals(r))moveTaskToBack(true);});
 }
 @Override public void onBackPressed(){navigateBack();}
 @Override protected void onActivityResult(int request,int result,Intent data){
  super.onActivityResult(request,result,data);
  if(request==10&&picker!=null){
   Uri uri=result==RESULT_OK&&data!=null?data.getData():null;
   picker.onReceiveValue(uri!=null&&"content".equals(uri.getScheme())?new Uri[]{uri}:null);
   picker=null;
  }
 }
 @Override protected void onPause(){CookieManager.getInstance().flush();super.onPause();}
 @Override protected void onDestroy(){if(picker!=null)picker.onReceiveValue(null);page.destroy();super.onDestroy();}
}
