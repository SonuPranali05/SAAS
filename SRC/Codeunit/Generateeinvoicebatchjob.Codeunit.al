codeunit 99906 Generateeinvoicebatchjob
{
    Permissions = TableData 112=rimd,
        TableData 114=rimd,
        TableData 5992=rimd,
        TableData 5994=rimd,
        TableData 1235=rimd;

    trigger OnRun()
    var
        einvoicegeneratesubjob: codeunit Generateeinvoicebatchsubjob;
    begin
        clear(einvoicegeneratesubjob);
        if einvoicegeneratesubjob.Run()then;
    end;
    var myInt: Integer;
}
