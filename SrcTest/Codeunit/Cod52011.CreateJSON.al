codeunit 52011 CreateJSON
{
    // TableNo = "Job Queue Entry";
    trigger OnRun()
    begin
        GenerateJSONFile();


    end;

    procedure GenerateJSONFile()
    var
        J1: JsonObject;
        J2: JsonObject;
        PurchaseHeader: Record "Purchase Header";
        JSONBODY: Text;
        Result: Text;
        Instr: InStream;
        Outstr: OutStream;
        TempBlob: Codeunit "Temp Blob";
        FileN: Text;
    begin
        if PurchaseHeader.FindFirst() then begin
            J1.Add('Document Type', PurchaseHeader."Document Type");
            J1.Add('No.', PurchaseHeader."No.");
            J1.Add('Pay to vendor No', PurchaseHeader."Pay-to Vendor No.");
            J2.Add('Header', J1.AsToken());

            TempBlob.CreateOutStream(Outstr);
            TempBlob.CreateInStream(Instr);

            Outstr.WriteText(Format(J2));
            J2.WriteTo(JSONBODY);
            Instr.ReadText(JSONBODY);
            DownloadFromStream(Instr, '', 'C:\Users\sonug\Downloads\jsonfile.txt', '', FileN);



        end;
    end;
}
