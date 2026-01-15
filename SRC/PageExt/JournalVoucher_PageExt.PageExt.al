pageextension 50106 JournalVoucher_PageExt extends "General Ledger Entries"
{
    actions
    {
        addafter(DocsWithoutIC)
        {
            action(JVReport)
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Report;
                ToolTip = 'Journal Voucher Report';

                trigger OnAction()
                var
                    RecGLEntry: Record "G/L Entry";
                begin
                    //RecGLEntry := Rec;
                    //RecGLEntry.SetRecFilter;
                    RecGLEntry.SetRange(RecGLEntry."Document No.", Rec."Document No.");
                    If RecGLEntry.FindFirst()then REPORT.RunModal(REPORT::"Journal Voucher", true, false, RecGLEntry);
                end;
            }
        }
    }
}
