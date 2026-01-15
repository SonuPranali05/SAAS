codeunit 50003 "Codeunit Sybscriber"
//GITL_PG_230424 = Added Event to handle Purchase Order Document No issue with the Attached Document
{
    //permissions = tabledata "Sales Invoice Header" = rimd;
    trigger OnRun()
    begin
    end;
    // [EventSubscriber(ObjectType::Codeunit, codeunit::"Gen. Jnl.-Post Line", 'OnBeforeStartPosting', '', false, false)]
    // local procedure OnBeforeStartPosting(var GenJournalLine: Record "Gen. Journal Line")
    // var
    //     RecCustomer: Record Customer;
    //     SalesHeader: Record "Sales Header";
    // begin
    //     if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Customer then begin
    //         //RecCustomer.get(GenJournalLine."Account No.");
    //         SalesHeader.Get(SalesHeader."Document Type"::Invoice, GenJournalLine."Document No.");
    //         if SalesHeader."Cash Customer" then
    //             GenJournalLine.TestField("Customer Contact No.");
    //     end;
    // end;
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnSendToPostingOnAfterPost', '', false, false)]
    local procedure OnSendToPostingOnAfterPost(SalesHeader: Record "Sales Header")
    begin
    // if SalesHeader."Cash Customer" then
    //     SalesHeader.TestField("Customer Contact No.");//Commented_PG26122024_2024 //Commenetd by GITL_PG_25102024
    //     If SalesHeader."Customer Contact No." = '' then
    //         Error('Customer Contact No cannot be blank, Kindly update the Customer Contact No.');
    // If SalesHeader."Payment Mode" = 'SADAD' then
    //     If SalesHeader."SADAD Payment Referance No." = '' then
    //         Error('SADAD Payment No. cannot be blank, Kindly update the Customer Contact No.');
    end;
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnAfterCopyGenJnlLineFromSalesHeader, '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromSalesHeader(SalesHeader: Record "Sales Header"; var GenJournalLine: Record "Gen. Journal Line");
    begin
        GenJournalLine."Customer Contact No.":=SalesHeader."Customer Contact No.";
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInitCustLedgEntry, '', false, false)]
    local procedure OnAfterInitCustLedgEntry(var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; var GLRegister: Record "G/L Register");
    begin
        CustLedgerEntry."Customer Contact No.":=GenJournalLine."Customer Contact No.";
    end;
    //GITL_PG_23122024++
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnInsertPostedHeadersOnAfterInsertInvoiceHeader, '', false, false)]
    // local procedure OnRunInsertPostedHeadersOnAfterInsertInvoiceHeader(var SalesHeader: Record "Sales Header"; var SalesInvoiceHeader: Record "Sales Invoice Header")
    // begin
    //     SalesInvoiceHeader.Pieces := SalesHeader.Pieces;
    //     SalesInvoiceHeader."Agent Name" := SalesHeader."Agent Name";
    //     SalesInvoiceHeader."Consignee Name" := SalesInvoiceHeader."Consignee Name";
    //     SalesInvoiceHeader.Modify();
    // end;
    //GITL_PG_23122024--
    //GITL_PG_230424_(Added Event to handle Purchase Order Document No issue with the Attached Document) 
    //GITL_PG_230424 ++
    [EventSubscriber(ObjectType::Table, Database::"Report Selections", 'OnBeforeSaveDocumentAttachmentFromRecRef', '', false, false)]
    local procedure OnRunOnBeforeSaveDocumentAttachmentFromRecRef(RecRef: RecordRef; var TempAttachReportSelections: Record "Report Selections"; DocumentNo: Code[20]; AccountNo: Code[20]; var TempBlob: Codeunit "Temp Blob"; var IsHandled: Boolean; var NumberOfReportsAttached: Integer)
    begin
        IsHandled:=True;
        DocumentAttachment.InitfieldsFromRecRef(RecRef);
        DocumentAttachment."Document Flow Sales":=RecRef.Number() = Database::"Sales Header";
        DocumentAttachment."Document Flow Purchase":=RecRef.Number() = Database::"Purchase Header";
        DocumentLanguageCode:=ReportDistributionMgt.GetDocumentLanguageCode(RecRef);
        ReportCaption:=ReportDistributionMgt.GetReportCaption(TempAttachReportSelections."Report ID", DocumentLanguageCode);
        // FileName :=
        //     DocumentAttachment.FindUniqueFileName(
        //         StrSubstNo('%1 %2 %3', TempAttachReportSelections."Report ID", ReportCaption, DocumentNo), 'pdf');
        DocumentNo:=DelChr(DocumentNo, '=', '/');
        FileName:=DocumentAttachment.FindUniqueFileName(DocumentNo, 'pdf');
        DocumentAttachment.SaveAttachment(RecRef, FileName, TempBlob);
        NumberOfReportsAttached+=1;
    //GITL_PG_230424--
    end;
    //GITL VC ADD START
    // [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnSendToPostingOnAfterPost', '', false, false)]
    //     local procedure OnSendToPostingOnAfterPost_Test(SalesHeader: Record "Sales Header")
    //     var
    //     co: Codeunit 50001;
    //     begin
    //         Message(co.GetQRCode('ABC'));
    //     end;
    //GITL VC ADD STOP
    // [EventSubscriber(ObjectType::Codeunit, codeunit::"Sales-Post", 'OnBeforeInsertInvoiceHeader', '', false, false)]
    // local procedure OnRunBeforeInsertInvoiceHeader(SalesHeader: Record "Sales Header"; var SalesInvHeader: Record "Sales Invoice Header"; var IsHandled: Boolean)
    // begin
    //     If SalesHeader."Payment Mode" = 'SADAD' then
    //         SalesInvHeader."Payment Reference No." := SalesHeader."SADAD Payment Referance No."
    //     else
    //         SalesInvHeader."Payment Reference No." := SalesHeader."Payment Reference No.";/
    //SalesInvHeader.Insert();
    // end;
    var DocumentAttachment: Record "Document Attachment"; //GITL_PG_230424
    DocumentLanguageCode: Code[10]; //GITL_PG_230424
    ReportDistributionMgt: Codeunit "Report Distribution Management"; //GITL_PG_230424
    ReportCaption: Text[250]; //GITL_PG_230424
    FileName: Text[250]; //GITL_PG_230424
}
