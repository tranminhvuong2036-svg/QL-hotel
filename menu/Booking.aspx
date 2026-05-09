<%@ Page Title="Đặt Phòng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.menu.Booking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-4">
        <h2 class="fw-bold mb-4 text-uppercase text-center text-primary">Hệ Thống Quản Lý Đặt Phòng</h2>

        <div class="row">
            <div class="col-md-4">
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-primary text-white py-3 text-center">
                        <h5 class="mb-0"><i class="fas fa-plus-circle me-2"></i>Phiếu Đặt Mới</h5>
                    </div>
                    <div class="card-body p-4">
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Mã đặt phòng</label>
                            <asp:TextBox ID="txtMaDP" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-danger">Mã khách hàng *</label>
                            <asp:TextBox ID="txtMaKH" runat="server" CssClass="form-control" placeholder="VD: KH01"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvMaKH" runat="server" ControlToValidate="txtMaKH" 
                                ErrorMessage="Vui lòng nhập mã KH" ForeColor="Red" Display="Dynamic" Font-Size="XX-Small"></asp:RequiredFieldValidator>
                        </div>

                        <div class="mb-3">
                            <label class="form-label small fw-bold text-primary">Chọn phòng đang Trống</label>
                            <asp:DropDownList ID="ddlPhongTrong" runat="server" CssClass="form-select border-primary shadow-sm">
                            </asp:DropDownList>
                        </div>

                        <div class="row mb-3">
                            <div class="col-6">
                                <label class="form-label small fw-bold">Ngày nhận</label>
                                <asp:TextBox ID="txtNgayNhan" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                            <div class="col-6">
                                <label class="form-label small fw-bold">Ngày trả</label>
                                <asp:TextBox ID="txtNgayTra" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-6">
                                <label class="form-label small fw-bold">Số người</label>
                                <asp:TextBox ID="txtSoNguoi" runat="server" CssClass="form-control" TextMode="Number" min="1"></asp:TextBox>
                            </div>
                            <div class="col-6">
                                <label class="form-label small fw-bold">Tiền cọc (VNĐ)</label>
                                <asp:TextBox ID="txtTienCoc" runat="server" CssClass="form-control" placeholder="0"></asp:TextBox>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label small fw-bold">Ghi chú</label>
                            <asp:TextBox ID="txtGhiChu" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Yêu cầu thêm..."></asp:TextBox>
                        </div>

                        <div class="d-grid mt-4">
                            <asp:Button ID="btnConfirm" runat="server" Text="XÁC NHẬN ĐẶT PHÒNG" 
                                CssClass="btn btn-primary fw-bold py-2 shadow-sm" 
                                OnClick="btnConfirm_Click" 
                                OnClientClick="return confirm('Xác nhận đặt phòng? Hệ thống sẽ cập nhật trạng thái phòng sang Đang ở.');" />
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-8">
                <div class="card border-0 shadow-sm mb-4">
                    <div class="card-header bg-white py-3 border-bottom text-uppercase">
                        <h6 class="mb-0 fw-bold text-dark small"><i class="fas fa-info-circle me-2 text-primary"></i>Quy trình hệ thống</h6>
                    </div>
                    <div class="card-body py-2">
                        <div class="row text-center">
                            <div class="col-6 border-end">
                                <p class="mb-0 small text-muted">Dữ liệu hiển thị</p>
                                <span class="badge bg-success-subtle text-success border border-success px-3">Trạng thái: Còn trống</span>
                            </div>
                            <div class="col-6">
                                <p class="mb-0 small text-muted">Sau khi xác nhận</p>
                                <span class="badge bg-danger-subtle text-danger border border-danger px-3">Trạng thái: Đang ở</span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card border-0 shadow-sm mb-4">
                    <div class="card-header bg-success text-white py-2 d-flex justify-content-between align-items-center">
                        <h6 class="mb-0 fw-bold small"><i class="fas fa-door-open me-2"></i>PHÒNG ĐANG TRỐNG</h6>
                        <asp:LinkButton ID="btnRefresh" runat="server" OnClick="btnRefresh_Click" CssClass="btn btn-sm btn-light text-success fw-bold" CausesValidation="false">
                            <i class="fas fa-sync-alt"></i> Làm mới
                        </asp:LinkButton>
                    </div>
                    <div class="card-body p-0" style="max-height: 350px; overflow-y: auto;">
                        <asp:GridView ID="gvPhongHienTai" runat="server" AutoGenerateColumns="False" 
                            CssClass="table table-hover align-middle mb-0" GridLines="None">
                            <Columns>
                                <asp:TemplateField HeaderText="Ảnh" ItemStyle-Width="100px" ItemStyle-CssClass="ps-3">
                                    <ItemTemplate>
                                        <img src='<%# "/Content/img/phong/" + (Eval("HinhAnh") == DBNull.Value || string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? "no-room.png" : Eval("HinhAnh")) %>' 
                                             style="width:80px; height:55px; object-fit:cover; border-radius:6px; border: 1px solid #eee;" 
                                             onerror="this.src='https://via.placeholder.com/80x55?text=Hotel';"/>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="MaPhong" HeaderText="Mã" ItemStyle-CssClass="fw-bold text-dark" />
                                <asp:BoundField DataField="DisplayName" HeaderText="Thông tin phòng" />
                                <asp:TemplateField HeaderText="Giá hiện tại">
                                    <ItemTemplate>
                                        <span class="text-danger fw-bold"><%# string.Format("{0:N0}", Eval("GiaPhong")) %> đ</span>
                                        <br /><small class="text-muted">/ đêm</small>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="text-center p-5 text-muted">
                                    <i class="fas fa-bed fa-3x mb-3 opacity-25"></i>
                                    <p>Hiện tại không còn phòng nào trống.</p>
                                </div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>

                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-dark text-white py-2">
                        <h6 class="mb-0 fw-bold small"><i class="fas fa-history me-2"></i>GIAO DỊCH ĐẶT PHÒNG GẦN ĐÂY</h6>
                    </div>
                    <div class="card-body p-0">
                        <asp:GridView ID="gvDanhSachDaDat" runat="server" AutoGenerateColumns="False" 
                            CssClass="table table-sm table-hover mb-0 align-middle" GridLines="None"
                            OnRowCommand="gvDanhSachDaDat_RowCommand">
                            <Columns>
                                <asp:BoundField DataField="MaDatPhong" HeaderText="Mã Phiếu" ItemStyle-CssClass="ps-3 fw-bold text-primary" />
                                <asp:BoundField DataField="MaPhong" HeaderText="Phòng" />
                                <asp:BoundField DataField="MaKH" HeaderText="Khách hàng" />
                                <asp:TemplateField HeaderText="Trạng thái">
                                    <ItemTemplate>
                                        <span class='<%# Eval("TrangThai").ToString() == "ChoXacNhan" ? "badge bg-warning text-dark" : "badge bg-info text-dark" %>'>
                                            <%# GetStatusText(Eval("TrangThai")) %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Thao tác" ItemStyle-CssClass="text-end pe-3">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkHuy" runat="server" CommandName="HuyDat" 
                                            CommandArgument='<%# Eval("MaDatPhong") %>'
                                            CssClass="btn btn-link text-danger btn-sm text-decoration-none fw-bold" 
                                            OnClientClick="return confirm('Bạn có chắc muốn hủy phiếu này? Phòng sẽ được chuyển về trạng thái Còn Trống.');"
                                            CausesValidation="false">
                                            <i class="fas fa-undo"></i> Hủy đặt
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>