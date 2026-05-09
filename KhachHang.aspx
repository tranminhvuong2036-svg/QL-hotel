<%@ Page Title="Quản Lý Khách Hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="KhachHang.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.KhachHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center">
            <h2 class="text-primary fw-bold text-uppercase">
                <i class="fa-solid fa-users-gear me-2"></i>Quản Lý Thông Tin Khách Hàng
            </h2>
            <asp:Label ID="lblThongBao" runat="server" Text="" CssClass="p-2 rounded"></asp:Label>
        </div>
        <hr />

        <%-- Panel Nhập Liệu: Sẽ bị ẩn nếu Session["Role"] == "KH" --%>
        <asp:Panel ID="pnlNhapLieu" runat="server" CssClass="card shadow-sm p-4 mb-4 border-0 bg-light">
            <h5 class="card-title text-secondary fw-bold mb-3">
                <i class="fa-solid fa-user-plus me-2"></i>Thêm Khách Hàng Mới
            </h5>
            <div class="row g-3">
                <div class="col-md-3">
                    <label class="form-label fw-bold small">Mã khách hàng:</label>
                    <asp:TextBox ID="txtMaKH" runat="server" CssClass="form-control shadow-sm" placeholder="Ví dụ: KH001"></asp:TextBox>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-bold small">Họ và tên:</label>
                    <asp:TextBox ID="txtTenKH" runat="server" CssClass="form-control shadow-sm" placeholder="Nhập tên khách hàng"></asp:TextBox>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-bold small">Số điện thoại:</label>
                    <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control shadow-sm" placeholder="Ví dụ: 090xxxxxxx"></asp:TextBox>
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <asp:Button ID="btnLuu" runat="server" Text="Lưu Thông Tin" 
                        CssClass="btn btn-success w-100 fw-bold shadow-sm" OnClick="btnLuu_Click" />
                </div>
            </div>
        </asp:Panel>

        <%-- Bảng danh sách khách hàng --%>
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3">
                <h5 class="card-title text-secondary fw-bold mb-0">
                    <i class="fa-solid fa-list me-2"></i>Danh Sách Khách Hàng Hiện Tại
                </h5>
            </div>
            <div class="card-body p-0">
                <asp:GridView ID="gvKhachHang" runat="server" CssClass="table table-hover table-striped mb-0" 
                    AutoGenerateColumns="False" OnRowCommand="gvKhachHang_RowCommand" 
                    GridLines="None" HeaderStyle-CssClass="table-dark">
                    <Columns>
                        <asp:BoundField DataField="MaKH" HeaderText="Mã KH" ItemStyle-CssClass="fw-bold text-primary" />
                        <asp:BoundField DataField="TenKH" HeaderText="Tên Khách Hàng" />
                        <asp:BoundField DataField="DienThoai" HeaderText="Điện Thoại" />
                        
                        <%-- Cột Thao tác: Lưu ý sử dụng TemplateField để dễ tùy chỉnh --%>
                        <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-center" ItemStyle-CssClass="text-center">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnXoa" runat="server" 
                                    CommandName="XoaKH" 
                                    CommandArgument='<%# Eval("MaKH") %>' 
                                    OnClientClick="return confirm('Bạn có chắc chắn muốn xóa khách hàng này? Thao tác này không thể hoàn tác!');"
                                    CssClass="btn btn-outline-danger btn-sm px-3">
                                    <i class="fa-solid fa-trash-can me-1"></i> Xóa
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="text-center py-4 text-muted">
                            <i class="fa-solid fa-inbox fa-3x mb-2"></i>
                            <p>Không có dữ liệu khách hàng nào được tìm thấy.</p>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>
    </div>

    <style>
        /* Tùy chỉnh nhẹ giao diện GridView */
        .table thead th {
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border: none;
        }
        .table tbody td {
            vertical-align: middle;
            font-size: 0.95rem;
        }
        .card {
            border-radius: 12px;
            overflow: hidden;
        }
    </style>
</asp:Content>