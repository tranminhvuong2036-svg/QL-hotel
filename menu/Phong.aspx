<%@ Page Title="Quản Lý Phòng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Phong.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.menu.Phong" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <style>
        .table-img { width: 65px; height: 45px; object-fit: cover; border-radius: 6px; transition: all 0.3s ease; }
        .table-img:hover { transform: scale(3); cursor: pointer; z-index: 1000; position: relative; box-shadow: 0 5px 15px rgba(0,0,0,0.3); }
        .card { border-radius: 12px; border: none; }
        .sticky-form { position: sticky; top: 80px; }
        .fw-bold-price { color: #dc3545; font-weight: 700; font-size: 0.95rem; }
        .form-label { margin-bottom: 0.3rem; font-size: 0.85rem; }
        .badge-status { font-size: 0.7rem; letter-spacing: 0.5px; }
        .table thead th { background-color: #f8f9fa; text-transform: uppercase; font-size: 0.75rem; color: #6c757d; }
    </style>

    <div class="container-fluid py-4">
        <%-- TIÊU ĐỀ TRANG --%>
        <div class="d-flex justify-content-between align-items-center mb-4 px-2">
            <div>
                <h3 class="fw-bold mb-0 text-dark text-uppercase"><i class="bi bi-door-open-fill me-2 text-primary"></i>Hệ Thống Quản Lý Phòng</h3>
                <p class="text-muted small mb-0">Cập nhật và theo dõi danh sách phòng khách sạn thời gian thực</p>
            </div>
            <div class="text-end">
                <span class="badge bg-primary px-3 py-2 rounded-pill shadow-sm">
                    <i class="bi bi-person-badge me-1"></i> <asp:Literal ID="litUser" runat="server" Text="Quản trị viên"></asp:Literal>
                </span>
            </div>
        </div>

        <div class="row">
            <%-- CỘT TRÁI: FORM NHẬP LIỆU (Sticky) --%>
            <div class="col-xl-4 col-lg-5">
                <div class="card shadow-sm mb-4 sticky-form">
                    <div class="card-header bg-dark text-white fw-bold py-3">
                        <i class="bi bi-pencil-square me-2 text-warning"></i>THIẾT LẬP THÔNG TIN PHÒNG
                    </div>
                    <div class="card-body p-4">
                        <asp:UpdatePanel ID="upForm" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <asp:HiddenField ID="hfIsEdit" runat="server" Value="false" />
                                
                                <div class="mb-3">
                                    <label class="form-label fw-bold">Mã phòng <span class="text-danger">*</span></label>
                                    <asp:TextBox ID="txtMaPhong" runat="server" CssClass="form-control shadow-sm" placeholder="Ví dụ: P101"></asp:TextBox>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-bold">Tên phòng hiển thị</label>
                                    <asp:TextBox ID="txtTenPhong" runat="server" CssClass="form-control shadow-sm" placeholder="Ví dụ: Deluxe Sea View 101"></asp:TextBox>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-bold">Loại phòng</label>
                                    <asp:DropDownList ID="ddlLoaiPhong" runat="server" CssClass="form-select shadow-sm" 
                                        AutoPostBack="true" OnSelectedIndexChanged="ddlLoaiPhong_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </div>

                                <div class="row">
                                    <div class="col-6 mb-3">
                                        <label class="form-label fw-bold">Vị trí (Tầng)</label>
                                        <asp:TextBox ID="txtTang" runat="server" CssClass="form-control shadow-sm" TextMode="Number"></asp:TextBox>
                                    </div>
                                    <div class="col-6 mb-3">
                                        <label class="form-label fw-bold">Giá thuê (đ/Đêm)</label>
                                        <asp:TextBox ID="txtGiaPhong" runat="server" CssClass="form-control fw-bold text-danger bg-light" ReadOnly="true"></asp:TextBox>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-bold">Trạng thái phòng</label>
                                    <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select shadow-sm">
                                        <asp:ListItem Value="Trong">🟢 Còn trống (Sẵn sàng)</asp:ListItem>
                                        <asp:ListItem Value="DangO">🔴 Đang có khách</asp:ListItem>
                                        <asp:ListItem Value="SuaChua">🟠 Đang bảo trì</asp:ListItem>
                                        <asp:ListItem Value="DonDep">🔵 Đang dọn dẹp</asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-bold">Mô tả chi tiết</label>
                                    <asp:TextBox ID="txtMoTa" runat="server" CssClass="form-control shadow-sm" TextMode="MultiLine" Rows="3" placeholder="Nhập tiện ích: Wifi, Tủ lạnh, Ban công..."></asp:TextBox>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-bold">Hình ảnh đại diện</label>
                                    <asp:FileUpload ID="fuHinhAnh" runat="server" CssClass="form-control form-control-sm shadow-sm" />
                                    <div class="form-text mt-1" style="font-size: 0.75rem;">Định dạng hỗ trợ: JPG, PNG, WEBP.</div>
                                </div>

                                <hr />

                                <div class="row g-2 mt-2">
                                    <div class="col-8">
                                        <asp:Button ID="btnSave" runat="server" Text="Lưu dữ liệu" CssClass="btn btn-primary fw-bold w-100 py-2 shadow-sm" OnClick="btnSave_Click" />
                                    </div>
                                    <div class="col-4">
                                        <asp:Button ID="btnReset" runat="server" Text="Hủy" CssClass="btn btn-light border w-100 py-2" OnClick="btnReset_Click" />
                                    </div>
                                </div>
                            </ContentTemplate>
                            <Triggers>
                                <%-- Rất quan trọng: Phải Full PostBack để Upload được file --%>
                                <asp:PostBackTrigger ControlID="btnSave" />
                            </Triggers>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div>

            <%-- CỘT PHẢI: DANH SÁCH PHÒNG --%>
            <div class="col-xl-8 col-lg-7">
                <div class="card shadow-sm overflow-hidden">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h5 class="mb-0 fw-bold text-primary">
                            <i class="bi bi-grid-3x3-gap-fill me-2"></i>DANH SÁCH PHÒNG HIỆN CÓ
                        </h5>
                        <div class="input-group input-group-sm" style="width: 250px;">
                            <span class="input-group-text bg-light border-end-0"><i class="bi bi-search"></i></span>
                            <input type="text" class="form-control border-start-0 bg-light" placeholder="Tìm nhanh..." id="quickSearch">
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <asp:UpdatePanel ID="upGrid" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <div class="table-responsive">
                                    <asp:GridView ID="gvPhong" runat="server" CssClass="table table-hover align-middle mb-0" 
                                        AutoGenerateColumns="False" DataKeyNames="MaPhong" GridLines="None" 
                                        OnRowCommand="gvPhong_RowCommand">
                                        <Columns>
                                            <%-- CỘT ẢNH --%>
                                            <asp:TemplateField HeaderText="Ảnh" ItemStyle-CssClass="ps-3" HeaderStyle-CssClass="ps-3">
                                                <ItemTemplate>
                                                    <img src='<%# ResolveUrl("~/Content/img/phong/" + (Eval("HinhAnh") == DBNull.Value || string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? "no-room.png" : Eval("HinhAnh"))) %>' 
                                                         class="table-img border shadow-sm" alt="Room" />
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <%-- CỘT MÃ/TÊN PHÒNG --%>
                                            <asp:TemplateField HeaderText="Phòng">
                                                <ItemTemplate>
                                                    <div class="fw-bold text-primary"><%# Eval("MaPhong") %></div>
                                                    <div class="small text-muted text-truncate" style="max-width: 150px;"><%# Eval("TenPhong") %></div>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <%-- CỘT LOẠI PHÒNG --%>
                                            <asp:TemplateField HeaderText="Phân loại">
                                                <ItemTemplate>
                                                    <span class="badge bg-light text-dark border mb-1"><%# Eval("TenLoaiPhong") %></span>
                                                    <div class="text-muted small"><i class="bi bi-layers me-1"></i>Tầng <%# Eval("Tang") %></div>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <%-- CỘT GIÁ --%>
                                            <asp:TemplateField HeaderText="Đơn giá/Đêm">
                                                <ItemTemplate>
                                                    <span class="fw-bold-price">
                                                        <%# Eval("GiaPhong") != DBNull.Value ? string.Format("{0:N0}", Eval("GiaPhong")) : "0" %>₫
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <%-- CỘT TRẠNG THÁI --%>
                                            <asp:TemplateField HeaderText="Trạng thái">
                                                <ItemTemplate>
                                                    <span class='<%# GetStatusClass(Eval("TrangThai")) %> rounded-pill px-3 py-1 badge-status shadow-sm'>
                                                        <%# GetStatusText(Eval("TrangThai")) %>
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <%-- CỘT HÀNH ĐỘNG --%>
                                            <asp:TemplateField HeaderText="Thao tác" ItemStyle-CssClass="text-end pe-3" HeaderStyle-CssClass="text-end pe-3">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditRow" 
                                                        CommandArgument='<%# Container.DataItemIndex %>' 
                                                        CssClass="btn btn-sm btn-outline-warning rounded-circle shadow-sm">
                                                        <i class="bi bi-pencil-fill"></i>
                                                    </asp:LinkButton>
                                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteRow" 
                                                        CommandArgument='<%# Eval("MaPhong") %>' 
                                                        CssClass="btn btn-sm btn-outline-danger rounded-circle shadow-sm ms-1" 
                                                        OnClientClick="return confirm('❗ Chú ý: Dữ liệu phòng sẽ bị xóa vĩnh viễn. Bạn có chắc chắn?');">
                                                        <i class="bi bi-trash-fill"></i>
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                        <EmptyDataTemplate>
                                            <div class="p-5 text-center text-muted">
                                                <i class="bi bi-inbox display-1 d-block mb-3 opacity-25"></i>
                                                <h5>Dữ liệu trống</h5>
                                                <p>Vui lòng thêm phòng mới ở biểu mẫu bên cạnh.</p>
                                            </div>
                                        </EmptyDataTemplate>
                                    </asp:GridView>
                                </div>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <%-- Script bổ trợ (Tùy chọn) --%>
    <script>
        // Hàm tìm kiếm nhanh trên bảng bằng Javascript
        document.addEventListener('DOMContentLoaded', function () {
            const searchInput = document.getElementById('quickSearch');
            if (searchInput) {
                searchInput.addEventListener('keyup', function () {
                    const value = this.value.toLowerCase();
                    const rows = document.querySelectorAll('#<%= gvPhong.ClientID %> tr:not(:first-child)');
                    rows.forEach(row => {
                        row.style.display = row.innerText.toLowerCase().includes(value) ? '' : 'none';
                    });
                });
            }
        });
    </script>
</asp:Content>