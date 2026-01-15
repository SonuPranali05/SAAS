pageextension 99911 PostedSalesCrMemoSubform_Extn extends "Posted Sales Cr. Memo Subform"
{
    layout
    {
        // Add changes to page layout here
        addafter("Line Discount %")
        {
            field("Allow Line Disc."; Rec."Allow Line Disc.")
            {
                ApplicationArea = all;
            }
        }
    }
    var myInt: Integer;
}
