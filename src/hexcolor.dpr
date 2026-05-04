program HexColor;

uses
  Forms,
  hxc1 in 'hxc1.pas' {Form1},
  hxc2 in 'hxc2.pas',
  hxc3 in 'hxc3.pas',
  hxc4 in 'hxc4.pas',
  hxc6 in 'hxc6.pas',
  retro in 'retro.pas',
  hxc8 in 'hxc8.pas';

//{$R *.RES}
//include multi-format icon - Delphi 3 can't compile an icon of 256x256 @ 32 bit -> resource error/out of memory error - 19nov2024
{$R hexcolor-256.res}

//include version information
{$R ver.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
