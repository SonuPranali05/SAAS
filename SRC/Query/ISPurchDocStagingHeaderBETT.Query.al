query 65000 ISPurchDocStagingHeaderBETT
{
    Caption = 'Get Purchase Doc Staging Header';
    QueryType = Normal;
    ReadState = ReadShared;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(IS_Purchase_Doc__Staging_BETT;
        "IS Purchase Doc. Staging BETT")
        {
            DataItemTableFilter = Exported = filter(false);

            filter(Filter_Posted_Document_No_;
            "Posted Document No.")
            {

            }
            filter(Filter_Location;
            Location)
            {
            }
            column(Document_Type;
            "Document Type")
            {
            }
            column(Document_No_;
            "No.")
            {
            }
            column(PostingDate;
            "Posting Date")
            {
            }
            column(PostedDocNo;
            "Posted Document No.")
            {
            }
            column(VendorNo;
            "Vendor No.")
            {
            }
            column(VendorInvoiceNo;
            "Vendor Invoice No.")
            {
            }
            column(PayToVendorNo;
            "Pay-To Vendor No.")
            {
            }
            column(Quantity;
            Quantity)
            {
                Method = Sum;

            }
            column(Line_Count)
            {
                Method = Count;
            }

        }
    }
}
