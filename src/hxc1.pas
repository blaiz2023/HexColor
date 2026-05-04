unit hxc1;
//##############################################################################
//## All units (hxc1-hxc6) were updated 14-NOV-2005 for XP
//## (a) Limited Account compatibility and
//## (b) Multi-user access
//## Copyright (c) 2005 Blaiz Enterprises - http://www.blaiz.net
//##############################################################################

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls,
  Forms, Dialogs, Menus, ClipBrd, ExtCtrls, Buttons, StdCtrls,
  IniFiles, ComCtrls, hxc2, hxc3, hxc4, hxc6, retro, hxc8;

{was: Language Enabled 27/10/2002}
{Copyright (c) 1997-2002 Blaiz Enterprises}

const
  programnameHARD='HexColor';//translate('HexColor')
  programname=programnameHARD;
  programhexcolor='#ffc470';
var
  programcheck:string='#';//for internal checking only!
  programshowsplash:boolean=true;
const
  programversion='1.00.122';//(+0 self), (+0 help)
//was: programcategory='Image Tools';
  webname='hexcolor';

type
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Exit1: TMenuItem;
    NewInstance1: TMenuItem;
    Help1: TMenuItem;
    About1: TMenuItem;
    HxeColorHomepage1: TMenuItem;
    Edit1: TMenuItem;
    Copy1: TMenuItem;
    Paste1: TMenuItem;
    Panel1: TPanel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    Color1: TMenuItem;
    Test1: TMenuItem;
    N3: TMenuItem;
    OnTop1: TMenuItem;
    Timer1: TTimer;
    Invert1: TMenuItem;
    Panel3: TPanel;
    Bevel3: TBevel;
    AutoCopy1: TMenuItem;
    AutoPaste1: TMenuItem;
    Settings1: TMenuItem;
    N4: TMenuItem;
    StaticText1: TStaticText;
    CopyasImage1: TMenuItem;
    N2: TMenuItem;
    ClearHistory1: TMenuItem;
    Undo1: TMenuItem;
    Help2: TMenuItem;
    VisitBlaizEnterprisescom1: TMenuItem;
    N1: TMenuItem;
    Startbuttonlink1: TMenuItem;
    Desktoplink1: TMenuItem;
    ShowSplashonStart1: TMenuItem;
    ShowFolder1: TMenuItem;
    Uppercase1: TMenuItem;
    Lowercase1: TMenuItem;
    N5: TMenuItem;
    AutoPasteImages1: TMenuItem;
    N6: TMenuItem;
    EditHistory1: TMenuItem;
    ReloadHistory1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    Procedure ExitSystem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Exit1Click(Sender: TObject);
    procedure NewInstance1Click(Sender: TObject);
    procedure HxeColorHomepage1Click(Sender: TObject);
    procedure About1Click(Sender: TObject);
    procedure _OnClick(Sender: TObject);
    procedure Copy1Click(Sender: TObject);
    procedure Paste1Click(Sender: TObject);
    Procedure SetBusy(X:Boolean);
    Function GetBusy:Boolean;
    Procedure SetStatus(X:String);
    procedure OnMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure OnMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure OnMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure DoColor(Window:Boolean);
    procedure Color1Click(Sender: TObject);
    procedure Panel2Click(Sender: TObject);
    Function GetHex:String;
    Procedure SetHex(X:String);
    Procedure SetColor(X:Integer);
    Function GetColor:Integer;
    Function ToHex(X:Integer):String;
    Function FromHex(X:String):Integer;
    Function FromChar(X:String):Integer;
    Function ToChar(X:Integer):Char;
    Procedure DoColorStatus;
    procedure Test1Click(Sender: TObject);
    Function GetOnTop:Boolean;
    Procedure SetOnTop(X:Boolean);
    procedure OnTop1Click(Sender: TObject);
    Procedure ButtonsEnabled;
    procedure Timer1Timer(Sender: TObject);
    procedure Invert1Click(Sender: TObject);
    Procedure Invert;
    Procedure OnColor(Sender:TObject;X:Integer);
    procedure AutoCopy1Click(Sender: TObject);
    procedure AutoPaste1Click(Sender: TObject);
    procedure Settings1Click(Sender: TObject);
    Procedure SaveSystemSettings;
    Procedure LoadSystemSettings;
    function infofile:string;
    function historyfile:string;
    procedure CopyasImage1Click(Sender: TObject);
    procedure ClearHistory1Click(Sender: TObject);
    procedure Undo1Click(Sender: TObject);
    procedure Edit1Click(Sender: TObject);
    procedure Help2Click(Sender: TObject);
    procedure VisitBlaizEnterprisescom1Click(Sender: TObject);
    procedure Startbuttonlink1Click(Sender: TObject);
    procedure Desktoplink1Click(Sender: TObject);
    procedure ShowSplashonStart1Click(Sender: TObject);
    procedure ShowFolder1Click(Sender: TObject);
    procedure File1Click(Sender: TObject);
    procedure Uppercase1Click(Sender: TObject);
    procedure Lowercase1Click(Sender: TObject);
    procedure AutoPasteImages1Click(Sender: TObject);
    procedure EditHistory1Click(Sender: TObject);
    procedure ReloadHistory1Click(Sender: TObject);
  private
   iUndoColor:Integer;
   iupperhex,iautopastebmp,iUndoBusy,iCanUndo:Boolean;
   iColorShade:TColorShade;
   itempfile1,itempfile2:string;
   itempfile1OK:boolean;
   iMouseDown:Boolean;
   iCompactSplash:TCompactSplash;
   iToolPanel:TPanel;
   Sps:Array[1..6] of TSpeedButton;
   iErrorMessage:String;
   iAutoCopy:Boolean;
   iAutoPaste:Boolean;
   iLastPaste:String;
   iHistoryPanel:TPanel;
   iHistoryLabel:TLabel;
   iHistoryList:TComboBox;
   Procedure _EnlargeImage(X:TBitmap);
   Procedure _OnResize(Sender:TObject);
   Procedure AddToHistory(X:Integer);
   procedure AlignHistory(X:Integer);
   Function FindHistory(X:Integer):Integer;
   Procedure _OnHistory(Sender:TObject);
   procedure _OnDrawItem(Control:TWinControl;Index:Integer;sRect:TRect;State:TOwnerDrawState);
  public
   {Status}
   Property Busy:Boolean Read GetBusy Write SetBusy;
   Property Status:String Write SetStatus;
   {Edit}
   Function PasteFromClipboard:Boolean;
   Function CanPasteFromClipboard:Boolean;
   function canautopaste:boolean;
   Function CopyToClipboard:Boolean;
   Function CopyAsImageToClipboard:Boolean;
   function cancliphex:boolean;
   function canautocliphex:boolean;
   function cliphex:string;
   {Color}
   Property Color:Integer Read GetColor Write SetColor;
   Property Hex:String Read GetHex Write SetHex;
   {Other}
   Function BrowserTest:Boolean;
   Property OnTop:Boolean Read GetOnTop Write SetOnTop;
   Property AutoCopy:Boolean Read iAutoCopy Write iAutoCopy;
   Property AutoPaste:Boolean Read iAutoPaste Write iAutoPaste;
   Property CanUndo:Boolean Read iCanUndo Write iCanUndo;
   Procedure UpdateUndo;
   Procedure Undo;
   {Error}
   Property ErrorMessage:String Read iErrorMessage Write iErrorMessage;
   Procedure ShowError;
  end;

Const
     hSpace=10;
     {Button Codes}
     hcbcNull=0;
     hcbcUndo=1;
     hcbcCopy=2;
     hcbcPaste=3;
     hcbcInvert=4;
     hcbcColor=5;
     hcbcTest=6;

Var
  Form1: TForm1;

const
ihelp=
'SGV4Q29sb3IgLSBCbGFpeiBFbnRlcnByaXNlcw0KDQpBYm91dA0KR2VuZXJhdGUgaGV4YWRlY2ltYWwgKCNGRjAwMDApIGNvbG9ycyBmb3Igd2ViIHBhZ2VzLCB3aXRoIGVhc2UgYW5kIHNwZWVkLg0KDQpGcmVlLCBmdWxseSBmdW5jdGlvbmluZyBzb2Z0d2FyZSBw'+
'cm9ncmFtLCB3aXRoIG5vIGluc3RhbGxhdGlvbiBvciBzZXR1cC4NCg0KWW91ciBleGlzdGluZyBjb21wdXRlciBsaWJyYXJpZXMgYW5kIGZpbGVzIHJlbWFpbiB1bmNoYW5nZWQgYW5kIHVubW9kaWZpZWQuICBCbGFpeiBFbnRlcnByaXNlcyBwcmlkZXMgaXRzZWxm'+
'IG9uIHRoaXMgcmVzcGVjdCBmdW5jdGlvbi4NCg0KR3JhcGhpY2FsIFVzZXIgSW50ZXJmYWNlIGlzIG11bHRpbGluZ3VhbCAtIHNlZSBvdXIgU2VsZWN0IExhbmd1YWdlIHByb2dyYW0gZm9yIHN1cHBvcnRlZCBsYW5ndWFnZXMgLSBodHRwOi8vd3d3LmJsYWl6Lm5l'+
'dC9zbC5odG1sDQoNCkF1dG9tYXRpY2FsbHkgb24geW91ciBTdGFydCBidXR0b24gZm9yIHF1aWNrLCBlYXN5IGFuZCBpbnRlZ3JhdGVkIGNvbnNpc3RlbnQgbmF2aWdhdGlvbiBhdDoNCi4uIFN0YXJ0ID4gUHJvZ3JhbXMgPiBCbGFpeiBFbnRlcnByaXNlcyA+IElt'+
'YWdlIFRvb2xzDQoNCg0KSW5mb3JtYXRpb24NCkNsYXNzaWZpY2F0aW9uDQpGcmVld2FyZSAobm8gY29zdCkNCg0KVXNhZ2UNCkZyZWUgZm9yIHBlcnNvbmFsIGFuZCBidXNpbmVzcyB1c2UNCg0KT3BlcmF0aW5nIFN5c3RlbQ0KTWljcm9zb2Z0IFdpbmRvd3MgOTUv'+
'OTgvTUUvTlQvMjAwMC9YUA0KDQpTZWN1cml0eQ0KQW50aS10YW1wZXINCg0KRGlzdHJpYnV0aW9uDQpDb250YWN0IEJsYWl6IEVudGVycHJpc2VzIGZvciBkaXN0cmlidXRpb24gcGVybWlzc2lvbg0KaHR0cDovL3d3dy5ibGFpei5uZXQvY29udGFjdC5odG1sDQoN'+
'CkRvd25sb2FkIFNpdGUNCmh0dHA6Ly93d3cuYmxhaXoubmV0L0hFWENPTE9SLlpJUA0KDQpJbmZvcm1hdGlvbiBQYWdlDQpodHRwOi8vd3d3LmJsYWl6Lm5ldC9IRVhDT0xPUi5IVE0NCg0KSW50ZXJuZXQgTGluaw0KaHR0cDovL3d3dy5ibGFpei5uZXQvaGV4Y29s'+
'b3IuaHRtbA0KDQpDb250YWN0DQpodHRwOi8vd3d3LmJsYWl6Lm5ldC9jb250YWN0Lmh0bWwNCg0KUG9ydGFsIC0gQmxhaXogRW50ZXJwcmlzZXMNCmh0dHA6Ly93d3cuYmxhaXoubmV0DQoNCkZyZWUgU29mdHdhcmUNCmh0dHA6Ly93d3cuYmxhaXoubmV0L2ZyZWVf'+
'c29mdHdhcmUuaHRtbA0KDQpJbnRlcm5ldCBTZWFyY2ggRW5naW5lDQpodHRwOi8vd3d3LnJhd2dydW50LmNvbQ0KDQoNClByb2dyYW0gRmVhdHVyZXMNCiogUmVhbHRpbWUgc2NyZWVuIGNvbG9yIGdyYWIgLSBjbGljayBhbmQgZHJhZyANCiogSW5zdGFudCBzaGFk'+
'ZSBhZGp1c3Qgd2l0aCBjb2xvciBzaGFkZSB2YXJpYXRpb24gYmFyIA0KKiBBdXRvIENvcHkgLSBhdXRvbWF0aWNhbGx5IGluc2VydHMgbmV3IGNvbG9yIHRvIENsaXBib2FyZCANCiogQXV0byBQYXN0ZSAtIGF1dG9tYXRpY2FsbHkgcmVhZHMgbmV3IGNvbG9yIGZy'+
'b20gQ2xpcGJvYXJkIA0KKiBIaXN0b3J5IC0gYXV0b21hdGljYWxseSBzdG9yZXMgYWxsIGNvbGxlY3RlZCBjb2xvcnMgDQoqIEVkaXQgPiBVbmRvL0NvcHkvQ29weSBhcyBJbWFnZSAoMXcgeCAxaCBwaXhlbCBiaXRtYXApL1Bhc3RlL0ludmVydC9DbGVhciBIaXN0'+
'b3J5IA0KKiBPcHRpb246IE9uIFRvcCANCiogU2l6ZWFibGUgDQoqIEludGVncmF0ZWQgSGVscCANCiogTXVsdGlsaW5ndWFsIGludGVyZmFjZSAtIHNlZSBvdXIgU2VsZWN0IExhbmd1YWdlIGh0dHA6Ly93d3cuYmxhaXoubmV0L3NsLmh0bWwNCiogTm8gaW5zdGFs'+
'bGF0aW9uDQoNCg0KQ2FwdHVyZSBhIFNjcmVlbiBDb2xvcg0KQ2xpY2sgYW5kIGRyYWcgZXllIGRyb3BwZXIgKGZpZnRoKSB0b29sYmFyIGJ1dHRvbi4gQ29sb3IgZGlzcGxheWVkIGluIHJlYWx0aW1lLiBSZWxlYXNlIG1vdXNlIHRvIGZpbmlzaC4NCg0KDQpEZWZp'+
'bmUgQ29sb3INClNlbGVjdCAiRWRpdCA+IERlZmluZSBDb2xvciIuIEEgQ29sb3IgZGlhbG9nIHdpbmRvdyB3aWxsIGRpc3BsYXkuIERlZmluZSBjb2xvciBhbmQgY2xpY2sgIk9LIi4NCg0KDQpDb3B5IEhleGFkZWNpbWFsIENvbG9yDQpBIGhleGFkZWNpbWFsIGNv'+
'bG9yIGlzIGRlZmluZWQgYnkgYSBjb21iaW5hdGlvbiBvZiBsZXR0ZXJzIGFuZCBudW1iZXJzIC0gZS5nLiAjRkYwMDAwIChyZWQpLg0KDQpTZWxlY3QgIkVkaXQgPiBDb3B5IiB0byBjb3B5IGhleGFkZWNpbWFsIGNvbG9yIHRvIENsaXBib2FyZC4NCg0KDQpJbXBv'+
'cnRhbnQgU2V0dGluZ3MNCkVkaXQNCisgQ29weSBhcyBJbWFnZSAtIENvcHkgY3VycmVudCBjb2xvciB0byBDbGlwYm9hcmQgYXMgYSAxdyB4IDFoIHBpeGVsIGltYWdlLg0KKyBDbGVhciBIaXN0b3J5IC0gRGlzcGxheXMgYSBwcm9tcHQgZGlhbG9nIHdpbmRvdyBh'+
'bmQgZW1wdGllcyBIaXN0b3J5IGxpc3QgaWYgIlllcyIgaXMgY2xpY2tlZC4NCisgVmlldyBpbiBCcm93c2VyIC0gRGlzcGxheXMgY3VycmVudCBjb2xvciB3aXRoaW4geW91ciB3ZWIgYnJvd3Nlci4NCg0KU2V0dGluZ3MNCisgQXV0byBQYXN0ZSAoaWYgdGlja2Vk'+
'KSAtIEF1dG9tYXRpY2FsbHkgcGFzdGUgY29sb3IgZnJvbSBDbGlwYm9hcmQuDQorIEF1dG8gQ29weSAoaWYgdGlja2VkKSAtIEF1dG9tYXRpY2FsbHkgY29weSBjb2xvciB0byBDbGlwYm9hcmQuDQoNCg0KTGljZW5zZSBBZ3JlZW1lbnQNCkNvbXBhbnkgbmFtZSBh'+
'bmQgYWxsIHNvZnR3YXJlIHByb2R1Y3RzIGNvbnRhaW5lZCBvbiBvdXIgd2Vic2l0ZXMgYXJlIHRoZSBpbnRlbGxlY3R1YWwgcHJvcGVydHksIGNvcHlyaWdodHMgYW5kIHRyYWRlbWFya3Mgb2YgQmxhaXogRW50ZXJwcmlzZXMuIA0KDQpBbGwgdGl0bGUsIGNvcHly'+
'aWdodHMgYW5kIGludGVsbGVjdHVhbCBwcm9wZXJ0eSByaWdodHMgaW4gYW5kIHRvIHRoZSBzb2Z0d2FyZSBwcm9kdWN0IGFuZCBjb250ZW50LCBhbmQgYW55IGNvcGllcyB0aGVyZW9mLCBhcmUgdGhlIHByb3BlcnR5IG9mIEJsYWl6IEVudGVycHJpc2VzLg0KDQpM'+
'aWNlbnNlOg0KQmxhaXogRW50ZXJwcmlzZXMgZ3JhbnRzIHRvIHlvdSB0aGUgcmlnaHQgdG8gdXNlIHRoZSBzb2Z0d2FyZSBwcm9kdWN0LiBZb3UgbWF5IG5vdCByZXZlcnNlIGVuZ2luZWVyLCBkZWNvbXBpbGUgb3IgZGlzYXNzZW1ibGUgdGhlIHNvZnR3YXJlIHBy'+
'b2R1Y3QuIEFueSBhbHRlcmF0aW9uIG9yIGF0dGVtcHQgdG8gYWx0ZXIgdGhlIG9yaWdpbmFsIHNvZnR3YXJlIHByb2R1Y3Qgd2lsbCBjYXVzZSBhIGZhdGFsIGVycm9yIHRvIG9jY3VyIGFuZCB0aGUgcHJvZHVjdCB0byBiZWNvbWUgZHlzZnVuY3Rpb25hbC4NCg0K'+
'SW5kZW1uaXR5Og0KQW55IHVzZSBvZiB0aGUgc29mdHdhcmUgcHJvZHVjdCBpcyBhdCB5b3VyIG93biByaXNrLiBCbGFpeiBFbnRlcnByaXNlcyBkaXNjbGFpbSBhbGwgd2FycmFudGllcyBhbmQgY29uZGl0aW9ucywgZWl0aGVyIGV4cHJlc3NlZCBvciBpbXBsaWVk'+
'LiBJbiBubyBldmVudCBzaGFsbCBCbGFpeiBFbnRlcnByaXNlcyBiZSBsaWFibGUgZm9yIGFueSBzcGVjaWFsLCBpbmNpZGVudGFsLCBpbmRpcmVjdCwgb3IgY29uc2VxdWVudGlhbCBkYW1hZ2VzIChpbmNsdWRpbmcsIHdpdGhvdXQgbGltaXRhdGlvbiwgZGFtYWdl'+
'cyBmb3IgbG9zcyBvZiBidXNpbmVzcywgcHJvZml0cywgYnVzaW5lc3MgaW50ZXJydXB0aW9uLCBsb3NzIG9mIGJ1c2luZXNzIGluZm9ybWF0aW9uLCBvciBhbnkgb3RoZXIgcGVjdW5pYXJ5IGxvc3MpIGFyaXNpbmcgb3V0IG9mIHRoZSB1c2Ugb2Ygb3IgaW5hYmls'+
'aXR5IHRvIHVzZSB0aGUgc29mdHdhcmUgcHJvZHVjdC4NCg0K';

implementation

{$R *.DFM}

procedure TForm1.FormCreate(Sender: TObject);
var
   x,e:string;
   p:longint;
   a:tbitmap;
begin
try
//defaults
a:=nil;
//system help colors - 14jul2020
sys_help_text2    :=low__rgb(120,153,187);
sys_help_header2  :=low__rgb(27,47,199);
sys_help_bgcolor  :=low__rgb(255,255,255);

//scanner
//was: scan.scan(443924,766976);//set on 16jul2020 @ 5:08PM

{Titles}
Caption:=ProgramName;
Application.Title:=ProgramName;

//version check
low__vercheck(low__verretro,100472,'retro');

{iCompactSplash}
iCompactSplash:=TCompactSplash.Create;
iCompactSplash.Name:=ProgramName;
iCompactSplash.Font.Color:=low__rgb(225,90,34);//182,47,18);//216,126,41);//255,149,49);//was: clBlack;
iCompactSplash.Font.Size:=8;
iCompactSplash.Font.Style:=[fsBold];
iCompactSplash.X:=5;
iCompactSplash.Y:=2;
iCompactSplash.NewVersion:=True;
iCompactSplash.LicensedTo:='MIT License';
iCompactSplash.Version:=Programversion;

//start program with plat - 07mar2020
low__plat_startofprogram(450000);//skip over most of EXE so we don't have to load it - 07mar2020

//.load splash image and slpash - 01jun2020
a:=low__newbmp24;
if not low__fromimgdata2(a,syssplash,e) then
   begin
   low__showerror(nil,translate('Task failed'));
   try;iCompactSplash.Free;except;end;
   Halt;
   end;
iCompactSplash.Image.Picture.Bitmap.assign(a);
freeobj(@a);

{ToolBar #1}
//iToolPanel
iToolPanel:=Panel1;
iToolPanel.Caption:='';
iToolPanel.Align:=alTop;
iToolPanel.Visible:=True;
//Buttons
For P:=Low(Sps) to High(Sps) Do
begin
Sps[P]:=TSpeedButton.Create(iToolPanel);
Sps[P].Parent:=iToolPanel;
{Width & Height}
Sps[P].Width:=25;
Sps[P].Height:=25;
{Top}
Sps[P].Top:=Bevel1.Height;
{Left}
Case (P<>Low(Sps)) of
True:Sps[P].Left:=Sps[P-1].Left+Sps[P-1].Width;
False:Sps[P].Left:=1;
end;//End of CASE
{Left - Dividers}
Case P of
hcbcTest:Sps[P].Left:=Sps[P].Left+hSpace;
end;
{Cursors}
Case P of
hcbcColor:Sps[P].Cursor:=crDrag;
else
Sps[P].Cursor:=crHandPoint;
end;
{Style}
Sps[P].Flat:=True;
{Hint}
X:='';
Case P of
hcbcUndo:X:=Translate('Undo');
hcbcCopy:X:=Translate('Copy');
hcbcPaste:X:=Translate('Paste');
hcbcInvert:X:=Translate('Invert');
hcbcColor:X:=Translate('Color')+RCode+'* '+Translate('Click for color window')+RCode+'* '+Translate('Left click and drag to acquire screen color');
hcbcTest:X:=Translate('View in Browser');
end;//End of CASE
Sps[P].Hint:=X;
Sps[P].ShowHint:=(Sps[P].Hint<>'');
Sps[P].Tag:=P;
Sps[P].OnClick:=_OnClick;
{Events}
Case P of
hcbcColor:begin
     Sps[P].OnMouseDown:=OnMouseDown;
     Sps[P].OnMouseMove:=OnMouseMove;
     Sps[P].OnMouseUp:=OnMouseUp;
     end;//end of begin
end;//end of case
{Images}
Case P of
hcbcUndo:X:=tepUndo;
hcbcCopy:X:=tepCopy;
hcbcPaste:X:=tepPaste;
hcbcInvert:X:=tepInvert;
hcbcColor:X:=tepColor;
hcbcTest:X:=tepDocument;
else
X:='';
end;//end of case
If (X<>'') then Sps[P].Glyph:=AsGlyph(X,true);
end;
iToolPanel.ClientHeight:=Sps[1].Top+Sps[1].Height+2;
{StaticText1}
StaticText1.Caption:=Translate('Color');
{iColorShade}
//Panel3
Panel3.Caption:='';
Panel3.BevelInner:=bvNone;
Panel3.BevelOuter:=bvNone;
Panel3.Align:=alTop;
Panel3.Height:=25;
Panel3.Visible:=True;
//iColorShade
iColorShade:=TColorShade.Create;
iColorShade.Form.Parent:=Panel3;
iColorShade.Form.Align:=alClient;
iColorShade.Form.Visible:=True;
iColorShade.Form.Cursor:=Sps[hcbcColor].Cursor;
iColorShade.Form.Hint:=Translate('Click for color shade variation');
iColorShade.Form.ShowHint:=True;
iColorShade.OnColor:=OnColor;
{Panel2}
Panel2.Caption:='';
Panel2.BevelInner:=bvNone;
Panel2.BevelOuter:=bvNone;
Panel2.Align:=alClient;
Panel2.Visible:=True;
Panel2.OnMouseDown:=OnMouseDown;
Panel2.OnMouseMove:=OnMouseMove;
Panel2.OnMouseUp:=OnMouseUp;
Panel2.Hint:=Sps[hcbcColor].Hint;
Panel2.Cursor:=Sps[hcbcColor].Cursor;
Panel2.ShowHint:=True;
{iHistoryPanel}
iHistoryPanel:=TPanel.Create(Form1);
iHistoryPanel.Parent:=Form1;
iHistoryPanel.Caption:='';
iHistoryPanel.BevelInner:=bvNone;
iHistoryPanel.BevelOuter:=bvNone;
iHistoryPanel.BorderStyle:=bsNone;
{iHistoryLabel}
iHistoryLabel:=TLabel.Create(iHistoryPanel);
iHistoryLabel.Parent:=iHistoryPanel;
iHistoryLabel.Caption:=Translate('History');
iHistoryLabel.Align:=alTop;
iHistoryLabel.Top:=0;
iHistoryLabel.Visible:=True;
{iHistoryList}
iHistoryList:=TComboBox.Create(iHistoryPanel);
iHistoryList.Parent:=iHistoryPanel;
iHistoryList.SetBounds(0,iHistoryLabel.Top+iHistoryLabel.Height,iHistoryList.Width,iHistoryList.Height);
iHistoryList.Style:=csOwnerDrawFixed;
iHistoryList.DropDownCount:=12;
iHistoryList.Visible:=True;
{iHistoryPanel - Cont.}
iHistoryPanel.ClientHeight:=iHistoryList.Top+iHistoryList.Height;
iHistoryPanel.Top:=StatusBar1.Top-1;
iHistoryPanel.Align:=alBottom;
iHistoryPanel.Visible:=True;
{Defaults}
//Form1
ClientWidth:=350;
ClientHeight:=250;
General.CenterControl(Form1);
//Other
iLastPaste:='';
itempfile1:=bvfolder(bvfTemp)+ProgramName+'.tmp-1.html';
itempfile2:=bvfolder(bvfTemp)+ProgramName+'.tmp-2.html';
iAutoCopy:=False;
iAutoPaste:=False;
iMouseDown:=False;
iUndoBusy:=False;
Color:=fromhex(programhexcolor);
Busy:=False;
{StatusBar1}
StatusBar1.Panels[0].Width:=110;
StatusBar1.Panels[1].Width:=115;
{TranslateMenu}
TranslateMenu(MainMenu1.Items);
{Events}
iHistoryPanel.OnResize:=_OnResize;
iHistoryList.OnClick:=_OnHistory;
iHistoryList.OnDrawItem:=_OnDrawItem;
{Start Button}
//was: Paths.CopyTo(Application.EXEName,bvfolder(bvfImageTools)+ProgramName+'.EXE');
{LoadSystemSettings}
LoadSystemSettings;
if programshowsplash then iCompactSplash.Splash;//09jun2020
{Update HistoryList}
Color:=Color;
CanUndo:=False;
{iCompactSplash - Cont.}
iCompactSplash.Hide(1);
except;General.StartFailure;end;
try;freeobj(@a);except;end;
end;
//## ExitSystem ##
Procedure TForm1.ExitSystem;
begin
try
{Hide}
Hide;
{SaveSystemSettings}
SaveSystemSettings;
{iCompactSplash}
iCompactSplash.Free;
{Delete TempFile}
Paths.RemFile(itempfile1);
Paths.RemFile(itempfile2);
{iColorShade}
iColorShade.Free;
low__plat_close;
{Halt}
Halt;
except;end;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
try;ExitSystem;Action:=caNone;except;end;
end;

procedure TForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
try;ExitSystem;CanClose:=False;except;end;
end;

procedure TForm1.Exit1Click(Sender: TObject);
begin
try;ExitSystem;except;end;
end;

procedure TForm1.NewInstance1Click(Sender: TObject);
begin
try
Status:=Translate('Working')+'...';
Busy:=True;
Run(Application.EXEName,'');
except;end;
try;Busy:=False;except;end;
end;

procedure TForm1.HxeColorHomepage1Click(Sender: TObject);
begin
try;low__plat('program','hexcolor',true);except;end;
end;

procedure TForm1.About1Click(Sender: TObject);
begin
try;iCompactSplash.About;except;end;
end;
//## _OnClick ##
procedure TForm1._OnClick(Sender: TObject);
Var
   Com:Integer;
   XY:TPoint;
begin
try
Com:=hcbcNull;
If (Sender is TSpeedButton) then Com:=(Sender as TSpeedButton).Tag;
{Process Command}
Case Com of
hcbcUndo:Undo1Click(Self);
hcbcCopy:Copy1Click(Self);
hcbcPaste:Paste1Click(Self);
hcbcInvert:Invert1Click(Self);
hcbcColor:Color1Click(Self);
hcbcTest:Test1Click(Self);
else
{null}
end;//end of case
except;end;
end;

procedure TForm1.Copy1Click(Sender: TObject);
begin
try;If Not CopyToClipboard then ShowError;except;end;
end;

procedure TForm1.Paste1Click(Sender: TObject);
begin
try;If Not PasteFromClipboard then ShowError;except;end;
end;

//## GetBusy ##
Function TForm1.GetBusy:Boolean;
begin
try;Result:=Not File1.Enabled;except;end;
end;
//## SetBusy ##
Procedure TForm1.SetBusy(X:Boolean);
Var
   P:Integer;
begin
try
Case X of
True:Screen.Cursor:=crAppStart;
False:Screen.Cursor:=crDefault;
end;//end of case
{Menus}
File1.Enabled:=Not X;
Edit1.Enabled:=File1.Enabled;
Settings1.Enabled:=File1.Enabled;
Help1.Enabled:=File1.Enabled;
{iColorShade}
iColorShade.Form.Enabled:=File1.Enabled;
{Panel2}
Panel2.Enabled:=File1.Enabled;
{Buttons}
ButtonsEnabled;
{Default Status}
If (Not X) then
   begin
   Status:='';
   end;//end of if
{Update System}
Application.ProcessMessages;
except;end;
end;
//## SetStatus ##
Procedure TForm1.SetStatus(X:String);
begin
try
{Status}
If (X='') then X:=Translate('Ready');
{Main Status}
If (StatusBar1.Panels[2].Text<>X) then StatusBar1.Panels[2].Text:=X;
{DoColorStatus}
DoColorStatus;
{Update System}
Application.ProcessMessages;
except;end;
end;
//## OnMouseDown ##
procedure TForm1.OnMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
try;iMouseDown:=True;except;end;
end;
//## OnMouseMove ##
procedure TForm1.OnMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
Var
   A:TSpeedButton;
begin
try
If iMouseDown then
   begin
   If (Sender=Sps[hcbcColor]) then
      begin
      A:=Sps[hcbcColor];
      If (X>A.Width) or (X<0) or (Y<0) or (Y>A.Height) then
         begin
         Status:=Translate('Working')+'...';
         DoColor(False);
         end;//end of if
      end;//end of if
   If (Sender=Panel2) then
      begin
      If (X>Panel2.Width) or (X<0) or (Y<0) or (Y>Panel2.Height) then
         begin
         Status:=Translate('Working')+'...';
         DoColor(False);
         end;//end of if
      end;//end of if
   end;//end of if
except;end;
end;
//## OnMouseUp ##
procedure TForm1.OnMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
try
iMouseDown:=False;
Color:=Color;
{Status}
Status:='';
except;end;
end;

procedure TForm1.Color1Click(Sender: TObject);
begin
try;DoColor(True);except;end;
end;
//## DoColor ##
procedure TForm1.DoColor(Window:Boolean);
Var
   A:TColorDialog;
begin
try
A:=nil;
Case Window of
False:color:=low__capcolor(0,0,true);//09jun2020
True:begin
    A:=TColorDialog.Create(Form1);
    A.Options:=[cdFullOpen];
    A.Color:=Color;
    If A.Execute then Color:=A.Color;
    end;//end of case
end;//end of case
except;end;
try;If (A<>nil) then A.Free;except;end;
end;

procedure TForm1.Panel2Click(Sender: TObject);
begin
try;Color1Click(Self);except;end;
end;
//## CopyToClipboard ##
Function TForm1.CopyToClipboard:Boolean;
var
   str1:string;
begin
try
{Error}
Result:=False;
iErrorMessage:=gecFailedToCopy;
Clipboard.AsText:=hex;
{Successful}
Result:=True;
except;end;
end;
//## CopyAsImageToClipboard ##
Function TForm1.CopyAsImageToClipboard:Boolean;
Var
   A:TBitmap;
begin
try
{Error}
Result:=False;
iErrorMessage:=gecOutOfMemory;
A:=TBitmap.Create;
A.Width:=1;
A.Height:=1;
A.PixelFormat:=pf24bit;
A.Canvas.Pixels[0,0]:=Color;
iErrorMessage:=gecFailedToCopy;
Clipboard.Assign(A);
{Successful}
Result:=True;
except;end;
try;A.Free;except;end;
end;
//## CanPasteFromClipboard ##
Function TForm1.CanPasteFromClipboard:Boolean;
begin
//was: try;Result:=(Not Busy) and Clipboard.HasFormat(CF_Text) and (Copy(Clipboard.AsText,1,1)='#');except;end;
try;result:=(not busy) and cancliphex;except;end;
end;
//## canautopaste ##
function TForm1.canautopaste:boolean;
begin
try;result:=(not busy) and canautocliphex;except;end;
end;
//## PasteFromClipboard ##
Function TForm1.PasteFromClipboard:Boolean;
var
   str1:string;
begin
try
//defaults
Result:=False;
iErrorMessage:=gecFailedToPaste;
//get
str1:=cliphex;
if (str1<>'') then
   begin
   hex:=str1;
   ilastpaste:=hex;
   end;
//successful
result:=true;
except;end;
end;
//## cancliphex ##
function tform1.cancliphex:boolean;
begin
try
result:=false;
if clipboard.hasformat(cf_text) and (Copy(Clipboard.AsText,1,1)='#') then result:=true
else if clipboard.hasformat(cf_bitmap) then result:=true;
except;end;
end;
//## canautocliphex ##
function tform1.canautocliphex:boolean;
begin
try
result:=false;
if clipboard.hasformat(cf_text) and (Copy(Clipboard.AsText,1,1)='#') then result:=true
else if iautopastebmp and clipboard.hasformat(cf_bitmap) then result:=true;
except;end;
end;
//## cliphex ##
function tform1.cliphex:string;
var
   a:tbitmap;
   str1:string;
begin
try
//defaults
result:='';
a:=nil;
//check
if not cancliphex then exit;
//get
//.text
if clipboard.hasformat(cf_text) then
   begin
   str1:=clipboard.astext;
   if (copy(str1,1,1)='#') then result:=low__rgbtohex(low__hextorgb(str1,rgb(255,255,255)));
   end
else if clipboard.hasformat(cf_bitmap) then
   begin
   a:=low__newbmp24;
   a.assign(clipboard);
   a.pixelformat:=pf24bit;//kep 24bit
   result:=low__rgbtohex(mispixel(a,0,0));
   end;
//.filter
result:=low__case(result,iupperhex);
except;end;
try;freeobj(@a);except;end;
end;
//## ShowError ##
Procedure TForm1.ShowError;
begin
try;MessageDlg(iErrorMessage,MtError,[MbOk],0);except;end;
end;
//## GetColor ##
Function TForm1.GetColor:Integer;
begin
try;Result:=Panel2.Color;except;end;
end;
//## SetHex ##
Procedure TForm1.SetHex(X:String);
begin
try
X:=UpperCase(Copy(X,2,Length(X)));{Remove '#'}
If (comparetext(X,Hex)=0) then exit;
Color:=FromHex(X);
except;end;
end;
//## GetHex ##
Function TForm1.GetHex:String;
begin{Add '#'}
try;Result:=low__case('#'+ToHex(Color),iupperhex);except;end;
end;
//## FromChar ##
Function TForm1.FromChar(X:String):Integer;
begin
try
X:=Copy(X+'F',1,1);
If (X>='0') and (X<='9') then Result:=General.Val(X[1]) else
If (X>='A') and (X<='F') then Result:=Ord(X[1])-55 else
Result:=clWhite;
//end of if
except;end;
end;
//## ToChar ##
Function TForm1.ToChar(X:Integer):Char;
begin
try
Case X of
0..9:Result:=IntToStr(X)[1];
10..16:Result:=Chr(55+X);
else
Result:='F';
end;//end of case
except;end;
end;
//## FromHex ##
Function TForm1.FromHex(X:String):Integer;
Var
   R,G,B:Integer;
begin
try
//check
if (copy(x,1,1)='#') then delete(x,1,1);//14jul2020
//get
X:=UpperCase(X+'FFFFFF');
R:=FromChar(X[1])*16+FromChar(X[2]);
G:=FromChar(X[3])*16+FromChar(X[4]);
B:=FromChar(X[5])*16+FromChar(X[6]);
Result:=RGB(R,G,B);
except;end;
end;
//## ToHex ##
Function TForm1.ToHex(X:Integer):String;
Var
   aa,bb,R,G,B:Integer;
   tmp:tint4;
begin
try
{Error}
Result:='';
If (X<0) then X:=0;
tmp.val:=x;
R:=tmp.r;
G:=tmp.g;
B:=tmp.b;
//Red
aa:=R Div 16;
bb:=R-(aa*16);
Result:=Result+ToChar(aa)+ToChar(bb);
//Green
aa:=G Div 16;
bb:=G-(aa*16);
Result:=Result+ToChar(aa)+ToChar(bb);
//Blue
aa:=B Div 16;
bb:=B-(aa*16);
Result:=Result+ToChar(aa)+ToChar(bb);
except;end;
try;If (Result='') then Result:='FFFFFF';except;end;
end;
//## DoColorStatus ##
Procedure TForm1.DoColorStatus;
Var
   A:String;
   tmp:tint4;
begin
try
{HEX}
A:=Translate('Hex')+' '+Hex;
If (StatusBar1.Panels[0].Text<>A) then StatusBar1.Panels[0].Text:=A;
{RGB}
tmp.val:=color;
A:=Translate('RGB')+' '+IntToStr(tmp.r)+','+IntToStr(tmp.g)+','+IntToStr(tmp.b);
If (StatusBar1.Panels[1].Text<>A) then StatusBar1.Panels[1].Text:=A;
except;end;
end;

procedure TForm1.Test1Click(Sender: TObject);
begin
try;If Not BrowserTest then ShowError;except;end;
end;
//## BrowserTest ##
Function TForm1.BrowserTest:Boolean;
Label
     SkipEnd;
Var
   A:TStringList;
   xaltcol,xback,xtext,xcol,tmp,X:String;
   b:tint4;
   int1:longint;
   //## xautocase ##
   function xautocase(x:string):string;
   begin
   if iupperhex then result:=uppercase(x) else result:=lowercase(x);
   end;
begin
try
{Error}
Result:=False;
iErrorMessage:=gecOutOfMemory;
A:=TStringList.Create;
Status:=Translate('Working')+'...';
Busy:=True;
//setup
itempfile1OK:=not itempfile1OK;
tmp:=aorbstr(itempfile1,itempfile2,itempfile1OK);
{RemoveFile}
iErrorMessage:=gecFileInUse;
if not paths.remfile(tmp) then goto skipend;
{Write NewFile}
xcol:=hex;
iErrorMessage:=gecOutOfDiskSpace;
Case (General.ColBright(Color)>=130) of
True:X:='black';
False:X:='white';
end;//end of case
//.xtext
b.val:=color;
int1:=b.r;
if (b.g>int1) then int1:=b.g;
if (b.b>int1) then int1:=b.b;
case int1 of
0..220:xaltcol:='#eeeeee';
//245..255:xaltcol:='#555555';
else xaltcol:='#999999';
end;
xaltcol:=xautocase(xaltcol);
//was: A.Text:='<html>'+RCode+'<head>'+RCode+'<title>HexColor - '+Translate('Sample HTML Document')+'</title>'+RCode+'</head>'+RCode+'<body topmargin=0 text="'+X+'" bgcolor="'+Hex+'" link="blue" alink="red" vlink="blue">'+RCode+'<br>'+RCode+'<h4>'+Translate('Background Color')+' = '+Hex+'</h4>'+RCode+'</body>'+RCode+'</html>';
a.text:=
'<!DOCTYPE html>'+rcode+
'<html lang="en" xml:lang="en" xmlns="http://www.w3.org/1999/xhtml">'+rcode+
'<head>'+rcode+
'<title>HexColor - Sample HTML Document</title>'+rcode+
'<meta name="generator" content="HexColor v'+programversion+' by BlaizEnterprises.com (c) 1997-'+low__yearstr(2020)+' All Rights Reserved"/>'+rcode+
'</head>'+rcode+
'<body text="black" bgcolor="white" link="blue" alink="red" vlink="blue">'+rcode+
''+rcode+
'<br>'+rcode+
'Examples of your color in use:<br>'+rcode+
'<br>'+rcode+
''+rcode+
''+rcode+
'<div style="display:block;background-color:'+xcol+';border-radius:20px;text-align:center;width:50%;margin-left:auto;margin-right:auto;">'+rcode+
'<br>'+rcode+
'<span style="color:'+xaltcol+';">Your color '+xcol+' as a background color</span><br>'+rcode+
'<br>'+rcode+
'</div>'+rcode+
''+rcode+
'<br>'+rcode+
'<br>'+rcode+
''+rcode+
'<div style="display:block;background-color:'+xaltcol+';border-radius:20px;text-align:center;width:50%;margin-left:auto;margin-right:auto;">'+rcode+
'<br>'+rcode+
'<span style="color:'+xcol+'">Your color '+xcol+' as a text color</span><br>'+rcode+
'<br>'+rcode+
'</div>'+rcode+
''+rcode+
''+rcode+
'<br>'+rcode+
'<br>'+rcode+
''+rcode+
'<div style="display:block;background-color:'+xaltcol+';border-color:'+xcol+';border-size:2px;border-style:solid;border-radius:20px;text-align:center;width:50%;margin-left:auto;margin-right:auto;">'+rcode+
'<br>'+rcode+
'<span style="color:'+xcol+'">Your color '+xcol+' as a border color</span><br>'+rcode+
'<br>'+rcode+
'</div>'+rcode+
''+rcode+
'</body>'+rcode+
'</html>'+rcode+
'';
A.SaveToFile(tmp);
{Run}
Run(tmp,'');
{Successful}
Result:=True;
SkipEnd:
except;end;
try;A.Free;except;end;
try;Busy:=False;except;end;
end;
//## SetOnTop ##
Procedure TForm1.SetOnTop(X:Boolean);
begin
try
Case X of
True:FormStyle:=fsStayOnTop;
False:FormStyle:=fsNormal;
end;//end of case
except;end;
end;
//## GetOnTop ##
Function TForm1.GetOnTop:Boolean;
begin
try;Result:=(FormStyle=fsStayOnTop);except;end;
end;

procedure TForm1.OnTop1Click(Sender: TObject);
begin
try
OnTop:=Not OnTop;
SaveSystemSettings;
except;end;
end;
//## ButtonsEnabled ##
Procedure TForm1.ButtonsEnabled;
begin
try
Sps[hcbcUndo].Enabled:=(Not Busy) and CanUndo;
Sps[hcbcCopy].Enabled:=Not Busy;
Sps[hcbcPaste].Enabled:=CanPasteFromClipboard;
Sps[hcbcInvert].Enabled:=Not Busy;
Sps[hcbcColor].Enabled:=Not Busy;
Sps[hcbcTest].Enabled:=Not Busy;
except;end;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
Var
   X:String;
begin
try
If (Not Visible) or Busy then exit;
Timer1.Enabled:=False;
ButtonsEnabled;
{Check AutoPaste}
if iautopaste and canautopaste then
   begin
   x:=cliphex;
   If (x<>ilastpaste) and (x<>hex) then
      begin
      hex:=x;
      ilastpaste:=x;
      end;
   end;
except;end;
try;timer1.Enabled:=True;except;end;
end;

procedure TForm1.Invert1Click(Sender: TObject);
begin
try;Invert;except;end;
end;
//## Invert ##
Procedure TForm1.Invert;
Var
   R,G,B:Integer;
   tmp:tint4;
begin
try
tmp.val:=Color;
R:=255-tmp.r;
G:=255-tmp.g;
B:=255-tmp.b;
Color:=RGB(R,G,B);
except;end;
end;
//## OnColor ##
Procedure TForm1.OnColor(Sender:TObject;X:Integer);
begin
try;Color:=X;except;end;
end;

procedure TForm1.AutoCopy1Click(Sender: TObject);
begin
try
AutoCopy:=Not AutoCopy;
SaveSystemSettings;
except;end;
end;

procedure TForm1.AutoPaste1Click(Sender: TObject);
begin
try
AutoPaste:=Not AutoPaste;
SaveSystemSettings;
except;end;
end;

procedure TForm1.Settings1Click(Sender: TObject);
begin
try
AutoCopy1.Checked:=AutoCopy;
AutoPaste1.Checked:=AutoPaste;
AutoPasteImages1.enabled:=AutoPaste1.Checked;
AutoPasteImages1.checked:=iautopastebmp;
OnTop1.Checked:=OnTop;
Lowercase1.checked:=not iupperhex;
Uppercase1.checked:=iupperhex;
except;end;
end;
//## SetColor ##
Procedure TForm1.SetColor(X:Integer);
begin
try
If (X<0) then X:=0;
{Color}
Panel2.Color:=X;
{Color Label}
Case (General.ColBright(Color)>=130) of
True:StaticText1.Font.Color:=clBlack;
False:StaticText1.Font.Color:=clWhite;
end;//end of case
{iColorShade}
If (Not iColorShade.MouseDown) and (Not iMouseDown) then
   begin
   {UpdateUndo}
   UpdateUndo;
   {Other}
   iColorShade.Color:=X;
   {AddToHistory}
   iHistoryList.OnClick:=nil;
   AddToHistory(X);
   {AlignHistory}
   AlignHistory(X);
   iHistoryList.OnClick:=_OnHistory;
   {Do AutoCopy}
   If iAutoCopy then CopyToClipboard;
   end;//end of if
{DoColorStatus}
DoColorStatus;
except;end;
end;
//## infofile ##
function tform1.infofile:string;
begin
try;result:=low__platsettings;except;end;
//was: try;result:=bvfolder(bvfSettings)+programname+'.ini';except;end;
end;
//## historyfile ##
function tform1.historyfile:string;
begin
try;result:=bvfolder(bvfSettings)+programname+'-History.txt';except;end;
end;
//## LoadSystemSettings ##
Procedure TForm1.LoadSystemSettings;
Label
     SkipEnd;
Var
   IniFile:String;
   IniFileA:TIniFile;
   IOpen:Boolean;
   B:TStringList;
   X:String;
begin
try
//OLD -> NEW
//.history
//was: oldtonew(winroot+'Blaiz Enterprises\Settings\'+ProgramName+'.HST',historyfile,true);
//.ini
//was: oldtonew(winroot+'Blaiz Enterprises\Settings\'+ProgramName+'.INI',infofile,true);
//PROCESS
IOpen:=False;
{Load Program Settings}
IniFile:=infofile;
If Not FileExists(IniFile) then Goto SkipEnd;
{Read Settings}
IniFileA:=TIniFile.Create(IniFile);
B:=TStringList.Create;
IOpen:=True;
{Settings}
IniFileA.ReadSectionValues('Settings', B);
X:=B.Values['Color'];Hex:=low__udv(X,programhexcolor);
X:=B.Values['AutoCopy'];AutoCopy:=General.NB(X);
X:=B.Values['AutoPaste'];AutoPaste:=General.NB(X);
X:=B.Values['OnTop'];OnTop:=General.NB(X);
X:=low__udv(B.Values['upperhex'],'1');iupperhex:=General.NB(X);
X:=B.Values['autopastebmp'];iautopastebmp:=General.NB(x);
X:=low__udv(B.Values['ShowSplash'],'1');programshowsplash:=General.NB(X);//01jun2020
{Load History}
iHistoryList.Items.LoadFromFile(historyfile);
SkipEnd:
except;end;
try
If IOpen then
   begin
   IniFileA.Free;
   B.Free;
   end;//end of if
except;end;
end;
//## SaveSystemSettings ##
Procedure TForm1.SaveSystemSettings;
Var
   IniFileA:TIniFile;
   e,str1:string;
begin
try
{Save Program Settings}
IniFileA:=TIniFile.Create(infofile);
{Settings}
IniFileA.WriteString('Settings', 'Color', Hex);
IniFileA.WriteString('Settings', 'AutoCopy', General.BN(AutoCopy));
IniFileA.WriteString('Settings', 'AutoPaste', General.BN(AutoPaste));
IniFileA.WriteString('Settings', 'OnTop', General.BN(OnTop));
IniFileA.WriteString('Settings', 'upperhex', General.BN(iupperhex));
IniFileA.WriteString('Settings', 'autopastebmp', General.BN(iautopastebmp));
IniFileA.WriteString('Settings', 'ShowSplash', General.BN(programshowsplash));
{Save History}
str1:=low__case(iHistoryList.Items.text,iupperhex);
low__tofile(historyfile,str1,e);
//was: iHistoryList.Items.SaveToFile(historyfile);
except;end;
try;IniFileA.Free;except;end;
end;

procedure TForm1.CopyasImage1Click(Sender: TObject);
begin
try;If Not CopyAsImageToClipboard then ShowError;except;end;
end;
//## _EnlargeImage ##
Procedure TForm1._EnlargeImage(X:TBitmap);
Var
   A:TBitmap;
begin
try
A:=nil;
{X -> A}
A:=TBitmap.Create;
A.PixelFormat:=X.PixelFormat;
A.Width:=400;
A.Height:=180;
A.Canvas.Draw((A.Width-X.Width) Div 2,28,X);
A.Canvas.Brush.Color:=clBlack;
A.Canvas.FrameRect(Rect(0,0,A.Width,A.Height));
{A -> X}
X.Width:=A.Width;
X.Height:=A.Height;
X.Canvas.Draw(0,0,A);
except;end;
try;A.Free;except;end;
end;
//## _OnResize ##
Procedure TForm1._OnResize(Sender:TObject);
begin
try
If (Sender=iHistoryPanel) then
   begin
   iHistoryList.SetBounds(0,iHistoryLabel.Top+iHistoryLabel.Height,iHistoryPanel.Width,iHistoryList.Height);
   end;//end of if
except;end;
end;
//## _OnHistory ##
Procedure TForm1._OnHistory(Sender:TObject);
begin
try;If (Sender=iHistoryList) then Color:=low__hextorgb(iHistoryList.Items[iHistoryList.ItemIndex],rgb(255,255,255));except;end;
end;
//## AddToHistory ##
Procedure TForm1.AddToHistory(X:Integer);
Var
   Y:String;
   MaxP,P:Integer;
begin
try
{Search}
Y:=low__rgbtohex(X);
MaxP:=iHistoryList.Items.Count-1;
For P:=MaxP downTo 0 Do If (comparetext(iHistoryList.Items[P],Y)=0) then exit;
{Add}
iHistoryList.Items.Add(Y);
except;end;
end;

procedure TForm1.ClearHistory1Click(Sender: TObject);
begin
try
If (MessageDlg(Translate('Clear History?'),MtWarning,[MbYes,MbCancel],0)<>mrYes) then exit;
iHistoryList.Clear;
except;end;
end;
//## AlignHistory ##
procedure TForm1.AlignHistory(X:Integer);
begin
try;iHistoryList.ItemIndex:=FindHistory(X);except;end;
end;
//## FindHistory ##
Function TForm1.FindHistory(X:Integer):Integer;
Var
   Z:String;
   MaxP,P:Integer;
begin
try
{Error}
Result:=-1;
{Search}
Z:=low__rgbtohex(X);
MaxP:=iHistoryList.Items.Count-1;
for p:=0 to maxp do if (comparetext(Z,iHistoryList.Items[p])=0) then
   begin
   Result:=P;
   break;
   end;//p
except;end;
end;
//## _OnDrawItem ##
procedure TForm1._OnDrawItem(Control:TWinControl;Index:Integer;sRect:TRect;State:TOwnerDrawState);
Var
   A:TComboBox;
   B:TRect;
   fY,OrgC,offX,C:Integer;
   Z:String;
   tmp:tint4;
begin
try
A:=iHistoryList;
{Cls}
A.Canvas.FillRect(sRect);
OrgC:=A.Canvas.Brush.Color;
{fY/#}
sRect.Left:=sRect.Left+2;
fY:=((sRect.Bottom-sRect.Top)-A.Canvas.TextHeight('#')) Div 2;
A.Canvas.TextOut(sRect.Left,sRect.Top+fY,IntToStr(Index+1)+'.');
sRect.Left:=sRect.Left+A.Canvas.TextWidth('99999');
{Color}
C:=low__hextorgb(A.Items[Index],rgb(255,255,255));
sRect.Left:=sRect.Left+2;
//Frame
A.Canvas.Brush.Color:=clBlack;
B:=Rect(sRect.Left,sRect.Top+2,sRect.Left+32,sRect.Bottom-2);
A.Canvas.FrameRect(B);
//Core
B.Left:=B.Left+1;
B.Right:=B.Right-1;
B.Top:=B.Top+1;
B.Bottom:=B.Bottom-1;
A.Canvas.Brush.Color:=C;
A.Canvas.FillRect(B);
sRect.Left:=sRect.Left+(B.Right-B.Left)+10;
{OrgC}
A.Canvas.Brush.Color:=OrgC;
{Hex}
Z:=low__case('#'+ToHex(C),iupperhex);//09jun2020
A.Canvas.TextOut(sRect.Left,sRect.Top+fY,Z);
sRect.Left:=sRect.Left+A.Canvas.TextWidth('#FFFFFFFF');
{RGB}
tmp.val:=c;
Z:=IntToStr(tmp.r)+','+IntToStr(tmp.g)+','+IntToStr(tmp.b);
A.Canvas.TextOut(sRect.Left,sRect.Top+fY,Z);
except;end;
end;
//## UpdateUndo ##
Procedure TForm1.UpdateUndo;
begin
try
iUndoColor:=iColorShade.Color;
iCanUndo:=True;
except;end;
end;
//## Undo ##
Procedure TForm1.Undo;
Var
   A:Integer;
begin
try
If iUndoBusy then exit;
iUndoBusy:=True;
//#1
A:=Color;
//#2
Color:=iUndoColor;
iLastPaste:=Hex;
//#3
iUndoColor:=A;
except;end;
try;iUndoBusy:=False;except;end;
end;

procedure TForm1.Undo1Click(Sender: TObject);
begin
try;Undo;except;end;
end;

procedure TForm1.Edit1Click(Sender: TObject);
begin
try
Undo1.Enabled:=CanUndo;
edithistory1.enabled:=fileexists(historyfile);
except;end;
end;


procedure TForm1.Help2Click(Sender: TObject);
begin
try;low__plat('showhelp','',false);except;end;
end;

procedure TForm1.VisitBlaizEnterprisescom1Click(Sender: TObject);
begin
try;low__plat('portal','',true);except;end;
end;

procedure TForm1.Startbuttonlink1Click(Sender: TObject);
begin
try;low__plat('startmenu.toggle','',true);except;end;
end;

procedure TForm1.Desktoplink1Click(Sender: TObject);
begin
try;low__plat('desktop.toggle','',true);except;end;
end;

procedure TForm1.ShowSplashonStart1Click(Sender: TObject);
begin
try
programshowsplash:=not programshowsplash;
savesystemsettings;
except;end;
end;

procedure TForm1.ShowFolder1Click(Sender: TObject);
begin
try;low__plat('showroot','',false);except;end;
end;

procedure TForm1.File1Click(Sender: TObject);
begin
try
StartButtonlink1.checked:=nb(low__plat('startmenu.exists','',false));
Desktoplink1.checked:=nb(low__plat('desktop.exists','',false));
ShowSplashonStart1.checked:=programshowsplash;
except;end;
end;

procedure TForm1.Uppercase1Click(Sender: TObject);
begin
try
if (not iupperhex) then
   begin
   iupperhex:=true;
   if iautocopy then color:=color;
   SaveSystemSettings;
   end;
except;end;
end;

procedure TForm1.Lowercase1Click(Sender: TObject);
begin
try
if iupperhex then
   begin
   iupperhex:=false;
   if iautocopy then color:=color;
   SaveSystemSettings;
   end;
except;end;
end;

procedure TForm1.AutoPasteImages1Click(Sender: TObject);
begin
try
iautopastebmp:=not iautopastebmp;
SaveSystemSettings;
except;end;
end;

procedure TForm1.EditHistory1Click(Sender: TObject);
begin
try
savesystemsettings;
run(historyfile,'');
except;end;
end;

procedure TForm1.ReloadHistory1Click(Sender: TObject);
var
   int1:longint;
   str1,e:string;
begin
try
if xquery(translate('Reload history?')) and low__fromfile(historyfile,str1,e) then
   begin
   int1:=color;
   ihistorylist.items.text:=str1;
   ihistorylist.itemindex:=findhistory(int1);
   end;
except;end;
end;

end.
