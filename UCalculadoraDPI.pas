unit UCalculadoraDPI;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TFCalculadoraDPI = class(TForm)
    LbTitulo: TLabel;
    Bevel1: TBevel;
    LbEscala: TLabel;
    EdEscala: TEdit;
    BtCalcular: TButton;
    Bevel2: TBevel;
    LbResultado: TLabel;
    LbFormula: TLabel;
    procedure BtCalcularClick(Sender: TObject);
    procedure EdEscalaKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
  private
    procedure Calcular;
  public
  end;

var
  FCalculadoraDPI: TFCalculadoraDPI;

implementation

{$R *.dfm}

procedure TFCalculadoraDPI.FormCreate(Sender: TObject);
begin
  EdEscala.Text       := '150';
  LbResultado.Caption := '--- DPI';
  LbFormula.Caption   := '';
  Calcular;
end;

procedure TFCalculadoraDPI.BtCalcularClick(Sender: TObject);
begin
  Calcular;
end;

procedure TFCalculadoraDPI.EdEscalaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    begin
      Calcular;
      Key := #0;
    end;

  if not (Key in ['0'..'9', #8]) then
    Key := #0;
end;

procedure TFCalculadoraDPI.Calcular;
var
  Escala, DPI : Integer;
  Factor : Double;
begin
  Escala := StrToIntDef(EdEscala.Text, 0);

  if (Escala <= 0) or (Escala > 500) then
    begin
      MessageBox(Handle, 'Ingrese un valor de escala entre 1 y 500.',
                 'Valor inválido', MB_OK or MB_ICONWARNING);
      EdEscala.SelectAll;
      EdEscala.SetFocus;
      Exit;
    end;

  Factor := Escala / 100;
  DPI    := Round(96 * Factor);

  LbResultado.Caption := IntToStr(DPI) + ' DPI';
  LbFormula.Caption   := '96 '#215' ' + FloatToStrF(Factor, ffFixed, 4, 2)
                          + ' = ' + IntToStr(DPI);
end;

end.
