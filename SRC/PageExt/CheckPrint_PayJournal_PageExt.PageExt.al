pageextension 50107 CheckPrint_PayJournal_PageExt extends "Payment Journal"
{
    actions
    {
        modify(PrintCheck)
        {
            Visible = false;
        }
        addbefore("Void Check")
        {
            action(JVReport)
            {
                ApplicationArea = All;
                Caption = 'PrintCheck';
                Image = Report;
                ToolTip = 'Check Printing Report';

                trigger OnAction()
                var
                    RecGenJournalLine: Record "Gen. Journal Line";
                begin
                    RecGenJournalLine:=Rec;
                    RecGenJournalLine.SetRecFilter;
                    REPORT.RunModal(REPORT::GeneralJournal_CheckPrinting, true, false, RecGenJournalLine);
                end;
            }
        }
    }
}
