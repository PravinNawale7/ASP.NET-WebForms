<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentAdmission.aspx.cs" Inherits="StudentAdmissionPortal.StudentAdmission" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Admission Form</title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <asp:ValidationSummary
            ID="vs1"
            runat="server"
            ForeColor="Red" />
        <div style="display: flex; gap: 50px;">
            <div style="width: 60%;">
                <table style="width: 100%">
                    <caption>
                        <h3>Student Admission Form</h3>
                    </caption>

                    <tr>
                        <td>
                            <asp:Label ID="lbName" Text="Student Name" runat="server" /></td>
                        <td>
                            <asp:TextBox ID="txtName" runat="server" /></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvName"
                                ControlToValidate="txtName"
                                runat="server"
                                ForeColor="Red"
                                ErrorMessage="Name is Required!" /></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lbEmail" Text="Email" runat="server" /></td>
                        <td>
                            <asp:TextBox ID="txtEmail" runat="server" /></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvEmail"
                                ControlToValidate="txtEmail"
                                runat="server"
                                ForeColor="Red"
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
                            <asp:Label ID="lblMobile" runat="server" Text="Mobile Number" /></td>
                        <td>
                            <asp:TextBox ID="txtMobile" runat="server" /></td>
                        <td>
                            <asp:RequiredFieldValidator
                                ID="rfvMobile"
                                runat="server"
                                ErrorMessage="Phone Number is Required!"
                                ControlToValidate="txtMobile"
                                ForeColor="Red" />
                            <asp:RegularExpressionValidator
                                ID="revPhone"
                                runat="server"
                                ErrorMessage="Please enter a valid phone number!"
                                ControlToValidate="txtMobile"
                                ForeColor="Red"
                                ValidationExpression="^[6-9]\d{9}$" />
                        </td>

                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblDob" runat="server" Text="Date Of Birth" />
                        </td>
                        <td>
                            <asp:UpdatePanel ID="updDob" runat="server">
                                <ContentTemplate>
                                    <asp:Calendar ID="calDob" runat="server"></asp:Calendar>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>

                    <tr>
                        <td>
                            <asp:Label ID="lblAdmissionDate" runat="server" Text="Admission Date" />
                        </td>
                        <td>
                            <asp:UpdatePanel ID="updAdmissionDate" runat="server">
                                <ContentTemplate>
                                    <asp:Calendar ID="calAdmissionDate" runat="server"></asp:Calendar>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>

                    <tr>
                        <td>
                            <asp:Label ID="lblGender" runat="server" Text="Gender" /></td>
                        <td>
                            <asp:RadioButtonList ID="rblGender" runat="server">
                                <asp:ListItem Text="Male" />
                                <asp:ListItem Text="Female" />
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblCity" runat="server" Text="City" /></td>
                        <td>
                            <asp:DropDownList ID="ddlCity" runat="server">
                                <asp:ListItem Text="--Select City--" Value="" />
                                <asp:ListItem Text="Mumbai" Value="Mumbai" />
                                <asp:ListItem Text="Pune" Value="Pune" />
                                <asp:ListItem Text="Jalgaon" Value="Jalgaon" />
                                <asp:ListItem Text="Nashik" Value="Nashik" />
                                <asp:ListItem Text="Nagpur" Value="Nagpur" />
                            </asp:DropDownList></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblCourse" runat="server" Text="Course" /></td>
                        <td>
                            <asp:DropDownList ID="ddlCourse" runat="server">
                                <asp:ListItem Text="--Select Course--" Value="" />
                                <asp:ListItem Text="B.A." Value="BA" />
                                <asp:ListItem Text="B.Sc" Value="BSC" />
                                <asp:ListItem Text="B.Com" Value="BCOM" />
                                <asp:ListItem Text="BCA" Value="BCA" />
                                <asp:ListItem Text="MBA" Value="MBA" />
                            </asp:DropDownList></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblSkills" runat="server" Text="Skills" /></td>
                        <td>
                            <asp:CheckBoxList ID="cbSkills" runat="server">
                                <asp:ListItem Text="Communication" Value="COMM" />
                                <asp:ListItem Text="Creative Writing" Value="CW" />
                                <asp:ListItem Text="Public Speaking" Value="PS" />

                                <asp:ListItem Text="Research" Value="RES" />
                                <asp:ListItem Text="Data Analysis" Value="DA" />
                                <asp:ListItem Text="Lab Work" Value="LAB" />

                                <asp:ListItem Text="Accounting" Value="ACC" />
                                <asp:ListItem Text="Finance" Value="FIN" />
                                <asp:ListItem Text="Business Management" Value="BM" />

                                <asp:ListItem Text="C Programming" Value="C" />
                                <asp:ListItem Text="C++" Value="CPP" />
                                <asp:ListItem Text="Java" Value="JAVA" />
                                <asp:ListItem Text="Python" Value="PY" />
                                <asp:ListItem Text="Web Development (HTML/CSS/JS)" Value="WEB" />
                                <asp:ListItem Text="SQL / Database" Value="SQL" />
                                <asp:ListItem Text=".NET (ASP.NET, C#)" Value="DOTNET" />
                                <asp:ListItem Text="Mobile App Development" Value="MOBILE" />

                                <asp:ListItem Text="Leadership" Value="LEAD" />
                                <asp:ListItem Text="Marketing" Value="MKT" />
                                <asp:ListItem Text="Human Resource Management" Value="HR" />
                            </asp:CheckBoxList>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblPhoto" runat="server" Text="Student Photo" /></td>
                        <td>
                            <asp:FileUpload ID="fuPhoto" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblFees" runat="server" Text="Fees" /></td>
                        <td>
                            <asp:TextBox ID="txtFee" runat="server" /></td>
                        <td>
                            <asp:RangeValidator
                                ID="rvFees"
                                runat="server"
                                ControlToValidate="txtFee"
                                MinimumValue="10000"
                                MaximumValue="500000"
                                Type="Double"
                                ErrorMessage="Fees must be between 10000 and 500000"
                                ForeColor="Red" />

                        </td>

                    </tr>


                    <tr>
                        <td colspan="2" align="center" style="padding-top: 20px">
                            <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" />
                            <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" />
                            <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" />

                        </td>
                    </tr>

                </table>
            </div>



            <div style="width: 40%;">

                <h3>Search Student</h3>

                <asp:TextBox
                    ID="txtSearch"
                    runat="server">
                </asp:TextBox>


                <asp:Button
                    ID="btnSearch"
                    runat="server"
                    Text="Search" 
                    onClick="btnSearch_Click"
                    CausesValidation="false"/>


                <br />
                <br />


                <h3>Student List</h3>


                <asp:GridView
                    ID="gvStudents"
                    runat="server"
                    Width="100%"
                    Caption="Student List"
                    HorizontalAlign="Center"
                    AutoGenerateColumns="False"
                    BorderWidth="1"
                    DataKeyNames="StudentId" OnSelectedIndexChanged="gvStudents_SelectedIndexChanged">
                    <HeaderStyle BackColor="LightYellow" ForeColor="PaleVioletRed" />
                    <RowStyle BackColor="Tan" ForeColor="Teal" />
                    <AlternatingRowStyle BackColor="Teal" ForeColor="Tan" />

                    <Columns>

                        <asp:BoundField
                            DataField="StudentId"
                            HeaderText="ID"
                            ItemStyle-HorizontalAlign="Center"
                            ReadOnly="true" />

                        <asp:BoundField
                            DataField="StudentName"
                            HeaderText="Name" />

                        <asp:BoundField
                            DataField="Course"
                            HeaderText="Course" />

                        <asp:BoundField
                            DataField="City"
                            HeaderText="City" />
                         <asp:CommandField 
                             ShowSelectButton="true" 
                             HeaderText="Select" />
                         
                    </Columns>

                </asp:GridView>


            </div>
        </div>
    </form>
</body>
</html>
