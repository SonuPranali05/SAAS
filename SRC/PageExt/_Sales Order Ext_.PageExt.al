pageextension 50021 "Sales Order Ext" extends "Sales Invoice"
{
    layout
    {
        addafter("No.")
        {
            // field("Cash Customer"; Rec."Cash Customer")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Cash Customer';
            //     ToolTip = 'Specifies the value of the cash customer';
            // }//Commented_PG26122024_2024
            field("Customer Contact No."; Rec."Customer Contact No.")
            {
                ApplicationArea = All;
                Caption = 'Cash Customer Contact Number';
            }
        //GITL_PG_25122024++
        // field("Tax Invoice"; Rec."Tax Invoice")
        // {
        //     ApplicationArea = All;
        //     Caption = 'Tax Invoice';
        // }
        //GITL_PG_25122024--
        }
    }
}
