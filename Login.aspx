<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.Login" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hệ thống Quản lý Khách sạn - Đăng nhập</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    
    <style>
        :root { --primary-color: #2e7d32; --hover-color: #1b5e20; }
        body { 
            background: #f4f7f6; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh; display: flex; align-items: center; justify-content: center;
            margin: 0;
        }
        .auth-card { 
            background: #ffffff; padding: 2.5rem; border-radius: 1.2rem; 
            box-shadow: 0 15px 35px rgba(0,0,0,0.08); width: 100%; max-width: 500px;
            border: 1px solid #eee;
        }
        .brand-logo { text-align: center; margin-bottom: 0.5rem; color: var(--primary-color); font-size: 2.5rem; font-weight: 800; }
        .auth-title { font-size: 1.5rem; font-weight: 700; color: #333; text-align: center; margin-bottom: 1.5rem; }
        
        .form-label { font-weight: 600; font-size: 0.85rem; color: #555; }
        .form-control { 
            border-radius: 0.6rem; padding: 0.7rem; border: 1px solid #ced4da; 
            transition: all 0.2s;
        }
        .form-control:focus { border-color: var(--primary-color); box-shadow: 0 0 0 0.2rem rgba(46, 125, 50, 0.15); }
        
        .btn-auth { 
            background-color: var(--primary-color); color: white; border-radius: 0.6rem; 
            padding: 0.8rem; font-weight: 700; border: none; width: 100%; 
            margin-top: 1rem; transition: all 0.3s;
        }
        .btn-auth:hover { background-color: var(--hover-color); color: #fff; transform: translateY(-1px); }
        
        .auth-link { color: var(--primary-color); text-decoration: none; font-weight: 600; }
        .footer-text { text-align: center; margin-top: 1.5rem; font-size: 0.9rem; color: #777; }
        .bg-light-read { background-color: #e9ecef !important; cursor: not-allowed; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <div class="container d-flex justify-content-center px-3">
            <div class="auth-card">
                <div class="brand-logo">
                    <i class="bi bi-shield-lock-fill"></i> HOTEL MS
                </div>

                <asp:MultiView ID="mvAuth" runat="server" ActiveViewIndex="0">
                    
                    <%-- VIEW 0: ĐĂNG NHẬP --%>
                    <asp:View ID="vLogin" runat="server">
                        <h1 class="auth-title">Chào mừng trở lại!</h1>
                        
                        <div class="mb-3">
                            <label class="form-label">Tài khoản</label>
                            <asp:TextBox ID="txtLoginUser" runat="server" CssClass="form-control" placeholder="Tên đăng nhập..."></asp:TextBox>
                        </div>
                        
                        <div class="mb-3">
                            <div class="d-flex justify-content-between align-items-center">
                                <label class="form-label mb-0">Mật khẩu</label>
                                <asp:LinkButton ID="btnGoForgot" runat="server" CssClass="small text-muted text-decoration-none" OnClick="btnGoForgot_Click" CausesValidation="false">Quên mật khẩu?</asp:LinkButton>
                            </div>
                            <asp:TextBox ID="txtLoginPass" runat="server" CssClass="form-control mt-1" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                        </div>
                        
                        <asp:Button ID="btnLogin" runat="server" Text="ĐĂNG NHẬP" CssClass="btn-auth shadow-sm" OnClick="btnLogin_Click" />
                        
                        <div class="footer-text">
                            Bạn là khách mới? 
                            <asp:LinkButton ID="btnGoRegister" runat="server" OnClick="btnGoRegister_Click" CssClass="auth-link" CausesValidation="false">Tạo tài khoản</asp:LinkButton>
                        </div>
                    </asp:View>

                    <%-- VIEW 1: ĐĂNG KÝ --%>
                    <asp:View ID="vRegister" runat="server">
                        <h1 class="auth-title">Đăng ký thành viên</h1>
                        
                        <div class="row g-2 mb-2">
                            <div class="col-5">
                                <label class="form-label">Mã KH</label>
                                <asp:TextBox ID="txtRegMaKH" runat="server" CssClass="form-control bg-light-read" ReadOnly="true"></asp:TextBox>
                            </div>
                            <div class="col-7">
                                <label class="form-label">Họ tên</label>
                                <asp:TextBox ID="txtRegTen" runat="server" CssClass="form-control" placeholder="Họ và tên..."></asp:TextBox>
                            </div>
                        </div>

                        <div class="row g-2 mb-2">
                            <div class="col-6">
                                <label class="form-label">Số điện thoại</label>
                                <asp:TextBox ID="txtRegSDT" runat="server" CssClass="form-control" placeholder="09xx..."></asp:TextBox>
                            </div>
                            <div class="col-6">
                                <label class="form-label">Số CCCD</label>
                                <asp:TextBox ID="txtRegCCCD" runat="server" CssClass="form-control" placeholder="12 số..."></asp:TextBox>
                            </div>
                        </div>

                        <div class="mb-2">
                            <label class="form-label">Email</label>
                            <asp:TextBox ID="txtRegEmail" runat="server" CssClass="form-control" placeholder="email@example.com" TextMode="Email"></asp:TextBox>
                        </div>

                        <div class="mb-2">
                            <label class="form-label">Địa chỉ</label>
                            <asp:TextBox ID="txtRegDiaChi" runat="server" CssClass="form-control" placeholder="Tỉnh/Thành phố hiện tại..."></asp:TextBox>
                        </div>
                        <a href="About.aspx.cs">About.aspx.cs</a>
                        <div class="mb-2">
                            <label class="form-label">Tên đăng nhập</label>
                            <asp:TextBox ID="txtRegUser" runat="server" CssClass="form-control" placeholder="Tên tài khoản mới"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Mật khẩu</label>
                            <asp:TextBox ID="txtRegPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                        </div>
                        
                        <asp:Button ID="btnRegister" runat="server" Text="XÁC NHẬN ĐĂNG KÝ" CssClass="btn-auth shadow-sm" OnClick="btnRegister_Click" />
                        
                        <div class="footer-text">
                            <asp:LinkButton ID="btnBackLogin" runat="server" OnClick="btnBackLogin_Click" CssClass="text-muted text-decoration-none small" CausesValidation="false">
                                <i class="bi bi-arrow-left"></i> Quay lại Đăng nhập
                            </asp:LinkButton>
                        </div>
                    </asp:View>

                    <%-- VIEW 2: QUÊN MẬT KHẨU --%>
                    <asp:View ID="vForgot" runat="server">
                        <h1 class="auth-title">Khôi phục mật khẩu</h1>
                        <p class="text-center text-muted mb-4 small">Nhập email bạn đã dùng để đăng ký tài khoản.</p>
                        
                        <div class="mb-4">
                            <label class="form-label">Email xác thực</label>
                            <asp:TextBox ID="txtForgotEmail" runat="server" CssClass="form-control" placeholder="email@example.com" TextMode="Email"></asp:TextBox>
                        </div>
                        
                        <asp:Button ID="btnResetPass" runat="server" Text="LẤY LẠI MẬT KHẨU" CssClass="btn-auth shadow-sm" OnClick="btnResetPass_Click" />
                        
                        <div class="footer-text">
                            <asp:LinkButton ID="btnBackLogin2" runat="server" OnClick="btnBackLogin_Click" CssClass="text-muted text-decoration-none small" CausesValidation="false">Quay về Đăng nhập</asp:LinkButton>
                        </div>
            </div>
        </div>
    </form>
</body>
</html>