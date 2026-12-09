permissionset 50100 GeneratedPermission
{
    Assignable = true;
    // MR, PR, RFQ & Vendor Selection dinonaktifkan -> objeknya dipindah ke _Archive_MR_PR_RFQ_Vensel
    Permissions = tabledata "Mapping COA Expense" = RIMD,
        tabledata "MII Setup" = RIMD,
        tabledata "MR Usage Category" = RIMD,
        tabledata "Unit Group Dimension" = RIMD,
        table "Mapping COA Expense" = X,
        table "MII Setup" = X,
        table "MR Usage Category" = X,
        table "Unit Group Dimension" = X,
        codeunit "MII Function" = X,
        codeunit "MII Subscriber" = X,
        page "MII Setup" = X;
}
