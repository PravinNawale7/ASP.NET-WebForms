<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="StudentManagementSystemMASTER.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div>
        <h4>Dashboard</h4>
    </div>
    <div style="display: flex; justify-content: space-evenly;">
        <span style="border: solid; padding: 10px; text-align: center">
            <h3>Total Students</h3>
            <label>350</label>
        </span>
        <span style="border: solid; padding: 10px; text-align: center">
            <h3>Tototal Teachers</h3>
            <label>50</label>
        </span>
        <span style="border: solid; padding: 10px; text-align: center">
            <h3>Total Students</h3>
            <label>350</label>
        </span>
        <span style="border: solid; padding: 10px; text-align: center">
            <h3>Tototal Teachers</h3>
            <label>50</label>
        </span>
    </div>
    <hr />
    <div>
        <h4>Recent Notices</h4>
        <ul style="color:red">
            <marquee>
                <li>Semester Exam starts from 20 July</li>
                <li>Fees Last Date : 15 July</li>
                <li>Holiday:Sunday</li>
            </marquee>
        </ul>
    </div>
</asp:Content>
