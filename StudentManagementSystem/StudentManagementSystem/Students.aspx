<%@ Page Title="Students"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Students.aspx.cs"
    Inherits="StudentManagementSystem.Students" %>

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

    <asp:UpdatePanel ID="upStudent" runat="server">
        <ContentTemplate>

            <h2>Student Management</h2>

            <div class="row">
                <span class="label">Student ID</span>

                <asp:TextBox ID="txtID" runat="server"></asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvID"
                    runat="server"
                    ControlToValidate="txtID"
                    ErrorMessage="Student ID Required"
                    ForeColor="Red">
                </asp:RequiredFieldValidator>
            </div>

            <div class="row">
                <span class="label">Student Name</span>

                <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvName"
                    runat="server"
                    ControlToValidate="txtName"
                    ErrorMessage="Student Name Required"
                    ForeColor="Red">
                </asp:RequiredFieldValidator>
            </div>

            <div class="row">
                <span class="label">Gender</span>

                <asp:RadioButtonList
                    ID="rblGender"
                    runat="server">

                    <asp:ListItem Text="Male"></asp:ListItem>
                    <asp:ListItem Text="Female"></asp:ListItem>

                </asp:RadioButtonList>
            </div>

            <div class="row">
                <span class="label">Department</span>

                <asp:DropDownList
                    ID="ddlDept"
                    runat="server">

                    <asp:ListItem Text="--Select Department--" Value=""></asp:ListItem>
                    <asp:ListItem Text="Computer"></asp:ListItem>
                    <asp:ListItem Text="Science"></asp:ListItem>
                    <asp:ListItem Text="Commerce"></asp:ListItem>
                    <asp:ListItem Text="Arts"></asp:ListItem>

                </asp:DropDownList>
            </div>

            <div class="row">
                <span class="label">Course</span>

                <asp:DropDownList
                    ID="ddlCourse"
                    runat="server">

                    <asp:ListItem Text="Course A"></asp:ListItem>
                    <asp:ListItem Text="Course B"></asp:ListItem>
                    <asp:ListItem Text="Course C"></asp:ListItem>

                </asp:DropDownList>
            </div>

            <div class="row">
                <span class="label">Skills</span>

                <asp:CheckBoxList
                    ID="cblSkills"
                    runat="server">

                    <asp:ListItem Text="C#"></asp:ListItem>
                    <asp:ListItem Text="ASP.NET"></asp:ListItem>
                    <asp:ListItem Text="SQL Server"></asp:ListItem>
                    <asp:ListItem Text="Azure"></asp:ListItem>

                </asp:CheckBoxList>
            </div>

            <div class="row">
                <span class="label">Photo</span>

                <asp:FileUpload
                    ID="fuPhoto"
                    runat="server">
                </asp:FileUpload>
            </div>

            <asp:ValidationSummary
                ID="vsStudent"
                runat="server"
                ForeColor="Red">
            </asp:ValidationSummary>

            <br />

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

            <hr />

            <h3>Student Information</h3>

            <asp:Label
                ID="lblResult"
                runat="server"
                ForeColor="Blue">
            </asp:Label>

        </ContentTemplate>
    </asp:UpdatePanel>

</asp:Content>