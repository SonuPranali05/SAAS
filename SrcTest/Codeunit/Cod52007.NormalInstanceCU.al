

codeunit 52007 "NormalInstance CU"
{
   
    //SingleInstance = true;

    var
        Counter: Integer;

    procedure IncrementCounter()
    begin
        Counter := Counter + 1;
        Message('Normal Instance CU Counter = %1', Counter);
    end;
}
    

