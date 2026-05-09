<%@ Page Title="Bảng Điều Khiển" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="QUẢN_LÝ_HOTEL._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    
    <style>
        .stat-card { border: none; border-radius: 15px; transition: transform 0.3s ease, box-shadow 0.3s ease; }
        .stat-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important; }
        .icon-shape { width: 48px; height: 48px; border-radius: 12px; display: flex; align-items: center; justify-content: center; }
        .quick-link-btn { border-radius: 10px; padding: 15px; text-align: center; border: 1px solid #eee; background: #fff; transition: all 0.2s; color: #333; text-decoration: none; display: block; height: 100%; }
        .quick-link-btn:hover { background: #f8f9fa; border-color: #0d6efd; color: #0d6efd; }
        .bg-soft-success { background-color: #e1f6eb; }
        .room-card img { height: 200px; object-fit: cover; border-top-left-radius: 15px; border-top-right-radius: 15px; }
        .badge.text-success { background-color: #d1e7dd; color: #0f5132 !important; }
        .badge.text-warning { background-color: #fff3cd; color: #664d03 !important; }
        .badge.text-secondary { background-color: #e2e3e5; color: #41464b !important; }
    </style>

    <div class="container py-4">
        <%-- PHẦN CHÀO MỪNG --%>
        <div class="row mb-4">
            <div class="col-12">
                <h2 class="fw-bold"><asp:Label ID="lblWelcome" runat="server"></asp:Label></h2>
                <p class="text-muted">Hệ thống quản lý khách sạn trực tuyến chuyên nghiệp.</p>
            </div>
        </div>

        <%-- PHÂN QUYỀN GIAO DIỆN --%>
        <% if (Session["UserType"]?.ToString() == "NV") { %>
        
        <%-- VIEW NHÂN VIÊN: THỐNG KÊ DASHBOARD --%>
        <div class="row g-4 mb-5">
            <div class="col-md-3">
                <div class="card stat-card shadow-sm bg-primary text-white">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h6 class="text-uppercase fw-bold opacity-75 small">Tổng số phòng</h6>
                                <h2 class="mb-0 fw-bold"><asp:Label ID="lblTongPhong" runat="server">0</asp:Label></h2>
                            </div>
                            <div class="icon-shape bg-white text-primary shadow-sm"><i class="bi bi-door-open-fill fs-4"></i></div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card stat-card shadow-sm bg-success text-white">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h6 class="text-uppercase fw-bold opacity-75 small">Phòng trống</h6>
                                <h2 class="mb-0 fw-bold"><asp:Label ID="lblPhongTrong" runat="server">0</asp:Label></h2>
                            </div>
                            <div class="icon-shape bg-white text-success shadow-sm"><i class="bi bi-check-circle-fill fs-4"></i></div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card stat-card shadow-sm bg-warning text-dark">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h6 class="text-uppercase fw-bold opacity-75 small">Đang ở</h6>
                                <h2 class="mb-0 fw-bold"><asp:Label ID="lblPhongDangO" runat="server">0</asp:Label></h2>
                            </div>
                            <div class="icon-shape bg-white text-warning shadow-sm"><i class="bi bi-people-fill fs-4"></i></div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card stat-card shadow-sm bg-danger text-white">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h6 class="text-uppercase fw-bold opacity-75 small">Doanh thu ngày</h6>
                                <h2 class="mb-0 fw-bold"><asp:Label ID="lblDoanhThu" runat="server">0 VNĐ</asp:Label></h2>
                            </div>
                            <div class="icon-shape bg-white text-danger shadow-sm"><i class="bi bi-cash-stack fs-4"></i></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <%-- THAO TÁC NHANH --%>
            <div class="col-lg-4 mb-4">
                <div class="card border-0 shadow-sm h-100" style="border-radius: 15px;">
                    <div class="card-header bg-transparent py-3 border-0"><h5 class="fw-bold mb-0">Thao tác nhanh</h5></div>
                    <div class="card-body">
                        <div class="row g-3">
                            <div class="col-6">
                                <a href='<%= ResolveUrl("~/menu/Booking.aspx") %>' class="quick-link-btn">
                                    <i class="bi bi-calendar-plus d-block fs-3 mb-2"></i>Đặt phòng
                                </a>
                            </div>
                            <div class="col-6">
                                <a href='<%= ResolveUrl("~/menu/Check_in_out.aspx") %>' class="quick-link-btn">
                                    <i class="bi bi-arrow-left-right d-block fs-3 mb-2"></i>Check-in/out
                                </a>
                            </div>
                            <div class="col-6">
                                <a href='<%= ResolveUrl("~/menu/HoaDon.aspx") %>' class="quick-link-btn">
                                    <i class="bi bi-receipt d-block fs-3 mb-2"></i>Hóa đơn
                                </a>
                            </div>
                            <div class="col-6">
                                <a href='<%= ResolveUrl("~/menu/DichVu.aspx") %>' class="quick-link-btn">
                                    <i class="bi bi-briefcase d-block fs-3 mb-2"></i>Dịch vụ
                                </a>
                            </div>
                            <div class="col-6">
                                <a href='<%= ResolveUrl("~/menu/Phong.aspx") %>' class="quick-link-btn">
                                    <i class="bi bi-door-closed d-block fs-3 mb-2"></i>DS Phòng
                                </a>
                            </div>
                            <div class="col-6">
                                <%-- ĐÃ SỬA: File NhanVien.aspx nằm ở thư mục gốc --%>
                                <a href='<%= ResolveUrl("~/NhanVien.aspx") %>' class="quick-link-btn">
                                    <i class="bi bi-person-badge d-block fs-3 mb-2"></i>Nhân viên
                                </a>
                            </div>
                            <div class="col-12">
                                <a href='<%= ResolveUrl("~/menu/BaoCao.aspx") %>' class="quick-link-btn">
                                    <i class="bi bi-file-earmark-bar-graph d-block fs-3 mb-2"></i>Báo cáo doanh thu
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%-- GRIDVIEW ĐẶT PHÒNG MỚI NHẤT --%>
            <div class="col-lg-8 mb-4">
                <div class="card border-0 shadow-sm h-100" style="border-radius: 15px;">
                    <div class="card-header bg-transparent py-3 border-0"><h5 class="fw-bold mb-0">Lịch đặt phòng mới nhất</h5></div>
                    <div class="card-body p-0">
                        <asp:GridView ID="gvRecentBookings" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle mb-0" GridLines="None">
                            <Columns>
                                <asp:BoundField DataField="TenKH" HeaderText="Khách hàng" ItemStyle-CssClass="ps-4 fw-bold" HeaderStyle-CssClass="ps-4 table-light small text-uppercase" />
                                <asp:BoundField DataField="MaPhong" HeaderText="Phòng" HeaderStyle-CssClass="table-light small text-uppercase" />
                                <asp:BoundField DataField="NgayDen" HeaderText="Ngày đến" DataFormatString="{0:dd/MM/yyyy}" HeaderStyle-CssClass="table-light small text-uppercase" />
                                <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="table-light small text-uppercase">
                                    <ItemTemplate>
                                        <span class='badge <%# GetStatusClass(Eval("TrangThai")) %>'>
                                            <%# Eval("TrangThai") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>

        <% } else { %>
        
        <%-- VIEW KHÁCH HÀNG: DANH SÁCH PHÒNG TRỐNG --%>
        <div class="row">
            <div class="col-12 mb-4">
                <h4 class="fw-bold text-secondary">Phòng đang trống - Đặt ngay hôm nay</h4>
            </div>
            <asp:Repeater ID="rptPhongTrong" runat="server">
                <ItemTemplate>
                    <div class="col-md-4 mb-4">
                        <div class="card stat-card shadow-sm border-0 h-100 room-card">
                            <img src='<%# ResolveUrl("~/Content/img/phong/" + Eval("HinhAnh")) %>' onerror="this.src='https://via.placeholder.com/400x300?text=Hotel+Room'" class="card-img-top" alt="Room Image">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-start mb-2">
                                    <h5 class="fw-bold mb-0"><%# Eval("TenPhong") %></h5>
                                    <span class="badge bg-soft-success text-success"><%# Eval("TenLoaiPhong") %></span>
                                </div>
                                <h4 class="text-primary fw-bold mb-3">
                                    <%# string.Format("{0:N0}", Eval("Gia")) %> <small class="text-muted fs-6">VNĐ/đêm</small>
                                </h4>
                                <a href='<%# ResolveUrl("~/menu/Booking.aspx?MaPhong=" + Eval("MaPhong")) %>' class="btn btn-outline-primary w-100 rounded-pill fw-bold">Đặt phòng này</a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <% } %>
    </div>
</asp:Content>