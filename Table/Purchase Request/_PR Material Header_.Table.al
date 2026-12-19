table 50103 "PR Material Header"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Modul MR/PR/RFQ/Vendor Selection dinonaktifkan di EGU. Tabel dipertahankan hanya untuk data & integrasi.';
    ObsoleteTag = '1.0.0.60';
    Caption = 'PR Material Header';
    DataCaptionFields = "Purchase Req. No.";

    fields
    {
        field(1; "Purchase Req. No."; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Request Date"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(3; "User ID"; code[150])
        {
            DataClassification = ToBeClassified;
        }
        field(4; RequesterID; Code[20])
        {
            Caption = 'RequesterID';
            DataClassification = ToBeClassified;
            TableRelation = "Employee";

        }
        field(5; "Requester Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }
        field(7; "Status"; Enum "PR Module Status")
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;

        }
        field(8; "Created By"; code[250])
        {
            Caption = 'Created By';
            DataClassification = ToBeClassified;
        }
        field(9; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = ToBeClassified;
        }
        field(10; "Last Modified By"; code[250])
        {
            Caption = 'Last Modified By';
            DataClassification = ToBeClassified;
        }
        field(11; "Last Modified Date"; DateTime)
        {
            Caption = 'Last Modified Date';
            DataClassification = ToBeClassified;
        }
        field(12; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
            FieldClass = FlowField;
            CalcFormula = sum("PR Material Line"."Line Amount" where("Purchase Req. No." = field("Purchase Req. No.")));
        }
        field(13; "Location Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Location";

        }
        field(14; "External Document No."; Code[35])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Shortcut Dimension 1 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1), Blocked = CONST(FALSE));
            CaptionClass = '1,2,1';

        }
        field(17; "Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2), Blocked = CONST(FALSE));
            CaptionClass = '1,2,2';

        }
        field(18; "Shortcut Dimension 3 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3), Blocked = CONST(FALSE));
            CaptionClass = '1,2,3';

        }
        field(19; "Shortcut Dimension 4 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4), Blocked = CONST(FALSE));
            CaptionClass = '1,2,4';

        }
        field(20; "Shortcut Dimension 5 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5), Blocked = CONST(FALSE));
            CaptionClass = '1,2,5';

        }
        field(21; "Shortcut Dimension 6 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(6), Blocked = CONST(FALSE));
            CaptionClass = '1,2,6';

        }
        field(22; "Shortcut Dimension 7 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(7), Blocked = CONST(FALSE));
            CaptionClass = '1,2,7';

        }
        field(23; "Shortcut Dimension 8 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(8), Blocked = CONST(FALSE));
            CaptionClass = '1,2,8';

        }
        field(24; "Material Req. No."; Code[35])
        {
            DataClassification = ToBeClassified;
            Editable = FALSE;
        }
        field(25; "Urgent Status"; Enum "PR Urgent Status")
        {
            DataClassification = ToBeClassified;
        }

        field(27; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(28; "MR Usage Category"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "MR Usage Category".Code;

        }
        field(29; "Unit Group"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Unit Group Dimension";

        }
        field(30; "MR No."; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Material Req. Header"."Material Req. No." where(Status = filter(Released | "Partial Receive / Processed On PR"));
        }
        field(31; "Vendor No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No." where(Blocked = const(" "));

        }
        field(36; "Vendor Name"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Batch No. [PR]"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Payment Terms Code"; Text[100])
        {
            DataClassification = ToBeClassified;
            // Tipe tetap Text[100] supaya tidak breaking schema; relation dipakai untuk dropdown dari master Payment Terms
            TableRelation = "Payment Terms".Code;
        }
        field(34; "Payment Terms Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(35; Hide; Boolean)
        {
            Caption = 'PR To PO';

            DataClassification = ToBeClassified;

        }
        field(40; "PR Type"; Enum "PR Type replacement")
        {
            Caption = 'PR Type';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(41; "Replaced PR No."; Code[20])
        {
            Caption = 'Replaced PR No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "PR Material Header"."Purchase Req. No.";
        }

        field(50; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Category";

        }
    }
    keys
    {
        key(PK; "Purchase Req. No.")
        {
            Clustered = true;
        }
    }
    // trigger OnDelete()
    // var
    //     lrecPurchaseReqLine: Record "PR Material Line";
    // begin
    //     TestField("Status", "Status"::Open);
    //     lrecPurchaseReqLine.RESET();
    //     lrecPurchaseReqLine.SETRANGE("Purchase Req. No.", Rec."Purchase Req. No.");
    //     IF lrecPurchaseReqLine.Find('-') THEN BEGIN
    //         lrecPurchaseReqLine.DELETEALL(TRUE)
    //     END
    // end;

// procedure AssistEdit(): Boolean
    // var
    //     lRecMSISetup: Record "MII Setup";
    // begin
    //     lRecMSISetup.GET;
    //     lRecMSISetup.TESTFIELD("PR Material Nos.");
    //     // IF NoSeriesMgt.SelectSeries(lRecMSISetup."PR Material Nos.", xRec."No. Series", Rec."No. Series") THEN BEGIN
    //     //     NoSeriesMgt.SetSeries(Rec."Purchase Req. No.");
    //     IF NoSeries.LookupRelatedNoSeries(lRecMSISetup."PR Material Nos.", xRec."No. Series", Rec."No. Series") THEN BEGIN
    //         NoSeries.GetNextNo(Rec."Purchase Req. No.");
    //         EXIT(TRUE);
    //     END;
    // end;

}
