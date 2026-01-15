pageextension 99904 SalesOrder_Extn extends "Sales Order"
{
    layout
    {
        addafter(Status)
        {
            field(billingreferenceno; Rec.billingreferenceno)
            {
                ApplicationArea = all;
            }
            field("Invoice Note"; Rec."Invoice Note")
            {
                ApplicationArea = All;
            }
            field("Invoice Type"; Rec."Invoice Type")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}
