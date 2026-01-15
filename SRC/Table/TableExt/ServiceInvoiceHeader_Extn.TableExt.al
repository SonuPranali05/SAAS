tableextension 99909 ServiceInvoiceHeader_Extn extends "Service Invoice Header"
{
    fields
    {
        // field(99901; "QR Code"; Blob)//Commented_22012025
        // {
        //     Subtype = Bitmap;
        // }
        field(99902; "ZATCA Processed"; Boolean)
        {
        }
        field(99903; "QR Code Generation Date Time"; DateTime)
        {
        }
        field(99904; ID; Guid)
        {
        }
        field(99905; "Invoice Note"; Text[250])
        {
        }
    }
}
