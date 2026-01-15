codeunit 52010 OrageAcademyCodeunit
{
    procedure UpdateStaging(SalesLinesJSON: Text): Text
    var


        JsonObj: JsonObject;
        JsonArr: JsonArray;
        JsonTokn: JsonToken;
        Sequence: Integer;
        ShipmentDate: Date;
        LocationCode, LbtStatus, Response : Text;
        barcode: Text;
        fulfillmentNumber: Code[100];
        JsonObjhdr: JsonObject;
        JsonArrHdr: JsonArray;
        JsonToknHdr: JsonToken;
        TotalAmount: Decimal;
        ChargeCodes: Code[20];
        Weight: Decimal;
    begin
        //exit('success');

        Clear(JsonObjhdr);
        JsonObjhdr.ReadFrom(SalesLinesJSON);
        JsonObjhdr.Get('Header', JsonToknHdr);
        JsonObj := JsonToknHdr.AsObject();
        JsonObj.Get('Format', JsonToknHdr);
        //GITL_PG_26122024++
        RecStagingResponse.SetRange(RecStagingResponse.Email, JsonToknHdr.AsValue().AsText());
        If RecStagingResponse.FindFirst() then
            Error('Email already exists')
        else begin
            RecStagingResponse.Name := JsonToknHdr.AsValue().AsText();
            RecStagingResponse.Insert();
        end;
        JsonObj.Get('Email', JsonToknHdr);
        RecStagingResponse.Email := JsonToknHdr.AsValue().AsText();
        JsonObj.Get('Message', JsonToknHdr);
        RecStagingResponse.Message := JsonToknHdr.AsValue().AsText();
        RecStagingResponse.Status := True;
        Response := 'Invoice is created sucuessfully';
    end;

    var
        RecStagingResponse: Record StagingResponseOrange;
}
