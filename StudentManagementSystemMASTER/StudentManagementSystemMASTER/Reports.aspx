<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="StudentManagementSystemMASTER.Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h4>REPORTS</h4>

    <hr />

    <h5>Select Reports</h5>

    <asp:CheckBox ID="chkStudent" runat="server" Text="Student Report" />
    <br />

    <asp:CheckBox ID="chkTeacher" runat="server" Text="Teacher Report" />
    <br />

    <asp:CheckBox ID="chkCourse" runat="server" Text="Course Report" />
    <br />

    <asp:CheckBox ID="chkFees" runat="server" Text="Fees Report" />
    <br />
    <br />

    <hr />

    <asp:Label ID="lblEmail" runat="server" Text="Email Address"></asp:Label>
    <br />
    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
    <br />
    <br />

    <asp:Label ID="lblConfirmEmail" runat="server" Text="Confirm Email"></asp:Label>
    <br />
    <asp:TextBox ID="txtConfirmEmail" runat="server"></asp:TextBox>
    <br />
    <br />

    <hr />

    <h5>Export Format</h5>

    <asp:RadioButton ID="rbPDF" runat="server"
        GroupName="ExportType"
        Text="PDF" />

    <br />

    <asp:RadioButton ID="rbExcel" runat="server"
        GroupName="ExportType"
        Text="Excel" />

    <br />
    <br />

    <asp:Button ID="btnGenerate"
        runat="server"
        Text="Generate Report" />

    <br />
    <br />

    <hr />

    <h5>Generated Report Summary</h5>

    <asp:Label ID="lblSummary" runat="server"></asp:Label>



</asp:Content>
