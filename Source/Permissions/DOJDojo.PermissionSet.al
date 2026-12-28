permissionset 88100 "DOJ Dojo"
{
    Caption = 'Dojo', Comment = 'ESP="Dojo"';
    Assignable = true;
    Permissions = tabledata "DOJ Exercise"=RIMD,
        tabledata "DOJ Exercise Progress"=RIMD,
        tabledata "DOJ Check Buffer"=RIMD,
        table "DOJ Exercise"=X,
        table "DOJ Exercise Progress"=X,
        table "DOJ Check Buffer"=X,
        codeunit "DOJ Dojo Mgt."=X,
        codeunit "DOJ Exercise Catalog"=X,
        codeunit "DOJ Exercise Checks"=X,
        codeunit "DOJ Guided Experience"=X,
        codeunit "DOJ Notifications"=X,
        page "DOJ Exercise List"=X,
        page "DOJ Exercise Card"=X,
        page "DOJ Belt FactBox"=X,
        page "DOJ Check Part"=X,
        page "DOJ Exercise Wizard"=X,
        page "DOJ Dojo Setup Wizard"=X;
}
