tableextension 99906 SalesInoiceHeader_Extn extends "Sales Invoice Header"
{
    fields
    {
        field(99900; billingreferenceno; Code[20])
        {
        }
        field(99901; "ZATCA QR Code"; Blob)
        {
            Subtype = Bitmap;
        }
        field(99902; "ZATCA Processed"; Boolean)
        {
        }
        field(99903; "QR Code Generation Date Time"; DateTime)
        {
        }
        field(99904; "Unique Invoice ID"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(99905; "Invoice Note"; Text[250])
        {
        }
        field(99906; "ZATCA QR Code Text"; Text[750])
        {
        }
        field(99907; "Invoice Type";Enum "ZATCA Invoice Type")
        {
        }
        field(99908; "PDFA3 embeddedxml filename"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(99909; "PDFA3 embeddedxml"; blob)
        {
            DataClassification = ToBeClassified;
        }
        field(99910; EInvoicetobeGenerated; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    trigger OnInsert()
    var
        myInt: Integer;
    begin
        "Unique Invoice ID":=CreateGuid();
    end;
}
