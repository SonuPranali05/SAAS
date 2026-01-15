codeunit 50002 "Process Sales Invoices"
{
    //TableNo = "Sales Invoiec Header Staging";
    trigger OnRun()
    begin
        SaleInvoiceProcessJob();
    end;

    procedure SaleInvoiceProcess(SalesInvHeaderStaging: Record "Sales Invoiec Header Staging"): Boolean;
    var
        SalesInvoiceLineStaging: Record "Sales Invoiec Line Staging";
        SalesInvoiceHeaderStaging: Record "Sales Invoiec Header Staging";
        LogEntry: Record "Inbound Log Entry";
        SalesSetup: Record "Sales & Receivables Setup";
        ProcessedRecCount: Integer;
        MaxRecProcess: Integer;
        ErrorText: Text[500];
    begin
        SalesSetup.Get();
        /*
        if SalesInvoiceHeaderStaging.Get(SalesInvHeaderStaging."Entry No.") then begin
            if SalesInvHeaderStaging."Cash Customer" then
                //SalesInvHeaderStaging.TestField("Customer Contact No.");//GITL_PG_25102024(Commented)
            If SalesInvHeaderStaging."Customer Contact No." = '' then//GITL_PG_25102024(Added)
                    Error('"Customer Contact No" cannot be blank, Kindly update to proceed further');//GITL_PG_25102024(Added)
            if SalesInvHeaderStaging."Payment Mode" = 'SADAD' then//GITL_PG_25102024(Added)
                If SalesInvHeaderStaging."SADAD Payment Reference No." = '' then//GITL_PG_25102024(Added)
                    Error('"SADAD Payment Referance No." cannot be blank, Kindly update to proceed further');//GITL_PG_25102024(Added)
            if SalesInvHeaderStaging.Processed then
                Error('Invoice %1 already has been created', SalesInvHeaderStaging."Sales Invoice No.");
            if not CreateSalesInvoice(SalesInvoiceHeaderStaging, ErrorText, FieldValue) then begin
                //if SalesOrderStagingTbl1.get(SalesOrderStagingTbl."Entry No.") then begin
                LogEntry.Init();
                LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                LogEntry.Status := LogEntry.Status::"Not Processed";
                LogEntry.Description := ErrorText;
                LogEntry."Field Name" := FieldValue;
                LogEntry.Insert();
                exit(false);
            end else begin
                LogEntry.Init();
                LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                LogEntry.Status := LogEntry.Status::"Processed";
                LogEntry.Description := '';
                LogEntry.Processed := true;
                LogEntry.Insert();
                exit(true);
            end;
        end else begin

            SalesInvoiceHeaderStaging.Reset();
            SalesInvoiceHeaderStaging.SetRange(processed, false);
            //SalesOrderStagingTbl.SetRange("Ready to Process", true);
            if SalesInvoiceHeaderStaging.FindSet() then
                repeat
                    Commit();
                    if not CreateSalesInvoice(SalesInvoiceHeaderStaging, ErrorText, FieldValue) then begin
                        //if SalesOrderStagingTbl1.get(SalesOrderStagingTbl."Entry No.") then begin
                        LogEntry.Init();
                        LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                        LogEntry."Field Name" := FieldValue;
                        LogEntry.Status := LogEntry.Status::"Not Processed";
                        LogEntry.Description := ErrorText;
                        LogEntry.Insert();
                        exit(false);
                    end else begin
                        LogEntry.Init();
                        LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                        LogEntry.Status := LogEntry.Status::"Processed";
                        LogEntry.Description := '';
                        LogEntry.Processed := true;
                        LogEntry.Insert();
                        exit(true);
                    end;
                    //end;
                    ProcessedRecCount += 1;
                until (SalesInvoiceHeaderStaging.next() = 0) Or (ProcessedRecCount >= MaxRecProcess);
        end;
        */
        //GITL_PG_12122024++
        if SalesInvoiceHeaderStaging.Get(SalesInvHeaderStaging."Entry No.") then begin
            if SalesInvHeaderStaging."Tax Invoice" = false then
                If SalesInvHeaderStaging."Customer Contact No." = '' then //GITL_PG_25102024(Added)
                    Error('"Customer Contact No" cannot be blank, Kindly update to proceed further'); //GITL_PG_25102024(Added)
            if SalesInvHeaderStaging."Payment Mode" = 'SADAD' then //GITL_PG_25102024(Added)
                If SalesInvHeaderStaging."SADAD Payment Reference No." = '' then //GITL_PG_25102024(Added)
                    Error('"SADAD Payment Referance No." cannot be blank, Kindly update to proceed further'); //GITL_PG_25102024(Added)
            if SalesInvHeaderStaging.Processed then Error('Invoice %1 already has been created', SalesInvHeaderStaging."Sales Invoice No.");
            if not CreateSalesInvoice(SalesInvoiceHeaderStaging, ErrorText, FieldValue) then begin
                //if SalesOrderStagingTbl1.get(SalesOrderStagingTbl."Entry No.") then begin
                LogEntry.Init();
                LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                LogEntry.Status := LogEntry.Status::"Not Processed";
                LogEntry.Description := ErrorText;
                LogEntry."Field Name" := FieldValue;
                LogEntry.Insert();
                exit(false);
            end
            else begin
                LogEntry.Init();
                LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                LogEntry.Status := LogEntry.Status::"Processed";
                LogEntry.Description := '';
                LogEntry.Processed := true;
                LogEntry.Insert();
                exit(true);
            end;
        end
        else begin
            SalesInvoiceHeaderStaging.Reset();
            SalesInvoiceHeaderStaging.SetRange(processed, false);
            //SalesOrderStagingTbl.SetRange("Ready to Process", true);
            if SalesInvoiceHeaderStaging.FindSet() then
                repeat
                    Commit();
                    if not CreateSalesInvoice(SalesInvoiceHeaderStaging, ErrorText, FieldValue) then begin
                        //if SalesOrderStagingTbl1.get(SalesOrderStagingTbl."Entry No.") then begin
                        LogEntry.Init();
                        LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                        LogEntry."Field Name" := FieldValue;
                        LogEntry.Status := LogEntry.Status::"Not Processed";
                        LogEntry.Description := ErrorText;
                        LogEntry.Insert();
                        exit(false);
                    end
                    else begin
                        LogEntry.Init();
                        LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                        LogEntry.Status := LogEntry.Status::"Processed";
                        LogEntry.Description := '';
                        LogEntry.Processed := true;
                        LogEntry.Insert();
                        exit(true);
                    end;
                    //end;
                    ProcessedRecCount += 1;
                until (SalesInvoiceHeaderStaging.next() = 0) Or (ProcessedRecCount >= MaxRecProcess);
        end;
        //GITL_PG_12122024--
    end;

    procedure SaleInvoiceProcessJob(): Boolean;
    var
        SalesInvoiceLineStaging: Record "Sales Invoiec Line Staging";
        SalesInvoiceHeaderStaging: Record "Sales Invoiec Header Staging";
        LogEntry: Record "Inbound Log Entry";
        SalesSetup: Record "Sales & Receivables Setup";
        ProcessedRecCount: Integer;
        MaxRecProcess: Integer;
        ErrorText: Text[500];
        EntryNo: Integer;
    begin
        SalesSetup.Get();
        SalesInvoiceHeaderStaging.Reset();
        SalesInvoiceHeaderStaging.SetRange(processed, false);
        //SalesOrderStagingTbl.SetRange("Ready to Process", true);
        if SalesInvoiceHeaderStaging.FindSet() then begin
            repeat
                LogEntry.Reset();
                if LogEntry.FindLast() then
                    EntryNo := LogEntry."Entry No." + 1
                else
                    EntryNo := 1;
                if not CreateSalesInvoice(SalesInvoiceHeaderStaging, ErrorText, FieldValue) then begin
                    //if SalesOrderStagingTbl1.get(SalesOrderStagingTbl."Entry No.") then begin
                    LogEntry.Init();
                    LogEntry."Entry No." := EntryNo;
                    LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                    LogEntry."Field Name" := FieldValue;
                    LogEntry.Status := LogEntry.Status::"Not Processed";
                    LogEntry.Description := ErrorText;
                    LogEntry.Insert();
                end
                else begin
                    LogEntry.Init();
                    LogEntry."Entry No." := EntryNo;
                    LogEntry."Invoice No." := SalesInvoiceHeaderStaging."Sales Invoice No.";
                    LogEntry.Status := LogEntry.Status::"Processed";
                    LogEntry.Description := '';
                    LogEntry.Processed := true;
                    LogEntry.Insert();
                end;
            //end;
            until SalesInvoiceHeaderStaging.next() = 0;
        end;
        // until SalesInvoiceHeaderStaging.Next()=0;
    end;
    //end;
    procedure CreateSalesInvoice(SalesOrderHeaderStaging: Record "Sales Invoiec Header Staging"; var ErrorText: text[500]; var FieldName: code[30]): Boolean
    var
        SalesHeader: Record "Sales Header";
        tblSalesLine: Record "Sales Line";
        SalesSetup: Record "Sales & Receivables Setup";
        SalesLinesCount: Integer;
        SalesOrderLineStaging: Record "Sales Invoiec Line Staging";
        CustomerMaster: Record Customer;
        GLAccount: Record "G/L Account";
        LineNo: Integer;
        CompanyInformaion: Record "Company Information";
        //NoSeriesManagement: Codeunit NoSeriesManagement;
        DimensionValues: Record "Dimension Value";
        SalesPost: Codeunit "Sales-Post";
        PostedSalesHeader: Record "Sales Invoice Header";
        CustomerMappingMaster: Record "Customer Code Mapping Master";
    begin
        SalesSetup.Get();
        CompanyInformaion.Get();
        SalesLinesCount := 0;
        SalesOrderLineStaging.Reset();
        SalesOrderLineStaging.SetRange("Sales Invoice No.", SalesOrderHeaderStaging."Sales Invoice No.");
        if SalesOrderLineStaging.FindSet() then SalesLinesCount := SalesOrderLineStaging.Count();
        PostedSalesHeader.Reset();
        PostedSalesHeader.SetRange("Invoice No. (Cosys)", SalesOrderHeaderStaging."Sales Invoice No.");
        if PostedSalesHeader.FindFirst() then begin
            ErrorText := Text008Lbl;
            FieldName := SalesOrderHeaderStaging."Sales Invoice No.";
            Error('Sales Invoice Already Posted'); //PG_02012025
            exit(false);
        end;
        // CustomerMaster.Reset();
        // CustomerMaster.SetRange("Agent Code", SalesOrderHeaderStaging."Customer No.");
        // if Not CustomerMaster.FindFirst() then begin
        //     ErrorText := Text001Lbl;
        //     FieldName := SalesOrderHeaderStaging."Customer No.";
        //     exit(false);
        // end;
        //GITL_PG_12122024++
        /* 
            
            
               if Not SalesOrderHeaderStaging."Cash Customer" then begin
                  CustomerMappingMaster.Reset();
                  //CustomerMappingMaster.SetRange("Cash Customer", SalesOrderHeaderStaging."Cash Customer");
                  CustomerMappingMaster.SetRange("Cosys Plus Customer Code", SalesOrderHeaderStaging."Customer No.");
                  if Not CustomerMappingMaster.FindFirst() then begin
                      ErrorText := Text009Lbl;
                      FieldName := SalesOrderHeaderStaging."Customer No.";
                      exit(false);
                  end;
              end;

              if Not SalesOrderHeaderStaging."Cash Customer" then begin
                  if Not CustomerMaster.Get(CustomerMappingMaster."BC Customer Code") then begin
                      ErrorText := Text001Lbl;
                      FieldName := SalesOrderHeaderStaging."Customer No.";
                      exit(false);

                  end;
              end else
                  if SalesOrderHeaderStaging."Cash Customer" then begin
                      CustomerMaster.Reset();
                      CustomerMaster.SetRange("Global Dimension 1 Code", SalesOrderHeaderStaging."Cost Center (Station Code)");
                      CustomerMaster.SetRange("Walk-In Customer", true);
                      if not CustomerMaster.FindFirst() then begin
                          ErrorText := Text001Lbl;
                          FieldName := SalesOrderHeaderStaging."Customer No.";
                          exit(false);
                      end;
                  end;
      */
        //GITL_PG_12122024--
        //GITL_PG_12122024++
        if SalesOrderHeaderStaging."Tax Invoice" then begin
            CustomerMappingMaster.Reset();
            CustomerMappingMaster.SetRange(CustomerMappingMaster."Cosys Plus Customer Code", SalesOrderHeaderStaging."Customer No.");
            If not CustomerMappingMaster.FindFirst then begin
                ErrorText := 'Customer Mapping does not exist for the Agent Code kindly create one and try again ';
                FieldName := SalesOrderHeaderStaging."Customer No.";
                Error('Customer Mapping does not exist for the Agent Code kindly create one and try again '); //PG_02012025
                exit(false);
            end
            else begin
                CustomerMaster.Reset();
                If not CustomerMaster.get(CustomerMappingMaster."BC Customer Code") then begin
                    ErrorText := Text001Lbl + '.Create New Customer';
                    Error(Text001Lbl + '.Create New Customer'); //PG_02012025
                end
                else begin
                    If CustomerMaster."Customer Type" = CustomerMaster."Customer Type"::B2B then begin
                        //AP_26122024++
                        if strlen(CustomerMaster."Post Code") <> 5 then error('Post Code %1 defined in the Customer No %2 must have 5 digit', CustomerMaster."Post Code", CustomerMaster."No.");
                        //AP_26122024--
                        CustomerMaster.TestField(CustomerMaster."VAT Registration No.");
                        SalesOrderHeaderStaging."Customer VAT Number" := CustomerMaster."VAT Registration No.";
                        SalesOrderHeaderStaging.Modify(); //GITL_PG_25122024
                    end
                    else begin
                        ErrorText := 'Customer is not B2B customer'; //GITL_PG_25122024
                        Error('Customer is not B2B customer'); //PG_02012025
                    end;
                end;
            end;
        end
        else begin
            CustomerMappingMaster.Reset();
            CustomerMappingMaster.SetRange(CustomerMappingMaster."Cosys Plus Customer Code", SalesOrderHeaderStaging."Customer No.");
            If CustomerMappingMaster.FindFirst then begin
                //ErrorText := Text001Lbl + ' or else No Customer Card Exists. Create New Customer';
                // FieldName := SalesOrderHeaderStaging."Customer No.";
                // exit(false);
                CustomerMaster.Reset();
                If CustomerMaster.get(CustomerMappingMaster."BC Customer Code") then If CustomerMaster."Customer Type" <> CustomerMaster."Customer Type"::B2C then Error('Customer is not a B2C customer, kindly make changes accordingly');
            end
            else begin
                CustomerMaster.Reset();
                CustomerMaster.SetRange("Global Dimension 1 Code", SalesOrderHeaderStaging."Cost Center (Station Code)");
                CustomerMaster.SetRange(CustomerMaster."Customer Type", CustomerMaster."Customer Type"::B2C);
                if not CustomerMaster.FindFirst() then begin
                    ErrorText := Text001Lbl;
                    Error(Text001Lbl + 'or Check if customer is B2C customer');
                    //ErrorText := Text001Lbl + ' or else No Customer Card Exists. Create New Customer';
                    FieldName := SalesOrderHeaderStaging."Customer No.";
                    exit(false);
                end //else begin
                    // CustomerMaster.Reset();
                    // If not CustomerMaster.get(CustomerMappingMaster."BC Customer Code") then begin
                    //ErrorText := 'No Customer Card Exists. Create New Customer';//GITL_PG_25122024
                    // SalesOrderHeaderStaging.TestField("Customer Contact No.");//GITL_PG_25122024
                    // SalesOrderHeaderStaging.TestField("Cost Center (Station Code)");//GITL_PG_25122024
                    // SalesOrderHeaderStaging.TestField("Payment Mode", 'SADAD');//GITL_PG_25122024
                    // SalesOrderHeaderStaging.TestField("SADAD Payment Reference No.");//GITL_PG_25122024
                    //                                                                  //SalesOrderHeaderStaging.Modify();
                    // end
                    // else begin
                    // If CustomerMaster."Customer Type" <> CustomerMaster."Customer Type"::B2C then
                    //     // SalesOrderHeaderStaging."Consignee Name" := CustomerMaster.Name;//GITL_PG_25122024
                    //     // SalesOrderHeaderStaging.TestField("Customer Contact No.");//GITL_PG_25122024
                    //     // SalesOrderHeaderStaging.TestField("Cost Center (Station Code)");//GITL_PG_25122024
                    //     // SalesOrderHeaderStaging.TestField("Payment Mode", 'SADAD');//GITL_PG_25122024
                    //     // SalesOrderHeaderStaging.TestField("SADAD Payment Reference No.");//GITL_PG_25122024
                    //     //SalesOrderHeaderStaging.Modify();
                    // end else
                    //   Error('Customer is B2B customer');
                    //  end;
            end;
        end;
        //GITL_PG_12122024--
        if SalesOrderHeaderStaging."Transaction Date" = 0D then begin
            ErrorText := Text005Lbl;
            Error(Text005Lbl);
            FieldName := SalesOrderHeaderStaging."Sales Invoice No.";
            exit(false);
        end;
        if Not DimensionValues.Get('COSTCENT', SalesOrderHeaderStaging."Cost Center (Station Code)") then begin
            ErrorText := Text006Lbl;
            FieldName := SalesOrderHeaderStaging."Cost Center (Station Code)";
            Error(Text006Lbl);
            exit(false);
        end;
        if Not DimensionValues.Get('DEPARTMENT', SalesOrderHeaderStaging.Department) then begin
            ErrorText := Text007Lbl;
            FieldName := SalesOrderHeaderStaging.Department;
            Error(Text007Lbl);
            exit(false);
        end;
        SalesOrderLineStaging.Reset();
        SalesOrderLineStaging.SetRange(Processed, false);
        SalesOrderLineStaging.SetRange("Sales Invoice No.", SalesOrderHeaderStaging."Sales Invoice No.");
        if SalesOrderLineStaging.FindSet() then begin
            repeat
                if not GLAccount.Get(SalesOrderLineStaging."G/L No.") then begin
                    ErrorText := Text002Lbl;
                    FieldName := SalesOrderLineStaging."G/L No.";
                    Error(Text002Lbl);
                    exit(false);
                end;
                if SalesOrderLineStaging.Amount < 0 then begin
                    ErrorText := Text004Lbl;
                    FieldName := SalesOrderLineStaging."Sales Invoice No.";
                    Error(Text004Lbl);
                    exit(false);
                end;
            until SalesOrderLineStaging.Next() = 0;
        end;
        SalesHeader.Init();
        //SalesHeader."No." := NoSeriesManagement.GetNextNo(SalesSetup."Invoice Nos.", Today, true);
        //SalesHeader."No." := SalesOrderHeaderStaging."Sales Invoice No.";
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader.Insert(true);
        SalesHeader.validate("Sell-to Customer No.", CustomerMaster."No.");
        SalesHeader.validate("Bill-to Customer No.", CustomerMaster."No.");
        SalesHeader.Validate("Invoice No. (Cosys)", SalesOrderHeaderStaging."Sales Invoice No.");
        SalesHeader.validate("Posting Date", SalesOrderHeaderStaging."Transaction Date");
        SalesHeader.validate("Prices Including VAT", true);
        SalesHeader."Salesperson Code" := SalesOrderHeaderStaging."Cashier Code(Cargo Agent Code)";
        SalesHeader."MAWB (Master Airway Bill)" := SalesOrderHeaderStaging."MAWB (Master Airway Bill)";
        // SalesHeader.Validate("VAT Registration No.", CompanyInformaion."VAT Registration No.");
        SalesHeader."Customer VAT No." := SalesOrderHeaderStaging."Customer VAT Number";
        SalesHeader."Payment Reference No." := SalesOrderHeaderStaging."Payment Reference No.";
        SalesHeader."Payment Mode" := SalesOrderHeaderStaging."Payment Mode";
        // SalesHeader."Cash Customer" := SalesOrderHeaderStaging."Cash Customer";//Commented_PG26122024_2024
        if SalesOrderHeaderStaging."Customer Contact No." <> '' then SalesHeader."Customer Contact No." := SalesOrderHeaderStaging."Customer Contact No.";
        if SalesOrderHeaderStaging."Cost Center (Station Code)" <> '' then SalesHeader.ValidateShortcutDimCode(1, SalesOrderHeaderStaging."Cost Center (Station Code)");
        if SalesOrderHeaderStaging.Department <> '' then SalesHeader.ValidateShortcutDimCode(2, SalesOrderHeaderStaging.Department);
        SalesHeader.Validate("Dimension Set ID");
        If SalesOrderHeaderStaging."Payment Mode" = 'SADAD' then //GITL_PG_25102024
            SalesHeader."Payment Reference No." := SalesOrderHeaderStaging."SADAD Payment Reference No."
        else
            SalesHeader."Payment Reference No." := SalesOrderHeaderStaging."Payment Reference No.";
        //GITL_PG_09122024++
        SalesHeader."Total Pieces" := SalesOrderHeaderStaging."Total Pieces";
        SalesHeader."Agent Name" := SalesOrderHeaderStaging."Agent Name";
        SalesHeader."Consignee Name" := SalesOrderHeaderStaging."Consignee Name";
        SalesHeader."Delivered Pieces" := SalesOrderHeaderStaging."Delivered Pieces";
        SalesHeader."Customs Doc Ref Number" := SalesOrderHeaderStaging."Customs Doc Ref Number";
        //GITL_PG_09122024--
        SalesHeader.Invoice := TRUE; //Added by PG_22112024
        // SalesHeader."Tax Invoice" := SalesOrderHeaderStaging."Tax Invoice";//GITL_PG_25122024
        SalesHeader.Modify(true);
        // SalesOrderHeaderStaging."Process Date time" := CurrentDateTime;//Commented by GITL_PG_26122024
        // SalesOrderHeaderStaging."Creation Date time" := CurrentDateTime;//Commented by GITL_PG_26122024
        //SaleInvStageList.Update();//PG_07112024
        SalesOrderHeaderStaging."Retry Count" += 1;
        //SalesOrderHeaderStaging.Processed := true;//Commenetd by GITLPG_22112024
        SalesOrderHeaderStaging.Modify();
        //SaleInvStageList.Update();//PG_07112024
        LineNo := 10000;
        SalesOrderLineStaging.Reset();
        SalesOrderLineStaging.SetRange(Processed, false);
        SalesOrderLineStaging.SetRange("Sales Invoice No.", SalesOrderHeaderStaging."Sales Invoice No.");
        SalesOrderLineStaging.SetRange("Cost Center (Station Code)", SalesOrderHeaderStaging."Cost Center (Station Code)");
        if SalesOrderLineStaging.FindSet() then begin
            repeat
                tblSalesLine.init();
                tblSalesLine."Document Type" := tblSalesLine."Document Type"::Invoice;
                tblSalesLine."Document No." := SalesHeader."No.";
                tblSalesLine.Type := tblSalesLine.Type::"G/L Account";
                tblSalesLine.Validate(tblSalesLine."No.", SalesOrderLineStaging."G/L No.");
                tblSalesLine.Validate("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
                tblSalesLine.Validate("Bill-to Customer No.", SalesHeader."Bill-to Customer No.");
                tblSalesLine."Line No." := LineNo;
                tblSalesLine.Validate(Quantity, 1);
                tblSalesLine.Validate("Unit Price", SalesOrderLineStaging.Amount);
                tblSalesLine.Validate("Gen. Prod. Posting Group", 'SERVICES');
                tblSalesLine.Validate("Shortcut Dimension 1 Code", SalesHeader."Shortcut Dimension 1 Code");
                tblSalesLine.Validate("Shortcut Dimension 2 Code", SalesOrderHeaderStaging.Department);
                tblSalesLine."Weight (Pcs/Gross WT)" := SalesOrderLineStaging."Weight (Pcs/Gross WT)";
                tblSalesLine.Insert(true);
                SalesOrderLineStaging."Process Date time" := CurrentDateTime; //Commented by PG_26122024
                SalesOrderLineStaging."Creation Date time" := CurrentDateTime; //Commented by PG_26122024
                SalesOrderLineStaging.Processed := true; //Commented by PG_26122024
                SalesOrderLineStaging."Retry Count" += 1;
                SalesOrderLineStaging.Modify();
                LineNo += 10000;
            until SalesOrderLineStaging.Next() = 0;
        end;
        SalesHeader.Invoice := TRUE;
        //SalesHeader.Modify();
        SalesPost.RUN(SalesHeader);
        //SalesPosting.RUN(SalesHeader);
        //GITL_PG_26122024++
        RecPostedSalesInvoice.Reset();
        RecPostedSalesInvoice.SetRange(RecPostedSalesInvoice."Invoice No. (Cosys)", SalesOrderLineStaging."Sales Invoice No.");
        If RecPostedSalesInvoice.FindFirst() then begin
            SalesOrderHeaderStaging.Processed := true;
            SalesOrderHeaderStaging."Process Date time" := CurrentDateTime;
            SalesOrderHeaderStaging."Creation Date time" := CurrentDateTime;
            // SalesOrderLineStaging."Process Date time" := CurrentDateTime;
            // SalesOrderLineStaging."Creation Date time" := CurrentDateTime;
            // SalesOrderLineStaging.Processed := true;
            SalesOrderHeaderStaging.Modify();
            // SalesOrderLineStaging.Modify();
        end;
        //GITL_PG_26122024--
        // SalesOrderHeaderStaging.Processed := true;//Added by PG_22112024
        // SalesOrderHeaderStaging.Modify();//Added by PG_22112024
        exit(true);
        //  RecSalesHead := SalesHeader;
        // If not MyTryMethod() then
        //     message('Everything went well', GetLastErrorText())
        // else
        //     message('Something went wrong :', MyErrorInfo.Message, GetLastErrorText())
    end;

    var
        myInt: Integer;
        Text001Lbl: Label 'Customer master is not available for the agent code';
        Text002Lbl: Label 'GL Account is not available for the charge code';
        Text003Lbl: Label 'Department is not mapped with department dimension';
        Text004Lbl: Label 'Amount is null is this invoice';
        Text005Lbl: Label 'Transaction date is blank is this invoice';
        Text006Lbl: Label 'Cost Center dimension value is not available';
        Text007Lbl: Label 'Department dimension value is not available';
        Text008Lbl: Label 'Sales invoice already posted.';
        Text009Lbl: Label 'Customer master mapping is not available for this customer code';
        FieldValue: Code[30];
        SaleInvStageList: Page "Sales Invoice Staging List"; //PG_07112024
        Value: Boolean;
        RecSalesHead: Record "Sales Header";
        SalesPosting: Codeunit "Sales-Post";
        MyErrorInfo: ErrorInfo;
        RecPostedSalesInvoice: Record "Sales Invoice Header";
    //testReport: Report PostErrorCaptureReport;
    //PG+++
    // [TryFunction]
    // procedure MyTryMethod()
    // var
    // // RecSalesHeader: Record "Sales Header";
    // begin
    //     // RecSalesHeader.SetRange("No.", RecSalesHead."No.");
    //     Report.RunModal(REPORT::PostErrorCaptureReport, false, false, RecSalesHead);
    //     //error('An error occurred during the operation');
    // end;
    //PG---
}
