<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PrescriptionPrint.aspx.cs" Inherits="ClinicConsultation.PrescriptionPrint" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Prescription Print</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f0f5f9;
        }
        .rx-card {
            max-width: 780px;
            margin: 40px auto;
            border: 1px solid #cbd5e1;
            border-radius: 12px;
            overflow: hidden;
        }
        .rx-header {
            background: linear-gradient(135deg, #0f766e, #0284c7);
            color: #ffffff;
        }
        .rx-symbol {
            font-size: 26px;
            font-weight: 700;
            color: #0f766e;
        }
        .info-box {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
        }
        
        @media print {
            body {
                background-color: #ffffff !important;
            }
            .rx-card {
                margin: 0;
                border: none;
                box-shadow: none !important;
                max-width: 100%;
            }
            .no-print {
                display: none !important;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="card shadow-sm rx-card">
                <!-- Header -->
                <div class="card-header rx-header py-3 px-4 d-flex justify-content-between align-items-center">
                    <div>
                        <h3 class="mb-0 fw-bold">Aspire Medical Centre Ayanchery</h3>
                        <small class="opacity-75">Medical Centers,  Family Practice Services,  Hospitals</small>
                    </div>
                    <div class="text-end">
                        <asp:Label ID="lblConsultId" runat="server" CssClass="badge bg-light text-dark fs-6 px-3 py-2"></asp:Label>
                    </div>
                </div>

                <!-- Body -->
                <div class="card-body p-4">
                    <!-- Patient & Doctor Details -->
                    <div class="info-box p-3 mb-4">
                        <div class="row g-2">
                            <div class="col-md-6">
                                <asp:Label ID="lblPatientName" runat="server" CssClass="d-block fw-semibold text-dark"></asp:Label>
                            </div>
                            <div class="col-md-6 text-md-end">
                                <asp:Label ID="lblDoctor" runat="server" CssClass="d-block fw-semibold text-primary"></asp:Label>
                            </div>
                            <div class="col-md-4">
                                <asp:Label ID="lblAge" runat="server" CssClass="d-block text-secondary"></asp:Label>
                            </div>
                            <div class="col-md-4">
                                <asp:Label ID="lblGender" runat="server" CssClass="d-block text-secondary"></asp:Label>
                            </div>
                            <div class="col-md-4 text-md-end">
                                <asp:Label ID="lblDate" runat="server" CssClass="d-block text-secondary"></asp:Label>
                            </div>
                            <div class="col-12">
                                <asp:Label ID="lblPhone" runat="server" CssClass="d-block text-secondary"></asp:Label>
                            </div>
                        </div>
                    </div>

                    <!-- Clinical Notes -->
                    <div class="mb-3 pb-3 border-bottom">
                        <asp:Label ID="lblSymptoms" runat="server" CssClass="d-block fs-6 text-dark"></asp:Label>
                    </div>

                    <div class="mb-4 pb-3 border-bottom">
                        <asp:Label ID="lblDiagnosis" runat="server" CssClass="d-block fs-6 text-dark"></asp:Label>
                    </div>

                    <!-- Prescription Section -->
                    <div class="p-3 rounded border border-success-subtle bg-success-subtle bg-opacity-25">
                        <div class="rx-symbol mb-2">Rx</div>
                        <asp:Label ID="lblPrescription" runat="server" CssClass="d-block fs-5 fw-semibold text-dark"></asp:Label>
                    </div>

                    <!-- Signature Area -->
                    <div class="row mt-5 pt-3">
                        <div class="col-6">
                            <small class="text-muted">Aspire Medical Centre, Ayanchery &bull; Computer-generated prescription</small>
                        </div>
                        <div class="col-6 text-end">
                            <div class="d-inline-block border-top border-dark px-4 pt-1">
                                <small class="fw-semibold">Doctor's Signature</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Buttons (Hidden during Print) -->
                <div class="card-footer bg-white py-3 px-4 d-flex justify-content-between no-print">
                    <a href="DoctorHome.aspx" class="btn btn-outline-secondary">Back to Dashboard</a>
                    <button type="button" class="btn btn-primary px-4" onclick="window.print();">Print Prescription</button>
                </div>
            </div>
        </div>
    </form>
</body>
</html>