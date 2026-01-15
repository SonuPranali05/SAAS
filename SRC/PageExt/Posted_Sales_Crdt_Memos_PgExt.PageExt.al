pageextension 50111 Posted_Sales_Crdt_Memos_PgExt extends "Posted Sales Credit Memos"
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
                ToolTip = 'Sales Credit Memo Report';

                trigger OnAction()
                var
                    RecSalesCrNo: Record "Sales Cr.Memo Header";
                begin
                    RecSalesCrNo:=Rec;
                    RecSalesCrNo.SetRecFilter;
                    REPORT.RunModal(REPORT::Sales_Credit_Memo, true, false, RecSalesCrNo);
                end;
            }
        }
    }
}
