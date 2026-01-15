
codeunit 52006 SingleInstanceCU
{
  
    SingleInstance = true;

    var
        Counter: Integer;

    procedure IncrementCounter()
    begin
        Counter := Counter + 1;
        Message('Single Instance CU Counter = %1', Counter);
    end;
}
    

