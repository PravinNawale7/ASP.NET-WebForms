<%@ Page Title="Home"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Home.aspx.cs"
    Inherits="StudentManagementSystem.Home" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="head"
    runat="server">

    <style>

        .dashboard-title {
            text-align: center;
            color: #007bff;
        }

        .dashboard-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .dashboard-table th,
        .dashboard-table td {
            border: 1px solid #ccc;
            padding: 12px;
            text-align: center;
        }

        .dashboard-table th {
            background-color: #f5f5f5;
        }

        .notice-box {
            margin-top: 20px;
        }

    </style>

</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="body"
    runat="server">

    <h2 class="dashboard-title">
        Dashboard
    </h2>

    <table class="dashboard-table">

        <tr>
            <th>Total Students</th>
            <th>Total Courses</th>
            <th>Total Teachers</th>
            <th>New Admissions</th>
        </tr>

        <tr>
            <td>
                <asp:Label ID="lblStudents"
                    runat="server">
                </asp:Label>
            </td>

            <td>
                <asp:Label ID="lblCourses"
                    runat="server">
                </asp:Label>
            </td>

            <td>
                <asp:Label ID="lblTeachers"
                    runat="server">
                </asp:Label>
            </td>

            <td>
                <asp:Label ID="lblAdmissions"
                    runat="server">
                </asp:Label>
            </td>

        </tr>

    </table>

    <hr />

    <div class="notice-box">

        <h3>Latest Notices</h3>

        <asp:BulletedList
            ID="blNotices"
            runat="server">
        </asp:BulletedList>

    </div>

</asp:Content>