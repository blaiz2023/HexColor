unit hxc6;
//##############################################################################
//## Name: TColorShade
//## Type: TComponent
//## Description: Horizontal Color Shaded Bar
//## Version: 1.00.031
//## Date: 15/07/2002
//## Lines: 225
//## Language Enabled (language not required}
//## Copyright (c) 1997-2002 Blaiz Enterprises
//##############################################################################

interface

uses
  Windows, Classes, Graphics, Controls, Forms, hxc2;

{TOnColorEvent}
Type TOnColorEvent=Procedure(Sender:TObject;Color:Integer) of Object;

{TColorShade}
Type
    TColorShade=Class(TComponent)
    Private
     iLastX:Integer;
     iMouseDown:Boolean;
     iForm:TForm;
     iScreen:TBitmap;
     iColor:Integer;
     FOnColor:TOnColorEvent;
     Procedure OnRefresh(Sender:TObject);
     Procedure OnPaint(Sender:TObject);
     Procedure SetColor(X:Integer);
     Function NewCol(X,P:Integer):Integer;
     procedure OnMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
     procedure OnMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
     procedure OnMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
     procedure DoColor(X:Integer);
    Public
     {Create}
     Constructor Create;
     {Form}
     Property Form:TForm Read iForm;
     {Properties}
     Property Color:Integer Read iColor Write SetColor;
     Property OnColor:TOnColorEvent Read FOnColor Write FOnColor;
     Property MouseDown:Boolean Read iMouseDown;
     Procedure Refresh;
     {Free}
     Procedure Disassociate;
     Procedure Free;
    end;

implementation

//## Create ##
Constructor TColorShade.Create;
begin
{iForm}
iForm:=TForm.Create(nil);
iForm.Parent:=nil;
iForm.Width:=100;
iForm.Height:=10;
iForm.BorderIcons:=[];
iForm.BorderStyle:=bsNone;
iForm.VertScrollBar.Visible:=False;
iForm.HorzScrollBar.Visible:=False;
{iScreen}
iScreen:=TBitmap.Create;
iScreen.Width:=201;
iScreen.Height:=1;
{Events}
iForm.OnPaint:=OnPaint;
iForm.OnResize:=OnRefresh;
iForm.OnMouseDown:=OnMouseDown;
iForm.OnMouseMove:=OnMouseMove;
iForm.OnMouseUp:=OnMouseUp;
{Update Control}
iMouseDown:=False;
iColor:=clWhite;
Refresh;
end;
//## OnPaint ##
Procedure TColorShade.OnPaint(Sender:TObject);
begin
try;iForm.Canvas.StretchDraw(Rect(0,0,iForm.ClientWidth,iForm.ClientHeight),iScreen);except;end;
end;
//## OnRefresh ##
Procedure TColorShade.OnRefresh(Sender:TObject);
begin
try;Refresh;except;end;
end;
//## Refresh ##
Procedure TColorShade.Refresh;
Const
     Middle=2;
Var
   P2,P:Integer;
begin
try
{Left}
P2:=255;{%}
For P:=(100-Middle) downTo 0 Do
begin
P2:=P2-1;
iScreen.Canvas.Pixels[P,0]:=NewCol(iColor,P2);
end;//end of loop
{Middle}
For P:=(101-Middle) to (101+Middle) Do iScreen.Canvas.Pixels[P,0]:=iColor;
{Right}
P2:=255;{%}
For P:=(102+Middle) to 201 Do
begin
P2:=P2+1;
iScreen.Canvas.Pixels[P,0]:=NewCol(iColor,P2);
end;//end of loop
{Repaint}
OnPaint(Self);
except;end;
end;
//## SetColor ##
Procedure TColorShade.SetColor(X:Integer);
begin
try
If (iColor=X) then exit;
iColor:=X;
{Update Control}
Refresh;
except;end;
end;
//## NewCol ##
Function TColorShade.NewCol(X,P:Integer):Integer;
Var
   R,G,B:Integer;
   tmp:tint4;
begin
try
tmp.val:=x;
R:=tmp.r;
G:=tmp.g;
B:=tmp.b;
If (P>255) and (R=0) and (G=0) and (B=0) then
   begin
   P:=P-255;
   R:=255;
   G:=255;
   B:=255;
   end;//end of if
R:=FrcRange(R*P Div 255,0,255);
G:=FrcRange(G*P Div 255,0,255);
B:=FrcRange(B*P Div 255,0,255);
Result:=RGB(R,G,B);
except;end;
end;
//## OnMouseDown ##
procedure TColorShade.OnMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
try
iMouseDown:=True;
iLastX:=X;
DoColor(X);
except;end;
end;
//## OnMouseMove ##
procedure TColorShade.OnMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
try
If iMouseDown then
   begin
   If (X>=0) and (X<=iForm.ClientWidth) and (Y>=0) and (Y<=iForm.ClientHeight) then
      begin
      iLastX:=X;
      DoColor(X);
      end;//end of if
   end;//end of if
except;end;
end;
//## OnMouseUp ##
procedure TColorShade.OnMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
try
iMouseDown:=False;
DoColor(iLastX);
except;end;
end;
//## DoColor ##
procedure TColorShade.DoColor(X:Integer);
Var
   C:Integer;
begin
try
If Assigned(FOnColor) then
   begin
   X:=(X*iScreen.Width) Div iForm.ClientWidth;
   C:=iScreen.Canvas.Pixels[X,0];
   FOnColor(Self,C);
   end;//end of if
except;end;
end;
//## Disassociate ##
Procedure TColorShade.Disassociate;
begin
try
{iForm}
iForm.Visible:=False;
iForm.Parent:=nil;
except;end;
end;
//## Free ##
Procedure TColorShade.Free;
begin
try
if (Self<>nil) then
   begin
   {Disassociate}
   Disassociate;
   {iForm}
   iForm.Free;
   {iScreen}
   iScreen.Free;
   {Self}
   Self.Destroy;
   end;//end of if
except;end;
end;

end.
