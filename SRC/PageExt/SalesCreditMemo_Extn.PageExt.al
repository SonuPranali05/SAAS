pageextension 99909 SalesCreditMemo_Extn extends "Sales Credit Memo"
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
            Field("Invoice Type"; Rec."Invoice Type")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        modify("Reason Code")
        {
            Visible = true;
        }
    }
}
