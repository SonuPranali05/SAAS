pageextension 50110 PurchaseOrderList_PageExt extends "Purchase Order List"
{
    actions
    {
        addafter(Print)
        {
            action(PurchaseReport)
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Report;
                ToolTip = 'Purchase Order Report';

                trigger OnAction()
                var
                    RecPurchaseHeader: Record "Purchase Header";
                begin
                    RecPurchaseHeader:=Rec;
                    RecPurchaseHeader.SetRecFilter;
                    REPORT.RunModal(REPORT::Purchase_Order_Report, true, false, RecPurchaseHeader);
                end;
            }
        }
        modify(Print)
        {
            Visible = false;
        }
    }
}
