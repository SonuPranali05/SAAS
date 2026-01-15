
codeunit 52009 SimpleCodeunitCall
{
    trigger OnRun()
    begin
        Cu1.SetName('Birmingham');
        MESSAGE('First Call First: %1 - Second: %2', Cu1.GetName, Cu2.GetName);
        Cu2 := Cu1;
        MESSAGE('Second Call First: %1 - Second: %2', Cu1.GetName, Cu2.GetName);

    end;

    var
        Cu1: Codeunit SimpleCodeunit;
        Cu2: Codeunit SimpleCodeunit;
}
