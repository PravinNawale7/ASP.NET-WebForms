<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Student.aspx.cs" Inherits="StudentManagementSystemMASTER.Student" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h4 style="text-align: center">Student Registration</h4>
    <div style="display: flex; justify-content: space-between">
        <div>
            <table>
                <tr>
                    <td>
                        <asp:Label ID="lblId" runat="server" Text="Student ID " /></td>
                    <td>
                        <asp:TextBox ID="txtId" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblName" runat="server" Text="Student Name " /></td>
                    <td>
                        <asp:TextBox ID="txtName" runat="server" /></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblGender" runat="server" Text="Gender" /></td>
                    <td>
                        <asp:RadioButtonList ID="rblGender" runat="server">
                            <asp:ListItem Text="Male" Value="Male" />
                            <asp:ListItem Text="Female" Value="Female" />
                        </asp:RadioButtonList>
                    </td>

                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblDept" runat="server" Text="Department" /></td>
                    <td>
                        <asp:DropDownList ID="ddlDept" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlDept_SelectedIndexChanged">
                            <asp:ListItem Text="-- Select Department --" Value="" />
                            <asp:ListItem Text="Arts" Value="Arts" />
                            <asp:ListItem Text="Commerce" Value="Commerce" />
                            <asp:ListItem Text="Science" Value="Science" />
                            <asp:ListItem Text="BVoc" Value="BVoc" />

                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblCourse" runat="server" Text="Course" /></td>
                    <td>
                        <asp:DropDownList ID="ddlCourse" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblSkills" runat="server" Text="Skills" /></td>
                    <td>
                        <asp:CheckBoxList ID="cblSkills" runat="server">
                            <asp:ListItem Text="C#" Value="C#" />
                            <asp:ListItem Text="Java" Value="Java" />
                            <asp:ListItem Text="CPP" Value="CPP" />
                        </asp:CheckBoxList>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" />
                        <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" />
                        <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" />
                    </td>
                </tr>
            </table>
        </div>
        <div style="margin-right:20px">
            <h4>Student List</h4>
            <asp:GridView ID="gvStudent" runat="server" />
        </div>
    </div>

</asp:Content>
