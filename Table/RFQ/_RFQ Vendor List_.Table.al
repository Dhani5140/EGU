table 50107 "RFQ Vendor List"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Modul MR/PR/RFQ/Vendor Selection dinonaktifkan di EGU. Tabel dipertahankan hanya untuk data & integrasi.';
    ObsoleteTag = '1.0.0.60';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No. RFQ Vendor"; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = TRUE;
        }
        field(2; "RFQ No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No." where(Blocked = const(" "));

        }
        field(4; "Vendor Name"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Total Quote Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = Sum("RFQ Line"."Total Amount" where("RFQ No." = Field("RFQ No."), "Vendor No." = field("Vendor No.")));
        }
        field(7; "Status RFQ"; Enum "PR Module Status")
        {
            FieldClass = FlowField;
            CalcFormula = lookup("RFQ Header".Status WHERE("RFQ No." = field("RFQ No.")));
        }
        field(8; "Payment Terms Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Payment Terms";

        }
        field(9; "Payment Terms Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Ship-to Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Customer";

        }
        field(11; "Ship-to Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Shipping Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Shipment Method Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Shipment Method";

        }
        field(14; "Shipment Method Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Check Win"; Boolean)
        {
            DataClassification = ToBeClassified;

        }
        field(16; Status; Enum "PR Module Status")
        {
            Caption = 'Status';
            FieldClass = FlowField;
            CalcFormula = lookup("RFQ Header".Status WHERE("RFQ No." = field("RFQ No.")));
        }
        field(17; email; Text[80])
        {
            Caption = 'Email';
            DataClassification = ToBeClassified;

        }
        field(18; "Expected Receipt Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Expected Receipt Date';
        }
    }
    keys
    {
        key(PK; "RFQ No.", "Entry No. RFQ Vendor")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Vendor No.", "Vendor Name")
        {
        }
    }

}
