<%@ Page Title="Quản Lý Loại Phòng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="LoaiPhong.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.menu.LoaiPhong" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-4">
        <%-- Tiêu đề và Điều hướng --%>
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold mb-0">Quản Lý Loại Phòng</h2>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item"><a href="Default.aspx">Hệ thống</a></li>
                    <li class="breadcrumb-item active">Loại phòng</li>
                </ol>
            </nav>
        </div>

        <div class="row">
            <%-- Cột bên trái: Form nhập liệu --%>
            <div class="col-md-4">
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-dark text-white fw-bold py-3">
                        <i class="bi bi-plus-circle me-2"></i>Thông tin loại phòng
                    </div>
                    <div class="card-body">
                        <%-- HiddenField để lưu trữ Mã loại phòng khi ở chế độ Cập nhật --%>
                        <asp:HiddenField ID="hfMaLoai" runat="server" />
                        
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Mã loại phòng</label>
                            <asp:TextBox ID="txtMaLoai" runat="server" CssClass="form-control" placeholder="VD: LP001"></asp:TextBox>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Tên loại phòng</label>
                            <asp:TextBox ID="txtTenLoai" runat="server" CssClass="form-control" placeholder="VD: Phòng Suite VIP"></asp:TextBox>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Số người tối đa</label>
                            <div class="input-group">
                                <asp:TextBox ID="txtSoNguoi" runat="server" CssClass="form-control" TextMode="Number" Text="1"></asp:TextBox>
                                <span class="input-group-text"><i class="bi bi-people"></i></span>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Mô tả chi tiết</label>
                            <asp:TextBox ID="txtMoTa" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Tiện nghi, dịch vụ kèm theo..."></asp:TextBox>
                        </div>
                        
                        <div class="d-grid gap-2">
                            <%-- Nút Lưu đồng bộ với btnSave_Click --%>
                            <asp:Button ID="btnSave" runat="server" Text="Lưu loại phòng" CssClass="btn btn-primary fw-bold w-100" OnClick="btnSave_Click" />
                            <%-- Nút Làm mới đồng bộ với btnReset_Click --%>
                            <asp:Button ID="btnReset" runat="server" Text="Làm mới form" CssClass="btn btn-outline-secondary w-100" OnClick="btnReset_Click" />
                        </div>
                    </div>
                </div>
            </div>

            <%-- Cột bên phải: Danh sách loại phòng --%>
            <div class="col-md-8">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0 fw-bold"><i class="bi bi-table me-2 text-primary"></i>Danh sách hiện có</h5>
                    </div>
                    <div class="card-body p-0">
                        <asp:GridView ID="gvLoaiPhong" runat="server" CssClass="table table-hover align-middle mb-0" 
                            AutoGenerateColumns="False" DataKeyNames="MaLoaiPhong" GridLines="None" 
                            OnRowCommand="gvLoaiPhong_RowCommand">
                            <Columns>
                                <%-- Hiển thị Mã Loại Phòng --%>
                                <asp:BoundField DataField="MaLoaiPhong" HeaderText="Mã Loại" HeaderStyle-CssClass="ps-3" ItemStyle-CssClass="ps-3 fw-bold text-primary" />
                                
                                <%-- Hiển thị Tên Loại Phòng --%>
                                <asp:BoundField DataField="TenLoaiPhong" HeaderText="Tên Loại Phòng" />
                                
                                <%-- Hiển thị Số người tối đa --%>
                                <asp:BoundField DataField="SoNguoiToiDa" HeaderText="Sức chứa" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" />
                                
                                <%-- Hiển thị Mô tả rút gọn --%>
                                <asp:TemplateField HeaderText="Mô tả">
                                    <ItemTemplate>
                                        <div class="text-truncate" style="max-width: 180px;">
                                            <small class="text-muted"><%# Eval("MoTa") %></small>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <%-- Cột Thao tác (Sửa/Xóa) --%>
                                <asp:TemplateField HeaderText="Thao tác" ItemStyle-CssClass="text-end pe-3" HeaderStyle-CssClass="text-end pe-3">
                                    <ItemTemplate>
                                        <%-- Nút Sửa: Truyền chỉ số dòng (DataItemIndex) --%>
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditRow" 
                                            CommandArgument='<%# Container.DataItemIndex %>' CssClass="btn btn-sm btn-light border me-1 text-primary"
                                            ToolTip="Chỉnh sửa">
                                            <i class="bi bi-pencil-square"></i>
                                        </asp:LinkButton>
                                        
                                        <%-- Nút Xóa: Truyền trực tiếp Mã loại phòng --%>
                                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteRow" 
                                            CommandArgument='<%# Eval("MaLoaiPhong") %>' CssClass="btn btn-sm btn-light border text-danger"
                                            OnClientClick="return confirm('Xóa loại phòng này? Thao tác sẽ thất bại nếu đang có phòng thuộc loại này.');"
                                            ToolTip="Xóa">
                                            <i class="bi bi-trash"></i>
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <%-- Hiển thị khi không có dữ liệu --%>
                            <EmptyDataTemplate>
                                <div class="p-5 text-center text-muted">
                                    <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                    Chưa có dữ liệu loại phòng nào trong cơ sở dữ liệu.
                                </div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>