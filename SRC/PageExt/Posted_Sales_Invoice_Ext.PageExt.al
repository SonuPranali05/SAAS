pageextension 50102 Posted_Sales_Invoice_Ext extends "Posted Sales invoice"
{
    actions
    {
        modify(Print)
        {
            Visible = false;
        }
        addafter(Print)
        {
            action(PSIReport)
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Report;
                ToolTip = 'Posted Sales Invoice Report';

                trigger OnAction()
                var
                    RecSalesInvHeaderHeader: Record "Sales Invoice Header";
                begin
                    RecSalesInvHeaderHeader:=Rec;
                    RecSalesInvHeaderHeader.SetRecFilter;
                    REPORT.RunModal(REPORT::Tax_Commercial_Invoice_Report, true, false, RecSalesInvHeaderHeader);
                end;
            }
        }
    }
}
