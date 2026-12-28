enum 88101 "DOJ Exercise"
{
    Caption = 'Exercise', Comment = 'ESP="Ejercicio"';
    Extensible = false;

    value(0; "Create Customer")
    {
    Caption = 'Create a customer', Comment = 'ESP="Crear un cliente"';
    }
    value(1; "Create Item")
    {
    Caption = 'Create an item', Comment = 'ESP="Crear un producto"';
    }
    value(2; "Create Vendor")
    {
    Caption = 'Create a vendor', Comment = 'ESP="Crear un proveedor"';
    }
    value(10; "Post Sales Invoice")
    {
    Caption = 'Post a sales invoice', Comment = 'ESP="Registrar una factura de venta"';
    }
    value(11; "Post Purchase Invoice")
    {
    Caption = 'Post a purchase invoice', Comment = 'ESP="Registrar una factura de compra"';
    }
    value(12; "Ship and Invoice Order")
    {
    Caption = 'Ship and invoice a sales order', Comment = 'ESP="Enviar y facturar un pedido de venta"';
    }
    value(14; "Receive Order in Two Parts")
    {
    Caption = 'Receive a purchase order in two parts', Comment = 'ESP="Recibir un pedido de compra en dos veces"';
    }
    value(20; "Apply Customer Payment")
    {
    Caption = 'Apply a customer payment', Comment = 'ESP="Liquidar un cobro de cliente"';
    }
    value(21; "Post Applied Credit Memo")
    {
    Caption = 'Post a credit memo applied to an invoice', Comment = 'ESP="Registrar un abono liquidado contra una factura"';
    }
    value(22; "Cancel Posted Invoice")
    {
    Caption = 'Cancel a posted sales invoice', Comment = 'ESP="Cancelar una factura de venta registrada"';
    }
    value(23; "Apply Vendor Payment")
    {
    Caption = 'Pay a vendor invoice', Comment = 'ESP="Pagar una factura de proveedor"';
    }
    value(25; "Reconcile Bank Account")
    {
    Caption = 'Reconcile a bank account', Comment = 'ESP="Conciliar una cuenta bancaria"';
    }
    value(30; "Set Up Gen. Posting")
    {
    Caption = 'Set up a general posting group', Comment = 'ESP="Configurar un grupo contable de producto"';
    }
    value(31; "Set Up Customer Posting Group")
    {
    Caption = 'Set up and assign a customer posting group', Comment = 'ESP="Configurar y asignar un grupo contable de cliente"';
    }
    value(32; "Set Up VAT Posting")
    {
    Caption = 'Set up a VAT posting combination', Comment = 'ESP="Configurar una combinación de IVA"';
    }
    value(33; "Make Dimension Mandatory")
    {
    Caption = 'Make a dimension mandatory', Comment = 'ESP="Hacer obligatoria una dimensión"';
    }
    value(40; "Close Fiscal Year")
    {
    Caption = 'Close a fiscal year', Comment = 'ESP="Cerrar un ejercicio contable"';
    }
    value(41; "Close Income Statement")
    {
    Caption = 'Close the income statement', Comment = 'ESP="Cerrar las cuentas de resultados"';
    }
    value(42; "Post VAT Settlement")
    {
    Caption = 'Post the VAT settlement', Comment = 'ESP="Registrar la liquidación de IVA"';
    }
}
