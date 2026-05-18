program ChetCli;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  Chet.SourceWriter in 'Classes\Chet.SourceWriter.pas',
  Chet.Project in 'Classes\Chet.Project.pas',
  Chet.Postprocessor in 'Classes\Chet.Postprocessor.pas',
  Chet.HeaderTranslator in 'Classes\Chet.HeaderTranslator.pas',
  Chet.CommentWriter in 'Classes\Chet.CommentWriter.pas',
  Neslib.Clang.Api in 'Externals\NesLib.Clang\Neslib.Clang.Api.pas',
  Neslib.Clang in 'Externals\NesLib.Clang\Neslib.Clang.pas',
  ScriptStringList in 'Externals\ScriptStringList.pas';

begin
  try
    { TODO -oUser -cConsole Main : Insert code here }
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
