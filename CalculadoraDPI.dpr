program CalculadoraDPI;

uses
  Vcl.Forms,
  UCalculadoraDPI in 'UCalculadoraDPI.pas' {FCalculadoraDPI};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFCalculadoraDPI, FCalculadoraDPI);
  Application.Run;
end.
