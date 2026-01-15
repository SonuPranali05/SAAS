codeunit 99905 "CU Event"
{
    Permissions = TableData 112 = rimd,
        TableData 114 = rimd,
        TableData 5992 = rimd,
        TableData 5994 = rimd,
        TableData 1235 = rimd;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterPostSalesDoc', '', true, true)]
    local procedure AfterPostSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit 12; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    var
        ZATCAeInvMgmt: Codeunit "ZATCA eInv Mgmt";
        DocType: Enum GlobalDocTypeCT;
        LastEntryNo: Integer;
        test: codeunit 80;
        zatcasetup: record "ZATCA e-Invoice Setup";
        ZatcaeInvLogEntry: record "ZATCA eInvoice Log Entry";
        postedsalesinvoice: record "Sales Invoice Header";
        postedsalescrmemo: record "Sales Cr.Memo Header";
    begin
        zatcasetup.Get();
        if zatcasetup."ZATCA Enabled" = true then begin
            postedsalesinvoice.reset;
            postedsalesinvoice.setrange("No.", SalesInvHdrNo);
            postedsalesinvoice.FindFirst();
            postedsalesinvoice.EInvoicetobeGenerated := true;
            postedsalesinvoice.modify;
            IF SalesCrMemoHdrNo <> '' THEN BEGIN
                postedsalescrmemo.reset;
                postedsalescrmemo.setrange("No.", SalesCrMemoHdrNo);
                postedsalescrmemo.FindFirst();
                postedsalescrmemo.EInvoicetobeGenerated := true;
                postedsalescrmemo.modify;
            END;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesCrMemoHeaderInsert', '', false, false)]
    local procedure OnBeforeSalesCrMemoHeaderInsert(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; var IsHandled: Boolean; var SalesInvHeader: Record "Sales Invoice Header")
    begin
        SalesCrMemoHeader."Posted Time" := TIME;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ReportManagement, 'OnAfterSubstituteReport', '', true, true)]
    local procedure MyProcedureOnAfterSubstituteReport(ReportId: Integer; var NewReportID: Integer)
    begin
        // If ReportId = Report::"Sales Invoice" then
        //     NewReportID := Report::"Sales Invoice_GITL";
        // If ReportId = Report::"Standard Sales - Credit Memo" then
        //     NewReportID := Report::"Sales Credit Memo GTIL";//Commented_22012025
    end;
}
