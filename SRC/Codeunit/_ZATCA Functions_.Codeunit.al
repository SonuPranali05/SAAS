codeunit 99900 "ZATCA Functions"
{
    trigger OnRun()
    var
        doc: text;
    begin
        //CreateXML(0,'1',bbb);
        eInvoiceAPISetup.GET();
        if eInvoiceAPISetup."ZATCA Enabled" = false then exit;
        CreateJSON(GlobalDocTypeCT::Invoice, doc, Base64InvoiceRes, 'loc');
    end;
    var eInvoiceAPISetup: Record "ZATCA e-Invoice Setup";
    GLSetup: Record "General Ledger Setup";
    CompInfo: Record "Company Information";
    InvoiceNumber: Code[20];
    BillingRefNo: Code[20];
    OrderReferenceNo: code[40];
    UniqueInvIdentifier: Text;
    PostingDate: Date;
    PostingTime: Time;
    InvoiceTypeCode: Code[20];
    InvoiceTypename: Code[20];
    ReasonCode: text[120];
    DocumentCurrencyCode: Code[20];
    SellerCRNO: Code[20];
    SellerAddress: Text[100];
    SellerAddress2: Text[50];
    SellerCityName: Text[30];
    SellerCityNameArabic: text[50];
    SellerPostcode: Code[20];
    SellerCountryCode: Code[2];
    SellerVATRegNo: Code[20];
    SellerName: Text[100];
    SellerNameArabic: text[100];
    SellerAddressArabic: text[100];
    SellerAddressArabic2: text[100];
    SellerPlotNo: text[10];
    SellerDistrictArabic: text[100];
    SellerDistrict: text[100];
    SellerStateArabic: text[100];
    SellerState: text[100];
    BuyerCRNO: Code[30];
    BuyerAddress: Text[100];
    BuyerAddress2: Text[50];
    BuyerCityName: Text[30];
    BuyerCityNameArabic: text[30];
    BuyerPostcode: Code[20];
    BuyerCountryCode: Code[2];
    BuyerVATRegNo: Text[20];
    BuyerName: Text[100];
    BuyerNameArabic: Text[100];
    BuyerAddressArabic: text[100];
    BuyerAddressArabic2: text[100];
    BuyerPlotNo: text[10];
    BuyerBuildingNo: text[50];
    BuyerDistrictArabic: text[100];
    BuyerDistrict: text[100];
    BuyerStateArabic: text[100];
    BuyerState: text[100];
    InvoiceDiscountAmount: Decimal;
    "FirstLineVAT%": Decimal;
    TotalVATAmount: Decimal;
    TotalVATBaseAmt: Decimal;
    LineAmt: Decimal;
    Amt: Decimal;
    TempBlob: codeunit "Temp Blob";
    AmtInclVAT: Decimal;
    FileName: Text;
    InstrXML: InStream;
    OutStrXML: OutStream;
    WriteTxtXML: Text;
    InvoiceXML: Text;
    Base64InvoiceRes: Text;
    gFileName: Text;
    RootNode: XmlElement;
    XMLResultDoc: XmlDocument;
    XMLResponseDoc: XmlDocument;
    Namespace: Text[1024];
    StringBuilder: TextBuilder;
    StringWriter: TextBuilder;
    //GlobalNULL: Variant;
    GlobalNULL: JsonValue;
    ZATCAeInvoiceSetup: Record "ZATCA e-Invoice Setup";
    ZATCAeInvoiceReference: Record "ZATCA eInvoice Reference";
    SalCrHeader: Record "Sales Cr.Memo Header";
    Base64Convert: Codeunit "Base64 Convert";
    //Temp1: ;
    Language: Record Language;
    txtstr: Text;
    SalesCreditDescription: Text[20];
    ImportExportCode: Code[20];
    VATPostingSetup: Record "VAT Posting Setup";
    GLAccount: Record 15;
    ChargeItem: Boolean;
    ZATCACode: Code[30];
    Lineamount: Decimal;
    RecZATCACode: Record "ZATCA CODE";
    ZATCAdesc: Text[100];
    Salinheader: Record "Sales Invoice Header";
    PrepayNo: Code[30];
    PrepaymentAmount: DECIMAL;
    PrePaylineamt: Decimal;
    VATClause: Record "VAT Clause";
    VATCode: Code[20];
    VATDescription: Text[100];
    CreditReason: text[100];
    DeliveryDate: Date;
    SarVatAmt: Decimal;
    TAXamountH: Decimal;
    RoundAmountH: Decimal;
    CrNReasonCodeDesc: Text;
    CrNReasonCodeArabicDesc: text;
    RecReasonCode: Record "Reason Code";
    sellerBuildingNo: Text;
    SchemeID: code[15];
    PrepayGuidDesc: Text;
    Declaration: XmlDeclaration;
    XmlDoc: XmlDocument;
    Elements: XmlElement;
    Element: XmlElement;
    ElementItem: XmlElement;
    Comment: XmlComment;
    e, i: Integer;
    XmlData: Text;
    XmlWriteOptions: XmlWriteOptions;
    XMLDec: XmlDeclaration;
    RootElement: XmlElement;
    ParentElement: XmlElement;
    InvoiceLineElement: XmlElement;
    ChildElement: XmlElement;
    //clear tax
    //ScriptDatatypeMgmt: Codeunit "Script Data Type Mgmt.";
    SalesInvoiceHeader: Record 112;
    //TaxTypeObjHelper: Codeunit "Tax Type Object Helper";
    Component: text;
    IGSTAmount: Decimal;
    SGSTAmount: Decimal;
    CGSTAmount: Decimal;
    ////DocType: Enum "Tax Document";
    ////TaxType: Enum "Type of Tax";
    ComponentJobject: JsonObject;
    SalesCrMemoHeader: Record 114;
    ServInvHeader: Record 5992;
    ServCrMemoHeader: Record 5994;
    PurchCrMemoHdr: Record 124;
    JsonTextWriter: JsonObject;
    EInvoice: JsonObject;
    einvoiceheader: JsonObject;
    EInvoice_ID: JsonObject;
    EInvoice_InvoiceTypeCode: JsonObject;
    jsonobjectorderitem: JsonObject;
    jsonobjectorderitemarray: JsonArray;
    jsontext: text;
    UnRegCusrErr: Label 'E-Invoicing is not applicable for Unregistered Customer.';
    RecIsEmptyErr: Label 'Record variable uninitialized.';
    IsInvoice: Boolean;
    SalesLinesErr: Label 'E-Invoice allowes only 1000 lines per Invoice. Current transaction is having %1 lines.', Comment = '%1 = Sales Lines count';
    DocumentNo: Text[20];
    postdate: date;
    TransferShipmentHeader: Record 5744;
    IsCreditMemo: Boolean;
    IsTransferShipment: Boolean;
    InvoiceLineJsonArray: JsonArray;
    IsServInvoice: Boolean;
    IsServCrMemo: Boolean;
    IsPurchCrMemo: Boolean;
    WinDialogue: Dialog;
    Text001: Label 'Generating E-Invoice #1#######\';
    txtProgress: Text;
    GIntAction: Integer;
    Text002: Label 'Cancelling E-Invoice #1#######\';
    GPreviewOnly: Boolean;
    buyeridcodetype: code[20];
    buyerid: Text[100];
    TransferShipmentLine: Record 5745;
    intpin: Integer;
    UnitOfMeasure: Record 204;
    TrsnTo: Record 14;
    TrnsFrm: Record 14;
    TrnfGSSame: Label 'This is not applicable transaction for e-Invoice.';
    RecZATCAClauseCode: record "ZATCA Clause CODE" temporary;
    procedure GetUniqueIdentifier(DocType: Enum GlobalDocTypeCT; DocNo: Code[20]): Text var
        Customer: Record Customer;
        CountryRegion: Record "Country/Region";
        VATEntry: Record "VAT Entry";
        PostCode: Record "Post Code";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceInvoiceLine: Record "Service Invoice Line";
        ServiceCrMemoHeader: Record "Service Cr.Memo Header";
        ServiceCrMemoLine: Record "Service Cr.Memo Line";
        Len: Integer;
    begin
        CASE DocType OF DocType::Invoice: BEGIN
            SalesInvoiceHeader.GET(DocNo);
            EXIT(ReplaceString(ReplaceString(FORMAT(SalesInvoiceHeader."Unique Invoice ID"), '{', ''), '}', ''));
        END;
        DocType::"Credit Memo": BEGIN
            SalesCrMemoHeader.GET(DocNo);
            EXIT(ReplaceString(ReplaceString(FORMAT(SalesCrMemoHeader."Unique Credit Memo ID"), '{', ''), '}', ''));
        END;
        DocType::"Debit Note": BEGIN
            SalesInvoiceHeader.GET(DocNo);
            EXIT(ReplaceString(ReplaceString(FORMAT(SalesInvoiceHeader."Unique Invoice ID"), '{', ''), '}', ''));
        END;
        DocType::"Service Invoice": BEGIN
            ServiceInvHeader.GET(DocNo);
            EXIT(ReplaceString(ReplaceString(FORMAT(ServiceInvHeader.ID), '{', ''), '}', ''));
        END;
        DocType::"Service Credit Memo": BEGIN
            ServiceCrMemoHeader.GET(DocNo);
            EXIT(ReplaceString(ReplaceString(FORMAT(ServiceCrMemoHeader.ID), '{', ''), '}', ''));
        END;
        END;
    end;
    local procedure WriteHeader()
    begin
        ZATCAeInvoiceSetup.GET();
        ZATCAeInvoiceSetup.TESTFIELD("Reporting Version");
        EInvoice.Add('ProfileID', ZATCAeInvoiceSetup."Reporting Version");
        EInvoice_ID.add('en', InvoiceNumber);
        EInvoice_ID.add('ar', InvoiceNumber);
        EInvoice.Add('ID', EInvoice_ID);
        clear(EInvoice_ID);
        EInvoice_InvoiceTypeCode.ADD('name', InvoiceTypename);
        EInvoice_InvoiceTypeCode.ADD('value', InvoiceTypeCode);
        EInvoice.Add('InvoiceTypeCode', EInvoice_InvoiceTypeCode);
        EInvoice.Add('IssueDate', FORMAT(PostingDate, 0, '<Year4>-<Month,2>-<Day,2>'));
        EInvoice.Add('IssueTime', FORMAT(PostingTime, 0, '<Hours24,2><Filler Character,0>:<Minutes,2><Filler Character,0>:<Seconds,2><Filler Character,0>'));
    end;
    local procedure InitialzeDocument(pDocType: Enum GlobalDocTypeCT; pDocNo: Code[20])
    var
        Customer: Record Customer;
        CountryRegion: Record "Country/Region";
        VATEntry: Record "VAT Entry";
        PostCode: Record "Post Code";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceInvLine: Record "Service Invoice Line";
        ServiceCrMemoHeader: Record "Service Cr.Memo Header";
        ServiceCrMemoLine: Record "Service Cr.Memo Line";
        Len: Integer;
        SalesShipmentHeader: Record "Sales Shipment Header";
        MultipleShipExist: Boolean;
        TempSalesShptLine: Record "Sales Shipment Line" temporary;
        NominalInvoice: Boolean;
        IsB2CInvoice: boolean;
    begin
        IsB2CInvoice:=FALSE;
        GLSetup.GET();
        CompInfo.GET();
        CASE pDocType OF pDocType::Invoice: BEGIN
            IF SalesInvoiceHeader.GET(pDocNo)THEN;
            SalesInvoiceHeader.LOCKTABLE();
            Customer.GET(SalesInvoiceHeader."Bill-to Customer No.");
            OrderReferenceNo:=SalesInvoiceHeader."Order No.";
            //IF (SalesInvoiceHeader."VAT Registration No." = '') AND (Customer."Country/Region Code" = 'SA') THEN
            IF Customer."Customer Type" = Customer."Customer Type"::B2C then IsB2CInvoice:=true;
            InvoiceNumber:=SalesInvoiceHeader."No.";
            UniqueInvIdentifier:=GetUniqueIdentifier(pDocType, pDocNo);
            PostingDate:=SalesInvoiceHeader."Posting Date";
            PostingTime:=DT2TIME(CURRENTDATETIME);
            MultipleShipExist:=false;
            NominalInvoice:=false;
            GetShipmentLines(SalesInvoiceHeader, MultipleShipExist);
            SalesInvoiceHeader.CalcFields("Amount Including VAT");
            if SalesInvoiceHeader."Amount Including VAT" = 0 then NominalInvoice:=true
            else
                NominalInvoice:=false;
            IF SalesInvoiceHeader."Prepayment Invoice" THEN InvoiceTypeCode:='386'
            ELSE
                InvoiceTypeCode:='388';
            IF CountryRegion.GET(Customer."Country/Region Code")THEN;
            ////IF CountryRegion."ISO Code" <> 'SA' THEN
            ////    InvoiceTypename := '0100100'
            ////ELSE
            if MultipleShipExist then InvoiceTypename:='0100010'
            else if NominalInvoice then InvoiceTypename:='0101000'
                else
                    InvoiceTypename:='0100000';
            IF IsB2CInvoice THEN begin
                InvoiceTypeCode:='388';
                InvoiceTypename:='0200000';
            end;
            IF SalesInvoiceHeader."Currency Code" <> '' THEN DocumentCurrencyCode:=SalesInvoiceHeader."Currency Code"
            ELSE
                DocumentCurrencyCode:=GLSetup."LCY Code";
            //Seller
            SellerCRNO:=CompInfo."VAT Registration No.";
            SellerAddress:=CompInfo.Address;
            SellerAddress2:=CompInfo."Address 2";
            SellerCityName:=CompInfo.City;
            sellerBuildingNo:=compinfo."Building No";
            PostCode.RESET();
            PostCode.SETRANGE(Code, CompInfo."Post Code");
            PostCode.SETRANGE(City, CompInfo.City);
            PostCode.FINDFIRST();
            PostCode.TESTFIELD("KSA Postal Code");
            SellerPostcode:=PostCode."KSA Postal Code";
            SellerCityNameArabic:=Postcode."City Arabic";
            CountryRegion.GET(CompInfo."Country/Region Code");
            SellerCountryCode:=CountryRegion."ISO Code";
            SellerVATRegNo:=CompInfo."VAT Registration No.";
            SellerName:=CompInfo.Name;
            SellerNameArabic:=CompInfo."Name 2";
            SellerAddressArabic:=CompInfo."Address Arabic";
            SellerAddressArabic2:=CompInfo."Address Arabic2";
            SellerPlotNo:=CompInfo.PlotNo;
            SellerDistrictArabic:=CompInfo."District Arabic";
            SellerDistrict:=CompInfo."District Name";
            SellerStateArabic:=CompInfo."State Arabic";
            SellerState:=CompInfo.state;
            if customer."Buyer ID Type" <> '' then begin
                buyeridcodetype:=Customer."Buyer ID Type";
                Customer.TestField("Buyer ID");
            end
            else
            begin
                buyeridcodetype:='';
            end;
            BuyerCRNO:=Customer."Buyer ID";
            IF BuyerCRNO = '' THEN BuyerCRNO:=Customer."VAT Registration No.";
            BuyerAddress:=Customer.Address;
            //BuyerAddress2 := Customer."Address 2";
            BuyerAddress2:=Customer."House/Apartment No.";
            BuyerCityName:=Customer.City;
            //SchemeID := Customer.GLN;
            SchemeID:=Customer."Buyer ID";
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                PostCode.RESET();
                PostCode.SETRANGE(Code, Customer."Post Code");
                PostCode.SETRANGE(City, Customer.City);
                PostCode.FINDFIRST();
                PostCode.TESTFIELD("KSA Postal Code");
                ////SellerCityNameArabic := Postcode."City Arabic";
                BuyerCityNameArabic:=Postcode."City Arabic"; //CT Mapping
                BuyerPostcode:=PostCode."KSA Postal Code";
            end;
            BuyerVATRegNo:=Customer."VAT Registration No.";
            BuyerName:=Customer.Name;
            //Start CT Mapping
            BuyerNameArabic:=Customer."Name 2";
            BuyerAddress:=Customer.Address;
            BuyerAddressArabic:=Customer."Address Arabic";
            BuyerAddressArabic2:=Customer."Address 2 Arabic";
            BuyerDistrict:=Customer.District;
            BuyerDistrictArabic:=Customer."District Arabic";
            BuyerPlotNo:=Customer.PlotNo;
            BuyerStateArabic:=Customer.state;
            BuyerState:=Customer."State Arabic";
            BuyerBuildingNo:=Customer."House/Apartment No.";
            //Stop CT Mapping
            IF CountryRegion.GET(Customer."Country/Region Code")THEN;
            BuyerCountryCode:=CountryRegion."ISO Code";
            If SalesInvoiceHeader."Ship-to Code" <> '' then begin
                BuyerAddress:=SalesInvoiceHeader."Ship-to Address";
                BuyerCityName:=SalesInvoiceHeader."Ship-to City";
                IF CountryRegion.GET(SalesInvoiceHeader."Ship-to Country/Region Code")THEN;
                BuyerCountryCode:=CountryRegion."ISO Code";
                BuyerName:=SalesInvoiceHeader."Ship-to Name";
                BuyerNameArabic:=SalesInvoiceHeader."Ship-to Name 2"; //CT Mapping
                if Customer."Customer Type" = Customer."Customer Type"::B2B THEN BEGIN
                    PostCode.RESET();
                    PostCode.SETRANGE(Code, SalesInvoiceHeader."Ship-to Post Code");
                    PostCode.SETRANGE(City, SalesInvoiceHeader."Ship-to City");
                    PostCode.FINDFIRST();
                    PostCode.TESTFIELD("KSA Postal Code");
                    BuyerPostcode:=PostCode."KSA Postal Code";
                    BuyerCityNameArabic:=Postcode."City Arabic"; //CT Mapping
                END;
            end;
            SalesInvoiceHeader.CALCFIELDS("Invoice Discount Amount");
            InvoiceDiscountAmount:=SalesInvoiceHeader."Invoice Discount Amount";
            VATEntry.RESET();
            VATEntry.SETCURRENTKEY("Document Type", "Document No.");
            VATEntry.SETRANGE("Document Type", VATEntry."Document Type"::Invoice);
            VATEntry.SETRANGE("Document No.", SalesInvoiceHeader."No.");
            IF VATEntry.FINDSET()THEN REPEAT if DocumentCurrencyCode = 'SAR' THEN begin
                        TotalVATBaseAmt+=VATEntry.Base;
                        TotalVATAmount+=VATEntry.Amount;
                    end;
                    SarVatAmt+=VATEntry.Amount;
                UNTIL VATEntry.NEXT() = 0;
            DeliveryDate:=SalesInvoiceHeader."Shipment Date";
            if DeliveryDate = 0D then DeliveryDate:=SalesInvoiceHeader."Posting Date";
            SalesInvoiceLine.RESET();
            SalesInvoiceLine.SETRANGE("Document No.", SalesInvoiceHeader."No.");
            SalesInvoiceLine.SETFILTER(Type, '<>%1', SalesInvoiceLine.Type::" ");
            IF SalesInvoiceLine.FINDSET()THEN BEGIN
                REPEAT IF NOT SalesInvoiceLine."Prepayment Line" THEN BEGIN
                        Amt+=SalesInvoiceLine.Amount;
                        AmtInclVAT+=SalesInvoiceLine."Amount Including VAT";
                    END;
                    IF DocumentCurrencyCode <> 'SAR' THEN begin
                        TotalVATBaseAmt+=SalesInvoiceLine."VAT Base Amount";
                        TotalVATAmount+=(SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount);
                    end;
                    Clear(RoundAmountH);
                    Clear(TAXamountH);
                    if not SalesInvoiceLine."Prepayment Line" then begin
                        TAXamountH:=((SalesInvoiceLine."Line Amount") * (SalesInvoiceLine."VAT %" / 100));
                        RoundAmountH:=SalesInvoiceLine."Line Amount" + (SalesInvoiceLine."Line Amount" * SalesInvoiceLine."VAT %" / 100);
                    end;
                    "FirstLineVAT%":=SalesInvoiceLine."VAT %";
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", SalesInvoiceLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF GLAccount.FINDFIRST THEN BEGIN
                        ChargeItem:=TRUE;
                        ZATCACode:=GLAccount."ZATCA Code";
                        Lineamount:=SalesInvoiceLine."Line Amount";
                        RecZATCACode.RESET;
                        RecZATCACode.SETRANGE(Number, GLAccount."ZATCA Code");
                        IF RecZATCACode.FINDFIRST THEN ZATCAdesc:=RecZATCACode.Name END
                    ELSE
                    BEGIN
                        IF NOT SalesInvoiceLine."Prepayment Line" THEN LineAmt+=SalesInvoiceLine."Line Amount";
                    END;
                    VATPostingSetup.RESET;
                    VATPostingSetup.SETRANGE("VAT Bus. Posting Group", SalesInvoiceLine."VAT Bus. Posting Group");
                    VATPostingSetup.SETRANGE("VAT Prod. Posting Group", SalesInvoiceLine."VAT Prod. Posting Group");
                    IF VATPostingSetup.FINDFIRST THEN begin
                        //start inserting grouping in new table
                        if VATPostingSetup."Tax Category" <> '' then begin
                            RecZATCAClauseCode.reset;
                            RecZATCAClauseCode.SetRange(TaxCategoryId, VATPostingSetup."Tax Category");
                            if RecZATCAClauseCode.FindFirst()then begin
                                RecZATCAClauseCode.TaxAmount+=SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount;
                                RecZATCAClauseCode.TaxBaseAmount+=SalesInvoiceLine.Amount;
                                RecZATCAClauseCode.Modify();
                            end
                            else
                            begin
                                RecZATCAClauseCode.Init();
                                RecZATCAClauseCode.TaxCategoryId:=VATPostingSetup."Tax Category";
                                RecZATCAClauseCode.TaxAmount:=SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount;
                                RecZATCAClauseCode.TaxBaseAmount:=SalesInvoiceLine.Amount;
                                RecZATCAClauseCode.TaxPercentage:=SalesInvoiceLine."VAT %";
                                if VATPostingSetup."Tax Category" <> 'S' then begin
                                    VATpostingSetup.TESTFIELD("VAT Clause Code");
                                    RecZATCAClauseCode.TaxExemptionReasonCode:=VATpostingSetup."VAT Clause Code";
                                    VATClause.reset;
                                    VATClause.setrange(Code, VATpostingSetup."VAT Clause Code");
                                    if VATClause.FindFirst()then RecZATCAClauseCode.TaxExemptionReasonDescription:=VATClause.Description;
                                end;
                                RecZATCAClauseCode.Insert();
                            end;
                        end;
                        //stop
                        ImportExportCode:=VATPostingSetup."Tax Category";
                        if ImportExportCode <> 'S' then begin
                            VATpostingSetup.TESTFIELD("VAT Clause Code");
                            VATCode:=VATpostingSetup."VAT Clause Code";
                            VATClause.reset;
                            VATClause.setrange(Code, VATpostingSetup."VAT Clause Code");
                            if VATClause.FindFirst()then VATDescription:=VATClause.Description;
                        end;
                    end;
                    IF SalesInvoiceLine."Prepayment Line" THEN BEGIN
                        Salinheader.RESET;
                        Salinheader.SETRANGE("Prepayment Order No.", SalesInvoiceHeader."Order No.");
                        IF Salinheader.FINDFIRST THEN BEGIN
                            PrepayNo:=Salinheader."No.";
                            PrepayGuidDesc:=ReplaceString(FORMAT(Salinheader."Unique Invoice ID"), '{', '');
                            PrepayGuidDesc:=ReplaceString(PrepayGuidDesc, '}', '');
                        END;
                        TotalVATBaseAmt:=TotalVATBaseAmt + SalesInvoiceLine."Line Amount";
                        TotalVATAmount:=TotalVATAmount + (SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount);
                        PrepaymentAmount+=-(SalesInvoiceLine."Amount Including VAT");
                        PrePaylineamt:=AmtInclVAT - PrepaymentAmount;
                    END
                    ELSE
                    BEGIN
                        PrepaymentAmount:=0;
                        PrePaylineamt:=AmtInclVAT;
                    END;
                UNTIL SalesInvoiceLine.NEXT() = 0;
            END;
        END;
        pDocType::"Credit Memo": BEGIN
            SalesCrMemoHeader.GET(pDocNo);
            SalesCrMemoHeader.LOCKTABLE();
            Customer.GET(SalesCrMemoHeader."Bill-to Customer No.");
            OrderReferenceNo:=SalesCrMemoHeader."Return Order No.";
            ReasonCode:=SalesCrMemoHeader."Reason Code";
            //IF (SalesCrMemoHeader."VAT Registration No." = '') AND (Customer."Country/Region Code" = 'SA') THEN
            IF Customer."Customer Type" = Customer."Customer Type"::B2C then IsB2CInvoice:=true;
            InvoiceNumber:=SalesCrMemoHeader."No.";
            UniqueInvIdentifier:=GetUniqueIdentifier(pDocType, pDocNo);
            PostingDate:=SalesCrMemoHeader."Posting Date";
            //PostingTime := DT2TIME(CURRENTDATETIME);
            PostingTime:=SalesCrMemoHeader."Posted Time";
            InvoiceTypeCode:='381';
            /* 
                    IF SalesCrMemoHeader."Prepayment Invoice" THEN
                        InvoiceTypeCode := '388'
                    ELSE
                        InvoiceTypeCode := '381';
                    
                    IF Customer."Country/Region Code" <> 'SA' THEN BEGIN
                        InvoiceTypename := '0100100';

                    END
                    ELSE BEGIN
                        InvoiceTypename := '0100000';
                    END;
                    */
            IF SalesCrMemoHeader."Prepayment Credit Memo" THEN InvoiceTypeCode:='386'
            ELSE
                InvoiceTypeCode:='381';
            IF CountryRegion.GET(Customer."Country/Region Code")THEN;
            ////IF CountryRegion."ISO Code" <> 'SA' THEN
            ////   InvoiceTypename := '0100100'
            ////ELSE
            if MultipleShipExist then InvoiceTypename:='0100010'
            else if NominalInvoice then InvoiceTypename:='0101000'
                else
                    InvoiceTypename:='0100000';
            IF IsB2CInvoice THEN begin
                InvoiceTypeCode:='381';
                InvoiceTypename:='0200000';
            end;
            IF SalesCrMemoHeader."Currency Code" <> '' THEN DocumentCurrencyCode:=SalesCrMemoHeader."Currency Code"
            ELSE
                DocumentCurrencyCode:=GLSetup."LCY Code";
            SellerCRNO:=CompInfo."VAT Registration No.";
            SellerAddress:=CompInfo.Address;
            SellerAddress2:=CompInfo."Address 2";
            SellerCityName:=CompInfo.City;
            sellerBuildingNo:=compinfo."Building No";
            IF Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                PostCode.RESET();
                PostCode.SETRANGE(Code, CompInfo."Post Code");
                PostCode.SETRANGE(City, CompInfo.City);
                PostCode.FINDFIRST();
                PostCode.TESTFIELD("KSA Postal Code");
                SellerCityNameArabic:=Postcode."City Arabic";
                SellerPostcode:=PostCode."KSA Postal Code";
            end;
            IF CountryRegion.GET(CompInfo."Country/Region Code")THEN;
            SellerCountryCode:=CountryRegion."ISO Code";
            SellerVATRegNo:=CompInfo."VAT Registration No.";
            SellerName:=CompInfo.Name;
            SellerNameArabic:=CompInfo."Name 2";
            SellerAddressArabic:=CompInfo."Address Arabic";
            SellerAddressArabic2:=CompInfo."Address Arabic2";
            SellerPlotNo:=CompInfo.PlotNo;
            SellerDistrictArabic:=CompInfo."District Arabic";
            SellerDistrict:=CompInfo."District Name";
            SellerStateArabic:=CompInfo."State Arabic";
            SellerState:=CompInfo.state;
            if customer."Buyer ID Type" <> '' then begin
                buyeridcodetype:=Customer."Buyer ID Type";
                Customer.TestField("Buyer ID");
            end
            else
            begin
                buyeridcodetype:='';
            end;
            BuyerCRNO:=Customer."Buyer ID";
            IF BuyerCRNO = '' THEN BuyerCRNO:=Customer."VAT Registration No.";
            BuyerAddress:=Customer.Address;
            //BuyerAddress2 := Customer."Address 2";
            BuyerAddress2:=Customer."House/Apartment No.";
            BuyerCityName:=Customer.City;
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                PostCode.RESET();
                PostCode.SETRANGE(Code, Customer."Post Code");
                PostCode.SETRANGE(City, Customer.City);
                PostCode.FINDFIRST();
                PostCode.TESTFIELD("KSA Postal Code");
                BuyerCityNameArabic:=Postcode."City Arabic"; //CT Mapping
                BuyerPostcode:=PostCode."KSA Postal Code";
            end;
            BuyerVATRegNo:=Customer."VAT Registration No.";
            BuyerName:=Customer.Name;
            BuyerStateArabic:=Customer.state;
            BuyerState:=Customer."State Arabic";
            //Start CT Mapping
            BuyerNameArabic:=Customer."Name 2";
            BuyerAddress:=Customer.Address;
            BuyerAddressArabic:=Customer."Address Arabic";
            BuyerAddressArabic2:=Customer."Address 2 Arabic";
            BuyerDistrict:=Customer.District;
            BuyerDistrictArabic:=Customer."District Arabic";
            BuyerPlotNo:=Customer.PlotNo;
            BuyerBuildingNo:=Customer."House/Apartment No.";
            //Stop CT Mapping
            IF CountryRegion.GET(Customer."Country/Region Code")THEN;
            BuyerCountryCode:=CountryRegion."ISO Code";
            If SalesCrMemoHeader."Ship-to Code" <> '' then begin
                BuyerAddress:=SalesCrMemoHeader."Ship-to Address";
                BuyerCityName:=SalesCrMemoHeader."Ship-to City";
                IF CountryRegion.GET(SalesCrMemoHeader."Ship-to Country/Region Code")THEN;
                BuyerCountryCode:=CountryRegion."ISO Code";
                BuyerName:=SalesCrMemoHeader."Ship-to Name";
                BuyerNameArabic:=SalesCrMemoHeader."Ship-to Name 2";
                if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                    PostCode.RESET();
                    PostCode.SETRANGE(Code, SalesCrMemoHeader."Ship-to Post Code");
                    PostCode.SETRANGE(City, SalesCrMemoHeader."Ship-to City");
                    PostCode.FINDFIRST();
                    PostCode.TESTFIELD("KSA Postal Code");
                    BuyerCityNameArabic:=Postcode."City Arabic"; //CT Mapping
                    BuyerPostcode:=PostCode."KSA Postal Code";
                end;
            end;
            SalesCrMemoHeader.CALCFIELDS("Invoice Discount Amount");
            InvoiceDiscountAmount:=SalesCrMemoHeader."Invoice Discount Amount";
            VATEntry.RESET();
            VATEntry.SETCURRENTKEY("Document Type", "Document No.");
            VATEntry.SETRANGE("Document Type", VATEntry."Document Type"::"Credit Memo");
            VATEntry.SETRANGE("Document No.", SalesCrMemoHeader."No.");
            IF VATEntry.FINDSET()THEN REPEAT if DocumentCurrencyCode = 'SAR' THEN begin
                        TotalVATBaseAmt+=VATEntry.Base;
                        TotalVATAmount+=VATEntry.Amount;
                    end;
                    SarVatAmt+=VATEntry.Amount;
                UNTIL VATEntry.NEXT() = 0;
            RecReasonCode.RESET;
            RECReasonCode.setrange(Code, SalesCrMemoHeader."Reason Code");
            if RecReasonCode.FindFirst()then begin
                CrNReasonCodeDesc:=RecReasonCode.Description;
                CrNReasonCodeArabicDesc:=RecReasonCode."Reason Arabic";
            end;
            IF CrNReasonCodeDesc = '' then CrNReasonCodeDesc:='Others';
            DeliveryDate:=SalesCrMemoHeader."Shipment Date";
            if DeliveryDate = 0D then DeliveryDate:=SalesCrMemoHeader."Posting Date";
            SalesCrMemoLine.RESET();
            SalesCrMemoLine.SETRANGE("Document No.", SalesCrMemoHeader."No.");
            SalesCrMemoLine.SETFILTER(Type, '<>%1', SalesCrMemoLine.Type::" ");
            IF SalesCrMemoLine.FINDSET()THEN BEGIN
                REPEAT Amt+=SalesCrMemoLine.Amount;
                    AmtInclVAT+=SalesCrMemoLine."Amount Including VAT";
                    "FirstLineVAT%":=SalesCrMemoLine."VAT %";
                    IF DocumentCurrencyCode <> 'SAR' THEN begin
                        TotalVATBaseAmt+=SalesCrMemoLine."VAT Base Amount";
                        TotalVATAmount+=(SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount);
                    end;
                    if not SalesCrMemoLine."Prepayment Line" then begin
                        TAXamountH:=((SalesCrMemoLine."Line Amount") * (SalesCrMemoLine."VAT %" / 100));
                        RoundAmountH:=SalesCrMemoLine."Line Amount" + (SalesCrMemoLine."Line Amount" * SalesCrMemoLine."VAT %" / 100);
                    end;
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", SalesCrMemoLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF GLAccount.FINDFIRST THEN BEGIN
                        ChargeItem:=TRUE;
                        ZATCACode:=GLAccount."ZATCA Code";
                        Lineamount:=SalesCrMemoLine."Line Amount";
                        RecZATCACode.RESET;
                        RecZATCACode.SETRANGE(Number, GLAccount."ZATCA Code");
                        IF RecZATCACode.FINDFIRST THEN ZATCAdesc:=RecZATCACode.Name END
                    ELSE
                    BEGIN
                        LineAmt+=SalesCrMemoLine."Line Amount";
                    END;
                    VATPostingSetup.RESET;
                    VATPostingSetup.SETRANGE("VAT Bus. Posting Group", SalesCrMemoLine."VAT Bus. Posting Group");
                    VATPostingSetup.SETRANGE("VAT Prod. Posting Group", SalesCrMemoLine."VAT Prod. Posting Group");
                    IF VATPostingSetup.FINDFIRST THEN begin
                        //start inserting grouping in new table
                        if VATPostingSetup."Tax Category" <> '' then begin
                            RecZATCAClauseCode.reset;
                            RecZATCAClauseCode.SetRange(TaxCategoryId, VATPostingSetup."Tax Category");
                            if RecZATCAClauseCode.FindFirst()then begin
                                RecZATCAClauseCode.TaxAmount+=SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount;
                                RecZATCAClauseCode.TaxBaseAmount+=SalesCrMemoLine.Amount;
                                RecZATCAClauseCode.Modify();
                            end
                            else
                            begin
                                RecZATCAClauseCode.Init();
                                RecZATCAClauseCode.TaxCategoryId:=VATPostingSetup."Tax Category";
                                RecZATCAClauseCode.TaxAmount:=SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount;
                                RecZATCAClauseCode.TaxBaseAmount:=SalesCrMemoLine.Amount;
                                RecZATCAClauseCode.TaxPercentage:=SalesCrMemoLine."VAT %";
                                if VATPostingSetup."Tax Category" <> 'S' then begin
                                    VATpostingSetup.TESTFIELD("VAT Clause Code");
                                    RecZATCAClauseCode.TaxExemptionReasonCode:=VATpostingSetup."VAT Clause Code";
                                    VATClause.reset;
                                    VATClause.setrange(Code, VATpostingSetup."VAT Clause Code");
                                    if VATClause.FindFirst()then RecZATCAClauseCode.TaxExemptionReasonDescription:=VATClause.Description;
                                end;
                                RecZATCAClauseCode.Insert();
                            end;
                        end;
                        //stop
                        ImportExportCode:=VATPostingSetup."Tax Category";
                        if ImportExportCode <> 'S' then begin
                            VATpostingSetup.TESTFIELD("VAT Clause Code");
                            VATCode:=VATpostingSetup."VAT Clause Code";
                            VATClause.reset;
                            VATClause.setrange(Code, VATpostingSetup."VAT Clause Code");
                            if VATClause.FindFirst()then VATDescription:=VATClause.Description;
                        end;
                    END;
                    IF SalesCrMemoLine."Prepayment Line" THEN BEGIN
                        SalCrHeader.RESET;
                        SalCrHeader.SETRANGE("Prepayment Order No.", SalesCrMemoLine."Order No.");
                        IF SalCrHeader.FINDFIRST THEN BEGIN
                            PrepayNo:=SalCrHeader."No.";
                        END;
                        TotalVATBaseAmt:=TotalVATBaseAmt + SalesCrMemoLine."Line Amount";
                        TotalVATAmount:=TotalVATAmount + (SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount);
                        PrepaymentAmount+=-(SalesCrMemoLine."Amount Including VAT");
                        PrePaylineamt:=AmtInclVAT - PrepaymentAmount;
                    END
                    ELSE
                    BEGIN
                        PrepaymentAmount:=0;
                        PrePaylineamt:=AmtInclVAT;
                    END;
                UNTIL SalesCrMemoLine.NEXT() = 0;
            END;
            SalesCrMemoLine.RESET();
            SalesCrMemoLine.SETRANGE("Document No.", SalesCrMemoHeader."No.");
            IF SalesCrMemoLine.FINDFIRST()THEN BEGIN
                Len:=STRLEN('Invoice No. ');
                BillingRefNo:=SalesCrMemoHeader."Applies-to Doc. No.";
            END;
        END;
        pDocType::"Debit Note": BEGIN
            SalesInvoiceHeader.GET(pDocNo);
            SalesInvoiceHeader.LOCKTABLE();
            Customer.GET(SalesInvoiceHeader."Bill-to Customer No.");
            OrderReferenceNo:=SalesInvoiceHeader."Order No.";
            //IF (SalesInvoiceHeader."VAT Registration No." = '') AND (Customer."Country/Region Code" = 'SA') THEN
            IF SalesInvoiceHeader."Invoice Type" = SalesInvoiceHeader."Invoice Type"::B2C THEN IsB2CInvoice:=true;
            InvoiceNumber:=SalesInvoiceHeader."No.";
            UniqueInvIdentifier:=GetUniqueIdentifier(pDocType, pDocNo);
            PostingDate:=SalesInvoiceHeader."Posting Date";
            PostingTime:=DT2TIME(CURRENTDATETIME);
            InvoiceTypeCode:='383';
            IF CountryRegion.GET(Customer."Country/Region Code")THEN;
            ////IF CountryRegion."ISO Code" <> 'SA' THEN BEGIN
            ////    InvoiceTypename := '0100100';
            ////END
            ////ELSE 
            BEGIN
                InvoiceTypename:='0100000';
            END;
            IF IsB2CInvoice THEN begin
                InvoiceTypeCode:='383';
                InvoiceTypename:='0200000';
            end;
            IF SalesInvoiceHeader."Currency Code" <> '' THEN DocumentCurrencyCode:=SalesInvoiceHeader."Currency Code"
            ELSE
                DocumentCurrencyCode:=GLSetup."LCY Code";
            SellerCRNO:=CompInfo."VAT Registration No.";
            SellerAddress:=CompInfo.Address;
            SellerAddress2:=CompInfo."Address 2";
            SellerCityName:=CompInfo.City;
            sellerBuildingNo:=compinfo."Building No";
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                PostCode.RESET();
                PostCode.SETRANGE(Code, CompInfo."Post Code");
                PostCode.SETRANGE(City, CompInfo.City);
                PostCode.FINDFIRST();
                PostCode.TESTFIELD("KSA Postal Code");
                SellerCityNameArabic:=Postcode."City Arabic";
                SellerPostcode:=PostCode."KSA Postal Code";
            end;
            IF CountryRegion.GET(CompInfo."Country/Region Code")THEN;
            SellerCountryCode:=CountryRegion."ISO Code";
            SellerVATRegNo:=CompInfo."VAT Registration No.";
            SellerName:=CompInfo.Name;
            SellerNameArabic:=CompInfo."Name 2";
            SellerAddressArabic:=CompInfo."Address Arabic";
            SellerAddressArabic2:=CompInfo."Address Arabic2";
            SellerPlotNo:=CompInfo.PlotNo;
            SellerDistrictArabic:=CompInfo."District Arabic";
            SellerDistrict:=CompInfo."District Name";
            SellerStateArabic:=CompInfo."State Arabic";
            SellerState:=CompInfo.state;
            if customer."Buyer ID Type" <> '' then begin
                buyeridcodetype:=Customer."Buyer ID Type";
                Customer.TestField("Buyer ID");
            end
            else
            begin
                buyeridcodetype:='';
            end;
            //BuyerCRNO := Customer.GLN;
            BuyerCRNO:=Customer."Buyer ID";
            IF BuyerCRNO = '' THEN BuyerCRNO:=Customer."VAT Registration No.";
            BuyerAddress:=Customer.Address;
            //BuyerAddress2 := Customer."Address 2";
            BuyerAddress2:=Customer."House/Apartment No.";
            BuyerCityName:=Customer.City;
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                PostCode.RESET();
                PostCode.SETRANGE(Code, Customer."Post Code");
                PostCode.SETRANGE(City, Customer.City);
                PostCode.FINDFIRST();
                PostCode.TESTFIELD("KSA Postal Code");
                BuyerPostcode:=PostCode."KSA Postal Code";
                BuyerCityNameArabic:=Postcode."City Arabic"; //CT Mapping
            end;
            IF CountryRegion.GET(Customer."Country/Region Code")THEN;
            BuyerCountryCode:=CountryRegion."ISO Code";
            BuyerVATRegNo:=Customer."VAT Registration No.";
            BuyerName:=Customer.Name;
            BuyerStateArabic:=Customer.state;
            BuyerState:=Customer."State Arabic";
            //Start CT Mapping
            BuyerNameArabic:=Customer."Name 2";
            BuyerAddress:=Customer.Address;
            BuyerAddressArabic:=Customer."Address Arabic";
            BuyerAddressArabic2:=Customer."Address 2 Arabic";
            BuyerDistrict:=Customer.District;
            BuyerDistrictArabic:=Customer."District Arabic";
            BuyerPlotNo:=Customer.PlotNo;
            BuyerBuildingNo:=Customer."House/Apartment No.";
            //Stop CT Mapping
            If SalesInvoiceHeader."Ship-to Code" <> '' then begin
                BuyerAddress:=SalesInvoiceHeader."Ship-to Address";
                BuyerCityName:=SalesInvoiceHeader."Ship-to City";
                IF CountryRegion.GET(SalesInvoiceHeader."Ship-to Country/Region Code")THEN;
                BuyerCountryCode:=CountryRegion."ISO Code";
                BuyerName:=SalesInvoiceHeader."Ship-to Name";
                BuyerNameArabic:=SalesInvoiceHeader."Ship-to Name 2";
                if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                    PostCode.RESET();
                    PostCode.SETRANGE(Code, SalesInvoiceHeader."Ship-to Post Code");
                    PostCode.SETRANGE(City, SalesInvoiceHeader."Ship-to City");
                    PostCode.FINDFIRST();
                    PostCode.TESTFIELD("KSA Postal Code");
                    BuyerPostcode:=PostCode."KSA Postal Code";
                    BuyerCityNameArabic:=Postcode."City Arabic"; //CT Mapping
                end;
            end;
            SalesInvoiceHeader.CALCFIELDS("Invoice Discount Amount");
            InvoiceDiscountAmount:=SalesInvoiceHeader."Invoice Discount Amount";
            VATEntry.RESET();
            VATEntry.SETCURRENTKEY("Document Type", "Document No.");
            VATEntry.SETRANGE("Document Type", VATEntry."Document Type"::Invoice);
            VATEntry.SETRANGE("Document No.", SalesInvoiceHeader."No.");
            IF VATEntry.FINDSET()THEN REPEAT if DocumentCurrencyCode = 'SAR' THEN begin
                        TotalVATBaseAmt+=VATEntry.Base;
                        TotalVATAmount+=VATEntry.Amount;
                    end;
                    SarVatAmt+=VATEntry.Amount;
                UNTIL VATEntry.NEXT() = 0;
            RecReasonCode.RESET;
            RECReasonCode.setrange(Code, SalesCrMemoHeader."Reason Code");
            if RecReasonCode.FindFirst()then begin
                CrNReasonCodeDesc:=RecReasonCode.Description;
                CrNReasonCodeArabicDesc:=RecReasonCode."Reason Arabic";
            end;
            IF CrNReasonCodeDesc = '' then CrNReasonCodeDesc:='Debit note';
            DeliveryDate:=SalesInvoiceHeader."Shipment Date";
            if DeliveryDate = 0D then DeliveryDate:=SalesInvoiceHeader."Posting Date";
            //Lines Total
            SalesInvoiceLine.RESET();
            SalesInvoiceLine.SETRANGE("Document No.", SalesInvoiceHeader."No.");
            SalesInvoiceLine.SETFILTER(Type, '<>%1', SalesInvoiceLine.Type::" ");
            IF SalesInvoiceLine.FINDSET()THEN BEGIN
                "FirstLineVAT%":=SalesInvoiceLine."VAT %";
                REPEAT Amt+=SalesInvoiceLine.Amount;
                    AmtInclVAT+=SalesInvoiceLine."Amount Including VAT";
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", SalesInvoiceLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF GLAccount.FINDFIRST THEN BEGIN
                        ChargeItem:=TRUE;
                        ZATCACode:=GLAccount."ZATCA Code";
                        Lineamount:=SalesInvoiceLine."Line Amount";
                        RecZATCACode.RESET;
                        RecZATCACode.SETRANGE(Number, GLAccount."ZATCA Code");
                        IF RecZATCACode.FINDFIRST THEN ZATCAdesc:=RecZATCACode.Name END
                    ELSE
                    BEGIN
                        //ChargeItem := FALSE;
                        LineAmt+=SalesInvoiceLine."Line Amount";
                    END;
                    VATPostingSetup.RESET;
                    VATPostingSetup.SETRANGE("VAT Bus. Posting Group", SalesInvoiceLine."VAT Bus. Posting Group");
                    VATPostingSetup.SETRANGE("VAT Prod. Posting Group", SalesInvoiceLine."VAT Prod. Posting Group");
                    IF VATPostingSetup.FINDFIRST THEN begin
                        //start inserting grouping in new table
                        if VATPostingSetup."Tax Category" <> '' then begin
                            RecZATCAClauseCode.reset;
                            RecZATCAClauseCode.SetRange(TaxCategoryId, VATPostingSetup."Tax Category");
                            if RecZATCAClauseCode.FindFirst()then begin
                                RecZATCAClauseCode.TaxAmount+=SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount;
                                RecZATCAClauseCode.TaxBaseAmount+=SalesInvoiceLine.Amount;
                                RecZATCAClauseCode.Modify();
                            end
                            else
                            begin
                                RecZATCAClauseCode.Init();
                                RecZATCAClauseCode.TaxCategoryId:=VATPostingSetup."Tax Category";
                                RecZATCAClauseCode.TaxAmount:=SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount;
                                RecZATCAClauseCode.TaxBaseAmount:=SalesInvoiceLine.Amount;
                                RecZATCAClauseCode.TaxPercentage:=SalesInvoiceLine."VAT %";
                                if VATPostingSetup."Tax Category" <> 'S' then begin
                                    VATpostingSetup.TESTFIELD("VAT Clause Code");
                                    RecZATCAClauseCode.TaxExemptionReasonCode:=VATpostingSetup."VAT Clause Code";
                                    VATClause.reset;
                                    VATClause.setrange(Code, VATpostingSetup."VAT Clause Code");
                                    if VATClause.FindFirst()then RecZATCAClauseCode.TaxExemptionReasonDescription:=VATClause.Description;
                                end;
                                RecZATCAClauseCode.Insert();
                            end;
                        end;
                        //stop
                        ImportExportCode:=VATPostingSetup."Tax Category";
                        if ImportExportCode <> 'S' then begin
                            VATpostingSetup.TESTFIELD("VAT Clause Code");
                            VATCode:=VATpostingSetup."VAT Clause Code";
                            VATClause.reset;
                            VATClause.setrange(Code, VATpostingSetup."VAT Clause Code");
                            if VATClause.FindFirst()then VATDescription:=VATClause.Description;
                        end;
                    end;
                    IF SalesInvoiceLine."Prepayment Line" THEN BEGIN
                        Salinheader.RESET;
                        Salinheader.SETRANGE("Prepayment Order No.", SalesInvoiceHeader."Order No.");
                        IF Salinheader.FINDFIRST THEN BEGIN
                            PrepayNo:=Salinheader."No.";
                        END;
                        TotalVATBaseAmt:=TotalVATBaseAmt + SalesInvoiceLine."Line Amount";
                        TotalVATAmount:=TotalVATAmount + (SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount);
                        PrepaymentAmount+=-(SalesInvoiceLine."Amount Including VAT");
                        PrePaylineamt:=AmtInclVAT - PrepaymentAmount;
                    END
                    ELSE
                    BEGIN
                        PrepaymentAmount:=0;
                        PrePaylineamt:=AmtInclVAT;
                    END;
                UNTIL SalesInvoiceLine.NEXT() = 0;
            END;
            SalesInvoiceLine.RESET();
            SalesInvoiceLine.SETRANGE("Document No.", SalesInvoiceHeader."No.");
            IF SalesInvoiceLine.FINDFIRST()THEN BEGIN
                Len:=STRLEN('Invoice No. ');
                BillingRefNo:=SalesInvoiceHeader."Applies-to Doc. No.";
                IF BillingRefNo = '' then BillingRefNo:=SalesInvoiceHeader."No.";
            END;
        END;
        pDocType::"Service Invoice": BEGIN
            ServiceInvHeader.GET(pDocNo);
            ServiceInvHeader.LOCKTABLE();
            Customer.GET(ServiceInvHeader."Bill-to Customer No.");
            InvoiceNumber:=ServiceInvHeader."No.";
            UniqueInvIdentifier:=GetUniqueIdentifier(pDocType, pDocNo);
            PostingDate:=ServiceInvHeader."Posting Date";
            PostingTime:=DT2TIME(CURRENTDATETIME);
            InvoiceTypeCode:='388';
            InvoiceTypename:='0111010';
            IF ServiceInvHeader."Currency Code" <> '' THEN DocumentCurrencyCode:=ServiceInvHeader."Currency Code"
            ELSE
                DocumentCurrencyCode:=GLSetup."LCY Code";
            SellerCRNO:=CompInfo."VAT Registration No.";
            SellerAddress:=CompInfo.Address;
            SellerAddress2:=CompInfo."Address 2";
            SellerCityName:=CompInfo.City;
            sellerBuildingNo:=compinfo."Building No";
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                PostCode.RESET();
                PostCode.SETRANGE(Code, CompInfo."Post Code");
                PostCode.SETRANGE(City, CompInfo.City);
                PostCode.FINDFIRST();
                PostCode.TESTFIELD("KSA Postal Code");
                SellerCityNameArabic:=Postcode."City Arabic";
                SellerPostcode:=PostCode."KSA Postal Code";
            end;
            IF CountryRegion.GET(CompInfo."Country/Region Code")THEN;
            SellerCountryCode:=CountryRegion."ISO Code";
            SellerVATRegNo:=CompInfo."VAT Registration No.";
            SellerName:=CompInfo.Name;
            SellerNameArabic:=CompInfo."Name 2";
            SellerAddressArabic:=CompInfo."Address Arabic";
            SellerAddressArabic2:=CompInfo."Address Arabic2";
            SellerPlotNo:=CompInfo.PlotNo;
            SellerDistrictArabic:=CompInfo."District Arabic";
            SellerDistrict:=CompInfo."District Name";
            SellerStateArabic:=CompInfo."State Arabic";
            SellerState:=CompInfo.state;
            if customer."Buyer ID Type" <> '' then begin
                buyeridcodetype:=Customer."Buyer ID Type";
                Customer.TestField("Buyer ID");
            end
            else
            begin
                buyeridcodetype:='';
            end;
            //buyer
            BuyerCRNO:=Customer."VAT Registration No.";
            BuyerAddress:=Customer.Address;
            //BuyerAddress2 := Customer."Address 2";
            BuyerAddress2:=Customer."House/Apartment No.";
            BuyerCityName:=Customer.City;
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                PostCode.RESET();
                PostCode.SETRANGE(Code, Customer."Post Code");
                PostCode.SETRANGE(City, Customer.City);
                PostCode.FINDFIRST();
                PostCode.TESTFIELD("KSA Postal Code");
                BuyerPostcode:=PostCode."KSA Postal Code";
                BuyerCityNameArabic:=Postcode."City Arabic"; //CT Mapping
            end;
            IF CountryRegion.GET(Customer."Country/Region Code")THEN;
            BuyerCountryCode:=CountryRegion."ISO Code";
            BuyerVATRegNo:=Customer."VAT Registration No.";
            BuyerName:=Customer.Name;
            //Start CT Mapping
            BuyerNameArabic:=Customer."Name 2";
            BuyerAddress:=Customer.Address;
            BuyerAddressArabic:=Customer."Address Arabic";
            BuyerAddressArabic2:=Customer."Address 2 Arabic";
            BuyerDistrict:=Customer.District;
            BuyerDistrictArabic:=Customer."District Arabic";
            BuyerPlotNo:=Customer.PlotNo;
            BuyerBuildingNo:=Customer."House/Apartment No.";
            BuyerStateArabic:=Customer.state;
            BuyerState:=Customer."State Arabic";
            //Stop CT Mapping
            VATEntry.RESET();
            VATEntry.SETCURRENTKEY("Document Type", "Document No.");
            VATEntry.SETRANGE("Document Type", VATEntry."Document Type"::Invoice);
            VATEntry.SETRANGE("Document No.", ServiceInvHeader."No.");
            IF VATEntry.FINDSET()THEN REPEAT if DocumentCurrencyCode = 'SAR' THEN begin
                        TotalVATBaseAmt+=VATEntry.Base;
                        TotalVATAmount+=VATEntry.Amount;
                    end;
                    SarVatAmt+=VATEntry.Amount;
                UNTIL VATEntry.NEXT() = 0;
            ServiceInvLine.RESET();
            ServiceInvLine.SETRANGE("Document No.", ServiceInvHeader."No.");
            ServiceInvLine.SETFILTER(Type, '<>%1', ServiceInvLine.Type::" ");
            IF ServiceInvLine.FINDSET()THEN BEGIN
                "FirstLineVAT%":=ServiceInvLine."VAT %";
                REPEAT Amt+=ServiceInvLine.Amount;
                    AmtInclVAT+=ServiceInvLine."Amount Including VAT";
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", ServiceInvLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF GLAccount.FINDFIRST THEN BEGIN
                        ChargeItem:=TRUE;
                        ZATCACode:=GLAccount."ZATCA Code";
                        Lineamount:=ServiceInvLine."Line Amount";
                        RecZATCACode.RESET;
                        RecZATCACode.SETRANGE(Number, GLAccount."ZATCA Code");
                        IF RecZATCACode.FINDFIRST THEN ZATCAdesc:=RecZATCACode.Name END
                    ELSE
                    BEGIN
                        LineAmt+=ServiceInvLine."Line Amount";
                    END;
                    VATPostingSetup.RESET;
                    VATPostingSetup.SETRANGE("VAT Bus. Posting Group", ServiceInvLine."VAT Bus. Posting Group");
                    VATPostingSetup.SETRANGE("VAT Prod. Posting Group", ServiceInvLine."VAT Prod. Posting Group");
                    IF VATPostingSetup.FINDFIRST THEN ImportExportCode:=VATPostingSetup."Tax Category";
                    if ImportExportCode <> 'S' then begin
                        VATCode:=VATpostingSetup."VAT Clause Code";
                        VATClause.reset;
                        VATClause.setrange(Code, VATpostingSetup."VAT Clause Code");
                        if VATClause.FindFirst()then VATDescription:=VATClause.Description;
                    end;
                    IF SalesInvoiceLine."Prepayment Line" THEN BEGIN
                        Salinheader.RESET;
                        Salinheader.SETRANGE("Prepayment Order No.", SalesInvoiceHeader."Order No.");
                        IF Salinheader.FINDFIRST THEN BEGIN
                            PrepayNo:=Salinheader."No.";
                        END;
                        TotalVATBaseAmt:=TotalVATBaseAmt + SalesInvoiceLine."Line Amount";
                        TotalVATAmount:=TotalVATAmount + (SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount);
                        PrepaymentAmount+=-(SalesInvoiceLine."Amount Including VAT");
                        PrePaylineamt:=AmtInclVAT - PrepaymentAmount;
                    END
                    ELSE
                    BEGIN
                        PrepaymentAmount:=0;
                        PrePaylineamt:=AmtInclVAT;
                    END;
                UNTIL ServiceInvLine.NEXT() = 0;
            END;
        END;
        pDocType::"Service Credit Memo": BEGIN
            ServiceCrMemoHeader.GET(pDocNo);
            ServiceCrMemoHeader.LOCKTABLE();
            Customer.GET(ServiceCrMemoHeader."Bill-to Customer No.");
            InvoiceNumber:=ServiceCrMemoHeader."No.";
            ServiceCrMemoHeader.CalcFields("Applies-to Doc. No.");
            BillingRefNo:=ServiceCrMemoHeader."Applies-to Doc. No.";
            UniqueInvIdentifier:=GetUniqueIdentifier(pDocType, pDocNo);
            PostingDate:=ServiceCrMemoHeader."Posting Date";
            PostingTime:=DT2TIME(CURRENTDATETIME);
            InvoiceTypeCode:='381';
            InvoiceTypename:='0100000';
            IF ServiceCrMemoHeader."Currency Code" <> '' THEN DocumentCurrencyCode:=ServiceCrMemoHeader."Currency Code"
            ELSE
                DocumentCurrencyCode:=GLSetup."LCY Code";
            //Seller
            SellerCRNO:=CompInfo."VAT Registration No.";
            SellerAddress:=CompInfo.Address;
            SellerAddress2:=CompInfo."Address 2";
            SellerCityName:=CompInfo.City;
            sellerBuildingNo:=compinfo."Building No";
            PostCode.RESET();
            PostCode.SETRANGE(Code, CompInfo."Post Code");
            PostCode.SETRANGE(City, CompInfo.City);
            PostCode.FINDFIRST();
            PostCode.TESTFIELD("KSA Postal Code");
            SellerCityNameArabic:=Postcode."City Arabic";
            SellerPostcode:=PostCode."KSA Postal Code";
            IF CountryRegion.GET(CompInfo."Country/Region Code")THEN;
            SellerCountryCode:=CountryRegion."ISO Code";
            SellerVATRegNo:=CompInfo."VAT Registration No.";
            SellerName:=CompInfo.Name;
            SellerNameArabic:=CompInfo."Name 2";
            SellerAddressArabic:=CompInfo."Address Arabic";
            SellerAddressArabic2:=CompInfo."Address Arabic2";
            SellerPlotNo:=CompInfo.PlotNo;
            SellerDistrictArabic:=CompInfo."District Arabic";
            SellerDistrict:=CompInfo."District Name";
            SellerStateArabic:=CompInfo."State Arabic";
            SellerState:=CompInfo.state;
            if customer."Buyer ID Type" <> '' then begin
                buyeridcodetype:=Customer."Buyer ID Type";
                Customer.TestField("Buyer ID");
            end
            else
            begin
                buyeridcodetype:='';
            end;
            //buyer
            BuyerCRNO:=Customer."VAT Registration No.";
            BuyerAddress:=Customer.Address;
            //BuyerAddress2 := Customer."Address 2";
            BuyerAddress2:=Customer."House/Apartment No.";
            BuyerCityName:=Customer.City;
            if Customer."Customer Type" = Customer."Customer Type"::B2B then begin
                PostCode.RESET();
                PostCode.SETRANGE(Code, Customer."Post Code");
                PostCode.SETRANGE(City, Customer.City);
                PostCode.FINDFIRST();
                PostCode.TESTFIELD("KSA Postal Code");
                BuyerPostcode:=PostCode."KSA Postal Code";
                BuyerCityNameArabic:=Postcode."City Arabic"; //CT Mapping
            end;
            IF CountryRegion.GET(Customer."Country/Region Code")THEN;
            BuyerCountryCode:=CountryRegion."ISO Code";
            BuyerVATRegNo:=Customer."VAT Registration No.";
            BuyerName:=Customer.Name;
            //Start CT Mapping
            BuyerNameArabic:=Customer."Name 2";
            BuyerAddress:=Customer.Address;
            BuyerAddressArabic:=Customer."Address Arabic";
            BuyerAddressArabic2:=Customer."Address 2 Arabic";
            BuyerDistrict:=Customer.District;
            BuyerDistrictArabic:=Customer."District Arabic";
            BuyerPlotNo:=Customer.PlotNo;
            BuyerBuildingNo:=Customer."House/Apartment No.";
            BuyerStateArabic:=Customer.state;
            BuyerState:=Customer."State Arabic";
            //Stop CT Mapping
            VATEntry.RESET();
            VATEntry.SETCURRENTKEY("Document Type", "Document No.");
            VATEntry.SETRANGE("Document Type", VATEntry."Document Type"::"Credit Memo");
            VATEntry.SETRANGE("Document No.", ServiceCrMemoHeader."No.");
            IF VATEntry.FINDSET()THEN REPEAT if DocumentCurrencyCode = 'SAR' THEN begin
                        TotalVATBaseAmt+=VATEntry.Base;
                        TotalVATAmount+=VATEntry.Amount;
                    end;
                    SarVatAmt+=VATEntry.Amount;
                UNTIL VATEntry.NEXT() = 0;
            //Lines Total
            ServiceCrMemoLine.RESET();
            ServiceCrMemoLine.SETRANGE("Document No.", ServiceCrMemoHeader."No.");
            ServiceCrMemoLine.SETFILTER(Type, '<>%1', ServiceCrMemoLine.Type::" ");
            IF ServiceCrMemoLine.FINDSET()THEN BEGIN
                "FirstLineVAT%":=ServiceCrMemoLine."VAT %";
                REPEAT Amt+=ServiceCrMemoLine.Amount;
                    AmtInclVAT+=ServiceCrMemoLine."Amount Including VAT";
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", ServiceCrMemoLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF GLAccount.FINDFIRST THEN BEGIN
                        ChargeItem:=TRUE;
                        ZATCACode:=GLAccount."ZATCA Code";
                        Lineamount:=ServiceCrMemoLine."Line Amount";
                        RecZATCACode.RESET;
                        RecZATCACode.SETRANGE(Number, GLAccount."ZATCA Code");
                        IF RecZATCACode.FINDFIRST THEN ZATCAdesc:=RecZATCACode.Name END
                    ELSE
                    BEGIN
                        LineAmt+=ServiceCrMemoLine."Line Amount";
                    END;
                    VATPostingSetup.RESET;
                    VATPostingSetup.SETRANGE("VAT Bus. Posting Group", ServiceCrMemoLine."VAT Bus. Posting Group");
                    VATPostingSetup.SETRANGE("VAT Prod. Posting Group", ServiceCrMemoLine."VAT Prod. Posting Group");
                    IF VATPostingSetup.FINDFIRST THEN ImportExportCode:=VATPostingSetup."Tax Category";
                    if ImportExportCode <> 'S' then begin
                        VATCode:=VATpostingSetup."VAT Clause Code";
                        VATClause.reset;
                        VATClause.setrange(Code, VATpostingSetup."VAT Clause Code");
                        if VATClause.FindFirst()then VATDescription:=VATClause.Description;
                    end;
                    IF SalesInvoiceLine."Prepayment Line" THEN BEGIN
                        Salinheader.RESET;
                        Salinheader.SETRANGE("Prepayment Order No.", SalesInvoiceHeader."Order No.");
                        IF Salinheader.FINDFIRST THEN BEGIN
                            PrepayNo:=Salinheader."No.";
                        END;
                        TotalVATBaseAmt:=TotalVATBaseAmt + SalesInvoiceLine."Line Amount";
                        TotalVATAmount:=TotalVATAmount + (SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount);
                        PrepaymentAmount+=-(SalesInvoiceLine."Amount Including VAT");
                        PrePaylineamt:=AmtInclVAT - PrepaymentAmount;
                    END
                    ELSE
                    BEGIN
                        PrepaymentAmount:=0;
                        PrePaylineamt:=AmtInclVAT;
                    END;
                UNTIL ServiceCrMemoLine.NEXT() = 0;
            END;
        END;
        END;
    end;
    local procedure WriteBillingReference()
    VAR
        InvoiceDocumentReference: JsonObject;
        InvoiceDocumentReference1: JsonObject;
        BillingReferencearray: JsonArray;
        OrderReferencejsonobject: JsonObject;
        OrderReferencejsonobjectMain: JsonObject;
        ContractDocumentReferencejsonobject: JsonObject;
        ContractDocumentReferencejsonobjectMain: JsonObject;
    begin
        EInvoice_ID.add('en', BillingRefNo);
        EInvoice_ID.add('ar', BillingRefNo);
        InvoiceDocumentReference.Add('ID', EInvoice_ID);
        clear(EInvoice_ID);
        InvoiceDocumentReference1.add('InvoiceDocumentReference', InvoiceDocumentReference);
        BillingReferencearray.add(InvoiceDocumentReference1);
        EInvoice.Add('BillingReference', BillingReferencearray.AsToken());
        clear(BillingReferencearray);
        clear(InvoiceDocumentReference1);
        clear(EInvoice_ID);
        //OrderReferenceNo
        EInvoice_ID.add('en', OrderReferenceNo);
        EInvoice_ID.add('ar', GlobalNULL);
        OrderReferencejsonobject.Add('ID', EInvoice_ID);
        EInvoice.add('OrderReference', OrderReferencejsonobject);
    end;
    local procedure WriteAdditionalDocumentReference()
    var
        GLSetuplocal: record "General Ledger Setup";
    begin
        GLSetuplocal.get();
        clear(EInvoice_ID);
        EInvoice.Add('DocumentCurrencyCode', DocumentCurrencyCode);
        EInvoice.Add('TaxCurrencyCode', GLSetuplocal."LCY Code");
    end;
    local procedure WriteAccountingSupplierParty()
    var
        WriteAccountingSupplierPartyElement: XmlElement;
        PartyElement: XmlElement;
        PartyIdentificationElement: XmlElement;
        PostalAddressElement: xmlelement;
        CountryElement: XmlElement;
        PartyTaxSchemeElement: XmlElement;
        TaxScheme: jsonobject;
        TaxScheme1: JsonObject;
        PartyTaxScheme: JsonObject;
        RegistrationName: JsonObject;
        PartyLegalEntity: jsonobject;
        PartyIdentification: jsonobject;
        Party: jsonobject;
        PartyHead: JsonObject;
        PostalAddress: JsonObject;
    begin
        clear(PartyHead);
        clear(EInvoice_ID);
        clear(Party);
        clear(PartyIdentification);
        EInvoice_ID.add('en', SellerName);
        EInvoice_ID.add('ar', SellerNameArabic);
        PartyLegalEntity.Add('RegistrationName', EInvoice_ID);
        Party.add('PartyLegalEntity', PartyLegalEntity);
        clear(PartyTaxScheme);
        PartyTaxScheme.Add('CompanyID', SellerVATRegNo);
        clear(EInvoice_ID);
        EInvoice_ID.Add('ID', 'VAT');
        PartyTaxScheme.Add('TaxScheme', EInvoice_ID);
        Party.add('PartyTaxScheme', PartyTaxScheme);
        clear(EInvoice_ID);
        EInvoice_ID.add('schemeID', 'CRN');
        EInvoice_ID.add('value', SellerCRNO);
        PartyIdentification.add('ID', EInvoice_ID);
        Party.add('PartyIdentification', PartyIdentification);
        //start postal address
        clear(EInvoice_ID);
        EInvoice_ID.add('en', SellerAddress + ' ' + SellerAddress2);
        EInvoice_ID.add('ar', SellerAddressArabic + ' ' + SellerAddressArabic2);
        PostalAddress.Add('StreetName', EInvoice_ID);
        //AdditionalStreetName
        clear(EInvoice_ID);
        EInvoice_ID.add('en', GlobalNULL);
        EInvoice_ID.add('ar', GlobalNULL);
        PostalAddress.Add('AdditionalStreetName', EInvoice_ID);
        //BuildingNumber
        clear(EInvoice_ID);
        EInvoice_ID.add('en', sellerBuildingNo);
        EInvoice_ID.add('ar', sellerBuildingNo);
        PostalAddress.Add('BuildingNumber', EInvoice_ID);
        //PlotIdentification
        clear(EInvoice_ID);
        EInvoice_ID.add('en', SellerPlotNo);
        EInvoice_ID.add('ar', SellerPlotNo);
        PostalAddress.Add('PlotIdentification', EInvoice_ID);
        //CityName
        clear(EInvoice_ID);
        EInvoice_ID.add('en', SellerCityName);
        EInvoice_ID.add('ar', SellerCityNameArabic);
        PostalAddress.Add('CityName', EInvoice_ID);
        //CitySubdivisionName
        clear(EInvoice_ID);
        EInvoice_ID.add('en', SellerDistrict);
        EInvoice_ID.add('ar', SellerDistrictArabic);
        PostalAddress.Add('CitySubdivisionName', EInvoice_ID);
        //PostalZone
        PostalAddress.Add('PostalZone', SellerPostcode);
        //CountrySubentity
        clear(EInvoice_ID);
        EInvoice_ID.add('en', SellerState);
        EInvoice_ID.add('ar', SellerStateArabic);
        PostalAddress.Add('CountrySubentity', EInvoice_ID);
        //Country
        clear(EInvoice_ID);
        EInvoice_ID.add('IdentificationCode', SellerCountryCode);
        PostalAddress.Add('Country', EInvoice_ID);
        Party.add('PostalAddress', PostalAddress);
        //stop postal address
        PartyHead.add('Party', Party);
        EInvoice.add('AccountingSupplierParty', PartyHead);
    end;
    local procedure WriteAccountingCustomerParty()
    var
        PartyLegalEntity: jsonobject;
        PartyIdentification: jsonobject;
        Party: jsonobject;
        PostalAddress: JsonObject;
        PartyHead: JsonObject;
        PartyTaxScheme: JsonObject;
    begin
        clear(EInvoice_ID);
        clear(Party);
        clear(PartyHead);
        clear(PartyIdentification);
        EInvoice_ID.add('en', BuyerName);
        EInvoice_ID.add('ar', BuyerNameArabic);
        PartyLegalEntity.Add('RegistrationName', EInvoice_ID);
        Party.add('PartyLegalEntity', PartyLegalEntity);
        clear(PartyTaxScheme);
        PartyTaxScheme.Add('CompanyID', BuyerVATRegNo);
        clear(EInvoice_ID);
        EInvoice_ID.Add('ID', 'VAT');
        PartyTaxScheme.Add('TaxScheme', EInvoice_ID);
        Party.add('PartyTaxScheme', PartyTaxScheme);
        if buyeridcodetype <> '' then begin
            clear(EInvoice_ID);
            EInvoice_ID.add('schemeID', buyeridcodetype);
            EInvoice_ID.add('value', BuyerCRNO);
            PartyIdentification.add('ID', EInvoice_ID);
            Party.add('PartyIdentification', PartyIdentification);
        end
        else
            Party.add('PartyIdentification', GlobalNULL);
        //start postal address
        clear(EInvoice_ID);
        EInvoice_ID.add('en', BuyerAddress);
        EInvoice_ID.add('ar', BuyerAddressArabic);
        PostalAddress.Add('StreetName', EInvoice_ID);
        //AdditionalStreetName
        clear(EInvoice_ID);
        EInvoice_ID.add('en', BuyerAddress2);
        EInvoice_ID.add('ar', BuyerAddressArabic2);
        PostalAddress.Add('AdditionalStreetName', EInvoice_ID);
        //BuildingNumber
        clear(EInvoice_ID);
        EInvoice_ID.add('en', BuyerBuildingNo);
        EInvoice_ID.add('ar', BuyerBuildingNo);
        PostalAddress.Add('BuildingNumber', EInvoice_ID);
        //PlotIdentification
        clear(EInvoice_ID);
        EInvoice_ID.add('en', BuyerPlotNo);
        EInvoice_ID.add('ar', BuyerPlotNo);
        PostalAddress.Add('PlotIdentification', EInvoice_ID);
        //CityName
        clear(EInvoice_ID);
        EInvoice_ID.add('en', BuyerCityName);
        EInvoice_ID.add('ar', BuyerCityNameArabic);
        PostalAddress.Add('CityName', EInvoice_ID);
        //CitySubdivisionName
        clear(EInvoice_ID);
        EInvoice_ID.add('en', BuyerDistrict);
        EInvoice_ID.add('ar', BuyerDistrictArabic);
        PostalAddress.Add('CitySubdivisionName', EInvoice_ID);
        //PostalZone
        PostalAddress.Add('PostalZone', BuyerPostcode);
        //CountrySubentity
        clear(EInvoice_ID);
        EInvoice_ID.add('en', BuyerState);
        EInvoice_ID.add('ar', BuyerStateArabic);
        PostalAddress.Add('CountrySubentity', EInvoice_ID);
        //Country
        clear(EInvoice_ID);
        EInvoice_ID.add('IdentificationCode', BuyerCountryCode);
        PostalAddress.Add('Country', EInvoice_ID);
        Party.add('PostalAddress', PostalAddress);
        //stop postal address
        PartyHead.add('Party', Party);
        EInvoice.add('AccountingCustomerParty', PartyHead);
    end;
    local procedure WriteDelivery()
    var
        deliveryjsonarray: JsonArray;
        deliveryobject: JsonObject;
    begin
        deliveryobject.add('ActualDeliveryDate', FORMAT(DeliveryDate, 0, '<Year4>-<Month,2>-<Day,2>'));
        deliveryobject.add('LatestDeliveryDate', FORMAT(DeliveryDate, 0, '<Year4>-<Month,2>-<Day,2>'));
        deliveryjsonarray.add(deliveryobject);
        EInvoice.add('Delivery', deliveryjsonarray.AsToken());
    end;
    local procedure WritePaymentMean()
    var
        PaymentMeansJsonObject: JsonObject;
        PaymentMeansJsonArray: JsonArray;
        PayeeFinancialAccountJsonObject: JsonObject;
    begin
        PaymentMeansJsonObject.Add('PaymentMeansCode', '10');
        //InstructionNote
        clear(EInvoice_ID);
        EInvoice_ID.add('en', FORMAT(''));
        EInvoice_ID.add('ar', FORMAT(''));
        PaymentMeansJsonObject.Add('InstructionNote', EInvoice_ID);
        //PaymentNote
        clear(EInvoice_ID);
        clear(PayeeFinancialAccountJsonObject);
        EInvoice_ID.add('en', FORMAT(''));
        EInvoice_ID.add('ar', FORMAT(''));
        PayeeFinancialAccountJsonObject.Add('PaymentNote', EInvoice_ID);
        PaymentMeansJsonObject.add('PayeeFinancialAccount', PayeeFinancialAccountJsonObject);
        PaymentMeansJsonArray.add(PaymentMeansJsonObject);
        EInvoice.add('PaymentMeans', PaymentMeansJsonArray.AsToken());
        clear(EInvoice_ID);
        EInvoice_ID.add('en', FORMAT('This is a computer generated invoice.'));
        EInvoice_ID.add('ar', GlobalNULL);
        EInvoice.add('Note', EInvoice_ID);
    end;
    local procedure WritePaymentMeanCN()
    var
        PaymentMeansJsonObject: JsonObject;
        PaymentMeansJsonArray: JsonArray;
        PayeeFinancialAccountJsonObject: JsonObject;
    begin
        PaymentMeansJsonObject.Add('PaymentMeansCode', '10');
        //InstructionNote
        clear(EInvoice_ID);
        EInvoice_ID.add('en', FORMAT(CrNReasonCodeDesc));
        EInvoice_ID.add('ar', FORMAT(CrNReasonCodeArabicDesc));
        PaymentMeansJsonObject.Add('InstructionNote', EInvoice_ID);
        //PaymentNote
        clear(EInvoice_ID);
        clear(PayeeFinancialAccountJsonObject);
        EInvoice_ID.add('en', FORMAT(''));
        EInvoice_ID.add('ar', FORMAT(''));
        PayeeFinancialAccountJsonObject.Add('PaymentNote', EInvoice_ID);
        PaymentMeansJsonObject.add('PayeeFinancialAccount', PayeeFinancialAccountJsonObject);
        PaymentMeansJsonArray.add(PaymentMeansJsonObject);
        EInvoice.add('PaymentMeans', PaymentMeansJsonArray.AsToken());
        clear(EInvoice_ID);
        EInvoice_ID.add('en', FORMAT('This is a computer generated invoice.'));
        EInvoice_ID.add('ar', GlobalNULL);
        EInvoice.add('Note', EInvoice_ID);
        clear(EInvoice_ID);
    end;
    local procedure WriteAllowanceCharge()
    begin
    end;
    local procedure WriteTaxTotal()
    var
        TaxTotalJsonObject: JsonObject;
        TaxTotalJsonArray: JsonArray;
        TaxTotalJsonObjectPartB: JsonObject;
        TaxTotalJsonArrayPartB: JsonArray;
        TaxSubtotalJsonObject: JsonObject;
        GLSetuplocal: record "General Ledger Setup";
        TaxAmountJsonObject: JsonObject;
        TaxSubtotalJsonArray: JsonArray;
        TaxCategoryJsonObject: JsonObject;
    begin
        clear(EInvoice_ID);
        clear(TaxSubtotalJsonArray);
        clear(TaxSubtotalJsonObject);
        clear(TaxTotalJsonArray);
        GLSetuplocal.Get();
        if GLSetuplocal."LCY Code" <> '' then EInvoice_ID.Add('currencyID', GLSetuplocal."LCY Code")
        else
            EInvoice_ID.Add('currencyID', DocumentCurrencyCode);
        EInvoice_ID.Add('value', FORMAT(round(ABS(TotalVATAmount), 0.01), 0, 1));
        TaxAmountJsonObject.add('TaxAmount', EInvoice_ID);
        TaxTotalJsonArray.Add(TaxAmountJsonObject); //A Part
        // TaxTotalJsonObject.Add()
        //FOR PART B TaxSubTotal=>>
        //TaxTotal->TaxSubtotal(partB)
        clear(TaxAmountJsonObject);
        clear(EInvoice_ID);
        clear(TaxTotalJsonObjectPartB);
        EInvoice_ID.Add('currencyID', DocumentCurrencyCode);
        EInvoice_ID.Add('value', FORMAT(round(ABS(TotalVATAmount), 0.01), 0, 1));
        TaxTotalJsonObjectPartB.Add('TaxAmount', EInvoice_ID);
        //TaxSubtotal
        RecZATCAClauseCode.reset;
        if RecZATCAClauseCode.FindSet()then begin
            repeat //TaxableAmount
                clear(EInvoice_ID);
                EInvoice_ID.Add('currencyID', DocumentCurrencyCode);
                EInvoice_ID.Add('value', FORMAT(round(ABS(RecZATCAClauseCode.TaxBaseAmount), 0.01), 0, 1));
                TaxSubtotalJsonObject.Add('TaxableAmount', EInvoice_ID); //FORMAT(round(ABS(TotalVATBaseAmt), 0.01), 0, 1));
                //TaxAmount for S Category
                clear(EInvoice_ID);
                EInvoice_ID.Add('currencyID', DocumentCurrencyCode);
                EInvoice_ID.Add('value', FORMAT(round(ABS(RecZATCAClauseCode.TaxAmount), 0.01), 0, 1));
                TaxSubtotalJsonObject.Add('TaxAmount', EInvoice_ID); //FORMAT(round(ABS(TotalVATAmount), 0.01), 0, 1));
                TaxCategoryJsonObject.add('ID', FORMAT(RecZATCAClauseCode.TaxCategoryID));
                If RecZATCAClauseCode.TaxPercentage = 0 then TaxCategoryJsonObject.add('Percent', 0.00)
                else
                    TaxCategoryJsonObject.add('Percent', FORMAT(RecZATCAClauseCode.TaxPercentage, 0, 1));
                //TaxCategory for S Category
                clear(EInvoice_ID);
                EInvoice_ID.add('ID', 'VAT');
                TaxCategoryJsonObject.add('TaxScheme', EInvoice_ID);
                IF RecZATCAClauseCode.TaxExemptionReasonCode = '' THEN TaxCategoryJsonObject.add('TaxExemptionReasonCode', GlobalNULL)
                ELSE
                    TaxCategoryJsonObject.add('TaxExemptionReasonCode', RecZATCAClauseCode.TaxExemptionReasonCode);
                clear(EInvoice_ID);
                IF RecZATCAClauseCode.TaxExemptionReasonDescription = '' then begin
                    EInvoice_ID.add('en', GlobalNULL);
                    EInvoice_ID.add('ar', GlobalNULL);
                end
                else
                begin
                    EInvoice_ID.add('en', RecZATCAClauseCode.TaxExemptionReasonDescription);
                    EInvoice_ID.add('ar', RecZATCAClauseCode.TaxExemptionReasonDescription);
                end;
                TaxCategoryJsonObject.add('TaxExemptionReason', EInvoice_ID);
                TaxSubtotalJsonObject.add('TaxCategory', TaxCategoryJsonObject);
                TaxSubtotalJsonArray.add(TaxSubtotalJsonObject); //for tax part completed
                clear(TaxCategoryJsonObject);
                clear(TaxSubtotalJsonObject);
                clear(EInvoice_ID);
            until RecZATCAClauseCode.next() = 0;
        end;
        TaxTotalJsonObjectPartB.Add('TaxSubtotal', TaxSubtotalJsonArray.AsToken());
        TaxTotalJsonArray.add(TaxTotalJsonObjectPartB);
        EInvoice.add('TaxTotal', TaxTotalJsonArray.AsToken());
    end;
    local procedure WriteLegalMonetaryTotal()
    var
        LegalMonetaryTotalJsonObject: JsonObject;
        LineExtensionAmountJsonObject: JsonObject;
    begin
        clear(EInvoice_ID);
        clear(LegalMonetaryTotalJsonObject);
        EInvoice_ID.add('currencyID', DocumentCurrencyCode);
        EInvoice_ID.add('value', FORMAT(LineAmt, 0, 1));
        LegalMonetaryTotalJsonObject.add('LineExtensionAmount', EInvoice_ID);
        //AllowanceTotalAmount
        clear(EInvoice_ID);
        EInvoice_ID.add('currencyID', DocumentCurrencyCode);
        EInvoice_ID.add('value', FORMAT(InvoiceDiscountAmount, 0, 1));
        LegalMonetaryTotalJsonObject.add('AllowanceTotalAmount', EInvoice_ID);
        //TaxExclusiveAmount
        clear(EInvoice_ID);
        EInvoice_ID.add('currencyID', DocumentCurrencyCode);
        EInvoice_ID.add('value', FORMAT(Amt, 0, 1));
        LegalMonetaryTotalJsonObject.add('TaxExclusiveAmount', EInvoice_ID);
        //TaxInclusiveAmount
        clear(EInvoice_ID);
        EInvoice_ID.add('currencyID', DocumentCurrencyCode);
        EInvoice_ID.add('value', FORMAT(AmtInclVAT, 0, 1));
        LegalMonetaryTotalJsonObject.add('TaxInclusiveAmount', EInvoice_ID);
        //PaybleRoundingAmount
        clear(EInvoice_ID);
        EInvoice_ID.add('currencyID', DocumentCurrencyCode);
        EInvoice_ID.add('value', FORMAT('0'));
        LegalMonetaryTotalJsonObject.add('PaybleRoundingAmount', EInvoice_ID);
        //PayableAmount
        clear(EInvoice_ID);
        EInvoice_ID.add('currencyID', DocumentCurrencyCode);
        EInvoice_ID.add('value', FORMAT(PrePaylineamt, 0, 1));
        LegalMonetaryTotalJsonObject.add('PayableAmount', EInvoice_ID);
        EInvoice.Add('LegalMonetaryTotal', LegalMonetaryTotalJsonObject);
    end;
    local procedure WriteDocumentLine(pDocType: Enum GlobalDocTypeCT; pDocNo: Code[20])
    var
        Customer: Record Customer;
        CountryRegion: Record "Country/Region";
        VATEntry: Record "VAT Entry";
        PostCode: Record "Post Code";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHdr: Record "Sales Cr.Memo Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceInvLine: Record "Service Invoice Line";
        ServiceCrMemoHeader: Record "Service Cr.Memo Header";
        ServiceCrMemoLine: Record "Service Cr.Memo Line";
        Len: Integer;
        LineCounter: Integer;
    begin
        //Lines
        CASE pDocType OF pDocType::invoice: begin
            LineCounter:=0;
            SalesInvoiceHeader.GET(pDocNo);
            SalesInvoiceLine.RESET();
            SalesInvoiceLine.SETRANGE("Document No.", SalesInvoiceHeader."No.");
            SalesInvoiceLine.SETFILTER(Type, '<>%1', SalesInvoiceLine.Type::" ");
            IF SalesInvoiceLine.FINDSET()THEN REPEAT LineCounter+=1;
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", SalesInvoiceLine."No.");
                    //GLAccount.SETRANGE("Charge Item", TRUE);
                    IF NOT GLAccount.FINDFIRST THEN;
                    WriteInvoiceLine(SalesInvoiceLine, pDocType, pDocNo, LineCounter, SalesInvoiceLine.count() = LineCounter);
                UNTIL SalesInvoiceLine.NEXT() = 0;
        END;
        pDocType::"Credit Memo": BEGIN
            LineCounter:=0;
            SalesCrMemoHdr.GET(pDocNo);
            SalesCrMemoLine.RESET();
            SalesCrMemoLine.SETRANGE("Document No.", SalesCrMemoHdr."No.");
            SalesCrMemoLine.SETFILTER(Type, '<>%1', SalesCrMemoLine.Type::" ");
            IF SalesCrMemoLine.FINDSET()THEN REPEAT LineCounter+=1;
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", SalesCrMemoLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF NOT GLAccount.FINDFIRST THEN;
                    WriteInvoiceLine(SalesCrMemoLine, pDocType, pDocNo, LineCounter, SalesCrMemoLine.count() = LineCounter);
                UNTIL SalesCrMemoLine.NEXT() = 0;
        END;
        pDocType::"Debit Note": BEGIN
            LineCounter:=0;
            SalesInvoiceHeader.GET(pDocNo);
            SalesInvoiceLine.RESET();
            SalesInvoiceLine.SETRANGE("Document No.", SalesInvoiceHeader."No.");
            SalesInvoiceLine.SETFILTER(Type, '<>%1', SalesInvoiceLine.Type::" ");
            IF SalesInvoiceLine.FINDSET()THEN REPEAT LineCounter+=1;
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", SalesInvoiceLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF NOT GLAccount.FINDFIRST THEN;
                    WriteInvoiceLine(SalesInvoiceLine, pDocType, pDocNo, LineCounter, SalesInvoiceLine.count() = LineCounter);
                UNTIL SalesInvoiceLine.NEXT() = 0;
        END;
        pDocType::"Service Invoice": BEGIN
            LineCounter:=0;
            ServiceInvHeader.GET(pDocNo);
            ServiceInvLine.RESET();
            ServiceInvLine.SETRANGE("Document No.", ServiceInvHeader."No.");
            ServiceInvLine.SETFILTER(Type, '<>%1', ServiceInvLine.Type::" ");
            IF ServiceInvLine.FINDSET()THEN REPEAT LineCounter+=1;
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", ServiceInvLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF NOT GLAccount.FINDFIRST THEN;
                    WriteInvoiceLine(ServiceInvLine, pDocType, pDocNo, LineCounter, ServiceInvLine.count() = LineCounter);
                UNTIL ServiceInvLine.NEXT() = 0;
        END;
        pDocType::"Service Credit Memo": BEGIN
            LineCounter:=0;
            ServiceCrMemoHeader.GET(pDocNo);
            ServiceCrMemoLine.RESET();
            ServiceCrMemoLine.SETRANGE("Document No.", ServiceCrMemoHeader."No.");
            ServiceCrMemoLine.SETFILTER(Type, '<>%1', ServiceCrMemoLine.Type::" ");
            IF ServiceCrMemoLine.FINDSET()THEN REPEAT LineCounter+=1;
                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", ServiceInvLine."No.");
                    GLAccount.SETRANGE("Charge Item", TRUE);
                    IF NOT GLAccount.FINDFIRST THEN;
                    WriteInvoiceLine(ServiceCrMemoLine, pDocType, pDocNo, LineCounter, ServiceCrMemoLine.count() = LineCounter);
                UNTIL ServiceCrMemoLine.NEXT() = 0;
        END;
        END;
    end;
    local procedure WriteInvoiceLine(DocLine: Variant; lDocType: Enum GlobalDocTypeCT; lDocNo: Code[20]; LineCounter: Integer; IsLastLine: Boolean)
    var
        Customer: Record Customer;
        CountryRegion: Record "Country/Region";
        VATEntry: Record "VAT Entry";
        PostCode: Record "Post Code";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHdr: Record "Sales Cr.Memo Header";
        SalesInvLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceInvLine: Record "Service Invoice Line";
        ServiceCrMemoHeader: Record "Service Cr.Memo Header";
        ServiceCrMemoLine: Record "Service Cr.Memo Line";
        InvoiceLineJsonObject: JsonObject;
        Len: Integer;
        glaccount: record "G/L Account";
        itemjsonobject: JsonObject;
        BuyersItemIdentificationJsonObject: JsonObject;
        SellersItemIdentificationJsonObject: JsonObject;
        StandardItemIdentificationJsonObject: JsonObject;
        ClassifiedTaxCategoryJsonObject: JsonObject;
        PriceJsonObject: JsonObject;
        PriceAmountJsonObject: JsonObject;
        TaxTotalJsonObject: JsonObject;
        AllowanceChargeJsonObject: JsonObject;
        AllowanceChargeJsonArray: JsonArray;
        TaxCategoryJsonObject: JsonObject;
    begin
        CASE lDocType OF lDocType::Invoice: BEGIN
            SalesInvLine:=DocLine;
            CLEAR(InvoiceLineJsonObject);
            InvoiceLineJsonObject.add('ID', FORMAT(SalesInvLine."Line No." / 1000, 0, 1));
            clear(EInvoice_ID);
            EInvoice_ID.add('en', FORMAT(SalesInvLine.Description + ' ' + SalesInvLine."Description 2"));
            if glaccount.Get(SalesInvLine."No.")then EInvoice_ID.add('ar', glaccount."Arabic Description")
            else
                EInvoice_ID.add('ar', FORMAT(SalesInvLine.Description + ' ' + SalesInvLine."Description 2"));
            clear(itemjsonobject);
            itemjsonobject.Add('Name', EInvoice_ID);
            //BuyersItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', GlobalNULL);
            EInvoice_ID.add('ar', GlobalNULL);
            clear(BuyersItemIdentificationJsonObject);
            BuyersItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('BuyersItemIdentification', BuyersItemIdentificationJsonObject);
            //SellersItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', format(SalesInvLine."No."));
            EInvoice_ID.add('ar', GlobalNULL);
            clear(SellersItemIdentificationJsonObject);
            SellersItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('SellersItemIdentification', SellersItemIdentificationJsonObject);
            //StandardItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', GlobalNULL);
            EInvoice_ID.add('ar', GlobalNULL);
            clear(StandardItemIdentificationJsonObject);
            StandardItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('StandardItemIdentification', StandardItemIdentificationJsonObject);
            //app
            //ClassifiedTaxCategory
            VATPostingSetup.RESET;
            VATPostingSetup.SETRANGE("VAT Bus. Posting Group", SalesInvLine."VAT Bus. Posting Group");
            VATPostingSetup.SETRANGE("VAT Prod. Posting Group", SalesInvLine."VAT Prod. Posting Group");
            IF VATPostingSetup.FINDFIRST THEN begin
                ImportExportCode:=VATPostingSetup."Tax Category";
            end;
            if ImportExportCode = '' then ClassifiedTaxCategoryJsonObject.add('ID', 'S')
            else
                ClassifiedTaxCategoryJsonObject.add('ID', ImportExportCode);
            If SalesInvLine."VAT %" = 0 then ClassifiedTaxCategoryJsonObject.ADD('Percent', 0.00)
            else
                ClassifiedTaxCategoryJsonObject.ADD('Percent', FORMAT(SalesInvLine."VAT %", 0, 1));
            clear(EInvoice_ID);
            EInvoice_ID.add('ID', 'VAT');
            ClassifiedTaxCategoryJsonObject.ADD('TaxScheme', EInvoice_ID);
            itemjsonobject.add('ClassifiedTaxCategory', ClassifiedTaxCategoryJsonObject);
            InvoiceLineJsonObject.add('Item', itemjsonobject);
            clear(itemjsonobject);
            //item completed
            //Price
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF SalesInvLine."Prepayment Line" THEN begin
                EInvoice_ID.add('value', FORMAT('0.00', 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('value', FORMAT(round(ABS(SalesInvLine."Unit Price"), 0.01), 0, 1));
            END;
            PriceAmountJsonObject.add('PriceAmount', EInvoice_ID);
            InvoiceLineJsonObject.add('Price', PriceAmountJsonObject);
            //InvoicedQuantity
            clear(EInvoice_ID);
            //EInvoice_ID.add('value', FORMAT(round(ABS(SalesInvLine."Unit Price"), 0.01), 0, 1));
            IF SalesInvLine."Prepayment Line" THEN begin
                EInvoice_ID.add('value', FORMAT(0.00, 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('value', FORMAT(SalesInvLine.Quantity, 0, 1));
            END;
            InvoiceLineJsonObject.add('InvoicedQuantity', EInvoice_ID);
            //LineExtensionAmount
            clear(EInvoice_ID);
            IF SalesInvLine."Prepayment Line" THEN begin
                EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                EInvoice_ID.add('value', FORMAT(0, 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                EInvoice_ID.add('value', FORMAT(round(SalesInvLine."Line Amount", 0.01), 0, 1));
            END;
            InvoiceLineJsonObject.add('LineExtensionAmount', EInvoice_ID);
            //TaxTotal->TaxAmount
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF(SalesInvLine."Line Discount Amount" <> 0) OR (InvoiceDiscountAmount <> 0)then BEGIN
                EInvoice_ID.add('value', FORMAT(Round(((SalesInvLine."Line Amount") * (SalesInvLine."VAT %" / 100)), 0.01), 0, 1));
            end
            ELSE
            begin
                EInvoice_ID.add('value', FORMAT((SalesInvLine."Amount Including VAT" - SalesInvLine.Amount), 0, 1));
            END;
            TaxTotalJsonObject.Add('TaxAmount', EInvoice_ID);
            //RoundingAmount
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF(SalesInvLine."Line Discount Amount" <> 0) OR (InvoiceDiscountAmount <> 0)then BEGIN
                EInvoice_ID.add('value', FORMAT(ROUND(ABS((SalesInvLine."Line Amount") + (SalesInvLine."Line Amount" * SalesInvLine."VAT %" / 100)), 0.01), 0, 1));
            END
            ELSE
            BEGIn
                EInvoice_ID.add('value', FORMAT((SalesInvLine."Amount Including VAT"), 0, 1));
            END;
            TaxTotalJsonObject.Add('RoundingAmount', EInvoice_ID);
            InvoiceLineJsonObject.add('TaxTotal', TaxTotalJsonObject);
            clear(TaxTotalJsonObject);
            InvoiceLineJsonArray.Add(InvoiceLineJsonObject);
            //InvoiceLine
            if IsLastLine = true then begin
                EInvoice.Add('InvoiceLine', InvoiceLineJsonArray.AsToken());
                clear(InvoiceLineJsonArray);
            end
            else
                clear(InvoiceLineJsonObject);
            if IsLastLine = true then IF SalesInvLine."Line Discount Amount" <> 0 THEN BEGIN
                    clear(AllowanceChargeJsonObject);
                    AllowanceChargeJsonObject.add('ChargeIndicator', 'False');
                    //BaseAmount
                    clear(EInvoice_ID);
                    EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                    EInvoice_ID.add('value', FORMAT(ABS(SalesInvLine."Line Amount"), 0, 1));
                    AllowanceChargeJsonObject.add('BaseAmount', EInvoice_ID);
                    //MultiplierFactorNumeric
                    AllowanceChargeJsonObject.add('MultiplierFactorNumeric', 0);
                    clear(EInvoice_ID);
                    EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                    EInvoice_ID.add('value', FORMAT(ABS(SalesInvLine."Line Amount"), 0, 1));
                    AllowanceChargeJsonObject.add('Amount', FORMAT(Round(SalesInvLine."Line Discount Amount", 0.01)));
                    //TaxCategory
                    //TaxScheme
                    IF ImportExportCode = '' then ImportExportCode:='S';
                    TaxCategoryJsonObject.add('ID', ImportExportCode);
                    If "FirstLineVAT%" = 0 then TaxCategoryJsonObject.add('Percent', '0.00') //ChilDElement.add(xmltext.create('0.00'))
                    Else
                        TaxCategoryJsonObject.add('Percent', FORMAT("FirstLineVAT%", 0, 1));
                    clear(EInvoice_ID);
                    EInvoice_ID.add('ID', 'VAT');
                    TaxCategoryJsonObject.add('TaxScheme', EInvoice_ID);
                    AllowanceChargeJsonObject.add('TaxCategory', TaxCategoryJsonObject);
                    AllowanceChargeJsonArray.add(AllowanceChargeJsonObject);
                    EInvoice.Add('AllowanceCharge', AllowanceChargeJsonArray.AsToken());
                    clear(AllowanceChargeJsonArray);
                    clear(AllowanceChargeJsonObject);
                    clear(TaxCategoryJsonObject);
                END;
        END;
        lDocType::"Credit Memo": BEGIN
            SalesCrMemoLine:=DocLine;
            CLEAR(InvoiceLineJsonObject);
            InvoiceLineJsonObject.add('ID', FORMAT(SalesCrMemoLine."Line No." / 1000, 0, 1));
            EInvoice_ID.add('en', FORMAT(SalesCrMemoLine.Description + ' ' + SalesCrMemoLine."Description 2"));
            if glaccount.Get(SalesCrMemoLine."No.")then EInvoice_ID.add('ar', glaccount."Arabic Description")
            else
                EInvoice_ID.add('ar', FORMAT(SalesCrMemoLine.Description + ' ' + SalesCrMemoLine."Description 2"));
            clear(itemjsonobject);
            itemjsonobject.Add('Name', EInvoice_ID);
            clear(EInvoice_ID);
            //BuyersItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', GlobalNULL);
            EInvoice_ID.add('ar', GlobalNULL);
            clear(BuyersItemIdentificationJsonObject);
            BuyersItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('BuyersItemIdentification', BuyersItemIdentificationJsonObject);
            //SellersItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', format(SalesCrMemoLine."No."));
            EInvoice_ID.add('ar', GlobalNULL);
            clear(SellersItemIdentificationJsonObject);
            SellersItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('SellersItemIdentification', SellersItemIdentificationJsonObject);
            //StandardItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', GlobalNULL);
            EInvoice_ID.add('ar', GlobalNULL);
            clear(StandardItemIdentificationJsonObject);
            StandardItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('StandardItemIdentification', StandardItemIdentificationJsonObject);
            //app
            //ClassifiedTaxCategory
            VATPostingSetup.RESET;
            VATPostingSetup.SETRANGE("VAT Bus. Posting Group", SalesCrMemoLine."VAT Bus. Posting Group");
            VATPostingSetup.SETRANGE("VAT Prod. Posting Group", SalesCrMemoLine."VAT Prod. Posting Group");
            IF VATPostingSetup.FINDFIRST THEN begin
                ImportExportCode:=VATPostingSetup."Tax Category";
            end;
            if ImportExportCode = '' then ClassifiedTaxCategoryJsonObject.add('ID', 'S')
            else
                ClassifiedTaxCategoryJsonObject.add('ID', ImportExportCode);
            If SalesCrMemoLine."VAT %" = 0 then ClassifiedTaxCategoryJsonObject.ADD('Percent', 0.00)
            else
                ClassifiedTaxCategoryJsonObject.ADD('Percent', FORMAT(SalesCrMemoLine."VAT %", 0, 1));
            clear(EInvoice_ID);
            EInvoice_ID.add('ID', 'VAT');
            ClassifiedTaxCategoryJsonObject.ADD('TaxScheme', EInvoice_ID);
            itemjsonobject.add('ClassifiedTaxCategory', ClassifiedTaxCategoryJsonObject);
            InvoiceLineJsonObject.add('Item', itemjsonobject);
            clear(itemjsonobject);
            //item completed
            //Price
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF SalesCrMemoLine."Prepayment Line" THEN begin
                EInvoice_ID.add('value', FORMAT('0.00', 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('value', FORMAT(round(ABS(SalesCrMemoLine."Unit Price"), 0.01), 0, 1));
            END;
            PriceAmountJsonObject.add('PriceAmount', EInvoice_ID);
            InvoiceLineJsonObject.add('Price', PriceAmountJsonObject);
            //InvoicedQuantity
            clear(EInvoice_ID);
            //EInvoice_ID.add('value', FORMAT(round(ABS(SalesCrMemoLine."Unit Price"), 0.01), 0, 1));
            IF SalesCrMemoLine."Prepayment Line" THEN begin
                EInvoice_ID.add('value', FORMAT(0.00, 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('value', FORMAT(SalesCrMemoLine.Quantity, 0, 1));
            END;
            InvoiceLineJsonObject.add('InvoicedQuantity', EInvoice_ID);
            //LineExtensionAmount
            clear(EInvoice_ID);
            IF SalesCrMemoLine."Prepayment Line" THEN begin
                EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                EInvoice_ID.add('value', FORMAT(0, 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                EInvoice_ID.add('value', FORMAT(round(SalesCrMemoLine."Line Amount", 0.01), 0, 1));
            END;
            InvoiceLineJsonObject.add('LineExtensionAmount', EInvoice_ID);
            //TaxTotal->TaxAmount
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF(SalesCrMemoLine."Line Discount Amount" <> 0) OR (InvoiceDiscountAmount <> 0)then BEGIN
                EInvoice_ID.add('value', FORMAT(Round(((SalesCrMemoLine."Line Amount") * (SalesCrMemoLine."VAT %" / 100)), 0.01), 0, 1));
            end
            ELSE
            begin
                EInvoice_ID.add('value', FORMAT((SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount), 0, 1));
            END;
            TaxTotalJsonObject.Add('TaxAmount', EInvoice_ID);
            //RoundingAmount
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF(SalesCrMemoLine."Line Discount Amount" <> 0) OR (InvoiceDiscountAmount <> 0)then BEGIN
                EInvoice_ID.add('value', FORMAT(ROUND(ABS((SalesCrMemoLine."Line Amount") + (SalesCrMemoLine."Line Amount" * SalesCrMemoLine."VAT %" / 100)), 0.01), 0, 1));
            END
            ELSE
            BEGIn
                EInvoice_ID.add('value', FORMAT((SalesCrMemoLine."Amount Including VAT"), 0, 1));
            END;
            TaxTotalJsonObject.Add('RoundingAmount', EInvoice_ID);
            InvoiceLineJsonObject.add('TaxTotal', TaxTotalJsonObject);
            clear(TaxTotalJsonObject);
            InvoiceLineJsonArray.Add(InvoiceLineJsonObject);
            //InvoiceLine
            if IsLastLine = true then begin
                EInvoice.Add('InvoiceLine', InvoiceLineJsonArray.AsToken());
                clear(InvoiceLineJsonArray);
            end
            else
                clear(InvoiceLineJsonObject);
            //Line discount
            if IsLastLine = true then IF SalesCrMemoLine."Line Discount Amount" <> 0 THEN BEGIN
                    clear(AllowanceChargeJsonObject);
                    AllowanceChargeJsonObject.add('ChargeIndicator', 'False');
                    //BaseAmount
                    clear(EInvoice_ID);
                    EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                    EInvoice_ID.add('value', FORMAT(ABS(SalesCrMemoLine."Line Amount"), 0, 1));
                    AllowanceChargeJsonObject.add('BaseAmount', EInvoice_ID);
                    //MultiplierFactorNumeric
                    AllowanceChargeJsonObject.add('MultiplierFactorNumeric', 0);
                    clear(EInvoice_ID);
                    EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                    EInvoice_ID.add('value', FORMAT(ABS(SalesCrMemoLine."Line Amount"), 0, 1));
                    AllowanceChargeJsonObject.add('Amount', FORMAT(Round(SalesCrMemoLine."Line Discount Amount", 0.01)));
                    //TaxCategory
                    //TaxScheme
                    IF ImportExportCode = '' then ImportExportCode:='S';
                    TaxCategoryJsonObject.add('ID', ImportExportCode);
                    If "FirstLineVAT%" = 0 then TaxCategoryJsonObject.add('Percent', '0.00') //ChilDElement.add(xmltext.create('0.00'))
                    Else
                        TaxCategoryJsonObject.add('Percent', FORMAT("FirstLineVAT%", 0, 1));
                    clear(EInvoice_ID);
                    EInvoice_ID.add('ID', 'VAT');
                    TaxCategoryJsonObject.add('TaxScheme', EInvoice_ID);
                    AllowanceChargeJsonObject.add('TaxCategory', TaxCategoryJsonObject);
                    AllowanceChargeJsonArray.add(AllowanceChargeJsonObject);
                    EInvoice.Add('AllowanceCharge', AllowanceChargeJsonArray.AsToken());
                    clear(AllowanceChargeJsonArray);
                    clear(AllowanceChargeJsonObject);
                    clear(TaxCategoryJsonObject);
                END;
        end;
        lDocType::"Debit Note": BEGIN
            SalesInvLine:=DocLine;
            CLEAR(InvoiceLineJsonObject);
            InvoiceLineJsonObject.add('ID', FORMAT(SalesInvLine."Line No." / 1000, 0, 1));
            EInvoice_ID.add('en', FORMAT(SalesInvLine.Description + ' ' + SalesInvLine."Description 2"));
            if glaccount.Get(SalesInvLine."No.")then EInvoice_ID.add('ar', glaccount."Arabic Description")
            else
                EInvoice_ID.add('ar', FORMAT(SalesInvLine.Description + ' ' + SalesInvLine."Description 2"));
            clear(itemjsonobject);
            itemjsonobject.Add('Name', EInvoice_ID);
            clear(EInvoice_ID);
            //BuyersItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', GlobalNULL);
            EInvoice_ID.add('ar', GlobalNULL);
            clear(BuyersItemIdentificationJsonObject);
            BuyersItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('BuyersItemIdentification', BuyersItemIdentificationJsonObject);
            //SellersItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', format(SalesInvLine."No."));
            EInvoice_ID.add('ar', GlobalNULL);
            clear(SellersItemIdentificationJsonObject);
            SellersItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('SellersItemIdentification', SellersItemIdentificationJsonObject);
            //StandardItemIdentification
            clear(EInvoice_ID);
            EInvoice_ID.add('en', GlobalNULL);
            EInvoice_ID.add('ar', GlobalNULL);
            clear(StandardItemIdentificationJsonObject);
            StandardItemIdentificationJsonObject.Add('ID', EInvoice_ID);
            itemjsonobject.add('StandardItemIdentification', StandardItemIdentificationJsonObject);
            //app
            //ClassifiedTaxCategory
            VATPostingSetup.RESET;
            VATPostingSetup.SETRANGE("VAT Bus. Posting Group", SalesInvLine."VAT Bus. Posting Group");
            VATPostingSetup.SETRANGE("VAT Prod. Posting Group", SalesInvLine."VAT Prod. Posting Group");
            IF VATPostingSetup.FINDFIRST THEN begin
                ImportExportCode:=VATPostingSetup."Tax Category";
            end;
            if ImportExportCode = '' then ClassifiedTaxCategoryJsonObject.add('ID', 'S')
            else
                ClassifiedTaxCategoryJsonObject.add('ID', ImportExportCode);
            If SalesInvLine."VAT %" = 0 then ClassifiedTaxCategoryJsonObject.ADD('Percent', 0.00)
            else
                ClassifiedTaxCategoryJsonObject.ADD('Percent', FORMAT(SalesInvLine."VAT %", 0, 1));
            clear(EInvoice_ID);
            EInvoice_ID.add('ID', 'VAT');
            ClassifiedTaxCategoryJsonObject.ADD('TaxScheme', EInvoice_ID);
            itemjsonobject.add('ClassifiedTaxCategory', ClassifiedTaxCategoryJsonObject);
            InvoiceLineJsonObject.add('Item', itemjsonobject);
            clear(itemjsonobject);
            //item completed
            //Price
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF SalesInvLine."Prepayment Line" THEN begin
                EInvoice_ID.add('value', FORMAT('0.00', 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('value', FORMAT(round(ABS(SalesInvLine."Unit Price"), 0.01), 0, 1));
            END;
            PriceAmountJsonObject.add('PriceAmount', EInvoice_ID);
            InvoiceLineJsonObject.add('Price', PriceAmountJsonObject);
            //InvoicedQuantity
            clear(EInvoice_ID);
            //EInvoice_ID.add('value', FORMAT(round(ABS(SalesInvLine."Unit Price"), 0.01), 0, 1));
            IF SalesInvLine."Prepayment Line" THEN begin
                EInvoice_ID.add('value', FORMAT(0.00, 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('value', FORMAT(SalesInvLine.Quantity, 0, 1));
            END;
            InvoiceLineJsonObject.add('InvoicedQuantity', EInvoice_ID);
            //LineExtensionAmount
            clear(EInvoice_ID);
            IF SalesInvLine."Prepayment Line" THEN begin
                EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                EInvoice_ID.add('value', FORMAT(0, 0, 1));
            end
            Else
            BEGIN
                EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                EInvoice_ID.add('value', FORMAT(round(SalesInvLine."Line Amount", 0.01), 0, 1));
            END;
            InvoiceLineJsonObject.add('LineExtensionAmount', EInvoice_ID);
            //TaxTotal->TaxAmount
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF(SalesInvLine."Line Discount Amount" <> 0) OR (InvoiceDiscountAmount <> 0)then BEGIN
                EInvoice_ID.add('value', FORMAT(Round(((SalesInvLine."Line Amount") * (SalesInvLine."VAT %" / 100)), 0.01), 0, 1));
            end
            ELSE
            begin
                EInvoice_ID.add('value', FORMAT((SalesInvLine."Amount Including VAT" - SalesInvLine.Amount), 0, 1));
            END;
            TaxTotalJsonObject.Add('TaxAmount', EInvoice_ID);
            //RoundingAmount
            clear(EInvoice_ID);
            EInvoice_ID.add('currencyID', DocumentCurrencyCode);
            IF(SalesInvLine."Line Discount Amount" <> 0) OR (InvoiceDiscountAmount <> 0)then BEGIN
                EInvoice_ID.add('value', FORMAT(ROUND(ABS((SalesInvLine."Line Amount") + (SalesInvLine."Line Amount" * SalesInvLine."VAT %" / 100)), 0.01), 0, 1));
            END
            ELSE
            BEGIn
                EInvoice_ID.add('value', FORMAT((SalesInvLine."Amount Including VAT"), 0, 1));
            END;
            TaxTotalJsonObject.Add('RoundingAmount', EInvoice_ID);
            InvoiceLineJsonObject.add('TaxTotal', TaxTotalJsonObject);
            clear(TaxTotalJsonObject);
            InvoiceLineJsonArray.Add(InvoiceLineJsonObject);
            //InvoiceLine
            if IsLastLine = true then begin
                EInvoice.Add('InvoiceLine', InvoiceLineJsonArray.AsToken());
                clear(InvoiceLineJsonArray);
            end
            else
                clear(InvoiceLineJsonObject);
            //Line discount
            if IsLastLine = true then IF SalesInvLine."Line Discount Amount" <> 0 THEN BEGIN
                    clear(AllowanceChargeJsonObject);
                    AllowanceChargeJsonObject.add('ChargeIndicator', 'False');
                    //BaseAmount
                    clear(EInvoice_ID);
                    EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                    EInvoice_ID.add('value', FORMAT(ABS(SalesInvLine."Line Amount"), 0, 1));
                    AllowanceChargeJsonObject.add('BaseAmount', EInvoice_ID);
                    //MultiplierFactorNumeric
                    AllowanceChargeJsonObject.add('MultiplierFactorNumeric', 0);
                    clear(EInvoice_ID);
                    EInvoice_ID.add('currencyID', DocumentCurrencyCode);
                    EInvoice_ID.add('value', FORMAT(ABS(SalesInvLine."Line Amount"), 0, 1));
                    AllowanceChargeJsonObject.add('Amount', FORMAT(Round(SalesInvLine."Line Discount Amount", 0.01)));
                    //TaxCategory
                    //TaxScheme
                    IF ImportExportCode = '' then ImportExportCode:='S';
                    TaxCategoryJsonObject.add('ID', ImportExportCode);
                    If "FirstLineVAT%" = 0 then TaxCategoryJsonObject.add('Percent', '0.00') //ChilDElement.add(xmltext.create('0.00'))
                    Else
                        TaxCategoryJsonObject.add('Percent', FORMAT("FirstLineVAT%", 0, 1));
                    clear(EInvoice_ID);
                    EInvoice_ID.add('ID', 'VAT');
                    TaxCategoryJsonObject.add('TaxScheme', EInvoice_ID);
                    AllowanceChargeJsonObject.add('TaxCategory', TaxCategoryJsonObject);
                    AllowanceChargeJsonArray.add(AllowanceChargeJsonObject);
                    EInvoice.Add('AllowanceCharge', AllowanceChargeJsonArray.AsToken());
                    clear(AllowanceChargeJsonArray);
                    clear(AllowanceChargeJsonObject);
                    clear(TaxCategoryJsonObject);
                END;
        END;
        END;
    end;
    procedure SaveJSON(var Base64Invoice: Text; pDocType: Enum GlobalDocTypeCT; pDocNo: Code[20]; var InvoiceXML: Text)
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHdr: Record "Sales Cr.Memo Header";
        SalesInvLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceInvLine: Record "Service Invoice Line";
        ServiceCrMemoHeader: Record "Service Cr.Memo Header";
        ServiceCrMemoLine: Record "Service Cr.Memo Line";
        TempBlob: Codeunit "Temp Blob";
        File1: File;
        myfile: File;
        ReadTxt: Text;
        XMLBody: Text;
        mytext: Text;
        lLocationCode: Code[20];
        ZatcaFile: File;
        ZatcaOutStram: OutStream;
        HashAlgorithmType: Option MD5, SHA1, SHA256, SHA384, SHA512;
        InvHash: Text;
    begin
        CASE pDocType OF pDocType::Invoice: BEGIN
            SalesInvoiceHeader.GET(pDocNo);
            GETZATCASetup(SalesInvoiceHeader."Location Code");
        END;
        pDocType::"Credit Memo": BEGIN
            SalesCrMemoHdr.GET(pDocNo);
            GETZATCASetup(SalesCrMemoHdr."Location Code");
        END;
        pDocType::"Debit Note": BEGIN
            SalesInvoiceHeader.GET(pDocNo);
            GETZATCASetup(SalesInvoiceHeader."Location Code");
        END;
        End;
        ZATCAeInvoiceSetup.GET;
        Base64Invoice:=Base64Convert.ToBase64(Base64Invoice);
        gFileName:=pDocNo + '.xml';
        gFileName:=DELCHR(gFileName, '=', '/');
        Base64Invoice:=Base64Convert.ToBase64(InvoiceXML);
        gFileName:=gFileName;
    end;
    procedure SaveXML(var Base64Invoice: Text; pDocType: Enum GlobalDocTypeCT; pDocNo: Code[20]; var InvoiceXML: Text)
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHdr: Record "Sales Cr.Memo Header";
        SalesInvLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceInvLine: Record "Service Invoice Line";
        ServiceCrMemoHeader: Record "Service Cr.Memo Header";
        ServiceCrMemoLine: Record "Service Cr.Memo Line";
        TempBlob: Codeunit "Temp Blob";
        File1: File;
        myfile: File;
        ReadTxt: Text;
        XMLBody: Text;
        mytext: Text;
        lLocationCode: Code[20];
        ZatcaFile: File;
        ZatcaOutStram: OutStream;
        HashAlgorithmType: Option MD5, SHA1, SHA256, SHA384, SHA512;
        InvHash: Text;
    begin
        CASE pDocType OF pDocType::Invoice: BEGIN
            SalesInvoiceHeader.GET(pDocNo);
            GETZATCASetup(SalesInvoiceHeader."Location Code");
        END;
        pDocType::"Credit Memo": BEGIN
            SalesCrMemoHdr.GET(pDocNo);
            GETZATCASetup(SalesCrMemoHdr."Location Code");
        END;
        pDocType::"Debit Note": BEGIN
            SalesInvoiceHeader.GET(pDocNo);
            GETZATCASetup(SalesInvoiceHeader."Location Code");
        END;
        End;
        TempBlob.CreateOutStream(OutStrXML);
        OutStrXML.WRITE(StringBuilder.ToText());
        ZATCAeInvoiceSetup.GET;
        Base64Invoice:=ReplaceString(Base64Invoice, 'encoding="utf-16"', 'encoding="utf-8"');
        Base64Invoice:=Base64Convert.ToBase64(Base64Invoice);
        gFileName:=pDocNo + '.xml';
        gFileName:=DELCHR(gFileName, '=', '/');
        InvoiceXML:=StringBuilder.ToText();
        InvoiceXML:=ReplaceString(InvoiceXML, 'encoding="utf-16"', 'encoding="utf-8"');
        Base64Invoice:=Base64Convert.ToBase64(InvoiceXML);
        gFileName:=gFileName;
        TempBlob.CREATEINSTREAM(InstrXML, TEXTENCODING::UTF8);
    end;
    procedure GETZATCASetup(pLocationCode: Code[20])
    var
    begin
        ZATCAeInvoiceSetup.GET();
    end;
    procedure CreateZatcaRef(DocType: enum GlobalDocTypeCT; DocNo: Code[20])
    begin
        CASE DocType OF DocType::Invoice: BEGIN
            IF NOT ZATCAeInvoiceReference.GET(ZATCAeInvoiceReference."Document Type"::Invoice, DocNo)THEN BEGIN
                ZATCAeInvoiceReference.INIT();
                ZATCAeInvoiceReference."Document Type":=ZATCAeInvoiceReference."Document Type"::Invoice;
                ZATCAeInvoiceReference."Document No.":=DocNo;
                ZATCAeInvoiceReference."ZATCA Reference No.":='';
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.INSERT();
            END
            ELSE
            BEGIN
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.MODIFY();
            END;
        END;
        DocType::"Credit Memo": BEGIN
            IF NOT ZATCAeInvoiceReference.GET(ZATCAeInvoiceReference."Document Type"::"Credit Memo", DocNo)THEN BEGIN
                ZATCAeInvoiceReference.INIT();
                ZATCAeInvoiceReference."Document Type":=ZATCAeInvoiceReference."Document Type"::"Credit Memo";
                ZATCAeInvoiceReference."Document No.":=DocNo;
                ZATCAeInvoiceReference."ZATCA Reference No.":='';
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                if ZATCAeInvoiceReference.INSERT()then;
            END
            ELSE
            BEGIN
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.MODIFY();
            END;
        END;
        DocType::"Debit Note": BEGIN
            IF NOT ZATCAeInvoiceReference.GET(ZATCAeInvoiceReference."Document Type"::"Debit Note", DocNo)THEN BEGIN
                ZATCAeInvoiceReference.INIT();
                ZATCAeInvoiceReference."Document Type":=ZATCAeInvoiceReference."Document Type"::"Debit Note";
                ZATCAeInvoiceReference."Document No.":=DocNo;
                ZATCAeInvoiceReference."ZATCA Reference No.":='';
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.INSERT();
            END
            ELSE
            BEGIN
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.MODIFY();
            END;
        END;
        DocType::"Service Invoice": BEGIN
            IF NOT ZATCAeInvoiceReference.GET(ZATCAeInvoiceReference."Document Type"::"Service Invoice", DocNo)THEN BEGIN
                ZATCAeInvoiceReference.INIT();
                ZATCAeInvoiceReference."Document Type":=ZATCAeInvoiceReference."Document Type"::"Service Invoice";
                ZATCAeInvoiceReference."Document No.":=DocNo;
                ZATCAeInvoiceReference."ZATCA Reference No.":='';
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.INSERT();
            END
            ELSE
            BEGIN
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.MODIFY();
            END;
        END;
        DocType::"Service Credit Memo": BEGIN
            IF NOT ZATCAeInvoiceReference.GET(ZATCAeInvoiceReference."Document Type"::"Service Credit Memo", DocNo)THEN BEGIN
                ZATCAeInvoiceReference.INIT();
                ZATCAeInvoiceReference."Document Type":=ZATCAeInvoiceReference."Document Type"::"Service Credit Memo";
                ZATCAeInvoiceReference."Document No.":=DocNo;
                ZATCAeInvoiceReference."ZATCA Reference No.":='';
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.INSERT();
            END
            ELSE
            BEGIN
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.MODIFY();
            END;
        END;
        DocType::"Sale Receipt": BEGIN
            IF NOT ZATCAeInvoiceReference.GET(ZATCAeInvoiceReference."Document Type"::"Sale Receipt", DocNo)THEN BEGIN
                ZATCAeInvoiceReference.INIT();
                ZATCAeInvoiceReference."Document Type":=ZATCAeInvoiceReference."Document Type"::"Sale Receipt";
                ZATCAeInvoiceReference."Document No.":=DocNo;
                ZATCAeInvoiceReference."ZATCA Reference No.":='';
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.INSERT();
            END
            ELSE
            BEGIN
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.MODIFY();
            END;
        END;
        DocType::"Sale Return Receipt": BEGIN
            IF NOT ZATCAeInvoiceReference.GET(ZATCAeInvoiceReference."Document Type"::"Sale Return Receipt", DocNo)THEN BEGIN
                ZATCAeInvoiceReference.INIT();
                ZATCAeInvoiceReference."Document Type":=ZATCAeInvoiceReference."Document Type"::"Sale Return Receipt";
                ZATCAeInvoiceReference."Document No.":=DocNo;
                ZATCAeInvoiceReference."ZATCA Reference No.":='';
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.INSERT();
            END
            ELSE
            BEGIN
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.MODIFY();
            END;
        END;
        DocType::"Sales Debit Note Receipt": BEGIN
            IF NOT ZATCAeInvoiceReference.GET(ZATCAeInvoiceReference."Document Type"::"Sales Debit Note Receipt", DocNo)THEN BEGIN
                ZATCAeInvoiceReference.INIT();
                ZATCAeInvoiceReference."Document Type":=ZATCAeInvoiceReference."Document Type"::"Sales Debit Note Receipt";
                ZATCAeInvoiceReference."Document No.":=DocNo;
                ZATCAeInvoiceReference."ZATCA Reference No.":='';
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.INSERT();
            END
            ELSE
            BEGIN
                ZATCAeInvoiceReference."Submission Date":=TODAY;
                ZATCAeInvoiceReference."Submission Time":=TIME;
                ZATCAeInvoiceReference.MODIFY();
            END;
        END;
        END;
    end;
    procedure CreateBasicAuthHeader(UserName: Text; Password: Text): Text var
        AuthString: Text;
    begin
        AuthString:=STRSUBSTNO('%1:%2', UserName, Password);
        CLEAR(Base64Convert);
        AuthString:=Base64Convert.ToBase64(AuthString);
        EXIT(STRSUBSTNO('Basic %1', AuthString));
    end;
    local procedure ReplaceString(String: Text; FindWhat: Text; ReplaceWith: Text)NewString: Text var
        FindPos: Integer;
    begin
        FindPos:=STRPOS(String, FindWhat);
        WHILE FindPos > 0 DO BEGIN
            NewString+=DELSTR(String, FindPos) + ReplaceWith;
            String:=COPYSTR(String, FindPos + STRLEN(FindWhat));
            FindPos:=STRPOS(String, FindWhat);
        END;
        NewString+=String;
    end;
    procedure GetShipmentLines(SalesInvoiceHeader: Record "Sales Invoice Header"; var MulShip: Boolean);
    var
        SalesShptLine: Record "Sales Shipment Line";
        ItemLedgEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
        CountShiment: integer;
        TempSalesShptLine: Record "Sales Shipment Line" temporary;
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine.RESET();
        SalesInvoiceLine.SETRANGE("Document No.", SalesInvoiceHeader."No.");
        SalesInvoiceLine.SETFILTER(Type, '<>%1', SalesInvoiceLine.Type::" ");
        IF SalesInvoiceLine.FINDSET()THEN BEGIN
            ValueEntry.Reset();
            ValueEntry.SetCurrentKey("Document No.");
            ValueEntry.SetRange("Document No.", SalesInvoiceLine."Document No.");
            ValueEntry.SetRange("Document Type", ValueEntry."Document Type"::"Sales Invoice");
            ValueEntry.SetRange("Document Line No.", SalesInvoiceLine."Line No.");
            if ValueEntry.FindSet then repeat ItemLedgEntry.Get(ValueEntry."Item Ledger Entry No.");
                    if ItemLedgEntry."Document Type" = ItemLedgEntry."Document Type"::"Sales Shipment" then if SalesShptLine.Get(ItemLedgEntry."Document No.", ItemLedgEntry."Document Line No.")then begin
                            CountShiment+=1;
                        end;
                until ValueEntry.Next() = 0;
        end;
        if CountShiment > 1 then MulShip:=true
        else
            MulShip:=false;
    end;
    //json
    local procedure Initialize()
    begin
        CLEAR(GlobalNULL);
        CLEAR(JsonTextWriter);
        CLEAR(jsonobjectorderitem);
        CLEAR(jsonobjectorderitemarray);
        CLEAR(JSONTEXT);
        GlobalNULL.SetValueToNull();
    end;
    procedure CreateJSON(DocType: Enum GlobalDocTypeCT; DocNo: Code[20]; var Base64Invoice: Text; LocCode: Code[20])
    var
        TempXMLBuffer: Record "XML Buffer" temporary;
        TempBlob: Codeunit "Temp Blob";
        In_Strem: InStream;
        Out_Stream: OutStream;
        XMLText: Text;
    begin
        if RecZATCAClauseCode.find('-')then begin
            // RecZATCAClauseCode.DeleteAll();
            clear(RecZATCAClauseCode);
        end;
        clear(ReasonCode);
        GETZATCASetup(LocCode);
        ZATCAeInvoiceSetup.TestField(DeviceId);
        InitialzeDocument(DocType, DocNo);
        WriteHeader;
        IF DocType IN[DocType::Invoice, DocType::"Credit Memo", DocType::"Debit Note"]THEN WriteDelivery;
        IF DocType IN[DocType::"Credit Memo", DocType::"Debit Note", DocType::"Service Credit Memo", DocType::"Sale Return Receipt", DocType::"Sales Debit Note Receipt"]THEN WriteBillingReference;
        WriteAdditionalDocumentReference;
        WriteAccountingSupplierParty;
        WriteAccountingCustomerParty;
        WriteDocumentLine(DocType, DocNo);
        WriteAllowanceCharge;
        WriteTaxTotal;
        WriteLegalMonetaryTotal;
        IF DocType IN[DocType::"Credit Memo", DocType::"Service Credit Memo", DocType::"Debit Note", DocType::"Sale Return Receipt", DocType::"Sales Debit Note Receipt"]THEN // WritePaymentMeanCR;
            WritePaymentMeanCN;
        IF DocType = DocType::Invoice then WritePaymentMean;
        clear(einvoiceheader);
        einvoiceheader.Add('DeviceId', ZATCAeInvoiceSetup.DeviceId);
        einvoiceheader.Add('EInvoice', EInvoice);
        einvoiceheader.WriteTo(XMLText);
        Base64Invoice:=XMLTExt;
        InvoiceXML:=Base64Invoice;
        SaveJSON(Base64Invoice, DocType, DocNo, InvoiceXML);
        Message('%1', XMLText);
        TempBlob.CreateInStream(In_Strem);
        TempBlob.CreateOutStream(Out_Stream);
        Out_Stream.WriteText(XMLText);
        Base64Invoice:=XMLtext;
    end;
}
