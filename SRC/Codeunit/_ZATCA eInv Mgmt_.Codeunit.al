codeunit 99903 "ZATCA eInv Mgmt"
{
    Permissions = TableData 112=rimd,
        TableData 114=rimd,
        TableData 5992=rimd,
        TableData 5994=rimd,
        TableData 1235=rimd;

    trigger OnRun()
    var
        ZATCAFunctions: Codeunit "ZATCA Functions";
    begin
        IF GlobalDocNo = '' THEN EXIT;
        GETZATCASetup();
        IF NOT ZATCAeInvoiceSetup."ZATCA Enabled" THEN EXIT;
        GETZATCASetup();
        CLEAR(ZATCAFunctions);
        //   ZATCAFunctions.CreateZatcaRef(GlobalDocTypeCT, GlobalDocNo);
        ZATCAFunctions.CreateJSON(GlobalDocTypeCT, GlobalDocNo, Base64Invoice, GlobalLocCode);
        ClearTaxAPI(Base64Invoice);
    end;
    var StringBuilder: TextBuilder;
    StringWriter: TextBuilder;
    InvoiceHash: Text;
    ErrorMsg: Text;
    Base64Convert: Codeunit "Base64 Convert";
    SignedBase64Invoice: Text;
    QRCodeFileName: Text;
    QRCodeValue: Text;
    MyJson: JsonObject;
    MyJsonObject: JsonObject;
    JsonResponseToken: JsonToken;
    Cleared_Status: text;
    ResponseStatusCode_Text: TExt;
    FinalResponseText: Text;
    QR_Code: Text;
    Invoice_HASH: Text;
    LastEntryNo: Integer;
    procedure CreateAzureFuncRequest(ZatcaAzurFunc: Option "Generate QR Code", "Sign Document", "Generate E Invoice Hashing"; Base64Inv: Text; var AzureFunctionPayload: Text)
    var
        JsonObject: JsonObject;
    begin
        CASE ZatcaAzurFunc OF ZatcaAzurFunc::"Generate E Invoice Hashing": BEGIN
            JsonObject.Add('functionName', 'GenerateEInvoiceHashing');
            JsonObject.Add('XMLBase64String', 'Base64Inv');
        END;
        ZatcaAzurFunc::"Generate QR Code": BEGIN
            JsonObject.Add('functionName', 'GenerateQRCode');
            JsonObject.Add('XMLBase64String', 'Base64Inv');
        END;
        ZatcaAzurFunc::"Sign Document": BEGIN
            JsonObject.Add('functionName', 'SignDocument');
            JsonObject.Add('XMLBase64String', 'Base64Inv');
        END;
        END;
        JsonObject.WriteTo(AzureFunctionPayload);
    end;
    procedure SetDocument(DocType: Enum GlobalDocTypeCT; DocNo: Code[20]; LocCode: Code[20]; InvoiceType: Enum "ZATCA Invoice Type")
    begin
        GlobalDocTypeCT:=DocType;
        GlobalDocNo:=DocNo;
        GlobalLocCode:=LocCode;
        GlobalInvoiceType:=InvoiceType;
    end;
    procedure GeneratePDFBase64_GetPDFA3Base64(DocNo: code[20]; DocType: Enum GlobalDocTypeCT) //ClearTaxAPI
    var
        ZatcaeInvLogEntry: Record "ZATCA eInvoice PDFA3 Log Entry";
        ResponseText: Text;
        JsonBody: Text;
        //QRCodeText: Text;
        XMLBuffer: Record "XML Buffer" temporary;
        SalesInvHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceCrMemoHeader: Record "Service Cr.Memo Header";
        QRCodeFileName: Text;
        Tempblob: Codeunit "Temp Blob";
        ZATCAFunctions: Codeunit "ZATCA Functions";
        MyOutStr: OutStream;
        JsonTokenValue: Text;
        MyJsonObject: JsonObject;
        XMLDoc: BigText;
        HttpResponseMessage: HttpResponseMessage;
        ReturnValue: Boolean;
        stringContent: HttpContent;
        StreamContent: HttpContent;
        InStr: InStream;
        JsonResponseToken: JsonToken;
        MyText: Text;
        QRUrl: Text;
        webhookclient: HttpClient;
        webhookrequest: HttpRequestMessage;
        webhookresponse: HttpResponseMessage;
        webhookcontentheaders: HttpHeaders;
        webhookcontent: HttpContent;
        accesstokenjsonobj: JsonObject;
        accesstokenjson: JsonToken;
        Status: text;
        //responsetext: Text;
        QRInStr: InStream;
        QROutStream: Outstream;
        webresponse: HttpResponseMessage;
        webhookorder: JsonObject;
        QRClient: HttpClient;
        InvoiceStatus: Text;
        QRResponse: HttpResponseMessage;
        QRCodeString: Text;
        RecRef: RecordRef;
        FldRef: FieldRef;
        MultiPartBody: TextBuilder;
        // rpt: report 50006;
        Boundary: Text;
        tofile: text;
        //tgft: report 50005;
        base64report: text;
        issueddate: text;
        responseContentType: text;
        fileName: text;
        invoicetype: text;
        zatcaeinvoicelog: record "ZATCA eInvoice Log Entry";
        pdfa3api: text;
        base64request: TextConst ENU = '"%1"';
        Embeddedpdfa3: text;
    //   TempBlob:Codeunit "Temp Blob";
    begin
        ZATCAeInvoiceSetup.GET;
        //ZATCACSRSetup.GET(GlobalLocCode);
        //start get base64 of taxinvoice
        if DocType = DocType::Invoice then begin
            SalesInvHeader.reset;
            SalesInvHeader.setrange("No.", DocNo);
            SalesInvHeader.FindFirst();
            zatcaeinvoicelog.Reset();
            zatcaeinvoicelog.setrange("Document Type", zatcaeinvoicelog."Document Type"::Invoice);
            zatcaeinvoicelog.setrange("Document No.", SalesInvHeader."No.");
            zatcaeinvoicelog.setrange(QrCodeStatus, 'GENERATED');
            zatcaeinvoicelog.FindFirst();
            invoicetype:=zatcaeinvoicelog.InvoiceType;
            issueddate:=FORMAT(SalesInvHeader."Posting Date", 0, '<Year4>-<Month,2>-<Day,2>');
            pdfa3api:=StrSubstNo(ZATCAeInvoiceSetup."ClearTax PDFA3 Generate URL", SalesInvHeader."No.", invoicetype, ZATCAeInvoiceSetup.vat, issueddate);
            RecRef.GetTable(SalesInvHeader);
            FldRef:=RecRef.Field(SalesInvHeader.FieldNo("No."));
            Tempblob.CreateOutStream(MyOutStr);
            Report.SaveAs(Report::"Sales Invoice_GITL", '', ReportFormat::pdf, Myoutstr, recref);
            tempblob.CreateInStream(InStr);
            base64report:=Base64Convert.ToBase64(InStr, false);
        end;
        if DocType = DocType::"Credit Memo" then begin
            SalesCrMemoHeader.reset;
            SalesCrMemoHeader.setrange("No.", DocNo);
            SalesCrMemoHeader.FindFirst();
            issueddate:=FORMAT(SalesCrMemoHeader."Posting Date", 0, '<Year4>-<Month,2>-<Day,2>');
            zatcaeinvoicelog.Reset();
            zatcaeinvoicelog.setrange("Document Type", zatcaeinvoicelog."Document Type"::"Credit Memo");
            zatcaeinvoicelog.setrange("Document No.", SalesCrMemoHeader."No.");
            zatcaeinvoicelog.setrange(QrCodeStatus, 'GENERATED');
            zatcaeinvoicelog.FindFirst();
            if zatcaeinvoicelog.IssueDate <> 0D then issueddate:=FORMAT(zatcaeinvoicelog.IssueDate, 0, '<Year4>-<Month,2>-<Day,2>');
            invoicetype:=zatcaeinvoicelog.InvoiceType;
            RecRef.GetTable(SalesCrMemoHeader);
            FldRef:=RecRef.Field(SalesCrMemoHeader.FieldNo("No."));
            pdfa3api:=StrSubstNo(ZATCAeInvoiceSetup."ClearTax PDFA3 Generate URL", SalesCrMemoHeader."No.", invoicetype, ZATCAeInvoiceSetup.vat, issueddate);
            Tempblob.CreateOutStream(MyOutStr);
            Report.SaveAs(Report::"Sales Credit Memo GTIL", '', ReportFormat::pdf, Myoutstr, recref);
            tempblob.CreateInStream(InStr);
            base64report:=Base64Convert.ToBase64(InStr, false);
        //base64report := base64report.Replace('+', '%2B');
        // Message('%1', base64report);
        end;
        //exit;
        base64report:=StrSubstNo(base64request, base64report);
        //stop
        LastEntryNo:=0;
        // IF ZATCACSRSetup.FINDFIRST THEN;
        ZatcaeInvLogEntry.INIT();
        ZatcaeInvLogEntry."Entry No.":=ZatcaeInvLogEntry.GetLastEntry() + 1;
        LastEntryNo:=ZatcaeInvLogEntry."Entry No.";
        ZatcaeInvLogEntry."Document Type":=DocType;
        ZatcaeInvLogEntry."Document No.":=DocNo;
        ZatcaeInvLogEntry."Transaction Type":=GlobalInvoiceType;
        ZatcaeInvLogEntry."Log Date":=WORKDATE();
        ZatcaeInvLogEntry."Log Time":=TIME;
        if ZatcaeInvLogEntry.INSERT then;
        Boundary:=CreateGuid();
        MultiPartBody.AppendLine('--' + Format(Boundary));
        MultiPartBody.AppendLine('Content-Disposition: form-data; name="base64EncodedPdfFile"');
        MultiPartBody.AppendLine('Content-Type: application/octet-stream');
        MultiPartBody.AppendLine();
        MultiPartBody.AppendLine(base64report);
        MultiPartBody.AppendLine('--' + Format(Boundary) + '--');
        webhookcontent.WriteFrom(MultiPartBody.ToText());
        webhookcontent.GetHeaders(webhookcontentheaders);
        webhookcontentheaders.Clear();
        if webhookcontentheaders.Contains('Content-Type')then webhookcontentheaders.Remove('Content-Type');
        webhookcontentheaders.Add('Content-Type', 'multipart/form-data; boundary="' + Format(Boundary) + '"');
        webhookcontentheaders.Add('x-cleartax-auth-token', ZATCAeInvoiceSetup."x-cleartax-auth-token");
        webhookcontentheaders.Add('vat', ZATCAeInvoiceSetup.vat);
        ZATCAeInvoiceSetup.TestField("ClearTax PDFA3 Generate URL");
        webhookclient.SetBaseAddress(pdfa3api);
        webhookclient.Post(pdfa3api, webhookcontent, webresponse);
        webresponse.Content().ReadAs(ResponseText);
        if webhookorder.ReadFrom(responsetext)then;
        IF webresponse.HttpStatusCode = 200 THEN if webhookresponse.IsSuccessStatusCode = true then begin
                if webhookorder.GET('pdfDataBase64', JsonResponseToken)then begin
                    if not JsonResponseToken.AsValue().IsNull then begin
                        Embeddedpdfa3:=JsonResponseToken.AsValue().AsText();
                        status:='PDFA3FILEGENERATED AND SAVED';
                    end;
                END;
                if webhookorder.GET('responseContentType', JsonResponseToken)then begin
                    if not JsonResponseToken.AsValue().IsNull then responseContentType:=JsonResponseToken.AsValue().AsText();
                end;
                if webhookorder.GET('fileName', JsonResponseToken)then begin
                    if not JsonResponseToken.AsValue().IsNull then fileName:=JsonResponseToken.AsValue().AsText();
                end;
            END;
        ZatcaeInvLogEntry.RESET;
        ZatcaeInvLogEntry.SETRANGE("Entry No.", LastEntryNo);
        IF ZatcaeInvLogEntry.FINDFIRST THEN BEGIN
            ZatcaeInvLogEntry.Status:=Status;
            IF Status = '' THEN Status:=CopyStr(ResponseText, 1, 1020); //'Something went wrong with ZATCA ClearTax Portal. Please try again.';
            ZatcaeInvLogEntry.ResponseText1:=CopyStr(ResponseText, 1, 1020);
            ZatcaeInvLogEntry.ResponseText2:=CopyStr(ResponseText, 1020, 1000);
            if ZatcaeInvLogEntry.MODIFY()then;
            If(Embeddedpdfa3 <> '')THEN BEGIN
                CASE DocType OF DocType::Invoice: BEGIN
                    SalesInvHeader.RESET();
                    SalesInvHeader.SETRANGE("No.", DocNo);
                    IF SalesInvHeader.FINDFIRST()THEN BEGIN
                        SalesInvHeader."PDFA3 embeddedxml".CreateOutStream(MyOutStr);
                        MyOutStr.WriteText(Embeddedpdfa3);
                        TempBlob.CreateOutStream(myOutStr);
                        Base64Convert.FromBase64(Embeddedpdfa3, myOutStr);
                        TempBlob.CreateInStream(InStr);
                        SalesInvHeader."PDFA3 embeddedxml filename":=fileName;
                        tofile:=fileName;
                        SalesInvHeader.MODIFY();
                        if SalesInvHeader."PDFA3 embeddedxml".HasValue = true then begin
                            DownloadFromStream(instr, 'Export PDF A3', '', 'All Files (*.*)|*.pdf', tofile);
                        end;
                    END;
                END;
                DocType::"Credit Memo": BEGIN
                    SalesCrMemoHeader.RESET();
                    SalesCrMemoHeader.SETRANGE("No.", DocNo);
                    IF SalesCrMemoHeader.FINDFIRST()THEN BEGIN
                        SalesCrMemoHeader."PDFA3 embeddedxml".CreateOutStream(MyOutStr);
                        MyOutStr.WriteText(Embeddedpdfa3);
                        TempBlob.CreateOutStream(myOutStr);
                        Base64Convert.FromBase64(Embeddedpdfa3, myOutStr);
                        TempBlob.CreateInStream(InStr);
                        SalesCrMemoHeader."PDFA3 embeddedxml filename":=fileName;
                        tofile:=fileName;
                        SalesCrMemoHeader.MODIFY();
                        if SalesCrMemoHeader."PDFA3 embeddedxml".HasValue = true then begin
                            DownloadFromStream(instr, 'Export PDF A3', '', 'All Files (*.*)|*.pdf', tofile);
                        end;
                    END;
                END;
                DocType::"Debit Note": BEGIN
                    SalesInvHeader.RESET();
                    SalesInvHeader.SETRANGE("No.", DocNo);
                    IF SalesInvHeader.FINDFIRST()THEN BEGIN
                        SalesInvHeader."PDFA3 embeddedxml".CreateOutStream(MyOutStr);
                        MyOutStr.WriteText(Embeddedpdfa3);
                        TempBlob.CreateOutStream(myOutStr);
                        Base64Convert.FromBase64(Embeddedpdfa3, myOutStr);
                        TempBlob.CreateInStream(InStr);
                        SalesInvHeader."PDFA3 embeddedxml filename":=fileName;
                        tofile:=fileName;
                        SalesInvHeader.MODIFY();
                        if SalesInvHeader."PDFA3 embeddedxml".HasValue = true then begin
                            DownloadFromStream(instr, 'Export PDF A3', '', 'All Files (*.*)|*.pdf', tofile);
                        end;
                    END;
                END;
                END;
            End;
        END;
        //end;
        Message(Status);
    End;
    //ClearTax API
    procedure ClearTaxAPI(requestjson: text) //ClearTaxAPI
    var
        ZatcaeInvLogEntry: Record "ZATCA eInvoice Log Entry";
        ResponseText: Text;
        JsonBody: Text;
        SalesInvHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceCrMemoHeader: Record "Service Cr.Memo Header";
        QRCodeFileName: Text;
        Tempblob: Codeunit "Temp Blob";
        ZATCAFunctions: Codeunit "ZATCA Functions";
        MyOutStr: OutStream;
        JsonTokenValue: Text;
        MyJsonObject: JsonObject;
        XMLDoc: BigText;
        HttpResponseMessage: HttpResponseMessage;
        ReturnValue: Boolean;
        stringContent: HttpContent;
        StreamContent: HttpContent;
        InStr: InStream;
        JsonResponseToken: JsonToken;
        MyText: Text;
        QROutStream1: OutStream;
        QRUrl: Text;
        webhookclient: HttpClient;
        webhookrequest: HttpRequestMessage;
        webhookresponse: HttpResponseMessage;
        webhookcontentheaders: HttpHeaders;
        webhookcontent: HttpContent;
        accesstokenjsonobj: JsonObject;
        accesstokenjson: JsonToken;
        Status: text;
        //responsetext: Text;
        QRInStr: InStream;
        QROutStream: Outstream;
        webresponse: HttpResponseMessage;
        webhookorder: JsonObject;
        QRClient: HttpClient;
        InvoiceStatus: Text;
        QRResponse: HttpResponseMessage;
        QRCodeString: Text;
    begin
        ZATCAeInvoiceSetup.GET;
        webhookcontent.WriteFrom(requestjson);
        webhookcontent.GetHeaders(webhookcontentheaders);
        if webhookcontentheaders.Contains('Content-Type')then webhookcontentheaders.Remove('Content-Type');
        webhookcontentheaders.Add('Content-Type', 'application/json');
        webhookcontentheaders.Add('x-cleartax-auth-token', ZATCAeInvoiceSetup."x-cleartax-auth-token");
        webhookcontentheaders.Add('vat', ZATCAeInvoiceSetup.vat);
        ZATCAeInvoiceSetup.TestField("ClearTax eInvoice Generate API");
        webhookclient.Post(ZATCAeInvoiceSetup."ClearTax eInvoice Generate API", webhookcontent, webresponse);
        webresponse.Content().ReadAs(ResponseText);
        message('%1', responsetext);
        if webhookorder.ReadFrom(responsetext)then;
        IF webresponse.HttpStatusCode = 200 THEN if webhookresponse.IsSuccessStatusCode = true then begin
                if webhookorder.GET('RawQRCode', JsonResponseToken)then begin
                    if not JsonResponseToken.AsValue().IsNull then begin
                        QR_Code:=JsonResponseToken.AsValue().AsText();
                    end;
                END;
                if webhookorder.GET('InvoiceHash', JsonResponseToken)then begin
                    if not JsonResponseToken.AsValue().IsNull then Invoice_HASH:=JsonResponseToken.AsValue().AsText();
                end;
                if webhookorder.GET('InvoiceStatus', JsonResponseToken)then begin
                    if not JsonResponseToken.AsValue().IsNull then InvoiceStatus:=JsonResponseToken.AsValue().AsText();
                end;
                if webhookorder.GET('Status', JsonResponseToken)then begin
                    if not JsonResponseToken.AsValue().IsNull then Status:=JsonResponseToken.AsValue().AsText();
                end;
            END;
        LastEntryNo:=0;
        ZatcaeInvLogEntry.reset;
        ZatcaeInvLogEntry.INIT();
        ZatcaeInvLogEntry."Entry No.":=ZatcaeInvLogEntry.GetLastEntry() + 1;
        LastEntryNo:=ZatcaeInvLogEntry."Entry No.";
        ZatcaeInvLogEntry."Document Type":=GlobalDocTypeCT;
        ZatcaeInvLogEntry."Document No.":=GlobalDocNo;
        ZatcaeInvLogEntry."Transaction Type":=GlobalInvoiceType;
        ZatcaeInvLogEntry."Log Date":=WORKDATE();
        ZatcaeInvLogEntry."Log Time":=TIME;
        ZatcaeInvLogEntry.Company:=CompanyName;
        if ZatcaeInvLogEntry.INSERT then begin
            // ZatcaeInvLogEntry.RESET;
            // ZatcaeInvLogEntry.SETRANGE("Entry No.", LastEntryNo);
            // IF ZatcaeInvLogEntry.FINDFIRST THEN BEGIN
            ZatcaeInvLogEntry."Invoice Hash":=Invoice_HASH;
            ZatcaeInvLogEntry.Status:=Status;
            IF Status = '' THEN begin
                Status:='Received Status as Blank from ClearTax Portal. Please try again.';
                ZatcaeInvLogEntry."Response Text1":=CopyStr(ResponseText, 1, 1020);
                ZatcaeInvLogEntry."Response Text2":=CopyStr(ResponseText, 1020, 1000);
            end;
            ZatcaeInvLogEntry."Invoice Hash":=Invoice_HASH;
            ZatcaeInvLogEntry.InvoiceStatus:=InvoiceStatus;
            if webhookorder.GET('UUID', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.UUID:=JsonResponseToken.AsValue().AsText();
            end;
            if webhookorder.GET('PIH', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.PIH:=JsonResponseToken.AsValue().AsText();
            end;
            if webhookorder.GET('ICV', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.ICV:=JsonResponseToken.AsValue().AsText();
            end;
            if webhookorder.GET('QrCodeStatus', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.QrCodeStatus:=JsonResponseToken.AsValue().AsText();
            end;
            if webhookorder.GET('InvoiceType', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.InvoiceType:=JsonResponseToken.AsValue().AsText();
            end;
            if webhookorder.GET('IssueDate', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.IssueDate:=JsonResponseToken.AsValue().AsDate();
            end;
            if webhookorder.GET('GeneratedDate', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.GeneratedDate:=JsonResponseToken.AsValue().AsDate();
            end;
            if webhookorder.GET('IssueTime', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.IssueTime:=JsonResponseToken.AsValue().AsTime();
            end;
            if webhookorder.GET('GeneratedTime', JsonResponseToken)then begin
                if not JsonResponseToken.AsValue().IsNull then ZatcaeInvLogEntry.GeneratedTime:=JsonResponseToken.AsValue().AsTime();
            end;
            ZatcaeInvLogEntry.MODIFY();
            If(QR_Code <> '')THEN BEGIN
                QRCodeString:='';
                QRCodeString:=QR_Code.Replace('+', '%2B');
                CASE GlobalDocTypeCT OF GlobalDocTypeCT::Invoice: BEGIN
                    SalesInvHeader.RESET();
                    SalesInvHeader.SETRANGE("No.", GlobalDocNo);
                    IF SalesInvHeader.FINDFIRST()THEN BEGIN
                        SalesInvHeader."ZATCA Processed":=TRUE;
                        QRUrl:='http://api.qrserver.com/v1/create-qr-code/?data=' + QRCodeString + '&size=270*270';
                        if QRClient.get(QRUrl, QRResponse)THEN BEGIN
                            IF QRResponse.IsSuccessStatusCode()THEN begin
                                QRResponse.Content().ReadAs(QRInStr);
                                SalesInvHeader."ZATCA QR Code".CreateOutStream(QROutStream);
                                SalesInvHeader."QR Code".CreateOutStream(QROutStream1);
                                CopyStream(QROutStream, QRInStr);
                                CopyStream(QROutStream1, QRInStr);
                            end;
                        End;
                        SalesInvHeader."QR Code Generation Date Time":=CURRENTDATETIME;
                        SalesInvHeader."ZATCA QR Code Text":=CopyStr(QR_Code, 1, 700);
                        SalesInvHeader."ZATCA Processed":=TRUE;
                        SalesInvHeader.EInvoicetobeGenerated:=false;
                        if SalesInvHeader.MODIFY()then;
                        if(CurrentClientType <> CurrentClientType::Background) AND (CurrentClientType <> CurrentClientType::NAS)then GeneratePDFBase64_GetPDFA3Base64(GlobalDocNo, globaldoctypect::Invoice);
                    END;
                END;
                GlobalDocTypeCT::"Credit Memo": BEGIN
                    SalesCrMemoHeader.RESET();
                    SalesCrMemoHeader.SETRANGE("No.", GlobalDocNo);
                    IF SalesCrMemoHeader.FINDFIRST()THEN BEGIN
                        SalesCrMemoHeader."ZATCA Processed":=TRUE;
                        QRUrl:='http://api.qrserver.com/v1/create-qr-code/?data=' + QRCodeString + '&size=270*270';
                        //Message('%1', QRUrl);
                        if QRClient.get(QRUrl, QRResponse)THEN BEGIN
                            IF QRResponse.IsSuccessStatusCode()THEN begin
                                //Sleep(20000);
                                QRResponse.Content().ReadAs(QRInStr);
                                SalesCrMemoHeader."ZATCA QR Code".CreateOutStream(QROutStream);
                                SalesCrMemoHeader."QR Code".CreateOutStream(QROutStream1);
                                CopyStream(QROutStream, QRInStr);
                                CopyStream(QROutStream1, QRInStr);
                            end;
                        End;
                        SalesCrMemoHeader."QR Code Generation Date Time":=CURRENTDATETIME;
                        SalesCrMemoHeader."ZATCA Processed":=TRUE;
                        SalesCrMemoHeader.EInvoicetobeGenerated:=false;
                        SalesCrMemoHeader."ZATCA QR Code Text":=CopyStr(QR_Code, 1, 700);
                        SalesCrMemoHeader.MODIFY();
                        if(CurrentClientType <> CurrentClientType::Background) AND (CurrentClientType <> CurrentClientType::NAS)then GeneratePDFBase64_GetPDFA3Base64(GlobalDocNo, globaldoctypect::"Credit Memo");
                    END;
                END;
                GlobalDocTypeCT::"Debit Note": BEGIN
                    SalesInvHeader.RESET();
                    SalesInvHeader.SETRANGE("No.", GlobalDocNo);
                    IF SalesInvHeader.FINDFIRST()THEN BEGIN
                        SalesInvHeader."ZATCA Processed":=TRUE;
                        QRUrl:='http://api.qrserver.com/v1/create-qr-code/?data=' + QRCodeString + '&size=270*270';
                        if QRClient.get(QRUrl, QRResponse)THEN BEGIN
                            IF QRResponse.IsSuccessStatusCode()THEN begin
                                QRResponse.Content().ReadAs(QRInStr);
                                SalesInvHeader."ZATCA QR Code".CreateOutStream(QROutStream);
                                CopyStream(QROutStream, QRInStr);
                            end;
                        End;
                        SalesInvHeader."QR Code Generation Date Time":=CURRENTDATETIME;
                        SalesInvHeader."ZATCA QR Code Text":=CopyStr(QR_Code, 1, 700);
                        SalesInvHeader."ZATCA Processed":=TRUE;
                        SalesInvHeader.EInvoicetobeGenerated:=false;
                        SalesInvHeader.MODIFY();
                    END;
                END;
                END;
            End;
        END;
    End;
    procedure GETZATCASetup()
    begin
        ZATCAeInvoiceSetup.GET();
    end;
    var ZatcaFunctions: Codeunit "ZATCA Functions";
    GlobalDocTypeCT: Enum GlobalDocTypeCT;
    GlobalDocNo: Code[20];
    GlobalLocCode: Code[20];
    GlobalInvoiceType: Enum "ZATCA Invoice Type";
    Base64Invoice: Text;
    ZATCAeInvoiceSetup: Record "ZATCA e-Invoice Setup";
    Result: Text;
    SignedFileName: Text;
    URL: Text;
    Client: HttpClient;
    Content: HttpContent;
    RequestMsg: HttpRequestMessage;
    ResponseMSg: HttpResponseMessage;
    RequestHeader: HttpHeaders;
    ContentHeader: HttpHeaders;
    ReqTxt: Text;
    ResTxt: Text;
    StreamContent: HttpContent;
    Tempblob: Codeunit "Temp Blob";
    InStr: Instream;
    ResponseText: TExt;
    XML_Document: XmlDocument;
    NewResponseText: text;
    APIHeader: Text;
    API: Text;
    PreviousInvoiceHash: Text[100];
    ICVNo: Integer;
    sessionidInvCombo: TExt;
    Procedure ZATCAQRCodeGenerator(DocNo: Code[20])
    var
        QRUrl: Text;
        QRClient: HttpClient;
        QRResponse: HttpResponseMessage;
        QRInStr: InStream;
        QROutStream: Outstream;
        SalesInvHeader: Record "Sales Invoice Header";
        SalesCrHeader: Record "Sales Cr.Memo Header";
        QRCode: Enum "Barcode font Provider 2D";
        QRCodeProvider: Interface "Barcode font Provider 2D";
    begin
        SalesInvHeader.RESET;
        IF SalesInvHeader.GET(DocNo)THEN BEGIN
            QRUrl:='http://api.qrserver.com/v1/create-qr-code/?data=' + SalesInvHeader."ZATCA QR Code Text" + '&size=270*270';
            if QRClient.get(QRUrl, QRResponse)THEN BEGIN
                IF QRResponse.IsSuccessStatusCode()THEN begin
                    QRResponse.Content().ReadAs(QRInStr);
                    SalesInvHeader."ZATCA QR Code".CreateOutStream(QROutStream);
                    CopyStream(QROutStream, QRInStr);
                    SalesInvHeader.modify;
                end;
            end;
        End;
        SalesCrHeader.RESET;
        IF SalesCrHeader.GET(DocNo)THEN BEGIN
            SalesCrHeader."ZATCA Processed":=TRUE;
            QRUrl:='http://api.qrserver.com/v1/create-qr-code/?data=' + SalesCrHeader."ZATCA QR Code Text" + '&size=270*270';
            if QRClient.get(QRUrl, QRResponse)THEN BEGIN
                IF QRResponse.IsSuccessStatusCode()THEN begin
                    QRResponse.Content().ReadAs(QRInStr);
                    SalesCrHeader."ZATCA QR Code".CreateOutStream(QROutStream);
                    CopyStream(QROutStream, QRInStr);
                    SalesCrHeader.modify;
                end;
            end;
        end;
    END;
}
