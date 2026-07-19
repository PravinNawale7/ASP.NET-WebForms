<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ASPDB_Customer_GridView_Customize.aspx.cs" Inherits="DBExamples.ASPDB_Customer_GridView_Customize" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:GridView ID="gvCustomer" runat="server" AutoGenerateColumns="false" Caption="Customer Details" HorizontalAlign="Center">
            <HeaderStyle BackColor="LightYellow" ForeColor="PaleVioletRed" />
            <RowStyle BackColor="Tan" ForeColor="Teal" />
            <AlternatingRowStyle BackColor="Teal" ForeColor="Tan" />
            <Columns>
                <asp:BoundField DataField="Custid" HeaderText="ID" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Balance" HeaderText="BALANCE" />
                <asp:BoundField DataField="City" HeaderText="CITY" />
             <%--   <asp:CheckBoxField DataField="City" HeaderText="CITY" />--%>
                <asp:TemplateField HeaderText="STATUS">
                   <ItemTemplate>
                       <asp:RadioButton ID="rbStatus" runat="server" Enabled="false" Checked='<%# Eval("Status") %>'/>
                   </ItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>

    </form>
</body>
</html>
