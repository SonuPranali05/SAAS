pageextension 50108 SalesCreditMemoExt extends "Posted Sales Credit Memo"
{
    actions
    {
        modify(Print)
        {
            Visible = false;
        }
        addafter(IncomingDocument)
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
