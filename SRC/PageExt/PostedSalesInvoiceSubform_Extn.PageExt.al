pageextension 99908 PostedSalesInvoiceSubform_Extn extends "Posted Sales Invoice Subform"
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
