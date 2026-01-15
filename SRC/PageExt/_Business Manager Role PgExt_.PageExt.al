pageextension 50113 "Business Manager Role PgExt" extends "Business Manager Role Center"
{
    actions
    {
        addafter("Chart of Accounts")
        {
            action(TrialBal)
            {
                ApplicationArea = All;
                Caption = 'Trial Balance Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report "Trail Balance Report";
            }
            action(AV)
            {
                ApplicationArea = All;
                Caption = 'Aged Account Vendor Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report "Aged Account Vendor";
            }
            action(AC)
            {
                ApplicationArea = All;
                Caption = 'Aged Account Customer Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report AgedAccountCustomerr;
            }
            action(CSOA)
            {
                ApplicationArea = All;
                Caption = 'Customer SOA Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report CustomerSOA;
            }
            action(FA)
            {
                ApplicationArea = All;
                Caption = 'Fixed Asset Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report FAREport;
            }
        }
    }
}
