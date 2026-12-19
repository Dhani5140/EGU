table 50101 "Material Req. Header"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Modul MR/PR/RFQ/Vendor Selection dinonaktifkan di EGU. Tabel dipertahankan hanya untuk data & integrasi.';
    ObsoleteTag = '1.0.0.60';
    Caption = 'Material Req. Header';
    DataClassification = ToBeClassified;
    // LookupPageID = "Material Req. List";
    // DrillDownPageId = "Material Req. List";

    fields
    {
        field(1; "Material Req. No."; Code[20])
        {
            DataClassification = ToBeClassified;

            // trigger OnValidate()
            // var
            //     myInt: Integer;
            // begin
            //     IF "Material Req. No." <> xRec."Material Req. No." THEN BEGIN
            //         grecMSISetup.GET;
            //         // NoSeriesMgt.TestManual(grecMSISetup."Material Req. Nos.");
            //         NoSeries.TestManual(grecMSISetup."Material Req. Nos.");
            //         "No. Series" := '';
            //     end;
            // END;

        }
        field(2; "User ID"; code[150])
        {
            DataClassification = ToBeClassified;
        }
        field(3; RequesterID; Code[20])
        {
            Caption = 'RequesterID';
            DataClassification = ToBeClassified;
            TableRelation = "Employee";

        }
        field(4; "Requester Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Material Req. Type"; Enum "Material Req. Type")
        {
            DataClassification = ToBeClassified;

        }
        field(7; "Location Code"; Code[20])
        {
            // DataClassification = ToBeClassified;
            // TableRelation = "Location";

            // trigger OnValidate()
            // var
            //     lrecML: Record "Material Req. Line";
            //     LabelConfirm: Label 'This will change "Location Code" in all line, do you want to continue?';
            // begin
            //     lrecML.RESET();
            //     lrecML.SetRange("Material Req. No.", Rec."Material Req. No.");
            //     IF lrecML.FINDFIRST then // IF Confirm(LabelConfirm) THEN BEGIN
            //         updateDocLines(FieldNo("Location Code"));
            //     // END;
            // END;

            DataClassification = ToBeClassified;
            TableRelation = "Location";

        }
        field(8; Status; Enum "PR Module Status")
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;

        }
        field(9; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = ToBeClassified;
        }
        field(10; "External Document No."; Code[35])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Shortcut Dimension 1 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1), Blocked = CONST(FALSE));
            CaptionClass = '1,2,1';

        }
        field(13; "Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2), Blocked = CONST(FALSE));
            CaptionClass = '1,2,2';

        }
        // field(14; "Shortcut Dimension 3 Code"; Code[20])
        // {
        //     DataClassification = ToBeClassified;
        //     TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3), Blocked = CONST(FALSE));
        //     CaptionClass = '1,2,3';

        //     trigger OnValidate()
        //     begin
        //         UpdateDocLines(FieldNo("Shortcut Dimension 3 Code"));
        //         VALIDATE("Unit Group", gCUMSIFunct.getUnitGroupDimension(3, "Shortcut Dimension 3 Code"));
        //     end;
        // }
        field(15; "Shortcut Dimension 4 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4), Blocked = CONST(FALSE));
            CaptionClass = '1,2,4';

        }
        field(16; "Shortcut Dimension 5 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5), Blocked = CONST(FALSE));
            CaptionClass = '1,2,5';

        }
        field(17; "Shortcut Dimension 6 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(6), Blocked = CONST(FALSE));
            CaptionClass = '1,2,6';

        }
        field(18; "Shortcut Dimension 7 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(7), Blocked = CONST(FALSE));
            CaptionClass = '1,2,7';

        }
        field(19; "Shortcut Dimension 8 Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(8), Blocked = CONST(FALSE));
            CaptionClass = '1,2,8';

        }
        field(20; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
            FieldClass = FlowField;
            CalcFormula = sum("Material Req. Line"."Line Amount" where("Material Req. No." = field("Material Req. No.")));
        }
        field(21; "Created By"; code[250])
        {
            Caption = 'Created By';
            DataClassification = ToBeClassified;
        }
        field(22; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = ToBeClassified;
        }
        field(23; "Last Modified By"; code[250])
        {
            Caption = 'Last Modified By';
            DataClassification = ToBeClassified;
        }
        field(24; "Last Modified Date"; DateTime)
        {
            Caption = 'Last Modified Date';
            DataClassification = ToBeClassified;
        }
        field(25; "Requester Department"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Employee_Req."Request Dept" where("User Id" = field("User ID"));
        }
        field(26; "MR Usage Category"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "MR Usage Category".Code;

}
        field(27; "Unit Group"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Unit Group Dimension";

        }
        field(28; "Gen Bus. Posting Group"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Business Posting Group";
        }
        field(29; "Gen. Prod. Posting Group"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Product Posting Group";
        }
        field(30; "Mapping COA Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Mapping COA Expense".Code;

        }
        field(31; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Transfer-from Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Transfer-from Code';
            TableRelation = Location;
        }
        field(33; "In-Transit Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'In-Transit Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(true));
        }
        field(34; "Request Date"; Date)
        {
            Caption = 'Request Date';
            DataClassification = ToBeClassified;

        }
    }
    keys
    {
        key(KEY1; "Material Req. No.")
        {
            Clustered = true;
        }
    }

// procedure AssistEdit(): Boolean
    // var
    //     lRecMSISetup: Record "MII Setup";
    // begin
    //     lRecMSISetup.GET;
    //     lRecMSISetup.TESTFIELD("Material Req. Nos.");
    //     //IF NoSeriesMgt.SelectSeries(lRecMSISetup."Material Req. Nos.", xRec."No. Series", Rec."No. Series") THEN BEGIN
    //     IF NoSeries.LookupRelatedNoSeries(lRecMSISetup."Material Req. Nos.", xRec."No. Series", Rec."No. Series") THEN BEGIN
    //         //NoSeriesMgt.SetSeries(Rec."Material Req. No.");
    //         NoSeries.GetNextNo(Rec."Material Req. No.");
    //         EXIT(TRUE);
    //     END;
    // end;

    // procedure AssistEdit(): Boolean
    // var
    //     lRecMSISetup: Record "MII Setup";
    // begin
    //     lRecMSISetup.GET;
    //     lRecMSISetup.TESTFIELD("Material Req. Nos.");
    //     IF NoSeries.LookupRelatedNoSeries(lRecMSISetup."Material Req. Nos.", xRec."No. Series", Rec."No. Series") THEN BEGIN
    //         // PERBAIKAN: Assign hasil balikan GetNextNo ke field Document No. dan gunakan parameter "No. Series"
    //         Rec."Material Req. No." := NoSeries.GetNextNo(Rec."No. Series");
    //         EXIT(TRUE);
    //     END;
    // end;

}
