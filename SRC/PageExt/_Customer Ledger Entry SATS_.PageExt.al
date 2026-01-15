pageextension 50023 "Customer Ledger Entry SATS" extends "Customer Ledger Entries"
{
    layout
    {
        addafter("Customer No.")
        {
            field("Customer Contact No."; Rec."Customer Contact No.")
            {
                ApplicationArea = All;
                Caption = 'Customer Contact No.';
                ToolTip = 'Specifies the value of the customer contact number in case of cash customer';
            }
        }
    }
}
