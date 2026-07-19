<%@ Page Title="Reports"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Reports.aspx.cs"
    Inherits="StudentManagementSystem.Reports" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="head"
    runat="server">

<style>

    h2 {
        text-align: center;
    }

    .row {
        margin: 10px 0;
    }

    .label {
        display: inline-block;
        width: 180px;
    }

</style>

</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="body"
    runat="server">

<h2>Reports Module</h2>

<div class="row">

    <span class="label">Select Reports</span>

    <asp:ListBox
        ID="lstReports"
        runat="server"
        SelectionMode="Multiple">

        <asp:ListItem>Student Report</asp:ListItem>
        <asp:ListItem>Teacher Report</asp:ListItem>
        <asp:ListItem>Course Report</asp:ListItem>
        <asp:ListItem>Fee Report</asp:ListItem>

    </asp:ListBox>

</div>

<div class="row">

    <asp:CheckBox
        ID="chkExport"
        runat="server"
        Text="Export To PDF" />

</div>

<div class="row">

    <span class="label">Email Address</span>

    <asp:TextBox
        ID="txtEmail"
        runat="server">
    </asp:TextBox>

    <asp:RegularExpressionValidator
        ID="revEmail"
        runat="server"
        ControlToValidate="txtEmail"
        ValidationExpression="\w+([.-]?\w+)*@\w+([.-]?\w+)*\.\w{2,3}"
        ErrorMessage="Invalid Email"
        ForeColor="Red">
    </asp:RegularExpressionValidator>

</div>

<div class="row">

    <span class="label">Confirm Email</span>

    <asp:TextBox
        ID="txtConfirmEmail"
        runat="server">
    </asp:TextBox>

    <asp:CompareValidator
        ID="cvEmail"
        runat="server"
        ControlToValidate="txtConfirmEmail"
        ControlToCompare="txtEmail"
        ErrorMessage="Emails do not match"
        ForeColor="Red">
    </asp:CompareValidator>

</div>

<div class="row">

    <asp:Button
        ID="btnGenerate"
        runat="server"
        Text="Generate Report"
        OnClick="btnGenerate_Click" />

</div>

<br />

<asp:ValidationSummary
    ID="ValidationSummary1"
    runat="server"
    ForeColor="Red">
</asp:ValidationSummary>

<hr />

<h3>Generated Report Details</h3>

<asp:Label
    ID="lblResult"
    runat="server"
    ForeColor="Blue">
</asp:Label>

<br /><br />

<asp:HyperLink
    ID="hlDownload"
    runat="server"
    NavigateUrl="https://www.microsoft.com"
    Text="Download Sample Report"
    Target="_blank">
</asp:HyperLink>

</asp:Content>