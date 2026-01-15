pageextension 99905 SalesOrderSubform_Extn extends "Sales Order Subform"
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
