<%@ Page Title="Teachers"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Teachers.aspx.cs"
    Inherits="StudentManagementSystem.Teachers" %>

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
            width: 150px;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="body"
    runat="server">

    <h2>Teacher Management</h2>

    <div class="row">

        <span class="label">Teacher ID</span>

        <asp:TextBox
            ID="txtTeacherID"
            runat="server">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvTeacherID"
            runat="server"
            ControlToValidate="txtTeacherID"
            ErrorMessage="Teacher ID Required"
            ForeColor="Red">
        </asp:RequiredFieldValidator>

    </div>

    <div class="row">

        <span class="label">Teacher Name</span>

        <asp:TextBox
            ID="txtTeacherName"
            runat="server">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvTeacherName"
            runat="server"
            ControlToValidate="txtTeacherName"
            ErrorMessage="Teacher Name Required"
            ForeColor="Red">
        </asp:RequiredFieldValidator>

    </div>

    <div class="row">

        <span class="label">Email</span>

        <asp:TextBox
            ID="txtEmail"
            runat="server">
        </asp:TextBox>

    </div>

    <div class="row">

        <span class="label">Phone</span>

        <asp:TextBox
            ID="txtPhone"
            runat="server">
        </asp:TextBox>

    </div>

    <div class="row">

        <span class="label">Department</span>

        <asp:DropDownList
            ID="ddlDepartment"
            runat="server">

            <asp:ListItem Text="--Select Department--" Value=""></asp:ListItem>
            <asp:ListItem Text="Computer"></asp:ListItem>
            <asp:ListItem Text="Science"></asp:ListItem>
            <asp:ListItem Text="Commerce"></asp:ListItem>
            <asp:ListItem Text="Arts"></asp:ListItem>

        </asp:DropDownList>

    </div>

    <div class="row">

        <span class="label">Experience</span>

        <asp:TextBox
            ID="txtExperience"
            runat="server">
        </asp:TextBox>

    </div>

    <div class="row">

        <asp:Button
            ID="btnSave"
            runat="server"
            Text="Save"
            OnClick="btnSave_Click" />

        <asp:Button
            ID="btnClear"
            runat="server"
            Text="Clear"
            OnClick="btnClear_Click" />

    </div>

    <hr />

    <h3>Teacher Information</h3>

    <asp:Label
        ID="lblResult"
        runat="server"
        ForeColor="Blue">
    </asp:Label>

    <asp:ValidationSummary
        ID="ValidationSummary1"
        runat="server"
        ForeColor="Red"></asp:ValidationSummary>

</asp:Content>
