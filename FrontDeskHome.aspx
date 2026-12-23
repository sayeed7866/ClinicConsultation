<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FrontDeskHome.aspx.cs" Inherits="ClinicConsultation.FrontDeskHome" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Front Desk - Clinic Consultation</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f0f5f9;
            color: #1e293b;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        }

        .clinic-header {
            background: linear-gradient(135deg, #0f766e, #0284c7);
            color: #ffffff;
            padding: 18px 0;
            box-shadow: 0 4px 12px rgba(15, 118, 110, 0.16);
        }

        .clinic-header h1 {
            font-size: 1.35rem;
            font-weight: 600;
            margin: 0;
        }

        .clinic-header p {
            font-size: 0.85rem;
            margin: 3px 0 0;
            opacity: 0.9;
        }

        .dashboard-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            box-shadow: 0 6px 20px rgba(15, 23, 42, 0.06);
            overflow: hidden;
        }

        .dashboard-card-header {
            background-color: #ffffff;
            border-bottom: 1px solid #e2e8f0;
            padding: 16px 22px;
            font-size: 1.05rem;
            font-weight: 600;
            color: #0f172a;
        }

        .dashboard-card-body {
            padding: 20px 22px;
        }

        .form-label-custom {
            font-size: 0.85rem;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
            display: block;
        }

        .gender-group .form-check-input {
            margin-right: 6px;
            cursor: pointer;
        }

        .gender-group label {
            margin-right: 18px;
            font-size: 0.9rem;
            color: #1e293b;
            cursor: pointer;
        }

        .btn-submit-token {
            background: linear-gradient(135deg, #0d9488, #0284c7);
            border: none;
            color: #ffffff;
            font-weight: 600;
            padding: 10px 16px;
            border-radius: 8px;
            transition: opacity 0.2s ease, box-shadow 0.2s ease;
        }

        .btn-submit-token:hover {
            color: #ffffff;
            opacity: 0.95;
            box-shadow: 0 6px 14px rgba(2, 132, 199, 0.24);
        }

        .table-custom thead th {
            background-color: #f1f5f9;
            color: #334155;
            font-size: 0.85rem;
            font-weight: 600;
            border-bottom: 2px solid #cbd5e1;
            white-space: nowrap;
            padding: 12px 14px;
        }

        .table-custom tbody td {
            font-size: 0.9rem;
            color: #1e293b;
            vertical-align: middle;
            white-space: nowrap;
            padding: 11px 14px;
            border-bottom: 1px solid #e2e8f0;
        }

        .table-custom tbody tr:hover {
            background-color: #f8fafc;
        }

        .topbar {
        background: linear-gradient(135deg, #0f766e, #0284c7);
        color: #ffffff;
        padding: 18px 32px;
        box-shadow: 0 4px 12px rgba(15, 118, 110, 0.18);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

        .topbar-left h1 {
            margin: 0;
            font-size: 22px;
            font-weight: 600;
            letter-spacing: 0.3px;
        }
        .topbar-left p {
            margin: 4px 0 0;
            font-size: 13px;
            opacity: 0.9;
        }
        .btn-logout:hover {
            background-color: rgba(255, 255, 255, 0.3);
        }
        .btn-logout {
            display: inline-block;
            padding: 8px 18px;
            background-color: rgba(255, 255, 255, 0.18);
            color: #ffffff;
            text-decoration: none;
            border: 1px solid rgba(255, 255, 255, 0.35);
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            transition: background-color 0.2s ease;
        }


    </style>
</head>
<body>
       <form id="form1" runat="server">
        <div class="topbar">
        <div class="topbar-left">
        <h1>Clinic Consultation System</h1>
        <p>Front Desk &mdash; Patient Registration &amp; Token Queue</p>
             </div>
    <a href="Login.aspx" class="btn-logout">Logout</a>
    </div>


        <main class="container pb-5">
            <div class="row g-4 align-items-start">
                <div class="col-lg-4">
                    <div class="dashboard-card">
                        <div class="dashboard-card-header">
                            New Patient / Token Entry
                        </div>
                        <div class="dashboard-card-body">
                            <div class="mb-3">
                                <asp:Label ID="Label1" runat="server" Text="Patient Name" CssClass="form-label-custom"></asp:Label>
                                <asp:TextBox ID="Txt_p_name" runat="server" CssClass="form-control" placeholder="Enter patient full name"></asp:TextBox>
                            </div>

                            <div class="row g-2 mb-3">
                                <div class="col-sm-5">
                                    <asp:Label ID="Label2" runat="server" Text="Age" CssClass="form-label-custom"></asp:Label>
                                    <asp:TextBox ID="Txt_age" runat="server" CssClass="form-control" placeholder="Age"></asp:TextBox>
                                </div>
                                <div class="col-sm-7">
                                    <asp:Label ID="Label3" runat="server" Text="Phone" CssClass="form-label-custom"></asp:Label>
                                    <asp:TextBox ID="Txt_phone" runat="server" CssClass="form-control" placeholder="Phone number"></asp:TextBox>
                                </div>
                            </div>

                            <div class="mb-3">
                                <asp:Label ID="Label5" runat="server" Text="Gender" CssClass="form-label-custom"></asp:Label>
                                <div class="gender-group pt-1">
                                    <asp:RadioButton ID="RadioButton1" runat="server" GroupName="GenderGroup" Text="Male" CssClass="form-check-input" />
                                    <asp:RadioButton ID="RadioButton2" runat="server" GroupName="GenderGroup" Text="Female" CssClass="form-check-input" />
                                </div>
                            </div>

                            <div class="mb-4">
                                <asp:Label ID="Label4" runat="server" Text="Created date" CssClass="form-label-custom"></asp:Label>
                                <asp:TextBox ID="Txt_c_date" runat="server" CssClass="form-control" placeholder="YYYY-MM-DD or DD/MM/YYYY"></asp:TextBox>
                            </div>
                            <div class="mb-4">
    <asp:Label ID="Label6" runat="server" Text="Doctor" CssClass="form-label-custom"></asp:Label>
    <asp:DropDownList ID="ddlDoctor" runat="server" CssClass="form-select"></asp:DropDownList>
</div>

                            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit" CssClass="btn btn-submit-token w-100" />
                        </div>
                    </div>
                </div>

                <div class="col-lg-8">
                    <div class="dashboard-card">
                        <div class="dashboard-card-header">
                            Patient Queue &amp; Tokens
                        </div>
                        <div class="dashboard-card-body">
                            <div class="table-responsive">
                                <asp:GridView ID="GridView1" runat="server"
                                    AutoGenerateColumns="False"
                                    OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
                                    CssClass="table table-custom mb-0"
                                    GridLines="None"
                                    EmptyDataText="No patient tokens available.">
                                    <Columns>
                                        <asp:BoundField DataField="Consultation_id" HeaderText="Token" />
                                        <asp:BoundField DataField="Patient_name" HeaderText="Patient Name" />
                                        <asp:BoundField DataField="Age" HeaderText="Age" />
                                        <asp:BoundField DataField="Gender" HeaderText="Gender" />
                                        <asp:BoundField DataField="Doctor_name" HeaderText="Doctor" />
                                        <asp:BoundField DataField="Visit_date" HeaderText="Visit Date" />
                                        <asp:BoundField DataField="Status" HeaderText="Status" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </form>
</body>
</html>