<%@ Page Title="Giai đoạn Check-in/out" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CheckInOut.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.menu.CheckInOut" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-4">
        <%-- TIÊU ĐỀ TRANG --%>
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold mb-0 text-primary"><i class="bi bi-arrow-left-right me-2"></i>Quản Lý Check-in & Check-out</h2>
                <p class="text-muted small mb-0">Theo dõi thời gian lưu trú thực tế và cập nhật trạng thái phòng</p>
            </div>
            <div class="text-end">
                <span class="badge bg-info-subtle text-info border border-info px-3 py-2 rounded-pill">
                    <i class="bi bi-clock-history me-1"></i> Dữ liệu thời gian thực
                </span>
            </div>
        </div>

        <div class="row">
            <%-- CỘT TRÁI: FORM CẬP NHẬT --%>
            <div class="col-md-4">
                <asp:UpdatePanel ID="upForm" runat="server">
                    <ContentTemplate>
                        <div class="card shadow-sm border-0 mb-4">
                            <div class="card-header bg-primary text-white fw-bold py-3">
                                <i class="bi bi-pencil-square me-2"></i>Cập nhật lượt lưu trú
                            </div>
                            <div class="card-body p-4">
                                <asp:HiddenField ID="hfMaPhieu" runat="server" />
                                
                                <div class="mb-3">
                                    <label class="form-label small fw-bold">Mã Phiếu / Mã Đặt Phòng</label>
                                    <asp:TextBox ID="txtMaDP" runat="server" CssClass="form-control bg-light fw-bold" ReadOnly="true"></asp:TextBox>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-bold text-success"><i class="bi bi-box-arrow-in-right me-1"></i>Giờ Check-in Thực Tế</label>
                                    <asp:TextBox ID="txtCheckInThucTe" runat="server" CssClass="form-control border-success-subtle" TextMode="DateTimeLocal"></asp:TextBox>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-bold text-danger"><i class="bi bi-box-arrow-out-right me-1"></i>Giờ Check-out Thực Tế</label>
                                    <asp:TextBox ID="txtCheckOutThucTe" runat="server" CssClass="form-control border-danger-subtle" TextMode="DateTimeLocal"></asp:TextBox>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-bold">Trạng thái hiện tại</label>
                                    <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select border-primary-subtle">
                                        <asp:ListItem Value="ChoCheckIn">Chờ Check-in</asp:ListItem>
                                        <asp:ListItem Value="DaCheckIn">Đang Lưu Trú (Check-in)</asp:ListItem>
                                        <asp:ListItem Value="DaCheckOut">Đã Trả Phòng (Check-out)</asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-bold">Ghi chú vận hành</label>
                                    <asp:TextBox ID="txtGhiChu" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Ví dụ: Khách làm mất chìa khóa, sử dụng thêm mini bar..."></asp:TextBox>
                                </div>

                                <div class="d-grid gap-2 mt-4">
                                    <asp:Button ID="btnUpdate" runat="server" Text="Xác nhận cập nhật" CssClass="btn btn-success fw-bold shadow-sm" OnClick="btnUpdate_Click" />
                                    <asp:Button ID="btnReset" runat="server" Text="Làm mới form" CssClass="btn btn-light border" OnClick="btnReset_Click" CausesValidation="false" />
                                </div>
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>

            <%-- CỘT PHẢI: DANH SÁCH --%>
            <div class="col-md-8">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3">
                        <h6 class="mb-0 fw-bold text-secondary"><i class="bi bi-list-task me-2"></i>Danh sách phiếu đang xử lý</h6>
                    </div>
                    <div class="card-body p-0">
                        <asp:UpdatePanel ID="upGrid" runat="server">
                            <ContentTemplate>
                                <div class="table-responsive">
                                    <asp:GridView ID="gvCheckInOut" runat="server" CssClass="table table-hover align-middle mb-0" 
                                        AutoGenerateColumns="False" DataKeyNames="MaPhieu" GridLines="None" 
                                        OnRowCommand="gvCheckInOut_RowCommand">
                                        <HeaderStyle CssClass="table-light text-secondary small text-uppercase" />
                                        <Columns>
                                            <asp:BoundField DataField="MaPhieu" HeaderText="Mã Phiếu" HeaderStyle-CssClass="ps-3" ItemStyle-CssClass="ps-3 fw-bold text-primary" />
                                            <asp:BoundField DataField="MaDatPhong" HeaderText="Mã Đặt" />
                                            
                                            <asp:TemplateField HeaderText="Thời gian thực tế">
                                                <ItemTemplate>
                                                    <div class="small">
                                                        <div class="mb-1 d-flex align-items-center">
                                                            <i class="bi bi-box-arrow-in-right text-success me-2"></i> 
                                                            <span class="text-success font-monospace fw-bold">
                                                                <%# Eval("GioCheckInThucTe") != DBNull.Value ? Convert.ToDateTime(Eval("GioCheckInThucTe")).ToString("dd/MM HH:mm") : "---" %>
                                                            </span>
                                                        </div>
                                                        <div class="d-flex align-items-center">
                                                            <i class="bi bi-box-arrow-out-right text-danger me-2"></i> 
                                                            <span class="text-danger font-monospace fw-bold">
                                                                <%# Eval("GioCheckOutThucTe") != DBNull.Value ? Convert.ToDateTime(Eval("GioCheckOutThucTe")).ToString("dd/MM HH:mm") : "---" %>
                                                            </span>
                                                        </div>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Trạng thái">
                                                <ItemTemplate>
                                                    <span class='<%# GetStatusBadge(Eval("TrangThai").ToString()) %>'>
                                                        <i class="bi bi-info-circle me-1"></i>
                                                        <%# Eval("TrangThai").ToString() == "ChoCheckIn" ? "Chờ nhận phòng" : 
                                                            Eval("TrangThai").ToString() == "DaCheckIn" ? "Đang ở" : "Đã trả phòng" %>
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Thao tác" ItemStyle-CssClass="text-end pe-3" HeaderStyle-CssClass="text-end pe-3">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="btnSelect" runat="server" CommandName="SelectRow" 
                                                        CommandArgument='<%# Container.DataItemIndex %>' CssClass="btn btn-sm btn-outline-primary border-2 px-3 fw-bold">
                                                        <i class="bi bi-hand-index-thumb me-1"></i> Xử lý
                                                    </asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                        <EmptyDataTemplate>
                                            <div class="text-center p-5 text-muted">
                                                <i class="bi bi-calendar-x display-4 mb-3 opacity-25"></i>
                                                <p class="mb-0">Hiện không có dữ liệu Check-in/out nào cần xử lý.</p>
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
</asp:Content>