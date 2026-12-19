table 50108 "RFQ Line Details"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Modul MR/PR/RFQ/Vendor Selection dinonaktifkan di EGU. Tabel dipertahankan hanya untuk data & integrasi.';
    ObsoleteTag = '1.0.0.60';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = TRUE;
        }
        field(2; "RFQ No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "RFQ Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Vendor No."; code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Vendor Name"; Text[150])
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = Lookup("RFQ Vendor List"."Vendor Name" where("RFQ No." = field("RFQ No."), "Entry No. RFQ Vendor" = field("Entry No. RFQ Vendor")));
        }
        field(6; "Type"; Enum "RFQ Line Type")
        {
            DataClassification = ToBeClassified;
        }
        field(7; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = if ("Type" = const(Item)) Item
            else
            if ("Type" = const("G/L Account")) "G/L Account"
            else
            if ("Type" = const("Charge (Item)")) "Item Charge";

        }
        field(8; "Description"; Text[250])
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = Lookup("RFQ Line"."Description" where("RFQ No." = field("RFQ No."), "Type" = field("Type"), "No." = field("No.")));
        }
        field(9; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            AutoFormatType = 0;
            AutoFormatExpression = '';

        }
        field(10; "Unit of Measure"; Text[50])
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = Lookup("RFQ Line"."Unit of Measure" where("RFQ No." = field("RFQ No."), "Entry No. RFQ Line" = field("Entry No. RFQ Line")));
        }
        field(11; "Unit Price"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(12; "Subtotal Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(13; "Discount %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;

        }
        field(14; "Discount Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(15; "VAT Prod. Posting Group"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "VAT Product Posting Group";

        }
        field(16; "VAT Bus. Posting Group"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "VAT Business Posting Group";

        }
        field(17; "VAT %"; Decimal)
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = Lookup("VAT Posting Setup"."VAT %" where("VAT Prod. Posting Group" = field("VAT Prod. Posting Group"), "VAT Bus. Posting Group" = field("VAT Bus. Posting Group")));
        }
        field(18; "VAT Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }

field(22; "WHT Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(23; "Line Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(24; "Total Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Purchase Req. No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Purchase Req. Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Material Req. No."; code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Material Req. Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Check Win"; Boolean)
        {
            DataClassification = ToBeClassified;

        }
        field(30; "Status RFQ Details"; Enum "RFQ Line Details Status")
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Entry No. RFQ Line"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Entry No. RFQ Vendor"; Integer)
        {
            DataClassification = ToBeClassified;
            TableRelation = "RFQ Vendor List"."Entry No. RFQ Vendor" where("RFQ No." = field("RFQ No."));

        }
        field(33; "Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(34; "PPH 22"; Boolean)
        {
            DataClassification = ToBeClassified;

}
        field(38; "Payment Terms"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Payment Terms";
        }

        field(36; "PBBKB Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(37; "Status RFQ"; Enum "PR Module Status")
        {
            FieldClass = FlowField;
            CalcFormula = lookup("RFQ Header".Status WHERE("RFQ No." = field("RFQ No.")));
        }
        field(39; "Delivery Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(40; shipmentMet; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Shipment Method";

        }
        field(41; "Shipment Method Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(42; "Payment Terms Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Expected Receipt Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Expected Receipt Date';
        }

    }
    keys
    {
        key(PK; "Entry No.", "RFQ No.", "RFQ Line No.", "Vendor No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Vendor No.", "Vendor Name", "Unit Price", "Discount %", "Total Amount")
        {
        }
    }

}
