pageextension 50103 "Posted_Purchase_Credit Memo_Ex" extends "Posted Purchase Credit Memo"
{
    actions
    {
        modify("&Print")
        {
            Visible = false;
        }
        addafter("&Print")
        {
            action(PSIReport)
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Report;
                ToolTip = 'Posted Purchase Credit Memo Report';

                trigger OnAction()
                var
                    RecPurchCreditMemoHeader: Record "Purch. Cr. Memo Hdr.";
                begin
                    RecPurchCreditMemoHeader:=Rec;
                    RecPurchCreditMemoHeader.SetRecFilter;
                    REPORT.RunModal(REPORT::Purchase_Credit_Memo_Ext, true, false, RecPurchCreditMemoHeader);
                end;
            }
        }
    }
}
