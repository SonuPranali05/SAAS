table 65021 "IS Purchase Doc. Staging BETT"
{
    Caption = 'IS Purchase Document Staging';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
            AutoIncrement = true;
        }
        field(11; "Document Type";Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
        }
        field(12; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(13; "Posted Document No."; Code[20])
        {
            Caption = 'Posted Document No."';
        }
        field(14; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(15; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Customer;
        }
        field(22; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(23; "Purchaser Group"; Code[20])
        {
            Caption = 'Purchaser Group';
        }
        field(24; "Vendor Invoice No."; Code[20])
        {
            Caption = 'Vendor Invoice No."';
            Description = 'Vendor Invoice No."';
        }
        field(25; Location; Code[10])
        {
            Caption = 'Location';
            Description = 'Location';
        }
        field(26; Incoterms; Code[10])
        {
            Caption = 'Incoterms';
        }
        field(27; "Shortcut Dimension 1 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code';
            Description = 'Shortcut Dimension 1 Code';
        }
        field(28; "Shortcut Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Shortcut Dimension 2 Code';
        }
        field(29; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Description = 'Dimension Set ID';
        }
        // start of line data
        field(30; Type;Enum "Purchase Document Type")
        {
            Caption = 'Type';
        }
        field(31; "Pay-To Vendor No."; Code[20])
        {
            Caption = 'Pay-To Vendor No.';
            Description = 'Pay-To Vendor No.';
        }
        field(50; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(51; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(52; "Direct Unit Cost"; Decimal)
        {
            // AutoFormatExpression = GetCurrencyCode();
            // AutoFormatType = 2;
            // CaptionClass = GetCaptionClass(FieldNo("Unit Price"));
            Caption = 'Direct Unit Cost';
        }
        field(53; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0: 5;
        }
        field(54; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
        }
        field(55; "Procurement Pro. Category No."; Code[20])
        {
            Caption = 'Procurement Pro. Category No.';
        }
        field(56; "Ordered Qty"; Decimal)
        {
            Caption = 'Ordered Qty';
            DecimalPlaces = 0: 5;
        }
        field(57; "Orderer No."; Code[20])
        {
            Caption = 'Orderer No.';
        }
        field(58; "Order Line No."; Integer)
        {
            Caption = 'Order Line No.';
        }
        field(100; "Exported"; Boolean)
        {
            Caption = 'Exported';
        }
        field(101; "File Name"; Text[250])
        {
            Caption = 'File/Blob Name';
        }
        field(102; "Sent DateTime"; DateTime)
        {
            Caption = 'Last Sent Date-Time';
            DataClassification = CustomerContent;
        }
        field(103; "Error Code"; text[50])
        {
            Caption = 'Error Code';
        }
        field(104; "Processed"; Boolean)
        {
            Caption = 'Processed';
        }
        field(105; "Error Message"; Text[1000])
        {
            Caption = 'Error Message';
        }
        //Commented_22012025
        // field(106; Status; Enum "PO Integration Status BETT")
        // {
        //     Caption = 'Status';
        // }
        field(107; "Message ID"; text[200])
        {
            Caption = 'Message ID';
        }
        field(108; "No. of Lines"; Integer)
        {
            Caption = 'No. of Lines';
        }
        field(109; "Retry Count"; Integer)
        {
            Caption = 'Retry Count';
        }
    }
    keys
    {
        key(Key1; EntryNo)
        {
            Clustered = true;
        }
        key(Key2; "Document Type", "No.", "Line No.")
        {
        }
    }
}
