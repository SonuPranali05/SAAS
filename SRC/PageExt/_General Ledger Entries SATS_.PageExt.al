pageextension 50019 "General Ledger Entries SATS" extends "General Ledger Entries"
{
    actions
    {
        addafter("Value Entries")
        {
            action("Print Voucher")
            {
                ApplicationArea = All;
                Image = Report;
                Caption = 'SATS Posted Voucher';
                ToolTip = 'View Posted Vocher report with details.';

                //RunObject = report "Posted Vouchers";
                //RunPageLink="Entry No." = field("Entry No.");
                trigger OnAction()
                var
                    SATSPostedVoucher: Report "Posted Vouchers";
                    GLEntries: Record "G/L Entry";
                begin
                    GLEntries.Reset();
                    GLEntries.SetRange("Document No.", Rec."Document No.");
                    GLEntries.FindFirst();
                    SATSPostedVoucher.SetTableView(GLEntries);
                    SATSPostedVoucher.Run();
                end;
            }
        }
    }
}
