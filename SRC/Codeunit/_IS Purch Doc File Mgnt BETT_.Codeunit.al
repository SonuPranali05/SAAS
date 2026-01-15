// codeunit 65006 "IS Purch Doc File Mgnt BETT"
// {
//     TableNo = "Job Queue Entry";

//     trigger OnRun()
//     begin
//         GenerateUploadFilePurReceipt();
//         GenerateUploadFileUndoReceipt();
//         // GenerateUploadPurchLineChange();
//     end;

//     procedure GenerateUploadFilePurReceipt()
//     var
//         PurchStaging: Record "IS Purchase Doc. Staging BETT";
//         TempBlob: Codeunit "Temp Blob";
//         PurchHdrQry: Query ISPurchDocStagingHeaderBETT;
//         Ostream: OutStream;
//         IStream: InStream;
//         J1: JsonObject;
//         J2: JsonObject;
//         J3: JsonObject;
//         JsonBody: Text;
//         Body: Text;
//         OAuth2: Codeunit OAuthTwoBETT;
//         ContentHeaders: HttpHeaders;
//         Content: HttpContent;
//         Client: HttpClient;
//         Response: HttpResponseMessage;
//         ResponseTxt: Text;
//         AccessToken: Text;
//         PurchIntegrationSetup: Record "IS Purch. Integ Setup BETT";
//         VendorMapping: Record "Vendor MappingBETT";
//         DimenSetEntry: Record "Dimension Set Entry";
//         tblDimension: Record Dimension;
//         i: Integer;
//         ICPartnerMapping: Record "ICPartner MappingBETT";
//     begin
//         PurchStaging.SetRange(Exported, false);
//         if PurchStaging.IsEmpty() then exit;
//         if not PurchHdrQry.Open() then exit;
//         PurchStaging.Reset();
//         while PurchHdrQry.Read() do begin
//             PurchStaging.Reset();
//             PurchStaging.SetRange("Document Type", PurchHdrQry.Document_Type);
//             PurchStaging.SetRange("No.", PurchHdrQry.Document_No_);
//             PurchStaging.SetRange("Posted Document No.", PurchHdrQry.PostedDocNo);
//             PurchStaging.SetRange("Vendor No.", PurchHdrQry.VendorNo);
//             PurchStaging.SetRange("Vendor Invoice No.", PurchHdrQry.VendorInvoiceNo);
//             PurchStaging.SetRange(Exported, false);
//             PurchStaging.SetFilter(Quantity, '>%1', 0); //Positive qty for Post Receipt
//             if PurchStaging.FindFirst() then begin
//                 clear(OStream);
//                 Clear(TempBlob);
//                 Clear(Content);
//                 Clear(Client);
//                 Clear(Response);
//                 Clear(ResponseTxt);
//                 Clear(ContentHeaders);
//                 Clear(Body);
//                 Clear(JsonBody);
//                 ContentHeaders.Clear();
//                 Content.Clear();
//                 Response.Content().Clear();
//                 // export file into stream
//                 TempBlob.CreateOutStream(Ostream);
//                 Clear(J1);
//                 Clear(J2);
//                 Clear(J3);
//                 //Add JsonObject Properties

//                 J1.Add('SourceSystem', 'BC');
//                 J1.Add('CopiedDateTime', PurchHdrQry.PostingDate);
//                 J2.Add('Metadata', J1.AsToken());
//                 //Header Information        Pranali
//                 J3.Add('Purchase Order No.', PurchHdrQry.Document_No_);
//                 J3.Add('Purchase Receipt No.', PurchHdrQry.PostedDocNo);
//                 J3.Add('Vendor No.', PurchStaging."Vendor No.");
//                 J3.Add('Vendor Invoice No.', PurchHdrQry.VendorInvoiceNo);
//                 J3.Add('Pay-To Vendor No.', PurchHdrQry.PayToVendorNo);
//                 J3.Add('Location Code', PurchStaging.Location);
//                 J3.Add('Incoterms', PurchStaging.Incoterms);
//                 //J3.Add('CostCenterDim', PurchStaging."Shortcut Dimension 1 Code");
//                 //J3.Add('CostObjectDim', PurchStaging."Shortcut Dimension 2 Code");
//                 J3.Add('PostingDate', (Format(PurchHdrQry.PostingDate, 0, 9) + 'T00:00:00.000Z'));
//                 J3.Add('CurrencyCode', PurchStaging."Currency Code");
//                 J3.Add('Orderer No.', PurchStaging."Orderer No.");
//                 J3.Add('Purchaser Group', PurchStaging."Purchaser Group");
//                 J3.Add('NoOfLines', PurchHdrQry.Line_Count);
//                 //Add the Dimensions
//                 i := 1;
//                 DimenSetEntry.Reset();
//                 DimenSetEntry.SetRange("Dimension Set ID", PurchStaging."Dimension Set ID");
//                 if DimenSetEntry.FindSet() then
//                     repeat
//                         tblDimension.get(DimenSetEntry."Dimension Code");
//                         if DimenSetEntry."Dimension Code" = 'IC PARTNER' then begin
//                             ICPartnerMapping.get(DimenSetEntry."Dimension Value Code");
//                             J3.Add(tblDimension.Name, ICPartnerMapping."FSCM IC Partner Code");
//                         end
//                         else
//                             J3.Add(tblDimension.Name, DimenSetEntry."Dimension Value Code");
//                         i += 1;
//                     until DimenSetEntry.next = 0;
//                 //Add the Receipt Lines
//                 J3.Add('Lines', PurchLinesToJson(PurchHdrQry));
//                 J2.Add('Header', J3.AsToken());
//                 Ostream.WriteText(format(J2));
//                 Clear(IStream);
//                 TempBlob.CreateInStream(IStream);
//                 if not TempBlob.HasValue() then Error('File isEmpty!');
//                 J2.WriteTo(JsonBody);
//                 Body := JsonBody;
//                 Content.WriteFrom(Body);
//                 PurchIntegrationSetup.Get('POST');
//                 OAuth2.GetAccessTokenAzureBus(AccessToken, PurchIntegrationSetup."Client ID", PurchIntegrationSetup.Scope, PurchIntegrationSetup."Client Secret", PurchIntegrationSetup."Grant Type", PurchIntegrationSetup."Resouce URL", PurchIntegrationSetup."OAuth Token URL");
//                 Content.GetHeaders(ContentHeaders);
//                 ContentHeaders.Remove('Content-Type');
//                 ContentHeaders.Remove('Charset');
//                 ContentHeaders.Add('Content-Type', 'application/json;type=entry;charset=utf-8');
//                 Client.DefaultRequestHeaders.TryAddWithoutValidation('Authorization', 'Bearer ' + AccessToken);
//                 Client.DefaultRequestHeaders.Add('accept', 'application/json');
//                 JsonBody := CopyStr(JsonBody, 2, StrLen(JsonBody) - 2);
//                 // Send message to azure service bus queue:             
//                 if Client.Post(PurchIntegrationSetup."Web Service URL", Content, Response) then begin
//                     if Response.IsSuccessStatusCode() then begin
//                         Response.Content().ReadAs(ResponseTxt);
//                         //PurchStaging.Status := PurchStaging.Status::"In-Progress";
//                         //PurchStaging.Modify();
//                     end
//                     else begin
//                         Response.Content().ReadAs(ResponseTxt);
//                         PurchStaging.Reset();
//                         PurchStaging.SetRange("Document Type", PurchHdrQry.Document_Type);
//                         PurchStaging.SetRange("No.", PurchHdrQry.Document_No_);
//                         PurchStaging.SetRange("Posted Document No.", PurchHdrQry.PostedDocNo);
//                         PurchStaging.SetRange("Vendor No.", PurchHdrQry.VendorNo);
//                         PurchStaging.SetRange("Vendor Invoice No.", PurchHdrQry.VendorInvoiceNo);
//                         PurchStaging.SetRange(Exported, false);
//                         PurchStaging.SetFilter(Quantity, '>%1', 0); //Positive qty for Post Receipt
//                         if PurchStaging.FindSet() then begin
//                             repeat // if ResponseTxt <> '' then
//                                 //     PurchStaging.modifyall("Error Message", CopyStr(ResponseTxt, 1, 1000))
//                                 // else
//                                 //     PurchStaging.modifyall("Error Message", CopyStr(GetLastErrorText, 1, 1000));
//                                 if ResponseTxt <> '' then
//                                     PurchStaging."Error Message" := CopyStr(ResponseTxt, 1, 1000)
//                                 else
//                                     PurchStaging."Error Message" := CopyStr(GetLastErrorText, 1, 1000);
//                                 PurchStaging."Retry Count" += 1;
//                                 PurchStaging.Modify();
//                             until PurchStaging.Next() = 0;
//                         end;
//                     end;
//                 end;
//             end;
//         end;
//     end;

//     procedure GenerateUploadFileUndoReceipt()
//     var
//         PurchStaging: Record "IS Purchase Doc. Staging BETT";
//         TempBlob: Codeunit "Temp Blob";
//         PurchHdrQry: Query ISPurchDocStagingHeaderBETT;
//         Ostream: OutStream;
//         IStream: InStream;
//         J1: JsonObject;
//         J2: JsonObject;
//         J3: JsonObject;
//         JsonBody: Text;
//         Body: Text[2048];
//         OAuth2: Codeunit OAuthTwoBETT;
//         ContentHeaders: HttpHeaders;
//         Content: HttpContent;
//         Client: HttpClient;
//         Response: HttpResponseMessage;
//         ResponseTxt: Text[2048];
//         AccessToken: Text;
//         PurchIntegrationSetup: Record "IS Purch. Integ Setup BETT";
//         VendorMapping: Record "Vendor MappingBETT";
//         DimenSetEntry: Record "Dimension Set Entry";
//         tblDimension: Record Dimension;
//         i: Integer;
//         ICPartnerMapping: Record "ICPartner MappingBETT";
//     begin
//         PurchStaging.SetRange(Exported, false);
//         if PurchStaging.IsEmpty() then exit;
//         if not PurchHdrQry.Open() then exit;
//         PurchStaging.Reset();
//         while PurchHdrQry.Read() do begin
//             PurchStaging.Reset();
//             PurchStaging.SetRange("Document Type", PurchHdrQry.Document_Type);
//             PurchStaging.SetRange("No.", PurchHdrQry.Document_No_);
//             PurchStaging.SetRange("Posted Document No.", PurchHdrQry.PostedDocNo);
//             PurchStaging.SetRange("Vendor No.", PurchHdrQry.VendorNo);
//             PurchStaging.SetRange("Vendor Invoice No.", PurchHdrQry.VendorInvoiceNo);
//             PurchStaging.SetRange(Exported, false);
//             PurchStaging.SetFilter(Quantity, '<%1', 0); //Negative qty for Undo Receipt
//             if PurchStaging.FindFirst() then begin
//                 clear(OStream);
//                 Clear(TempBlob);
//                 Clear(Content);
//                 Clear(Client);
//                 Clear(Response);
//                 Clear(ResponseTxt);
//                 Clear(ContentHeaders);
//                 Clear(Body);
//                 Clear(JsonBody);
//                 ContentHeaders.Clear();
//                 Content.Clear();
//                 Response.Content().Clear();
//                 // export file into stream
//                 TempBlob.CreateOutStream(Ostream);
//                 Clear(J1);
//                 Clear(J2);
//                 Clear(J3);
//                 //Add JsonObject Properties
//                 J1.Add('SourceSystem', 'BC');
//                 J1.Add('CopiedDateTime', PurchHdrQry.PostingDate);
//                 J2.Add('Metadata', J1.AsToken());
//                 //Header Information               
//                 J3.Add('Purchase Order No.', PurchHdrQry.Document_No_);
//                 J3.Add('Purchase Receipt No.', PurchHdrQry.PostedDocNo);
//                 J3.Add('Vendor No.', PurchStaging."Vendor No.");
//                 J3.Add('Vendor Invoice No.', PurchHdrQry.VendorInvoiceNo);
//                 J3.Add('Pay-To Vendor No.', PurchHdrQry.PayToVendorNo);
//                 J3.Add('Location Code', PurchStaging.Location);
//                 J3.Add('Incoterms', PurchStaging.Incoterms);
//                 //J3.Add('CostCenterDim', PurchStaging."Shortcut Dimension 1 Code");
//                 //J3.Add('CostObjectDim', PurchStaging."Shortcut Dimension 2 Code");
//                 J3.Add('PostingDate', (Format(PurchHdrQry.PostingDate, 0, 9) + 'T00:00:00.000Z'));
//                 J3.Add('CurrencyCode', PurchStaging."Currency Code");
//                 J3.Add('Orderer No.', PurchStaging."Orderer No.");
//                 J3.Add('Purchaser Group', PurchStaging."Purchaser Group");
//                 J3.Add('NoOfLines', PurchHdrQry.Line_Count);
//                 //Add the Dimensions
//                 i := 1;
//                 DimenSetEntry.Reset();
//                 DimenSetEntry.SetRange("Dimension Set ID", PurchStaging."Dimension Set ID");
//                 if DimenSetEntry.FindSet() then
//                     repeat
//                         tblDimension.get(DimenSetEntry."Dimension Code");
//                         if DimenSetEntry."Dimension Code" = 'IC PARTNER' then begin
//                             ICPartnerMapping.get(DimenSetEntry."Dimension Value Code");
//                             J3.Add(tblDimension.Name, ICPartnerMapping."FSCM IC Partner Code");
//                         end
//                         else
//                             J3.Add(tblDimension.Name, DimenSetEntry."Dimension Value Code");
//                         i += 1;
//                     until DimenSetEntry.next = 0;
//                 //Add the Receipt Lines
//                 J3.Add('Lines', PurchUndoLinesToJson(PurchHdrQry));
//                 J2.Add('Header', J3.AsToken());
//                 Ostream.WriteText(format(J2));
//                 Clear(IStream);
//                 TempBlob.CreateInStream(IStream);
//                 if not TempBlob.HasValue() then Error('File isEmpty!');
//                 J2.WriteTo(JsonBody);
//                 Body := JsonBody;
//                 Content.WriteFrom(Body);
//                 PurchIntegrationSetup.Get('UNDO');
//                 OAuth2.GetAccessTokenAzureBus(AccessToken, PurchIntegrationSetup."Client ID", PurchIntegrationSetup.Scope, PurchIntegrationSetup."Client Secret", PurchIntegrationSetup."Grant Type", PurchIntegrationSetup."Resouce URL", PurchIntegrationSetup."OAuth Token URL");
//                 Content.GetHeaders(ContentHeaders);
//                 ContentHeaders.Remove('Content-Type');
//                 ContentHeaders.Remove('Charset');
//                 ContentHeaders.Add('Content-Type', 'application/json;type=entry;charset=utf-8');
//                 Client.DefaultRequestHeaders.TryAddWithoutValidation('Authorization', 'Bearer ' + AccessToken);
//                 Client.DefaultRequestHeaders.Add('accept', 'application/json');
//                 JsonBody := CopyStr(JsonBody, 2, StrLen(JsonBody) - 2);
//                 // Send message to azure service bus queue:             
//                 if Client.Post(PurchIntegrationSetup."Web Service URL", Content, Response) then begin
//                     if Response.IsSuccessStatusCode() then begin
//                         Response.Content().ReadAs(ResponseTxt);
//                         //PurchStaging.Status := PurchStaging.Status::"In-Progress";
//                         //PurchStaging.Modify();
//                     end
//                     else begin
//                         Response.Content().ReadAs(ResponseTxt);
//                         PurchStaging.Reset();
//                         PurchStaging.SetRange("Document Type", PurchHdrQry.Document_Type);
//                         PurchStaging.SetRange("No.", PurchHdrQry.Document_No_);
//                         PurchStaging.SetRange("Posted Document No.", PurchHdrQry.PostedDocNo);
//                         PurchStaging.SetRange("Vendor No.", PurchHdrQry.VendorNo);
//                         PurchStaging.SetRange("Vendor Invoice No.", PurchHdrQry.VendorInvoiceNo);
//                         PurchStaging.SetRange(Exported, false);
//                         PurchStaging.SetFilter(Quantity, '<%1', 0); //Negative qty for Undo Receipt
//                         if PurchStaging.FindSet() then begin
//                             repeat // if ResponseTxt <> '' then
//                                 //     PurchStaging.modifyall("Error Message", CopyStr(ResponseTxt, 1, 1000))
//                                 // else
//                                 //     PurchStaging.modifyall("Error Message", CopyStr(GetLastErrorText, 1, 1000));
//                                 if ResponseTxt <> '' then
//                                     PurchStaging."Error Message" := CopyStr(ResponseTxt, 1, 1000)
//                                 else
//                                     PurchStaging."Error Message" := CopyStr(GetLastErrorText, 1, 1000);
//                                 PurchStaging."Retry Count" += 1;
//                                 PurchStaging.Modify();
//                             until PurchStaging.Next() = 0;
//                         end;
//                     end;
//                 end;
//             end;
//         end;
//     end;
//     //GITL_PG_POLIneIntegration_2023++
//     /*Commented_22012025
//     procedure GenerateUploadPurchLineChange()
//     var
//         PurchStaging: Record POLineIntegrationTableBETT;
//         TempBlob: Codeunit "Temp Blob";
//         PurchHdrQry: Query POLineUpdateStagHeaderBETT;
//         Ostream: OutStream;
//         IStream: InStream;
//         J1: JsonObject;
//         J2: JsonObject;
//         J3: JsonObject;
//         JsonBody: Text;
//         Body: Text[2048];
//         OAuth2: Codeunit OAuthTwoBETT;
//         ContentHeaders: HttpHeaders;
//         Content: HttpContent;
//         Client: HttpClient;
//         Response: HttpResponseMessage;
//         ResponseTxt: Text[2048];
//         AccessToken: Text;
//         PurchIntegrationSetup: Record "IS Purch. Integ Setup BETT";
//         VendorMapping: Record "Vendor MappingBETT";
//         DimenSetEntry: Record "Dimension Set Entry";
//         tblDimension: Record Dimension;
//         i: Integer;
//         ICPartnerMapping: Record "ICPartner MappingBETT";
//         RecPurchHeader: Record "Purchase Header";

//     begin
//         PurchStaging.SetRange(Exported, false);
//         if PurchStaging.IsEmpty() then
//             exit;
//         PurchHdrQry.TopNumberOfRows(1);
//         if not PurchHdrQry.Open() then
//             exit;

//         PurchStaging.Reset();


//         while PurchHdrQry.Read() do begin
//             PurchStaging.Reset();
//             PurchStaging.SetRange(PurchId, PurchHdrQry.Document_No_);
//             PurchStaging.SetRange(PurchParmNum, PurchHdrQry.PostedDocNo);
//             PurchStaging.SetRange(PurchStaging.OrderAccount, PurchHdrQry.OrderAccount);
//             PurchStaging.SetRange(Exported, false);
//             if PurchStaging.FindFirst() then begin

//                 clear(OStream);
//                 Clear(TempBlob);
//                 Clear(Content);
//                 Clear(Client);
//                 Clear(Response);
//                 Clear(ResponseTxt);
//                 Clear(ContentHeaders);
//                 Clear(Body);
//                 Clear(JsonBody);
//                 ContentHeaders.Clear();
//                 Content.Clear();
//                 Response.Content().Clear();

//                 // export file into stream
//                 TempBlob.CreateOutStream(Ostream);

//                 Clear(J1);
//                 Clear(J2);
//                 Clear(J3);
//                 //PG_newPOLINe++////////////////////////////////////////////////////////////////
//                 //Add JsonObject Properties

//                 J1.Add('SourceSystem', 'BC');
//                 J1.Add('CopiedDateTime', PurchStaging."Posting Date BETT");
//                 J2.Add('Metadata', J1.AsToken());
//                 //Header Information               
//                 J3.Add('Purchase Order No.', PurchHdrQry.Document_No_);
//                 J3.Add('Purchase Receipt No.', PurchHdrQry.PostedDocNo);
//                 J3.Add('Vendor No.', PurchStaging.OrderAccount);
//                 J3.Add('PostingDate', (Format(PurchStaging."Posting Date BETT", 0, 9) + 'T00:00:00.000Z'));
//                 J3.Add('NoOfLines', PurchStaging.Count);
//                 J3.Add('Lines', PurchLinesUpdateToJson(PurchHdrQry));
//                 //Add the Receipt Lines
//                 //J3.Add('Lines', PurchLinesUpdateToJson(PurchHdrQry));

//                 J2.Add('Header', J3.AsToken());

//                 Ostream.WriteText(format(J2));

//                 Clear(IStream);

//                 TempBlob.CreateInStream(IStream);
//                 if not TempBlob.HasValue() then
//                     Error('File isEmpty!');

//                 TempBlob.CreateInStream(Instr);
//                 TempBlob.CreateOutStream(OutStr);
//                 J2.WriteTo(JsonBody);



//                 J2.WriteTo(OutStr);
//                 OutStr.WriteText(Results);
//                 Instr.ReadText(Results);
//                 DownloadFromStream(Instr, 'DownloadJSOnData', '', '', FileN);
//                 Clear(Response);
//                 Body := JsonBody;
//                 Content.WriteFrom(Body);
//                 PurchIntegrationSetup.Get('POLINE');
//                 OAuth2.GetAccessTokenAzureBus(AccessToken, PurchIntegrationSetup."Client ID", PurchIntegrationSetup.Scope, PurchIntegrationSetup."Client Secret",
//                                 PurchIntegrationSetup."Grant Type", PurchIntegrationSetup."Resouce URL", PurchIntegrationSetup."OAuth Token URL");

//                 Content.GetHeaders(ContentHeaders);
//                 ContentHeaders.Remove('Content-Type');
//                 ContentHeaders.Remove('Charset');

//                 ContentHeaders.Add('Content-Type', 'application/json;type=entry;charset=utf-8');
//                 Client.DefaultRequestHeaders.TryAddWithoutValidation('Authorization', 'Bearer ' + AccessToken);
//                 Client.DefaultRequestHeaders.Add('accept', 'application/json');
//                 JsonBody := CopyStr(JsonBody, 2, StrLen(JsonBody) - 2);

//                 // Send message to azure service bus queue:             
//                 if Client.Post(PurchIntegrationSetup."Web Service URL", Content, Response) then begin
//                     Count1 := Count1 + 1;
//                     if Response.IsSuccessStatusCode() then begin
//                         Response.Content().ReadAs(ResponseTxt);

//                     end else begin
//                         Response.Content().ReadAs(ResponseTxt);
//                         PurchStaging.Reset();
//                         PurchStaging.SetRange(Exported, false);
//                         PurchStaging.SetRange(PurchStaging.PurchId, PurchHdrQry.Document_No_);
//                         PurchStaging.SetRange(PurchStaging.PurchParmNum, PurchHdrQry.PostedDocNo);
//                         PurchStaging.SetRange(PurchStaging.OrderAccount, PurchHdrQry.OrderAccount);
//                         if PurchStaging.FindSet() then begin
//                             repeat

//                                 if ResponseTxt <> '' then
//                                     PurchStaging."Error Message" := CopyStr(ResponseTxt, 1, 1000)
//                                 else
//                                     PurchStaging."Error Message" := CopyStr(GetLastErrorText, 1, 1000);
//                                 PurchStaging."Retry Count" += 1;
//                                 PurchStaging.Modify();
//                             until PurchStaging.Next() = 0;
//                         end;
//                     end;
//                 end;
//                 //until PurchStaging.Next() = 0;
//             end;
//         end;
//     end;
//     //PGnewPOLIne++
// */
//     //    end;
//     local procedure PurchLinesToJson(StagingHdrQury: Query ISPurchDocStagingHeaderBETT): JsonArray
//     var
//         PurchLine: Record "IS Purchase Doc. Staging BETT";
//         JPurchLines: JsonArray;
//     begin
//         PurchLine.Reset();
//         PurchLine.SetRange("Document Type", StagingHdrQury.Document_Type);
//         PurchLine.SetRange("No.", StagingHdrQury.Document_No_);
//         PurchLine.SetRange("Posted Document No.", StagingHdrQury.PostedDocNo);
//         PurchLine.SetRange("Vendor No.", StagingHdrQury.VendorNo);
//         PurchLine.SetRange("Vendor Invoice No.", StagingHdrQury.VendorInvoiceNo);
//         PurchLine.SetRange(Exported, false);
//         if PurchLine.FindSet() then
//             repeat
//                 AddPurchLineToJson(PurchLine, JPurchLines);
//                 PurchLine.Exported := true;
//                 PurchLine."Sent DateTime" := CurrentDateTime;
//                 PurchLine.Modify();
//             until PurchLine.Next() = 0;
//         exit(JPurchLines);
//     end;

//     local procedure PurchUndoLinesToJson(StagingHdrQury: Query ISPurchDocStagingHeaderBETT): JsonArray
//     var
//         PurchLine: Record "IS Purchase Doc. Staging BETT";
//         JPurchLines: JsonArray;
//     begin
//         PurchLine.Reset();
//         PurchLine.SetRange("Document Type", StagingHdrQury.Document_Type);
//         PurchLine.SetRange("No.", StagingHdrQury.Document_No_);
//         PurchLine.SetRange("Posted Document No.", StagingHdrQury.PostedDocNo);
//         PurchLine.SetRange("Vendor No.", StagingHdrQury.VendorNo);
//         PurchLine.SetRange("Vendor Invoice No.", StagingHdrQury.VendorInvoiceNo);
//         PurchLine.SetRange(Exported, false);
//         PurchLine.SetFilter(Quantity, '<%1', 0); //Negative qty for Undo Receipt
//         if PurchLine.FindSet() then
//             repeat
//                 AddPurchLineToJson(PurchLine, JPurchLines);
//                 PurchLine.Exported := true;
//                 PurchLine."Sent DateTime" := CurrentDateTime;
//                 PurchLine.Modify();
//             until PurchLine.Next() = 0;
//         exit(JPurchLines);
//     end;

//     local procedure AddPurchLineToJson(PurchLine: Record "IS Purchase Doc. Staging BETT"; JPurchLines: JsonArray)
//     var
//         JPurchLine: JsonObject;
//     begin
//         // Purch Line Attributes
//         JPurchLine.Add('Type', PurchLine.Type);
//         JPurchLine.Add('Line No.', PurchLine."Line No.");
//         JPurchLine.Add('ItemNo', PurchLine."Item No.");
//         JPurchLine.Add('Procurement Prod. Category Name', PurchLine."Procurement Pro. Category No.");
//         JPurchLine.Add('UnitPrice', PurchLine."Direct Unit Cost");
//         JPurchLine.Add('Quantity', PurchLine.Quantity);
//         JPurchLine.Add('Ordered Qty', PurchLine."Ordered Qty");
//         JPurchLine.Add('Location', PurchLine.Location);
//         JPurchLine.Add('Order Line No.', PurchLine."Order Line No.");
//         JPurchLines.Add(JPurchLine);
//     end;
//     /* //Commented_22012025
//         local procedure PurchLinesUpdateToJson(StagingHdrQury: Query POLineUpdateStagHeaderBETT): JsonArray
//         var
//             PurchLine: Record POLineIntegrationTableBETT;
//             JPurchLines: JsonArray;
//         begin
//             PurchLine.Reset();
//             //PurchLine.SetRange("Document Type", StagingHdrQury.Document_Type);
//             PurchLine.SetRange(PurchId, StagingHdrQury.Document_No_);
//             PurchLine.SetRange(PurchParmNum, StagingHdrQury.PostedDocNo);
//             PurchLine.SetRange(OrderAccount, StagingHdrQury.OrderAccount);
//             //PurchLine.SetRange("Vendor Invoice No.", StagingHdrQury.VendorInvoiceNo);
//             PurchLine.SetRange(Exported, false);
//             //PurchLine.SetFilter(Quantity, '<%1', 0); //Negative qty for Undo Receipt
//             if PurchLine.FindSet() then
//                 repeat
//                     AddPurchLineUpdateToJson(PurchLine, JPurchLines);
//                     PurchLine.Exported := true;
//                     PurchLine."Sent DateTime" := CurrentDateTime;
//                     PurchLine.Modify();
//                 until PurchLine.Next() = 0;
//             exit(JPurchLines);
//         end;

//         local procedure AddPurchLineUpdateToJson(PurchLine: Record POLineIntegrationTableBETT; JPurchLines: JsonArray)
//         var
//             JPurchLine: JsonObject;
//         begin
//             // Purch Line Attributes

//             //Line Information 
//             JPurchLine.Add('dataAreaID', PurchLine.dataAreaId);
//             JPurchLine.Add('EMSPOType', PurchLine.EMSPOType);
//             JPurchLine.Add('PurchId', PurchLine.PurchId);
//             JPurchLine.Add('LineNumber', PurchLine.LineNumber);
//             JPurchLine.Add('OrderAccount', PurchLine.OrderAccount);
//             JPurchLine.Add('PurchParmNum', PurchLine.PurchParmNum);
//             JPurchLine.Add('PurchParmTransDate', CurrentDateTime);
//             JPurchLine.Add('PurchPrice', PurchLine.PurchPrice);
//             JPurchLine.Add('ProcessType', PurchLine." ProcessType");
//             JPurchLines.Add(JPurchLine);
//         end;
//     */
//     var
//         FileN: Text;
//         Results: Text;
//         Instr: InStream;
//         OutStr: OutStream;
//         Count1: Integer;
// }
