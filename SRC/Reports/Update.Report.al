report 99903 Update
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;
    Caption = 'Update';

    dataset
    {
        dataitem("ZATCA eInvoice Log Entry"; "ZATCA eInvoice Log Entry")
        {
            DataItemTableView = SORTING("Entry No.");

            trigger OnAfterGetRecord()
            begin
                SH.Reset;
                SH.SETRANGE("No.", "Document No.");
                IF SH.FINDFIRST then begin
                    "ZATCA eInvoice Log Entry"."Transaction Type":=SH."Invoice Type";
                    "ZATCA eInvoice Log Entry".Modify();
                end;
                CR.Reset;
                CR.SETRANGE("No.", "Document No.");
                IF CR.FINDFIRST then begin
                    "ZATCA eInvoice Log Entry"."Transaction Type":=CR."Invoice Type";
                    "ZATCA eInvoice Log Entry".Modify();
                end;
            end;
        }
    }
    var SH: Record "Sales Invoice Header";
    CR: Record "Sales Cr.Memo Header";
}
