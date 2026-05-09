<%@ Page Title="Đặt Dịch Vụ" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DichVu.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.menu.DichVu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-4">
        <h2 class="fw-bold mb-4 text-primary"><i class="bi bi-cart-plus me-2"></i>Quản Lý & Đặt Dịch Vụ</h2>

        <div class="row">
            <div class="col-md-5">
                <div class="card shadow border-0 mb-4">
                    <div class="card-header bg-dark text-white fw-bold">
                        <i class="bi bi-gear-wide-connected me-2"></i>Thiết lập danh mục dịch vụ
                    </div>
                    <div class="card-body">
                        <asp:HiddenField ID="hfMaDV" runat="server" />
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Tên dịch vụ</label>
                            <asp:TextBox ID="txtTenDV" runat="server" CssClass="form-control" placeholder="VD: Coca Cola, Giặt ủi..."></asp:TextBox>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-bold">Đơn giá</label>
                                <asp:TextBox ID="txtDonGia" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-bold">Đơn vị tính</label>
                                <asp:TextBox ID="txtDVT" runat="server" CssClass="form-control" placeholder="Lon, Cái, Lượt..."></asp:TextBox>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Hình ảnh minh họa</label>
                            <asp:FileUpload ID="fuHinhAnh" runat="server" CssClass="form-control" />
                        </div>
                        <div class="d-grid gap-2">
                            <asp:Button ID="btnSaveDichVu" runat="server" Text="Lưu vào danh mục" CssClass="btn btn-success fw-bold" OnClick="btnSaveDichVu_Click" />
                        </div>
                    </div>
                </div>

                <div class="card shadow border-0 overflow-hidden">
                    <div class="card-header bg-light fw-bold text-secondary">
                        <i class="bi bi-journal-text me-2"></i>Dịch vụ hệ thống hiện có
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive" style="max-height: 400px; overflow-y: auto;">
                            <asp:GridView ID="gvDanhMucDichVu" runat="server" CssClass="table table-hover align-middle mb-0" 
                                AutoGenerateColumns="False" DataKeyNames="MaDV" GridLines="None" 
                                OnRowCommand="gvDanhMucDichVu_RowCommand">
                                <Columns>
                                    <asp:TemplateField HeaderText="Ảnh" HeaderStyle-CssClass="ps-3">
                                        <ItemTemplate>
                                            <img src='<%# ResolveUrl("~/Content/img/dichvu/" + Eval("HinhAnh")) %>' 
                                                 style="width: 40px; height: 40px; object-fit: cover; border-radius: 5px;" 
                                                 onerror="this.src='../Content/img/no-image.png';" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="TenDV" HeaderText="Tên DV" />
                                    <asp:BoundField DataField="DonGia" HeaderText="Giá" DataFormatString="{0:N0}" />
                                    <asp:BoundField DataField="DVT" HeaderText="ĐVT" />
                                    <asp:TemplateField HeaderText="Thao tác" ItemStyle-CssClass="text-end pe-3" HeaderStyle-CssClass="text-end pe-3">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="SuaDV" 
                                                CommandArgument='<%# Container.DataItemIndex %>' CssClass="btn btn-sm btn-outline-primary border-0">
                                                <i class="bi bi-pencil-square"></i>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="XoaDV" 
                                                CommandArgument='<%# Eval("MaDV") %>' CssClass="btn btn-sm btn-outline-danger border-0"
                                                OnClientClick="return confirm('Bạn chắc chắn muốn xóa dịch vụ này khỏi hệ thống?');">
                                                <i class="bi bi-trash"></i>
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-7">
                <div class="card shadow border-0 mb-4">
                    <div class="card-header bg-primary text-white fw-bold">
                        <i class="bi bi-plus-circle me-2"></i>Thêm Dịch Vụ Cho Khách Đang Ở
                    </div>
                    <div class="card-body border-bottom">
                        <div class="row">
                            <div class="col-md-5 mb-3">
                                <label class="form-label small fw-bold">Chọn Mã Đặt Phòng</label>
                                <asp:DropDownList ID="ddlPhieuDat" runat="server" CssClass="form-select border-primary"></asp:DropDownList>
                            </div>
                            <div class="col-md-4 mb-3">
                                <label class="form-label small fw-bold">Chọn Dịch vụ</label>
                                <asp:DropDownList ID="ddlDichVu" runat="server" CssClass="form-select border-primary"></asp:DropDownList>
                            </div>
                            <div class="col-md-3 mb-3">
                                <label class="form-label small fw-bold">Số lượng</label>
                                <asp:TextBox ID="txtSoLuong" runat="server" TextMode="Number" Text="1" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <asp:Button ID="btnAddDV" runat="server" Text="Xác nhận thêm dịch vụ" CssClass="btn btn-primary w-100 fw-bold" OnClick="btnAddDV_Click" />
                    </div>
                </div>

                <div class="card shadow border-0">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h6 class="mb-0 fw-bold text-danger"><i class="bi bi-receipt me-2"></i>Chi tiết sử dụng dịch vụ hiện tại</h6>
                        <span class="badge bg-danger-subtle text-danger border border-danger px-3">Dữ liệu theo phòng đang ở</span>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <asp:GridView ID="gvSuDungDV" runat="server" CssClass="table table-hover align-middle mb-0" 
                                AutoGenerateColumns="False" GridLines="None">
                                <Columns>
                                    <asp:BoundField DataField="TenPhong" HeaderText="Phòng" HeaderStyle-CssClass="ps-3" ItemStyle-CssClass="ps-3 fw-bold" />
                                    <asp:BoundField DataField="TenDV" HeaderText="Dịch vụ" />
                                    <asp:BoundField DataField="SoLuong" HeaderText="SL" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" />
                                    <asp:BoundField DataField="DVT" HeaderText="ĐVT" />
                                    <asp:BoundField DataField="DonGia" HeaderText="Đơn giá" DataFormatString="{0:N0}" />
                                    <asp:BoundField DataField="ThanhTien" HeaderText="Thành tiền" DataFormatString="{0:N0}" ItemStyle-CssClass="fw-bold text-end text-primary pe-3" HeaderStyle-CssClass="text-end pe-3" />
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="text-center p-5 text-muted">
                                        <i class="bi bi-box2 fs-1 opacity-25"></i>
                                        <p class="mt-2">Chưa có dịch vụ nào được sử dụng.</p>
                                    </div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>