<%@ Page Title="Quản Lý Nhân Viên" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NhanVien.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.NhanVien" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-dark">
            <i class="bi bi-people-fill me-2"></i>Quản Lý Nhân Viên
        </h2>
        <asp:Button ID="btnReset" runat="server" Text="Làm mới biểu mẫu" CssClass="btn btn-outline-secondary shadow-sm" OnClick="btnReset_Click" />
    </div>

    <div class="row">
        <div class="col-md-4">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-primary text-white py-3">
                    <h5 class="mb-0 fw-bold"><i class="bi bi-person-plus-fill me-2"></i>Thông tin chi tiết</h5>
                </div>
                <div class="card-body">
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-uppercase text-muted">Mã nhân viên</label>
                        <asp:TextBox ID="txtMaNV" runat="server" CssClass="form-control" placeholder="VD: NV01"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-uppercase text-muted">Họ tên</label>
                        <asp:TextBox ID="txtTenNV" runat="server" CssClass="form-control" placeholder="Nhập tên nhân viên..."></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-uppercase text-muted">Số điện thoại</label>
                        <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control" placeholder="09xxxxxxxx"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnLuu" runat="server" Text="LƯU THÔNG TIN" CssClass="btn btn-primary w-100 py-2 mt-2 fw-bold" OnClick="btnLuu_Click" />
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-white py-3 border-bottom">
                    <h5 class="mb-0 fw-bold text-primary"><i class="bi bi-list-ul me-2"></i>Danh sách nhân viên</h5>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <asp:GridView ID="gvNhanVien" runat="server" AutoGenerateColumns="False" 
                            CssClass="table table-hover align-middle mb-0" GridLines="None" OnRowCommand="gvNhanVien_RowCommand">
                            <HeaderStyle CssClass="table-light py-3 text-secondary" />
                            <Columns>
                                <asp:BoundField DataField="MaNV" HeaderText="MÃ NV" ItemStyle-CssClass="fw-bold ps-4" />
                                <asp:BoundField DataField="TenNV" HeaderText="HỌ TÊN" />
                                <asp:BoundField DataField="DienThoai" HeaderText="SỐ ĐIỆN THOẠI" />
                                
                                <asp:TemplateField HeaderText="THAO TÁC">
                                    <ItemStyle CssClass="text-end pe-4" />
                                    <HeaderStyle CssClass="text-end pe-4" />
                                    <ItemTemplate>
                                        <asp:LinkButton runat="server" CommandName="SuaNV" CommandArgument='<%# Eval("MaNV") %>' 
                                            CssClass="btn btn-sm btn-outline-info me-1" ToolTip="Chỉnh sửa">
                                            <i class="bi bi-pencil-square"></i>
                                        </asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="XoaNV" CommandArgument='<%# Eval("MaNV") %>' 
                                            CssClass="btn btn-sm btn-outline-danger" ToolTip="Xóa"
                                            OnClientClick="return confirm('Bạn có chắc chắn muốn xóa nhân viên này?');">
                                            <i class="bi bi-trash"></i>
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="p-5 text-center text-muted">
                                    <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                    Chưa có dữ liệu nhân viên.
                                </div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>