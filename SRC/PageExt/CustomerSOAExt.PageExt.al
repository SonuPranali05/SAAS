pageextension 50101 CustomerSOAExt extends "Customer Ledger Entries"
{
    actions
    {
        addafter("F&unctions")
        {
            action(CustomerSOA)
            {
                ApplicationArea = All;
                Caption = 'CusatomerSOA Report';
                Image = Report;
                ToolTip = 'CusatomerSOA Report';

                trigger OnAction()
                var
                    RecCustLedgEntry: Record "Cust. Ledger Entry";
                begin
                    //RecGLEntry := Rec;
                    //RecGLEntry.SetRecFilter;
                    REPORT.RunModal(REPORT::"CustomerSOA");
                end;
            }
        }
    }
}
