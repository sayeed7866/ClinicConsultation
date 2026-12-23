<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DoctorHome.aspx.cs" Inherits="ClinicConsultation.DoctorHome" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Doctor Consultation Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f5f9;
            color: #1e293b;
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

        .topbar h1 {
            margin: 0;
            font-size: 22px;
            font-weight: 600;
            letter-spacing: 0.3px;
        }

        .topbar p {
            margin: 4px 0 0;
            font-size: 13px;
            opacity: 0.9;
        }

        .topbar-left h1 {
            margin: 0;
            font-size: 22px;
            font-weight: 600;
            letter-spacing: 0.3px;

        .topbar-left p {
            margin: 4px 0 0;
            font-size: 13px;
            opacity: 0.9;
}
}

        .container {
            max-width: 1240px;
            margin: 28px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 380px 1fr;
            gap: 24px;
            align-items: start;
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
        .btn-logout:hover {
            background-color: rgba(255, 255, 255, 0.3);
}

        .card {
            background-color: #ffffff;
            border-radius: 14px;
            padding: 22px 24px;
            box-shadow: 0 6px 20px rgba(15, 23, 42, 0.06);
            border: 1px solid #e2e8f0;
        }

        .card-title {
            margin: 0 0 16px;
            font-size: 17px;
            font-weight: 600;
            color: #0f172a;
            padding-bottom: 10px;
            border-bottom: 1px solid #e2e8f0;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label,
        .form-group span {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
        }

        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            font-family: inherit;
            color: #0f172a;
            background-color: #f8fafc;
            transition: border-color 0.2s ease, box-shadow 0.2s ease, background-color 0.2s ease;
        }

        .form-control:focus {
            outline: none;
            background-color: #ffffff;
            border-color: #0284c7;
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15);
        }

        .btn-complete {
            width: 100%;
            padding: 11px 16px;
            background: linear-gradient(135deg, #0d9488, #0284c7);
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.12s ease, box-shadow 0.2s ease, opacity 0.2s ease;
        }

        .btn-complete:hover {
            opacity: 0.96;
            box-shadow: 0 6px 14px rgba(2, 132, 199, 0.25);
        }

        .btn-complete:active {
            transform: translateY(1px);
        }

        .selected-banner {
            display: block;
            margin-top: 14px;
            padding: 10px 12px;
            border-radius: 8px;
            background-color: #ecfdf5;
            color: #047857 !important;
            font-size: 13px;
            font-weight: 600;
        }

        .selected-banner:empty {
            display: none;
        }

        .table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        .grid-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        .grid-table th {
            background-color: #f1f5f9;
            color: #334155;
            font-weight: 600;
            text-align: left;
            padding: 12px 14px;
            border-bottom: 2px solid #cbd5e1;
            white-space: nowrap;
        }

        .grid-table td {
            padding: 11px 14px;
            border-bottom: 1px solid #e2e8f0;
            color: #1e293b;
            white-space: nowrap;
        }

        .grid-table tr:hover td {
            background-color: #f8fafc;
        }

        .grid-table a {
            display: inline-block;
            padding: 5px 12px;
            background-color: #e0f2fe;
            color: #0369a1;
            text-decoration: none;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            transition: background-color 0.2s ease, color 0.2s ease;
        }

        .grid-table a:hover {
            background-color: #0284c7;
            color: #ffffff;
        }

        .row-selected td {
            background-color: #d1fae5 !important;
            font-weight: 600;
            color: #064e3b !important;
        }

        @media (max-width: 900px) {
            .container {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="topbar">
    <div class="topbar-left">
        <h1>Clinic Consultation System</h1>
        <p>Doctor Home &mdash; Waiting Queue &amp; Consultation Entry</p>
    </div>

    <a href="Login.aspx" class="btn-logout">Logout</a>
</div>

        <div class="container">
            <div class="card">
                <h2 class="card-title">Consultation Details</h2>

                <div class="form-group">
                    <asp:Label ID="Label1" runat="server" Text="Symptoms"></asp:Label>
                    <asp:TextBox ID="Txt_Symptoms" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter patient symptoms..."></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:Label ID="Label2" runat="server" Text="Diagnosis"></asp:Label>
                    <asp:TextBox ID="TxtDiagnosis" runat="server" CssClass="form-control" placeholder="Enter diagnosis..." TextMode="MultiLine"></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:Label ID="Label3" runat="server" Text="Prescription"></asp:Label>
                    <asp:TextBox ID="TxtPrescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter medicines & dosage..."></asp:TextBox>
                </div>

                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Complete Consultation" CssClass="btn-complete" />

                <asp:Label ID="lblSelected" runat="server" CssClass="selected-banner"></asp:Label>
            </div>

            <div class="card">
                <h2 class="card-title">Waiting Patients</h2>
                <div class="table-wrap">
                    <asp:GridView ID="GridView1" runat="server"
                        AutoGenerateColumns="False"
                        DataKeyNames="Consultation_id"
                        OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
                        CssClass="grid-table"
                        GridLines="None"
                        EmptyDataText="No patients currently waiting.">
                        <SelectedRowStyle CssClass="row-selected" />
                        <Columns>
                            <asp:CommandField ShowSelectButton="True" SelectText="Select" />
                            <asp:BoundField DataField="Consultation_id" HeaderText="Token" />
                            <asp:BoundField DataField="Patient_name" HeaderText="Patient Name" />
                            <asp:BoundField DataField="Age" HeaderText="Age" />
                            <asp:BoundField DataField="Gender" HeaderText="Gender" />
                            <asp:BoundField DataField="Visit_date" HeaderText="Visit Date" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
        <div class="card">
            <h2 class="card-title"> Completed Consultations </h2>
            <div class="table-wrap">
                <asp:GridView ID="GridView2" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="Consultation_id"
                    OnSelectedIndexChanged="GridView2_SelectedIndexChanged"
                    OnRowCommand="GridView2_RowCommand"
                    CssClass="grid-table"
                    GridLines="None"
                    EmptyDataText="No completed consultations yet">
                    
            <SelectedRowStyle CssClass="row-selected" />
            <Columns>
                <asp:TemplateField>
    <ItemTemplate>
        <asp:LinkButton runat="server" CommandArgument='<%# Eval("Patient_id") %>' onclick="Unnamed_Click">Edit</asp:LinkButton>                      
    </ItemTemplate>
</asp:TemplateField>
                     <asp:BoundField DataField="Consultation_id" HeaderText="Token" />
                     <asp:BoundField DataField="Patient_name" HeaderText="Patient Name" />
                     <asp:BoundField DataField="Age" HeaderText="Age" />
                     <asp:BoundField DataField="Gender" HeaderText="Gender" />
                     <asp:BoundField DataField="Visit_date" HeaderText="Visit Date" />
                     <asp:BoundField DataField="Status" HeaderText="Status" />
                     <asp:BoundField DataField="Symptoms" HeaderText="Symptoms" />
                     <asp:BoundField DataField="Diagnosis" HeaderText="Diagnosis" />
                     <asp:BoundField DataField="Prescription" HeaderText="Prescription" />
                <asp:TemplateField HeaderText="Print">
    <ItemTemplate>
        <asp:LinkButton ID="lnkPrint" runat="server"
            CommandName="PrintRx"
            CommandArgument='<%# Eval("Consultation_id") %>'>Print</asp:LinkButton>
    </ItemTemplate>
</asp:TemplateField>
                </Columns>
                   
                    </asp:GridView>
                </div>
        </div>
    </form>
</body>
</html>