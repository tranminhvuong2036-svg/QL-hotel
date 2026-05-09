<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.Admin" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <title>Quản Lý Khách Sạn - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .sidebar { background-color: #6f42c1; min-height: 100vh; color: white; padding-top: 20px; position: fixed; }
        .sidebar .nav-link { color: rgba(255,255,255,0.8); margin-bottom: 5px; padding: 12px 20px; transition: 0.3s; }
        .sidebar .nav-link:hover, .sidebar .nav-link.active { background: rgba(255,255,255,0.2); color: white; border-radius: 5px; }
        
        .main-content { margin-left: 16.666667%; } /* Bù đắp cho sidebar fixed */
        .main-card { background: white; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); padding: 30px; margin-bottom: 30px; }
        
        .section-title { 
            color: #6f42c1; 
            font-weight: bold; 
            border-bottom: 2px solid #eee; 
            padding-bottom: 10px; 
            margin-bottom: 25px; 
            text-transform: uppercase; 
            font-size: 0.85rem; 
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .action-icons .btn { border: none; background: transparent; font-size: 1.1rem; color: #6c757d; }
        .action-icons .btn:hover { color: #6f42c1; }

        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .gv-header { background-color: #f8f9fa !important; color: #6f42c1 !important; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <div class="container-fluid">
            <div class="row">
                <nav class="col-md-2 d-none d-md-block sidebar shadow">
                    <div class="text-center mb-4">
                        <h5 class="fw-bold text-white"><i class="bi bi-building"></i> QUẢN LÝ HOTEL</h5>
                    </div>
                    <div class="nav flex-column px-2">
                        <asp:LinkButton ID="lnkPhong" runat="server" CssClass="nav-link active" OnClick="Menu_Click" CommandArgument="phong"><i class="bi bi-door-open"></i> Quản lý Phòng</asp:LinkButton>
                        <asp:LinkButton ID="lnkDichVu" runat="server" CssClass="nav-link" OnClick="Menu_Click" CommandArgument="dichvu"><i class="bi bi-box"></i> Dịch vụ</asp:LinkButton>
                        <asp:LinkButton ID="lnkKhach" runat="server" CssClass="nav-link" OnClick="Menu_Click" CommandArgument="khachhang"><i class="bi bi-people"></i> Khách hàng</asp:LinkButton>
                        <asp:LinkButton ID="lnkHoaDon" runat="server" CssClass="nav-link" OnClick="Menu_Click" CommandArgument="hoadon"><i class="bi bi-receipt"></i> Hóa đơn</asp:LinkButton>
                        <hr class="mx-2 border-light">
                        <asp:LinkButton ID="btnLogout" runat="server" CssClass="nav-link text-warning" OnClick="btnLogout_Click"><i class="bi bi-box-arrow-right"></i> Đăng xuất</asp:LinkButton>
                    </div>
                </nav>

                <main class="col-md-10 ms-sm-auto px-md-4 py-4 main-content">
                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                            
                            <div class="main-card">
                                <div class="section-title">
                                    <span><i class="bi bi-shield-lock"></i> PHẦN 1 - THÔNG TIN TÀI KHOẢN ĐĂNG NHẬP</span>
                                    <div class="action-icons">
                                        <button type="button" class="btn btn-sm" title="Hướng dẫn"><i class="bi bi-question-circle"></i></button>
                                        <button type="button" class="btn btn-sm" title="Cài đặt"><i class="bi bi-gear"></i></button>
                                    </div>
                                </div>

                                <div class="row mb-4">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small fw-bold text-muted">Tên Đăng Nhập *</label>
                                        <asp:TextBox ID="txtTaiKhoan" runat="server" CssClass="form-control" placeholder="Ví dụ: admin123"></asp:TextBox>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small fw-bold text-muted">Mật Khẩu *</label>
                                        <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                    </div>
                                </div>

                                <div class="section-title">
                                    <span><i class="bi bi-person-vcard"></i> PHẦN 2 - THÔNG TIN CHI TIẾT CÁ NHÂN</span>
                                </div>
                                <div class="row mb-3">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small fw-bold text-muted">Họ và Tên *</label>
                                        <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" placeholder="Nguyễn Văn A"></asp:TextBox>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small fw-bold text-muted">Số Điện Thoại</label>
                                        <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control" placeholder="090..."></asp:TextBox>
                                    </div>
                                </div>

                                <div class="text-end border-top pt-3">
                                    <asp:Label ID="lblThongBao" runat="server" CssClass="text-danger me-3 small"></asp:Label>
                                    <asp:Button ID="btnLuu" runat="server" Text="Lưu dữ liệu" CssClass="btn text-white px-5 shadow-sm" OnClick="btnLuu_Click" style="background-color:#6f42c1;" />
                                </div>
                            </div>

                            <div class="table-container">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="fw-bold mb-0 text-secondary" style="font-size: 1.1rem;">
                                        <i class="bi bi-list-stars text-primary"></i> 
                                        <asp:Label ID="lblTitle" runat="server" Text="Danh sách phòng hiện tại"></asp:Label>
                                    </h5>
                                </div>
                                <div class="table-responsive">
                                    <asp:GridView ID="gvAdmin" runat="server" CssClass="table table-hover align-middle border-0" AutoGenerateColumns="true" GridLines="None">
                                        <HeaderStyle CssClass="gv-header small text-uppercase" />
                                        <RowStyle CssClass="small" />
                                    </asp:GridView>
                                </div>
                            </div>

                        </ContentTemplate>
                    </asp:UpdatePanel>
                </main>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>