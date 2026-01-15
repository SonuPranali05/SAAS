report 50005 "Sales Invoice_GITL"
{
    DefaultLayout = RDLC;
    RDLCLayout = './SRC/Reports/RDL/Sales_Invoice_GITL.rdl';
    Permissions = TableData "Sales Shipment Buffer"=rimd,
        tabledata "Sales Invoice Header"=rim;
    PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            RequestFilterFields = "No.";

            column(QR_Code; "QR Code")
            {
            }
            column(Bill_to_Address; "Bill-to Address")
            {
            }
            column(Bill_to_Name; "Bill-to Name")
            {
            }
            column(Bill_to_Address_2; "Bill-to Address 2")
            {
            }
            column(Bill_to_Contact_No_; "Bill-to Contact No.")
            {
            }
            column(printRate; printRate)
            {
            }
            column(Bill_to_Contact; "Bill-to Contact")
            {
            }
            column(No; "No.")
            {
            }
            column(email; cust."E-Mail")
            {
            }
            column(phone; cust."Phone No.")
            {
            }
            column(cell; cust."Mobile Phone No.")
            {
            }
            column(fax; cust."Fax No.")
            {
            }
            column(vat; cust."VAT Registration No.")
            {
            }
            column(Posting_Date; "Posting Date")
            {
            }
            column(External_Document_No_; "External Document No.")
            {
            }
            column(compName; compinfo.Name)
            {
            }
            // column(compnamear; compinfo.Name_Arabic)
            // {
            // }//Commented_22012025
            column(CompanyName_Arabic; CompanyName_Arabic)
            {
            }
            column(compADD; compinfo.Address)
            {
            }
            column(compADD2; compinfo."Address 2")
            {
            }
            column(compVAT; compinfo."VAT Registration No.")
            {
            }
            column(compinfo; compinfo.Picture)
            {
            }
            column(accountno; compinfo."Bank Account No.")
            {
            }
            column(BANKName; compinfo."Bank Name")
            {
            }
            // column(banknamear; compinfo.Bank_Name_Arabic)
            // {
            // }//Commented_22012025
            column(IBAN; compinfo.IBAN)
            {
            }
            column(BIC; compinfo."SWIFT Code")
            {
            }
            column(phnno; compinfo."Phone No.")
            {
            }
            column(Pincode; compinfo."Post Code")
            {
            }
            column(compcity; compinfo.City)
            {
            }
            column(homepage; compinfo."Home Page")
            {
            }
            column(country; compinfo."Country/Region Code")
            {
            }
            column(compemail; compinfo."E-Mail")
            {
            }
            column(cust; cust.Name)
            {
            }
            column(custadd1; cust.Address)
            {
            }
            // column(custadd2; cust."Address 2")
            // {
            // }
            column(contactname; cust.Contact)
            {
            }
            column(postcode; cust."Post Code")
            {
            }
            column(citycode; cust."Location Code")
            {
            }
            column(Taxlbl; Taxlbl)
            {
            }
            column(MAWBMasterAirwayBill; "MAWB (Master Airway Bill)")
            {
            }
            column(Payment_Mode; "Payment Mode")
            {
            }
            // column(SADADPaymentMtd; SADADPaymentMtd)
            // { }
            column(paymentreferanceno; "Payment Reference No.")
            {
            }
            //GITL_PG_22112024++
            // // column(CustomerName; CustomerName)25_12_2024
            // // { }
            column(Sell_to_Customer_No_; "Sell-to Customer No.")
            {
            }
            //GITL_PG_22112024--
            //GITL_PG_16122024++
            column(Invoice_No___Cosys_; "Invoice No. (Cosys)")
            {
            } //GITL RT 20241226
            column(ArabAgent_Name; ArabicCaption."Agent Name")
            {
            }
            column(ArabMAWB__Master_Airway_Bill_; ArabicCaption."AWB Number")
            {
            }
            column(ArabHAWBNum; ArabicCaption."HAWB Number")
            {
            }
            column(ArabName; ArabicCaption.Name)
            {
            }
            column(ArabStreetName; ArabicCaption."Street Name")
            {
            }
            column(ArabVATNum; ArabicCaption."Vat Number")
            {
            }
            column("ArabTaxInv"; ArabTaxInv)
            {
            }
            column(ArabBuyer; ArabicCaption.Buyer)
            {
            }
            column(ArabSeller; ArabicCaption.Seller)
            {
            }
            column(ArabEmail; ArabicCaption.Email)
            {
            }
            column(ArabCountry; ArabicCaption.Country)
            {
            }
            column(ArabCRNumber; ArabicCaption."CR Number")
            {
            }
            column(ArabBuildNumeber; ArabicCaption."Building Number")
            {
            }
            column(ArabPostalCode; ArabicCaption."Postal Code")
            {
            }
            column(ArabTaxRate; ArabicCaption."Tax Rate")
            {
            }
            column(ArabDeliveredPieced; ArabicCaption."Delivered Pieces")
            {
            }
            column(ArabTotalPieces; ArabicCaption."Total Pieces")
            {
            }
            column(ArabStation; ArabicCaption.Station)
            {
            }
            column(ArabCity; ArabicCaption.City)
            {
            }
            column(ArabRate; ArabicCaption.Rate)
            {
            }
            column(ArabWeight; ArabicCaption.Weight)
            {
            }
            column(ArabDescription; ArabicCaption.Description)
            {
            }
            column(ArabDistrict; ArabicCaption.District)
            {
            }
            column(Consignee_Name; ConsigneeName)
            {
            }
            column(Agent_Name; AgentName)
            {
            }
            column(Total_Pieces; TP)
            {
            }
            column(Delivered_Pieces; DP)
            {
            }
            column(buildingNo; compinfo."Building No")
            {
            }
            column(cpostcode; compinfo."Post Code")
            {
            }
            column(cemail; compinfo."E-Mail")
            {
            }
            column(cvatnumber; compinfo."VAT Registration No.")
            {
            }
            column(ccountry; RecCountryRegion.Name)
            {
            }
            column(district; cust.District)
            {
            }
            column(cdistrict; compinfo."District Name")
            {
            }
            column(postal; cust."Post Code")
            {
            }
            column(countryc; RecCountryRegion1.Name)
            {
            }
            column(arabiccountryc; RecCountryRegion1."Name Arabic")
            {
            }
            // column(arabiccountry; RecCountryRegion."Name Arabic")
            // { }
            column(VAtnumber; cust."VAT Registration No.")
            {
            }
            column(Consign_Name; ArabicCaption."Consignee Name")
            {
            }
            //Arabic Zatca2
            // column(CArabicCompanyName1; compinfo.Name_Arabic)
            // { }//Commented_22012025
            column(CArabicAddress; compinfo."Address Arabic")
            {
            }
            column(CArabicAddress2; compinfo."Address Arabic2")
            {
            }
            column(CArabicDistrict; compinfo."District Arabic")
            {
            }
            // column(ArabicName; cust."Name 2")
            // { }
            column(ArabicAddress; cust."Address Arabic")
            {
            }
            column(ArabicAddress2; cust."Address 2 Arabic")
            {
            }
            column(ArabicDistrit; cust."District Arabic")
            {
            }
            column(CArabicCity; RecPostCode."City Arabic")
            {
            }
            // column(ArabicCity; RecPostCode1."City Arabic")
            // { }
            column(CCRNo_; compinfo."CR No.")
            {
            }
            column(districtc; cust.District)
            {
            }
            column(cityc; cust.City)
            {
            }
            column(buildingc; cust."House/Apartment No.")
            {
            }
            column(buyerc; cust."Buyer ID")
            {
            }
            column(Station; Station)
            {
            }
            column(HMAWBMasterAirwayBill; HMAWBMasterAirwayBill)
            {
            }
            column(BOID; ArabicCaption."Buyer Other ID")
            {
            }
            column(TotalAmount; ArabicCaption."Total Amount")
            {
            }
            column(TotalVAT; ArabicCaption."Total VAT")
            {
            }
            column(AmountExcVAT; ArabicCaption."Amount Excluding VAT")
            {
            }
            column(ArabicInvoiceNo; ArabicCaption."Invoice No")
            {
            }
            column(ArabicDate; ArabicCaption."Date")
            {
            }
            column(ArabicSRNo; ArabicCaption."SR No")
            {
            }
            column(ArabicTaxableAmount; ArabicCaption."Taxable Amount")
            {
            }
            column(ArabicTotal; ArabicCaption."Total")
            {
            }
            column(ArabicBankDetail; ArabicCaption."Bank Detail")
            {
            }
            column(ArabicBankName; ArabicCaption."Bank Name")
            {
            }
            column(ArabicBankNameArabic; ArabicCaption."Bank Name Arabic")
            {
            }
            column(ArabicAccountName; ArabicCaption."Account Name")
            {
            }
            column(ArabicAccountNumber; ArabicCaption."Account Number")
            {
            }
            column(ArabicIBAN; ArabicCaption."IBAN")
            {
            }
            column(ArabicBIC; ArabicCaption."BIC")
            {
            }
            column(cust2; cust2)
            {
            }
            column(custadd2; custadd2)
            {
            }
            column(district2; district2)
            {
            }
            column(city2; city2)
            {
            }
            column(building2; building2)
            {
            }
            column(buyer2; buyer2)
            {
            }
            column(postal2; postal2)
            {
            }
            column(country2; country2)
            {
            }
            column(vatnumber2; vatnumber2)
            {
            }
            column(email2; email2)
            {
            }
            column(arabicname; arabicname)
            {
            }
            column(arabicadd; arabicadd)
            {
            }
            column(arabicdisct; arabicdisct)
            {
            }
            column(arabiccity; arabiccity)
            {
            }
            column(arabiccountry; arabiccountry)
            {
            }
            //GITL_PG_16122024--
            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                DataItemLink = "Document No."=field("No.");
                DataItemTableView = sorting("Document No.");

                column(No_; "No.")
                {
                }
                column(Unit_Price; "Unit Price")
                {
                }
                column(Description; Description)
                {
                }
                column(Quantity; Quantity)
                {
                }
                column(Gross_Weight; "Gross Weight")
                {
                }
                column(Amount; Amount)
                {
                }
                column(Amount_Including_VAT; "Amount Including VAT")
                {
                }
                column(VAT_Base_Amount; "VAT Base Amount")
                {
                }
                column(VAT__; "VAT %")
                {
                }
                column(GetLineAmountExclVAT; GetLineAmountExclVAT)
                {
                }
                column(GetLineAmountInclVAT; GetLineAmountInclVAT)
                {
                }
                column(CurrencyText; SATSCurrencyCode + '                ' + '   ' + LanguageText)
                {
                }
                column(Weight__Pcs_Gross_WT_; "Weight (Pcs/Gross WT)")
                {
                }
                column(AD; RecGLAccount."Arabic Description")
                {
                }
                //GITL_PG_16122024--
                //GITL_PG_16122024--
                trigger OnPreDataItem()
                begin
                    "Sales Invoice Line".SetFilter("No.", '<>%1', '');
                end;
                trigger OnAfterGetRecord()
                begin
                    if "Sales Invoice Header"."Currency Code" = 'USD' then begin
                        SATSCurrencyCode:='TOTAL(USD)';
                        LanguageText:='الإجمالي بالدولار الأمريكي';
                    end;
                    if "Sales Invoice Header"."Currency Code" = '' then begin
                        SATSCurrencyCode:='TOTAL(SAR)';
                        LanguageText:='الأجمالي بالريال السعودي';
                    end;
                    If RecGLAccount.Get("Sales Invoice Line"."No.")then;
                end;
            }
            trigger OnPreDataItem()
            begin
                ArabicCaption.Reset();
                If ArabicCaption.FindFirst()then;
            end;
            trigger OnAfterGetRecord()
            begin
                //GITL RT 20241226-START
                IF "Sales Invoice Header"."Invoice Type" = "Sales Invoice Header"."Invoice Type"::B2C then begin
                    Taxlbl:='Simplified Tax Invoice';
                    ArabTaxInv:=ArabicCaption."Simplified Tax Cap Arabic";
                end
                else
                begin
                    Taxlbl:='Tax Invoice';
                    ArabTaxInv:=ArabicCaption."TAX Invoice";
                end;
                //GITL RT 20241226-STOP
                //GITL_PG_17122024++
                If "Consignee Name" = '' then ConsigneeName:='NA'
                else
                    ConsigneeName:="Consignee Name";
                //ConsigneeName := 'SACHIN RAJARAM JADHAV  SACHIN RAJARAM JADHAV SACHIN RAJARAM JADHAV';
                If "Agent Name" = '' then AgentName:='NA'
                else
                    AgentName:="Agent Name";
                If "Shortcut Dimension 1 Code" = '' then Station:='NA'
                else
                    station:="Shortcut Dimension 1 Code";
                If "MAWB (Master Airway Bill)" = '' then MAWBMasterAirwayBill:='NA'
                else
                    MAWBMasterAirwayBill:="MAWB (Master Airway Bill)";
                If "Total Pieces" = 0 then TP:='NA'
                else
                    TP:=Format("Total Pieces");
                If "Delivered Pieces" = 0 then DP:='NA'
                else
                    DP:=Format("Delivered Pieces");
                HMAWBMasterAirwayBill:='NA';
                //GITL_PG_17122024--
                if cust.get("Sales Invoice Header"."Sell-to Customer No.")then;
                RecPostCode.Reset();
                RecPostCode.SetRange(RecPostCode.Code, compinfo."Post Code");
                if RecPostCode.FindFirst()then;
                RecPostCode1.Reset();
                RecPostCode1.SetRange(RecPostCode1.Code, cust."Post Code");
                if RecPostCode1.FindFirst()then;
                RecCountryRegion.Reset();
                If RecCountryRegion.Get(compinfo."Country/Region Code")then;
                RecCountryRegion1.Reset();
                If RecCountryRegion1.Get(cust."Country/Region Code")then;
                If "Sales Invoice Header"."Invoice Type" = "Sales Invoice Header"."Invoice Type"::B2C then begin
                    if "Sales Invoice Header"."Invoice No. (Cosys)" <> '' then begin
                        cust2:="Sales Invoice Header"."Consignee Name";
                        // custadd2 := '';
                        // district2 := '';
                        // city2 := '';
                        // building2 := '';
                        // postal2 := '';
                        country2:='Kingdom of Saudi Arabia';
                    // vatnumber2 := '';
                    // buyer2 := '';
                    // email2 := '';
                    // arabicname := '';
                    // arabicadd := '';
                    // arabicdisct := '';
                    // arabiccity := '';
                    // arabiccountry := '';
                    end
                    else
                    begin
                        cust2:=cust.Name;
                        // custadd2 := '';
                        // district2 := '';
                        // city2 := '';
                        // building2 := '';
                        // postal2 := '';
                        country2:='Kingdom of Saudi Arabia';
                        // vatnumber2 := '';
                        // buyer2 := '';
                        // email2 := '';
                        arabicname:=cust."Name 2";
                    // arabicadd := '';
                    // arabicdisct := '';
                    // arabiccity := '';
                    // arabiccountry := '';
                    end;
                end
                else
                begin
                    cust2:=cust.Name;
                    custadd2:=cust.Address;
                    district2:=cust.District;
                    city2:=cust.City;
                    building2:=cust."House/Apartment No.";
                    postal2:=cust."Post Code";
                    country2:=RecCountryRegion1.Name;
                    vatnumber2:=cust."VAT Registration No.";
                    buyer2:=cust."Buyer ID";
                    email2:=cust."E-Mail";
                    arabicname:=cust.name;
                    arabicadd:=cust."Address Arabic";
                    arabicdisct:=cust."District Arabic";
                    arabiccity:=RecPostCode1."City Arabic";
                    arabiccountry:=RecCountryRegion."Name Arabic";
                end;
                GenerateQRCode(); //QRCode
                "Sales Invoice Header".CalcFields("QR Code"); //QRCode
                // If "Sales Invoice Header"."Payment Mode" = 'SADAD' then
                //     SADADPaymentMtd := "Sales Invoice Header"."Payment Reference No."
                // else
                //     SADADPAymentMtd := '';
                //GITL_RT_22112024++
                StagingSalesHeader.Reset();
                StagingSalesHeader.SETRANGE("Sales Invoice No.", "Sales Invoice Header"."Invoice No. (Cosys)");
            //// IF StagingSalesHeader.FINDFIRST THEN 25_12_2024
            ////     CustomerName := StagingSalesHeader."Customer Name";
            end;
        //GITL_RT_22112024--
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    //Enabled = false;
                    field(Rate; printRate)
                    {
                        ApplicationArea = All;
                    // ToolTip = 'printRate';
                    }
                }
            }
        }
        // trigger OnOpenPage()
        // begin
        //     if printRate=0 then
        // end;
        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnPreReport()
    begin
        compinfo.get;
        compinfo.CalcFields(Picture);
    end;
    var myInt: Integer;
    compinfo: Record "Company Information";
    item: Record Item;
    bank: Record "Bank Account";
    cust: Record Customer;
    period: Date;
    printRate: Boolean;
    CompanyName_Arabic: Text;
    BankName_Arabic: Text;
    CurrencyText: Text[250];
    SATSCurrencyCode: Code[20];
    LanguageText: Text[30];
    SADADPaymentMtd: Code[50];
    StagingSalesHeader: Record "Sales Invoiec Header Staging";
    CustomerName: TExt;
    ArabicCaption: Record "Arabic Caption Data"; //GITL_PG_16122024
    RecPostCode: Record "Post Code"; //GITL_PG_16122024
    RecPostCode1: Record "Post Code"; //GITL_PG_16122024
    RecGLAccount: Record "G/L Account"; //GITL_PG_16122024
    ConsigneeName: Text; //GITL_PG_16122024
    AgentName: Text; //GITL_PG_16122024
    Station: Code[20]; //GITL_PG_16122024
    MAWBMasterAirwayBill: Code[20]; //GITL_PG_16122024
    HMAWBMasterAirwayBill: Code[20]; //GITL_PG_16122024
    TP: Text;
    DP: Text;
    RecCountryRegion: Record "Country/Region";
    RecCountryRegion1: Record "Country/Region";
    Taxlbl: Text;
    ArabTaxInv: text[50];
    cust2: text[100];
    custadd2: Text[100];
    district2: text[100];
    city2: text[30];
    building2: text[50];
    postal2: Code[20];
    country2: Text[50];
    vatnumber2: text[20];
    buyer2: Code[20];
    email2: text[80];
    arabicname: text[100];
    arabicadd: text[100];
    arabicdisct: text[100];
    arabiccity: Text[100];
    arabiccountry: text[50];
    local procedure GenerateQRCode()
    var
        Base64: Codeunit "Base64 Convert";
        QRParameter: Text;
        // cuQRCode: Codeunit GenerateQRCode;//Commented_22012025
        OutStr: OutStream;
    begin
    //QRCode <<
    // QRParameter := '';
    // "Sales Invoice Header".CalcFields("Amount Including VAT");
    // QRParameter := 'Seller=' + compinfo.Name + '&' +
    //                 'TaxNumber=' + compinfo."VAT Registration No." + '&' +
    //                 'InvoiceDate=' + Format(CurrentDateTime) + '&' +
    //                 'InvoiceTotalAmount=' + DelChr(Format("Sales Invoice Header"."Amount Including VAT"), '=', ',') + '&' +
    //                 'InvoiceTaxAmount=' + Format(TotalVATAmt) + '&' +
    //                 'imagesize=' + '6';
    // Clear("Sales Invoice Header"."QR Code");
    // "Sales Invoice Header".CalcFields("QR Code");
    // "Sales Invoice Header"."QR Code".CreateOutStream(OutStr);
    // Base64.FromBase64(cuQRCode.GetQRCode(QRParameter), OutStr);
    // "Sales Invoice Header".Modify();
    //QRCode >>
    end;
    local procedure TotalVATAmt(): Decimal var
        vatLedEntry: record "VAT Entry";
        totVatAmt: Decimal;
    begin
        totVatAmt:=0;
        vatLedEntry.Reset();
        vatLedEntry.SetRange("Document No.", "Sales Invoice Header"."No.");
        vatLedEntry.SetRange("Posting Date", "Sales Invoice Header"."Posting Date");
        if vatLedEntry.findset then repeat totVatAmt+=(vatLedEntry.Amount) * -1;
            until vatLedEntry.Next() = 0;
        exit(totVatAmt);
    end;
}
