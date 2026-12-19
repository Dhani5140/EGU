table 50106 "RFQ Line"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Modul MR/PR/RFQ/Vendor Selection dinonaktifkan di EGU. Tabel dipertahankan hanya untuk data & integrasi.';
    ObsoleteTag = '1.0.0.60';
    Caption = ' RFQ Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "RFQ No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Type"; Enum "RFQ Line Type")
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        field(4; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            TableRelation = if ("Type" = const("Item")) Item
            else
            if ("Type" = const("G/L Account")) "G/L Account"
            else
            if ("Type" = const("Charge (Item)")) "Item Charge";

        }
        field(5; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(6; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(7; "Original Qty PR"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(8; "Outstanding Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Unit of Measure"; Text[50])
        {
            Caption = 'Unit of Measure';
            DataClassification = ToBeClassified;
            TableRelation = if ("Type" = const("Item")) "Item Unit of Measure".Code where("Item No." = field("No."))
            else
            if ("Type" = const("G/L Account")) "Unit of Measure".Code
            else
            if ("Type" = const("Charge (Item)")) "Unit of Measure".Code;
        }
        field(10; "Vendor No."; code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(11; "Unit Price"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(12; "Line Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(13; "Total Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Created By"; code[150])
        {
            Caption = 'Created By';
            DataClassification = ToBeClassified;
        }
        field(15; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = ToBeClassified;
        }
        field(16; "Last Modified By"; code[250])
        {
            Caption = 'Last Modified By';
            DataClassification = ToBeClassified;
        }
        field(17; "Last Modified Date"; DateTime)
        {
            Caption = 'Last Modified Date';
            DataClassification = ToBeClassified;
        }
        field(18; "Location Code"; code[50])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
        }
        field(19; "Purchase Req. No."; code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Purchase Req. Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Material Req. No."; code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Material Req. Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(23; Status; Enum "PR Module Status")
        {
            Caption = 'Status';
            FieldClass = FlowField;
            CalcFormula = lookup("RFQ Header".Status WHERE("RFQ No." = field("RFQ No.")));
        }
        field(24; "Qty to PO"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(25; "Total Qty On PO"; Decimal)
        {
            Caption = 'Total Qty On PO';
            FieldClass = FlowField;
            CalcFormula = SUM("Purchase Line".Quantity where("RFQ No." = FIELD("RFQ No."), "RFQ Line No." = FIELD("Line No."), "PR Type" = const(Material), "Auto Insert from Line No" = const(0)));
        }
        field(26; "Shortcut Dimension 1 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1), Blocked = CONST(FALSE));
            CaptionClass = '1,2,1';
        }
        field(27; "Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2), Blocked = CONST(FALSE));
            CaptionClass = '1,2,2';
        }
        field(28; "Shortcut Dimension 3 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3), Blocked = CONST(FALSE));
            CaptionClass = '1,2,3';
        }
        field(29; "Shortcut Dimension 4 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4), Blocked = CONST(FALSE));
            CaptionClass = '1,2,4';
        }
        field(30; "Shortcut Dimension 5 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5), Blocked = CONST(FALSE));
            CaptionClass = '1,2,5';
        }
        field(31; "Shortcut Dimension 6 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(6), Blocked = CONST(FALSE));
            CaptionClass = '1,2,6';
        }
        field(32; "Shortcut Dimension 7 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(7), Blocked = CONST(FALSE));
            CaptionClass = '1,2,7';
        }
        field(33; "Shortcut Dimension 8 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(8), Blocked = CONST(FALSE));
            CaptionClass = '1,2,8';
        }
        field(34; "Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Part No."; code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Group Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(37; "Entry No. RFQ Line"; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = TRUE;
        }
        field(38; "Count RFQ Line Details"; Integer)
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = COUNT("RFQ Line Details" WHERE("RFQ No." = field("RFQ No."), "No." = field("No.")));
        }
        field(39; "Parent Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(40; "from PR"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(41; "Total Qty on Posted Order"; Decimal)
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = SUM("Purch. Inv. Line".Quantity where("RFQ No." = FIELD("RFQ No."), "RFQ Line No." = FIELD("Line No."), "PR Type" = const(Material), "Auto Insert from Line No" = const(0)));
        }
        field(42; "Entry No. RFQ Vendor"; Integer)
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = lookup("RFQ Line Details"."Entry No. RFQ Vendor" WHERE("RFQ No." = field("RFQ No."), "No." = field("No."), "Entry No." = field("Winner RFQ Line Details")));
        }
        field(43; "Total Amount on PO"; Decimal)
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = SUM("Purchase Line"."Line Amount" where("RFQ No." = FIELD("RFQ No."), "RFQ Line No." = FIELD("Line No."), "PR Type" = const(Material), "Auto Insert from Line No" = const(0)));
        }
        field(44; "Total Amount on Posted Order"; Decimal)
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = SUM("Purch. Inv. Line"."Line Amount" where("RFQ No." = FIELD("RFQ No."), "RFQ Line No." = FIELD("Line No."), "PR Type" = const(Material), "Auto Insert from Line No" = const(0)));
        }
        field(45; "PPH 22"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(46; "PBBKB"; Boolean)
        {
            DataClassification = ToBeClassified;

}
        field(47; "PBBKB Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(48; "MR Usage Category"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "MR Usage Category".Code;
        }
        field(49; "Unit Group"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Unit Group Dimension";
        }
        field(50; "Winner RFQ Line Details"; Integer)
        {
            DataClassification = ToBeClassified;
            TableRelation = "RFQ Line Details"."Entry No." where("RFQ No." = field("RFQ No."), "No." = field("No."));

        }
        field(51; "Subtotal Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(53; "Discount %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;

        }
        field(54; "Discount Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(55; "VAT Prod. Posting Group"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "VAT Product Posting Group";

        }
        field(56; "VAT Bus. Posting Group"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "VAT Business Posting Group";

        }
        field(57; "VAT %"; Decimal)
        {
            FieldClass = FlowField;
            Editable = FALSE;
            CalcFormula = Lookup("VAT Posting Setup"."VAT %" where("VAT Prod. Posting Group" = field("VAT Prod. Posting Group"), "VAT Bus. Posting Group" = field("VAT Bus. Posting Group")));
        }
        field(58; "VAT Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }

field(62; "WHT Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(63; "Vendor Name"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(64; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Category";
            Editable = false; // ditarik otomatis dari Master Item
        }
        field(65; "Request Date"; Date)
        {
            Caption = 'Request Date';
            DataClassification = ToBeClassified;
        }
        field(66; "Promised Receipt Date"; Date)
        {
            Caption = 'Promised Receipt Date';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "RFQ No.", "Line No.")
        {
            Clustered = true;
        }
    }

}
