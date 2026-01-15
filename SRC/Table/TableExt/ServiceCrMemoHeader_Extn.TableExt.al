tableextension 99910 ServiceCrMemoHeader_Extn extends "Service Cr.Memo Header"
{
    fields
    {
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
        field(99904; ID; Guid)
        {
        }
        field(99905; "Invoice Note"; Text[250])
        {
        }
        field(99907; "Invoice Type";Enum "ZATCA Invoice Type")
        {
        }
    }
    trigger OnInsert()
    var
        myInt: Integer;
    begin
        ID:=CreateGuid();
    end;
}
