using System;
using System.IO;
using System.Windows.Forms;
using Microsoft.Web.WebView2.WinForms;
using Microsoft.Web.WebView2.Core;
using System.Drawing;
using System.Reflection;
[assembly: AssemblyTitle("Soveliq")]
[assembly: AssemblyVersion("1.2.0.0")]
class Soveliq : Form {
 const string Alternate="https://luma-production-76bf02eb.up.railway.app/";
 bool second;
 const string SoveliqUrl="https://luma-messenger.zeinhaunted.workers.dev/";
 readonly WebView2 web = new WebView2 { Dock=DockStyle.Fill };
 readonly Button retry = new Button { Dock=DockStyle.Fill, Text="Открываем Soveliq…", FlatStyle=FlatStyle.Flat, Enabled=false,BackColor=Color.White,ForeColor=Color.FromArgb(91,70,200) };
 [STAThread] static void Main(){
  Application.EnableVisualStyles();
  Application.SetCompatibleTextRenderingDefault(false);
  Application.Run(new Soveliq());
 }
 Soveliq(){
  Text="Soveliq"; Width=1120; Height=760; MinimumSize=new Size(375,500);
  StartPosition=FormStartPosition.CenterScreen;
  Icon=Icon.ExtractAssociatedIcon(Application.ExecutablePath);
  Font=new Font("Segoe UI",12);
  Controls.Add(web); Controls.Add(retry); retry.BringToFront();
  retry.Click+=(s,e)=>{retry.Enabled=false;retry.Text="Подключаемся…";second=false;web.CoreWebView2.Navigate(SoveliqUrl);};
  Shown+=async (sender,args)=>{
   try{
    string dir=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"LumaMessenger","WebView");
    var env=await CoreWebView2Environment.CreateAsync(null,dir);
    await web.EnsureCoreWebView2Async(env);
    var core=web.CoreWebView2;
    core.Settings.AreHostObjectsAllowed=false;
    core.Settings.IsWebMessageEnabled=false;
    core.Settings.IsPasswordAutosaveEnabled=false;
    core.Settings.IsGeneralAutofillEnabled=false;
    core.Settings.AreDevToolsEnabled=false;
    core.Settings.IsStatusBarEnabled=false;
    core.NewWindowRequested+=(s,e)=>e.Handled=true;
    core.PermissionRequested+=(s,e)=>e.State=CoreWebView2PermissionState.Deny;
    core.DownloadStarting+=(s,e)=>e.Cancel=true;
    core.NavigationStarting+=(s,e)=>{if(!e.Uri.StartsWith(SoveliqUrl,StringComparison.Ordinal)&&!e.Uri.StartsWith(Alternate,StringComparison.Ordinal))e.Cancel=true;};
    core.NavigationCompleted+=(s,e)=>{
     if(!e.IsSuccess&&!second){second=true;core.Navigate(Alternate);return;}
     retry.Visible=!e.IsSuccess;retry.Enabled=true;
     if(e.IsSuccess)web.Focus();else {retry.Text="Нет связи с Soveliq. Нажмите, чтобы повторить";retry.BringToFront();}
    };
    core.Navigate(SoveliqUrl);
   }catch(Exception ex){MessageBox.Show("Не удалось запустить Soveliq. Проверьте установку Microsoft Edge WebView2.\n"+ex.Message,"Soveliq");Close();}
  };
 }
}

