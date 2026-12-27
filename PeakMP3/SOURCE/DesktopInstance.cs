using System;using System.IO;using System.IO.Pipes;using System.Text;using System.Threading;using System.Security.AccessControl;using System.Security.Principal;using System.Windows.Forms;
namespace PeakMp3Win7
{
 internal sealed class DesktopInstance : IDisposable
 {
  private readonly Mutex mutex;private readonly string pipeName;internal readonly bool Owner;private NamedPipeServerStream server;private volatile bool closing;
  internal DesktopInstance():this(""){}
  internal DesktopInstance(string isolatedTest)
  {if(isolatedTest.Length>0&&!System.Text.RegularExpressions.Regex.IsMatch(isolatedTest,@"^Test_[a-f0-9]{32}$"))throw new ArgumentException("Invalid instance namespace.");string user=WindowsIdentity.GetCurrent().User.Value;pipeName="PeakMP3.Desktop."+user+(isolatedTest.Length>0?"."+isolatedTest:"");bool fresh;mutex=new Mutex(true,"Local\\"+pipeName,out fresh);Owner=fresh;}
  internal void Forward()
  {using(NamedPipeClientStream client=new NamedPipeClientStream(".",pipeName,PipeDirection.InOut)){client.Connect(10000);using(StreamReader reader=new StreamReader(client,Encoding.UTF8))using(StreamWriter writer=new StreamWriter(client,new UTF8Encoding(false),1024)){writer.WriteLine();writer.Flush();string reply=reader.ReadLine();if(reply!="OK")throw new IOException(reply??"PeakMP3 did not acknowledge the request.");}}}
  internal void Listen(ApprovedWindow window)
  {
   Thread thread=new Thread(delegate(){while(!closing)try{
    PipeSecurity security=new PipeSecurity();security.SetAccessRuleProtection(true,false);security.AddAccessRule(new PipeAccessRule(WindowsIdentity.GetCurrent().User,PipeAccessRights.FullControl,AccessControlType.Allow));
    using(NamedPipeServerStream next=new NamedPipeServerStream(pipeName,PipeDirection.InOut,1,PipeTransmissionMode.Byte,PipeOptions.None,4096,4096,security))
    {server=next;next.WaitForConnection();using(StreamReader reader=new StreamReader(next,Encoding.UTF8))using(StreamWriter writer=new StreamWriter(next,new UTF8Encoding(false),1024))
     {StringBuilder line=new StringBuilder();int c;while((c=reader.Read())>=0&&c!='\n'){if(line.Length>=8192)throw new InvalidDataException("Request too large.");if(c!='\r')line.Append((char)c);}string error=null;
      using(ManualResetEvent completed=new ManualResetEvent(false)){window.BeginInvoke((MethodInvoker)delegate{try{window.RevealDesktop();}catch(Exception e){error=e.Message;}finally{try{completed.Set();}catch(ObjectDisposedException){}}});if(!completed.WaitOne(30000,false))error="PeakMP3 is busy.";writer.WriteLine(error==null?"OK":error);writer.Flush();}
     }}server=null;
   }catch{if(closing)return;Thread.Sleep(100);}});thread.IsBackground=true;thread.Start();
  }
  public void Dispose(){closing=true;try{if(server!=null)server.Dispose();}catch{}if(Owner){try{mutex.ReleaseMutex();}catch(ApplicationException){}}mutex.Close();}
 }
 internal sealed partial class ApprovedWindow
 {
  internal void SetFirstLanguage(string language){prefs.Language=language=="ru"?0:language=="de"?1:2;Save();UpdateTexts();RefreshVintage();}
  internal void RevealDesktop(){if(UserPrefs.TestProfile!=null)return;if(WindowState==FormWindowState.Minimized)WindowState=FormWindowState.Normal;Show();Activate();}
  protected override bool ShowWithoutActivation{get{return UserPrefs.TestProfile!=null;}}
 }
}
