unit FunctionsUtils;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils;

function ListarArquivos(const Pasta: string): TStringList;

implementation

function ListarArquivos(const Pasta: string): TStringList;
var
  SR: TSearchRec;
begin
  Result := TStringList.Create;

  if FindFirst(IncludeTrailingPathDelimiter(Pasta) + '*',
    faAnyFile, SR) = 0 then
  begin
    try
      repeat
        if (SR.Attr and faDirectory) = 0 then
          Result.Add(
            IncludeTrailingPathDelimiter(Pasta) + SR.Name
          );

      until FindNext(SR) <> 0;

    finally
      FindClose(SR);
    end;
  end;
end;

end.
