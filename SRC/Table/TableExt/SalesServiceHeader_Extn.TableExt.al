tableextension 99908 SalesServiceHeader_Extn extends "Service Header"
{
    fields
    {
        field(99900; billingreferenceno; Code[20])
        {
        }
        field(99905; "Invoice Note"; Text[250])
        {
        }
        field(99907; "Invoice Type";Enum "ZATCA Invoice Type")
        {
        }
    }
}
