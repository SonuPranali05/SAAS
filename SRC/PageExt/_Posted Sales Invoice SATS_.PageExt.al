pageextension 50022 "Posted Sales Invoice SATS" extends "Posted Sales Invoice"
{
    layout
    {
        addafter(Closed)
        {
            field("Customer Contact No."; Rec."Customer Contact No.")
            {
                ApplicationArea = All;
                Caption = 'Customer Contact No.';
                ToolTip = 'Specifies the value of the customer contact number in case of cash customer';
            }
            field("Invoice No. (Cosys)"; Rec."Invoice No. (Cosys)")
            {
                ApplicationArea = All;
                Caption = 'Invoice No. (Cosys)';
            //ToolTip = 'Specifies the value of the customer contact number in case of cash customer';
            }
            field("Payment Reference No."; Rec."Payment Reference No.")
            {
                ApplicationArea = All;
                Caption = 'Payment Reference No.';
            //ToolTip = 'Specifies the value of the customer contact number in case of cash customer';
            }
            //GITL_PG_09122024++
            field("Total Pieces"; Rec."Total Pieces")
            {
                ApplicationArea = All;
            }
            field("Consignee Name"; Rec."Consignee Name")
            {
                ApplicationArea = All;
            }
            field("Agent Name"; Rec."Agent Name")
            {
                ApplicationArea = All;
            }
            field("Delivered Pieces"; Rec."Delivered Pieces")
            {
                ApplicationArea = All;
            }
            field("Customs Doc Ref Number"; Rec."Customs Doc Ref Number")
            {
                ApplicationArea = All;
            }
        //GITL_PG_09122024--
        //GITL_PG_25122024++
        // field("Tax Invoice"; Rec."Tax Invoice")
        // {
        //     ApplicationArea = All;
        // }
        //GITL_PG_25122024--
        }
    }
}
