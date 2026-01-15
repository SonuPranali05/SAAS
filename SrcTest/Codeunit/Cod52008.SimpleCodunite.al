namespace SAAS.SAAS;

codeunit 52008 SimpleCodeunit
{
    //SingleInstance = true;
    trigger OnRun()
    begin


    end;

    procedure SetName(NewName: Text[30])
    var
    // NewName: Text[30];
    begin
        GlobalVarName := NewName;
    end;

    procedure GetName(): Text[30]
    begin
        exit(GlobalVarName);
    end;


    var
        GlobalVarName: Text[30];
}
