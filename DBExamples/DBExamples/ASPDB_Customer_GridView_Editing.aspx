<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ASPDB_Customer_GridView_Editing.aspx.cs" Inherits="DBExamples.ASPDB_Customer_GridView_Editing" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:GridView ID="gvCustomer" runat="server" Caption="Customer Details" HorizontalAlign="Center" AutoGenerateColumns="false"  OnRowCancelingEdit="gvCustomer_RowCancelingEdit" OnRowDeleting="gvCustomer_RowDeleting" OnRowEditing="gvCustomer_RowEditing" OnRowUpdating="gvCustomer_RowUpdating">
            <HeaderStyle BackColor="LightYellow" ForeColor="PaleVioletRed" />
            <RowStyle BackColor="Tan" ForeColor="Teal" />
            <AlternatingRowStyle BackColor="Teal" ForeColor="Tan" />
            <Columns>
                <asp:BoundField DataField="Custid" HeaderText="ID" ItemStyle-HorizontalAlign="Center" ReadOnly="true" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Balance" HeaderText="BALANCE" ItemStyle-HorizontalAlign="Right" />
                <asp:BoundField DataField="City" HeaderText="CITY" />
                <asp:CheckBoxField DataField="Status" HeaderText="IS-Active" ItemStyle-HorizontalAlign="Center" />
                <asp:TemplateField HeaderText="Actions" ItemStyle-BackColor="White" ItemStyle-ForeColor="Blue">
                    <ItemTemplate>
                        <asp:LinkButton runat="server" ID="btnEdit" Text="Edit" CommandName="Edit" />
                        <asp:LinkButton runat="server" ID="btnDelete" Text="Delete" CommandName="Delete" OnClientClick="return confirm('Are You sure of deleting the record?')" />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:LinkButton runat="server" ID="btnUpdate" Text="Update" CommandName="Update" />
                        <asp:LinkButton runat="server" ID="btnCancel" Text="Cancel" CommandName="Cancel" />

                    </EditItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>
