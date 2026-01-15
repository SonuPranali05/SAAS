pageextension 50105 PaymentVoucherExt extends "Vendor Ledger Entries"
{
    actions
    {
        addafter(AppliedEntries)
        {
            action(PSIReport)
            {
                ApplicationArea = All;
                Caption = 'Payment Voucher Report';
                Image = Report;
                ToolTip = 'Payment Voucher Report';

                trigger OnAction()
                var
                    RecPaymentVou: Record "Vendor Ledger Entry";
                begin
                    //RecPaymentVou := Rec;
                    //RecPaymentVou.SetRecFilter;
                    RecPaymentVou.SetRange("Posting Date", Rec."Posting Date");
                    RecPaymentVou.SetRange("External Document No.", Rec."External Document No.");
                    RecPaymentVou.SetRange("Vendor No.", Rec."Vendor No.");
                    RecPaymentVou.Setrange("Document No.", rec."Document No.");
                    If RecPaymentVou.FindFirst()then REPORT.RunModal(REPORT::Payment_Voucher, true, false, RecPaymentVou)end;
            }
        }
    }
}
