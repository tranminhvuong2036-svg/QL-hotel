<%@ Page Title="Chi Tiết Thanh Toán" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="HoaDonChiTiet.aspx.cs" Inherits="QUẢN_LÝ_HOTEL.menu.HoaDonChiTiet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* Tối ưu khi in hóa đơn */
        @media print {
            .d-print-none, .navbar, .sidebar, .btn-confirm-area, footer { display: none !important; }
            .card { border: none !important; box-shadow: none !important; }
            .container { width: 100% !important; max-width: 100% !important; margin: 0 !important; padding: 0 !important; }
            body { background-color: white !important; }
        }
        /* Style cho QR và giao diện */
        .qr-container img { width: 220px; border-radius: 10px; border: 1px solid #eee; padding: 10px; background: #fff; }
        .invoice-title { letter-spacing: 2px; }
        .custom-rbl label { margin-right: 15px; margin-left: 5px; cursor: pointer; font-weight: 500; }
    </style>

    <div class="container py-4">
        <%-- Nút quay lại --%>
        <div class="mb-3 d-print-none">
            <a href="HoaDon.aspx" class="text-decoration-none text-muted">
                <i class="bi bi-arrow-left"></i> Quay lại danh sách hóa đơn
            </a>
        </div>

        <div class="card shadow border-0" id="invoice-print-area">
            <%-- Đầu hóa đơn --%>
            <div class="card-header bg-white text-center py-4 border-bottom">
                <h2 class="fw-bold text-uppercase mb-1 invoice-title text-primary">Hóa Đơn Thanh Toán</h2>
                <p class="text-muted mb-0">Mã hóa đơn: <asp:Label ID="lblMaHD" runat="server" Font-Bold="true" ForeColor="DarkBlue"></asp:Label></p>
            </div>
            
            <div class="card-body p-4">
                <%-- Thông tin khách hàng & Trạng thái --%>
                <div class="row mb-4">
                    <div class="col-6">
                        <h6 class="text-muted small fw-bold text-uppercase">Khách hàng:</h6>
                        <p class="fw-bold fs-5 mb-1 text-dark"><asp:Label ID="lblTenKH" runat="server"></asp:Label></p>
                        <p class="mb-0">Số phòng: <asp:Label ID="lblTenPhong" runat="server" CssClass="text-primary fw-bold"></asp:Label></p>
                    </div>
                    <div class="col-6 text-end">
                        <h6 class="text-muted small fw-bold text-uppercase">Ngày thanh toán:</h6>
                        <p class="mb-0 text-dark"><asp:Label ID="lblNgay" runat="server"></asp:Label></p>
                        <div class="mt-2 text-uppercase">
                            <asp:Label ID="lblStatusBadge" runat="server" CssClass="badge px-3 py-2"></asp:Label>
                        </div>
                    </div>
                </div>

                <%-- Bảng chi tiết chi phí --%>
                <div class="table-responsive">
                    <table class="table table-bordered align-middle">
                        <thead class="table-light">
                            <tr class="text-uppercase small">
                                <th style="width: 70%">Mục chi phí</th>
                                <th class="text-end">Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="ps-3">Tiền thuê phòng (Căn cứ thời gian ở thực tế)</td>
                                <td class="text-end pe-3"><asp:Label ID="lblTienPhong" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td class="ps-3">Dịch vụ ăn uống & Tiện ích bổ sung</td>
                                <td class="text-end pe-3"><asp:Label ID="lblTienDV" runat="server"></asp:Label></td>
                            </tr>
                            <tr class="table-info">
                                <td class="ps-3">
                                    Khuyến mãi / Giảm giá: 
                                    <asp:Label ID="lblMaKM" runat="server" CssClass="badge bg-white text-primary border border-primary ms-2"></asp:Label>
                                </td>
                                <td class="text-end pe-3 text-success fw-bold"><asp:Label ID="lblGiamGia" runat="server"></asp:Label></td>
                            </tr>
                        </tbody>
                        <tfoot>
                            <tr class="border-top border-2">
                                <th class="fs-5 ps-3">TỔNG CỘNG THANH TOÁN</th>
                                <th class="text-end fs-4 text-danger pe-3"><asp:Label ID="lblTongTien" runat="server"></asp:Label></th>
                            </tr>
                        </tfoot>
                    </table>
                </div>

                <%-- Khu vực thanh toán (Ẩn khi in và khi đã thanh toán) --%>
                <div class="mt-5 p-4 border rounded bg-light d-print-none shadow-sm">
                    <div class="row align-items-center">
                        <div class="col-md-7">
                            <h5 class="fw-bold mb-3"><i class="bi bi-wallet2 me-2"></i>Phương thức thanh toán</h5>
                            
                            <%-- RBL Đồng bộ với code-behind rblPaymentMethod_SelectedIndexChanged --%>
                            <asp:RadioButtonList ID="rblPaymentMethod" runat="server" RepeatDirection="Horizontal" 
                                CssClass="my-3 custom-rbl" AutoPostBack="true" OnSelectedIndexChanged="rblPaymentMethod_SelectedIndexChanged">
                                <asp:ListItem Value="TienMat" Selected="True"> Tiền mặt</asp:ListItem>
                                <asp:ListItem Value="ChuyenKhoan"> Chuyển khoản QR</asp:ListItem>
                            </asp:RadioButtonList>
                            
                            <div class="btn-confirm-area mt-4">
                                <asp:Button ID="btnConfirmPayment" runat="server" Text="Xác nhận đã thu tiền" 
                                    CssClass="btn btn-success btn-lg px-4 fw-bold shadow-sm" OnClick="btnConfirmPayment_Click" />
                                
                                <button type="button" class="btn btn-outline-dark btn-lg px-4 ms-2 shadow-sm" onclick="window.print()">
                                    <i class="bi bi-printer"></i> In Hóa Đơn
                                </button>
                            </div>
                        </div>
                        
                        <%-- Khu vực hiển thị mã QR khi chọn Chuyển khoản --%>
                        <div class="col-md-5 text-center border-start border-2">
                            <asp:Panel ID="pnlPaymentMethods" runat="server">
                                <asp:Panel ID="pnlQRCode" runat="server" Visible="false" CssClass="qr-container">
                                    <p class="small text-muted mb-2">Quét mã QR để thực hiện giao dịch</p>
                                    <%-- Bạn có thể set ImageUrl trong code-behind hoặc để tĩnh --%>
                                    <asp:Image ID="imgQR" runat="server" CssClass="img-fluid shadow-sm" ImageUrl="https://img.vietqr.io/image/tpbank-21343004068-compact2.jpg" />
                                    
                                    <div class="mt-3">
                                        <p class="mb-0 fw-bold">TRAN MINH VUONG</p>
                                        <p class="text-primary small mb-2">TPBank: 2134 3004 068</p>
                                        <div class="fw-bold text-dark">
                                            Trạng thái: <asp:Label ID="lblPaymentStatus" runat="server" Text="Chờ chuyển khoản" CssClass="text-warning"></asp:Label>
                                        </div>
                                    </div>
                                </asp:Panel>
                            </asp:Panel>
                        </div>
                    </div>
                </div>

                <%-- Lời cảm ơn (Chỉ hiện khi in) --%>
                <div class="text-center mt-5 d-none d-print-block">
                    <hr />
                    <p class="fst-italic text-muted small">Cảm ơn quý khách đã sử dụng dịch vụ của chúng tôi!</p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>