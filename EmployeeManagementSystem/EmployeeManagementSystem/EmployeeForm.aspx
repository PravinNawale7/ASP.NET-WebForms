<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmployeeForm.aspx.cs" Inherits="EmployeeManagementSystem.EmployeeForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Employee Management System</title>
</head>
<body>
    <form id="form1" runat="server">
        <div style="display: flex">

            <div style="width: 45%; padding: 10px;">
                <table>
                    <caption style="color: red">Employee Form</caption>
                    <tr>
                        <td>
                            <asp:Label ID="lblName" runat="server" Text="Employee Name" /></td>
                        <td>
                            <asp:TextBox ID="txtName" runat="server" /></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvName"
                                runat="server"
                                ControlToValidate="txtName"
                                ForeColor="Red"
                                ErrorMessage="Name is Required!" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblEmail" runat="server" Text="Email" /></td>
                        <td>
                            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" /></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvEmail"
                                runat="server"
                                ForeColor="Red"
                                ControlToValidate="txtEmail"
                                ErrorMessage="Email is Required!" />

                            <asp:RegularExpressionValidator
                                ID="revEmail"
                                runat="server"
                                ControlToValidate="txtEmail"
                                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                                ErrorMessage="Please enter a valid email address!"
                                ForeColor="Red" />

                        </td>

                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblPhone" runat="server" Text="Phone" /></td>
                        <td>
                            <asp:TextBox ID="txtPhone" runat="server" /></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvPhone"
                                runat="server"
                                ErrorMessage="Phone Number is Required!"
                                ControlToValidate="txtPhone"
                                ForeColor="Red" />
                            <asp:RegularExpressionValidator
                                ID="revPhone"
                                runat="server"
                                ErrorMessage="Please enter a valid phone number!"
                                ControlToValidate="txtPhone"
                                ForeColor="Red"
                                ValidationExpression="^[6-9]\d{9}$" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblGender" runat="server" Text="Gender" /></td>
                        <td>
                            <asp:RadioButtonList ID="rblGender" runat="server">
                                <asp:ListItem Text="Male" Value="Male" />
                                <asp:ListItem Text="Female" Value="Female" />
                            </asp:RadioButtonList></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvGender"
                                runat="server"
                                ControlToValidate="rblGender"
                                ErrorMessage="Gender is Required!"
                                ForeColor="Red" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblDept" runat="server" Text="Department" /></td>
                        <td>
                            <asp:DropDownList ID="ddlDept" runat="server">
                                <asp:ListItem Text="--Select Department--" Value="" />
                                <asp:ListItem Text="HR" Value="HR" />
                                <asp:ListItem Text="Finance" Value="Finance" />
                                <asp:ListItem Text="Sales" Value="Sales" />
                                <asp:ListItem Text="Marketing" Value="Marketing" />
                                <asp:ListItem Text="Operations" Value="Operations" />
                                <asp:ListItem Text="Production" Value="Production" />
                            </asp:DropDownList></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvDept"
                                runat="server"
                                ErrorMessage="Please Select a Department!"
                                ForeColor="Red"
                                ControlToValidate="ddlDept"
                                InitialValue="" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblSalary" runat="server" Text="Salary" /></td>
                        <td>
                            <asp:TextBox ID="txtSalary" runat="server" TextMode="Number" /></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvSalary"
                                runat="server"
                                ForeColor="Red"
                                ControlToValidate="txtSalary"
                                ErrorMessage="Salary is Required!" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblDate" runat="server" Text="Joining Date" />
                            <td>
                                <asp:TextBox ID="txtDate" runat="server" TextMode="Date" />

                            </td>
                            <td>
                                <asp:RequiredFieldValidator
                                    ID="rfvDate"
                                    runat="server"
                                    ControlToValidate="txtDate"
                                    ErrorMessage="Date is Required!"
                                    ForeColor="Red" />
                            </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblStatus" runat="server" Text="Status" /></td>
                        <td>
                            <asp:RadioButtonList ID="rblStatus" runat="server">
                                <asp:ListItem Text="Active" Value="1" />
                                <asp:ListItem Text="Inactive" Value="0" />
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" align="center">
                            <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" />
                            <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" />
                            <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" />
                        </td>
                    </tr>
                </table>
            </div>

            <div style="width: 55%; padding: 10px;">
                <table>
                    <tr>
                        <td colspan="2">
                            <asp:GridView ID="gvEmployee" runat="server" AutoGenerateColumns="false"
                                DataKeyNames="EmployeeID" OnRowCommand="gvEmployee_RowCommand"
                                HeaderStyle-BackColor="Black" HeaderStyle-ForeColor="White"
                                RowStyle-BackColor="White" AlternatingRowStyle-BackColor="LightGray"
                                BorderColor="Gray" BorderStyle="Solid" BorderWidth="1px">
                                <Columns>
                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <asp:Button ID="btnSelect" runat="server" Text="Select"
                                                CommandName="SelectRow" CommandArgument='<%# Eval("EmployeeID") %>'
                                                BackColor="Blue" ForeColor="White"  CausesValidation="false"  />
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                    <asp:BoundField DataField="EmployeeID" HeaderText="ID" />
                                    <asp:BoundField DataField="EmpName" HeaderText="Name" />
                                    <asp:BoundField DataField="Email" HeaderText="Email" />
                                    <asp:BoundField DataField="Phone" HeaderText="Phone" />
                                    <asp:BoundField DataField="Gender" HeaderText="Gender" />
                                    <asp:BoundField DataField="Department" HeaderText="Department" />
                                    <asp:BoundField DataField="Salary" HeaderText="Salary" />
                                </Columns>
                            </asp:GridView>

                        </td>
                    </tr>
                </table>
            </div>

        </div>
    </form>


</body>
</html>
