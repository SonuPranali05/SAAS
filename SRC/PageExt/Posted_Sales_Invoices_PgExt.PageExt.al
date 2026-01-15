pageextension 50112 Posted_Sales_Invoices_PgExt extends "Posted Sales Invoices"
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
