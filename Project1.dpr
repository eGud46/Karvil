program Project1;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;
var
  InputPriceWithNDS : Extended;
  ProcNDS           : Integer;
  CorrWithNDS       : Double;
  CorrWithoutNDS    : Double;
  sInput            : string;
  TailWithoutNDS    : Extended;
  TailWithNDS       : Extended;
  
begin
  try
    { TODO -oUser -cConsole Main : Insert code here }
    //-----------------
    // Input PriceWithNDS
    //-----------------
    repeat
    Write('Введите рекомендованную цену с НДС (до 20 зн. после запятой): ');
    Readln(sInput);
    if not TryStrToFloat(sInput, InputPriceWithNDS) then
    begin
      Writeln('  Ошибка: введите числовое значение.');
      InputPriceWithNDS := -1;
    end
    else if InputPriceWithNDS < 0 then
      Writeln('  Ошибка: цена должна быть >= 0.');
  until InputPriceWithNDS >= 0;

    //------------------
    // Input ProcNDS
    //------------------
    repeat
    Write('Введите процент НДС (0..99): ');
    Readln(sInput);
    if not TryStrToInt(sInput, ProcNDS) then
    begin
      Writeln('  Ошибка: введите целое число.');
      ProcNDS := -1;
    end
    else if (ProcNDS < 0) or (ProcNDS > 99) then
    begin
      Writeln('  Ошибка: процент НДС должен быть от 0 до 99.');
      ProcNDS := -1;
    end;
  until ProcNDS >= 0;

  //--------------------
  // Maths
  //--------------------
  CorrWithoutNDS := InputPriceWithNDS / (1 + (ProcNDS / 100));
  TailWithoutNDS := CorrWithoutNDS * 100 - Trunc(CorrWithoutNDS * 100);

  if (TailWithoutNDS >= 0.5) then
      CorrWithoutNDS := (Trunc(CorrWithoutNDS * 100) + 1) / 100
  else
      CorrWithoutNDS := Trunc(CorrWithoutNDS * 100) / 100;

  CorrWithNDS := CorrWithoutNDS * (1 + (ProcNDS / 100));
  TailWithNDS := CorrWithNDS * 100 - Trunc(CorrWithNDS * 100);

  if (TailWithNDS >= 0.5) then
      CorrWithNDS := (Trunc(CorrWithNDS * 100) + 1) / 100
  else
      CorrWithNDS := Trunc(CorrWithNDS * 100) / 100;

  //--------------------
  // Output
  //--------------------
  Writeln(Format('CorrectedPriceWithNDS       : %.3f', [CorrWithNDS]));
  Writeln(Format('CorrectedPriceWithoutNDS    : %.3f', [CorrWithoutNDS]));
  Writeln;
  Write('Нажмите Enter для выхода...');
  Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
