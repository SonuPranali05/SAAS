codeunit 99907 Generateeinvoicebatchsubjob
{
    Permissions = TableData 112=rimd,
        TableData 114=rimd,
        TableData 5992=rimd,
        TableData 5994=rimd,
        TableData 1235=rimd;

    trigger OnRun()
    begin
        GENERATE_EINVOICE();
    //to be used very carfully,before 25th Dec 2024, Invoice should not get integrated.
    end;
    local procedure GENERATE_EINVOICE()
    var
        SalesInvHdrNo: CODE[20];
        ZATCAeInvMgmt: Codeunit "ZATCA eInv Mgmt";
        DocType: Enum GlobalDocTypeCT;
        ZatcaeInvLogEntry: record "ZATCA eInvoice Log Entry";
        postedsalesinvoice: record "Sales Invoice Header";
        temppostedsalesinvoice: record "Sales Invoice Header" temporary;
        postedsalescreditmemo: record "Sales Cr.Memo Header";
        SalesCrMemoHdrNo: CODE[20];
        zatcasetup: Record "ZATCA e-Invoice Setup";
        LastEntryNo: Integer;
    begin
        zatcasetup.Get();
        if zatcasetup."ZATCA Enabled" = false then exit;
        postedsalesinvoice.reset;
        postedsalesinvoice.setrange("ZATCA Processed", false);
        postedsalesinvoice.setrange(EInvoicetobeGenerated, true);
        if postedsalesinvoice.FindSet()then begin
            repeat temppostedsalesinvoice.init;
                temppostedsalesinvoice."No.":=postedsalesinvoice."No.";
                temppostedsalesinvoice."Location Code":=postedsalesinvoice."Location Code";
                temppostedsalesinvoice."Invoice Type":=postedsalesinvoice."Invoice Type";
                temppostedsalesinvoice.Insert();
            until postedsalesinvoice.Next() = 0;
        end;
        temppostedsalesinvoice.reset;
        IF temppostedsalesinvoice.FindSet()THEN BEGIN
            repeat SalesInvHdrNo:=temppostedsalesinvoice."No.";
                IF SalesInvHdrNo <> '' THEN BEGIN
                    ZATCAeInvMgmt.SetDocument(DocType::Invoice, SalesInvHdrNo, temppostedsalesinvoice."Location Code", temppostedsalesinvoice."Invoice Type");
                    if not ZATCAeInvMgmt.RUN()then begin
                        ZatcaeInvLogEntry.reset;
                        ZatcaeInvLogEntry.INIT();
                        ZatcaeInvLogEntry."Entry No.":=ZatcaeInvLogEntry.GetLastEntry() + 1;
                        LastEntryNo:=ZatcaeInvLogEntry."Entry No.";
                        ZatcaeInvLogEntry."Document Type":=ZatcaeInvLogEntry."Document Type"::Invoice;
                        ZatcaeInvLogEntry."Document No.":=SalesInvHdrNo;
                        IF temppostedsalesinvoice."Invoice Type" = temppostedsalesinvoice."Invoice Type"::B2B THEN ZatcaeInvLogEntry."Transaction Type":=ZatcaeInvLogEntry."Transaction Type"::B2B;
                        IF temppostedsalesinvoice."Invoice Type" = temppostedsalesinvoice."Invoice Type"::B2C THEN ZatcaeInvLogEntry."Transaction Type":=ZatcaeInvLogEntry."Transaction Type"::B2C;
                        IF temppostedsalesinvoice."Invoice Type" = temppostedsalesinvoice."Invoice Type"::" " THEN ZatcaeInvLogEntry."Transaction Type":=ZatcaeInvLogEntry."Transaction Type"::" ";
                        ZatcaeInvLogEntry."Response Text1":=CopyStr(GetLastErrorText(), 1, 254);
                        ZatcaeInvLogEntry."Response Text2":=CopyStr(GetLastErrorText(), 254, 240);
                        ZatcaeInvLogEntry."Log Date":=WORKDATE();
                        ZatcaeInvLogEntry."Log Time":=TIME;
                        if ZatcaeInvLogEntry.INSERT then;
                    end;
                END;
            UNTIL temppostedsalesinvoice.Next() = 0;
        END;
        postedsalescreditmemo.reset;
        postedsalescreditmemo.setrange("ZATCA Processed", false);
        postedsalescreditmemo.setrange(EInvoicetobeGenerated, true);
        if postedsalescreditmemo.FindSet()then begin
            repeat IF SalesCrMemoHdrNo <> '' THEN BEGIN
                    ZATCAeInvMgmt.SetDocument(DocType::"Credit Memo", SalesCrMemoHdrNo, postedsalescreditmemo."Location Code", postedsalescreditmemo."Invoice Type");
                    if not ZATCAeInvMgmt.RUN()then begin
                        ZatcaeInvLogEntry.reset;
                        ZatcaeInvLogEntry.INIT();
                        ZatcaeInvLogEntry."Entry No.":=ZatcaeInvLogEntry.GetLastEntry() + 1;
                        LastEntryNo:=ZatcaeInvLogEntry."Entry No.";
                        ZatcaeInvLogEntry."Document Type":=ZatcaeInvLogEntry."Document Type"::"Credit Memo";
                        ZatcaeInvLogEntry."Document No.":=SalesCrMemoHdrNo;
                        IF postedsalescreditmemo."Invoice Type" = postedsalescreditmemo."Invoice Type"::B2B THEN ZatcaeInvLogEntry."Transaction Type":=ZatcaeInvLogEntry."Transaction Type"::B2B;
                        IF postedsalescreditmemo."Invoice Type" = postedsalescreditmemo."Invoice Type"::B2C THEN ZatcaeInvLogEntry."Transaction Type":=ZatcaeInvLogEntry."Transaction Type"::B2C;
                        IF postedsalescreditmemo."Invoice Type" = postedsalescreditmemo."Invoice Type"::" " THEN ZatcaeInvLogEntry."Transaction Type":=ZatcaeInvLogEntry."Transaction Type"::" ";
                        ZatcaeInvLogEntry."Response Text1":=CopyStr(GetLastErrorText(), 1, 254);
                        ZatcaeInvLogEntry."Response Text2":=CopyStr(GetLastErrorText(), 254, 240);
                        ZatcaeInvLogEntry."Log Date":=WORKDATE();
                        ZatcaeInvLogEntry."Log Time":=TIME;
                        if ZatcaeInvLogEntry.INSERT then;
                    end;
                END;
            until postedsalescreditmemo.Next() = 0;
        end;
    end;
    var myInt: Integer;
}
