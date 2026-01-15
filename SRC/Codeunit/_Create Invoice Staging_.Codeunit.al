codeunit 50000 "Create Invoice Staging"
{
    permissions = tabledata "Sales Invoiec Line Staging"=rimd,
        tabledata "Sales Invoiec header Staging"=rimd;

    trigger OnRun()
    begin
    end;
    procedure UpdateStaging(SalesLinesJSON: Text): Text var
        StagingSalesLine: Record "Sales Invoiec Line Staging";
        StagingSalesHeader: Record "Sales Invoiec Header Staging";
        Item: Record Item;
        JsonObj: JsonObject;
        JsonArr: JsonArray;
        JsonTokn: JsonToken;
        Sequence: Integer;
        ShipmentDate: Date;
        LocationCode, LbtStatus, Response: Text;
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
        StagingSalesHeader.Init();
        Clear(JsonObjhdr);
        JsonObjhdr.ReadFrom(SalesLinesJSON);
        JsonObjhdr.Get('order_Header', JsonToknHdr);
        JsonObj:=JsonToknHdr.AsObject();
        JsonObj.Get('invoiceNo', JsonToknHdr);
        //GITL_PG_26122024++
        RecStagingSalesHeader.SetRange(RecStagingSalesHeader."Sales Invoice No.", JsonToknHdr.AsValue().AsText());
        If RecStagingSalesHeader.FindFirst()then Error('Staging Sales Header already present for this Sales Invoice No')
        else
        begin
            StagingSalesHeader."Sales Invoice No.":=JsonToknHdr.AsValue().AsText();
            StagingSalesHeader.Insert();
        end;
        JsonObj.Get('TransactionDate', JsonToknHdr);
        StagingSalesHeader."Transaction Date":=JsonToknHdr.AsValue().AsDate();
        JsonObj.Get('MAWB', JsonToknHdr);
        StagingSalesHeader."MAWB (Master Airway Bill)":=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('CustomerCode', JsonToknHdr);
        StagingSalesHeader."Customer No.":=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('VATNumber', JsonToknHdr);
        StagingSalesHeader."VAT Number":=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('CustomerVATNumber', JsonToknHdr);
        StagingSalesHeader."Customer VAT Number":=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('PaymentReferenceNo', JsonToknHdr);
        StagingSalesHeader."Payment Reference No.":=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('PaymentMode', JsonToknHdr);
        StagingSalesHeader."Payment Mode":=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('CostCenter', JsonToknHdr);
        StagingSalesHeader."Cost Center (Station Code)":=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('Department', JsonToknHdr);
        StagingSalesHeader.Department:=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('CashierCode', JsonToknHdr);
        StagingSalesHeader."Cashier Code(Cargo Agent Code)":=JsonToknHdr.AsValue().AsText();
        JsonObj.Get('CashCustomer', JsonToknHdr);
        StagingSalesHeader."Cash Customer":=JsonToknHdr.AsValue().AsBoolean();
        //GITL_PG_09122024++//commented
        /*
         JsonObj.Get('TotalPieces', JsonToknHdr);
         StagingSalesHeader."Total Pieces" := JsonToknHdr.AsValue().AsInteger();
         JsonObj.Get('ConsigneeName', JsonToknHdr);
         StagingSalesHeader."Consignee Name" := JsonToknHdr.AsValue().AsText();
         JsonObj.Get('AgentName', JsonToknHdr);
         StagingSalesHeader."Agent Name" := JsonToknHdr.AsValue().AsText();
         JsonObj.Get('DeliveredPieces', JsonToknHdr);
         StagingSalesHeader."Delivered Pieces" := JsonToknHdr.AsValue().AsInteger();
         */
        StagingSalesHeader."Tax Invoice":=TRUE;
        //GITL_PG_09122024--
        StagingSalesHeader.Modify(true);
        JsonObj.ReadFrom(SalesLinesJSON);
        JsonObj.Get('order_lines', JsonTokn);
        JsonArr:=JsonTokn.AsArray();
        foreach JsonTokn in jsonarr do begin
            Clear(StagingSalesLine);
            JsonObj:=JsonTokn.AsObject();
            JsonObj.Get('sequence', JsonTokn);
            Sequence:=JsonTokn.AsValue().AsInteger();
            if JsonObj.Get('Weight', JsonTokn)then StagingSalesLine."Weight (Pcs/Gross WT)":=JsonTokn.AsValue().AsDecimal();
            if JsonObj.Get('ChargeCodes', JsonTokn)then StagingSalesLine."G/L No.":=JsonTokn.AsValue().AsCode();
            if JsonObj.Get('TotalAmount', JsonTokn)then StagingSalesLine.Amount:=JsonTokn.AsValue().AsDecimal();
            StagingSalesLine."Sales Invoice No.":=StagingSalesHeader."Sales Invoice No.";
            StagingSalesLine."Cost Center (Station Code)":=StagingSalesHeader."Cost Center (Station Code)";
            StagingSalesLine.Department:=StagingSalesHeader.Department;
            StagingSalesLine."Cashier Code(Cargo Agent Code)":=StagingSalesHeader."Cashier Code(Cargo Agent Code)";
            StagingSalesLine."Line No.":=Sequence;
            StagingSalesLine.Insert();
        end;
        Response:='Invoice is created sucuessfully';
        //Message('Invoice is created sucessfully');
        exit(Response);
    end;
    var myInt: Integer;
    RecStagingSalesHeader: Record "Sales Invoiec Header Staging";
}
