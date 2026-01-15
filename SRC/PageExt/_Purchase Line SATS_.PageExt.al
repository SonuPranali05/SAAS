pageextension 50020 "Purchase Line SATS" extends "Purchase Order Subform"
{
    layout
    {
        addafter(Quantity)
        {
            field("Quantity Enable"; Rec."Quantity Enable")
            {
                ApplicationArea = All;
                Caption = 'Quantity Enable';
                ToolTip = 'Specifies the quantity to show in PO';
            }
        }
    }
}
