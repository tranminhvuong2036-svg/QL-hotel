<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.Register" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký thành viên - HOTEL MS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    
    <style>
        body { 
            background-color: #f0f2f5; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .register-container { 
            max-width: 550px; 
            margin: 40px auto; 
            background: white; 
            padding: 40px; 
            border-radius: 20px; 
            box-shadow: 0 15px 35px rgba(0,0,0,0.1); 
        }
        .form-label { font-size: 0.9rem; color: #495057; }
        .btn-primary { background-color: #0d6efd; border: none; padding: 12px; border-radius: 10px; transition: 0.3s; }
        .btn-primary:hover { background-color: #0b5ed7; transform: translateY(-2px); }
        .hr-text { display: flex; align-items: center; text-align: center; color: #adb5bd; margin: 20px 0; }
        .hr-text::before, .hr-text::after { content: ''; flex: 1; border-bottom: 1px solid #dee2e6; }
        .hr-text:not(:empty)::before { margin-right: .5em; }
        .hr-text:not(:empty)::after { margin-left: .5em; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="register-container">
                <div class="text-center mb-4">
                    <i class="bi bi-person-badge-fill text-primary" style="font-size: 3rem;"></i>
                    <h3 class="fw-bold mt-2">THAM GIA CÙNG CHÚNG TÔI</h3>
                    <p class="text-muted">Đăng ký để trải nghiệm dịch vụ tốt nhất</p>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold"><i class="bi bi-person me-1"></i>Họ và Tên</label>
                    <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" placeholder="VD: Nguyễn Văn A"></asp:TextBox>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold"><i class="bi bi-telephone me-1"></i>Số điện thoại</label>
                        <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control" placeholder="09xxx..."></asp:TextBox>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold"><i class="bi bi-card-text me-1"></i>Số CCCD</label>
                        <asp:TextBox ID="txtCCCD" runat="server" CssClass="form-control" placeholder="12 số..."></asp:TextBox>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold"><i class="bi bi-envelope me-1"></i>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="example@gmail.com"></asp:TextBox>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold"><i class="bi bi-geo-alt me-1"></i>Địa chỉ</label>
                    <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" placeholder="Tỉnh/Thành phố..."></asp:TextBox>
                </div>

                <div class="hr-text">Thông tin tài khoản</div>

                <div class="mb-3">
                    <label class="form-label fw-bold"><i class="bi bi-person-circle me-1"></i>Tên đăng nhập</label>
                    <asp:TextBox ID="txtTaiKhoan" runat="server" CssClass="form-control" placeholder="Nhập username..."></asp:TextBox>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-bold"><i class="bi bi-key me-1"></i>Mật khẩu</label>
                    <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                </div>

                <asp:Button ID="btnRegister" runat="server" Text="XÁC NHẬN ĐĂNG KÝ" CssClass="btn btn-primary w-100 fw-bold shadow-sm" OnClick="btnRegister_Click" />
                
                <div class="mt-4 text-center">
                    <asp:Label ID="lblMessage" runat="server" CssClass="small px-3 py-2 rounded" Visible="false"></asp:Label>
                </div>

                <div class="mt-3 text-center">
                    <p class="text-muted small">Đã có tài khoản? <a href="Login.aspx" class="text-primary fw-bold text-decoration-none">Đăng nhập tại đây</a></p>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>