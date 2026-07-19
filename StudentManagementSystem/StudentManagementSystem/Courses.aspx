<%@ Page Title="Courses"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Courses.aspx.cs"
    Inherits="StudentManagementSystem.Courses" %>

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

    <h2>Course Management</h2>

    <div class="row">

        <span class="label">Course ID</span>

        <asp:TextBox
            ID="txtCourseID"
            runat="server">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvCourseID"
            runat="server"
            ControlToValidate="txtCourseID"
            ErrorMessage="Course ID Required"
            ForeColor="Red">
        </asp:RequiredFieldValidator>

    </div>

    <div class="row">

        <span class="label">Course Name</span>

        <asp:TextBox
            ID="txtCourseName"
            runat="server">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvCourseName"
            runat="server"
            ControlToValidate="txtCourseName"
            ErrorMessage="Course Name Required"
            ForeColor="Red">
        </asp:RequiredFieldValidator>

    </div>

    <div class="row">

        <span class="label">Duration</span>

        <asp:DropDownList
            ID="ddlDuration"
            runat="server">

            <asp:ListItem Text="--Select Duration--" Value=""></asp:ListItem>
            <asp:ListItem Text="2 Years"></asp:ListItem>
            <asp:ListItem Text="3 Years"></asp:ListItem>
            <asp:ListItem Text="4 Years"></asp:ListItem>

        </asp:DropDownList>

    </div>

    <div class="row">

        <span class="label">Course Fees</span>

        <asp:TextBox
            ID="txtFees"
            runat="server">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvFees"
            runat="server"
            ControlToValidate="txtFees"
            ErrorMessage="Fees Required"
            ForeColor="Red">
        </asp:RequiredFieldValidator>

        <asp:RangeValidator
            ID="rvFees"
            runat="server"
            ControlToValidate="txtFees"
            MinimumValue="1000"
            MaximumValue="100000"
            Type="Double"
            ErrorMessage="Fees must be between 1000 and 100000"
            ForeColor="Red">
        </asp:RangeValidator>

    </div>

    <div class="row">

        <span class="label">Trainer Name</span>

        <asp:TextBox
            ID="txtTrainer"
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

    <h3>Course Information</h3>

    <asp:Label
        ID="lblResult"
        runat="server"
        ForeColor="Blue">
    </asp:Label>

    <br />
    <br />

    <asp:ValidationSummary
        ID="vsCourse"
        runat="server"
        ForeColor="Red"></asp:ValidationSummary>

</asp:Content>
