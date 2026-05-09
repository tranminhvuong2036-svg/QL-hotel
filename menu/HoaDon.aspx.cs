using System;
using System.Data;
using System.Web.UI;
using QUẢN_LÝ_HOTEL.Controllers; // Đồng bộ với namespace project của bạn

namespace QUẢN_LÝ_HOTEL.menu
{
    public partial class HoaDonChiTiet : System.Web.UI.Page
    {
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Kiểm tra bảo mật Session
            if (Session["User"] == null)
            {
                Response.Redirect("../Login.aspx");
                return;
            }

            // 2. Lấy mã hóa đơn từ URL (QueryString)
            string maHD = Request.QueryString["ID"];
            if (!IsPostBack && !string.IsNullOrEmpty(maHD))
            {
                LoadData(maHD);
            }
        }

        private double TinhTienDichVu(string maPhieu)
        {
            // Tính tổng tiền từ bảng SUDUNG_DICHVU join với bảng giá DICH_VU
            string sql = $@"SELECT SUM(s.SoLuong * d.DonGia) as TongTienDV 
                            FROM SUDUNG_DICHVU s 
                            JOIN DICH_VU d ON s.MaDV = d.MaDV 
                            WHERE s.MaPhieu = '{maPhieu}'";

            DataTable dt = sys.conn.Doc(sql);
            if (dt.Rows.Count > 0 && dt.Rows[0]["TongTienDV"] != DBNull.Value)
            {
                return Convert.ToDouble(dt.Rows[0]["TongTienDV"]);
            }
            return 0;
        }

        private void LoadData(string maHD)
        {
            // Truy vấn thông tin tổng hợp: Hóa đơn + Khách hàng + Phòng + Khuyến mãi
            string sql = $@"SELECT h.*, kh.TenKH, p.TenPhong, km.GiaTriGiam, km.LoaiGiam 
                            FROM HOA_DON h
                            JOIN CHECK_IN_OUT c ON h.MaPhieu = c.MaPhieu
                            JOIN DAT_PHONG dp ON c.MaDatPhong = dp.MaDatPhong
                            JOIN KHACH_HANG kh ON dp.MaKH = kh.MaKH
                            JOIN PHONG p ON dp.MaPhong = p.MaPhong
                            LEFT JOIN KHUYEN_MAI km ON h.MaKM = km.MaKM
                            WHERE h.MaHD = '{maHD}'";

            DataTable dt = sys.conn.Doc(sql);
            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                string maPhieu = r["MaPhieu"].ToString();

                // Đổ dữ liệu lên các Label giao diện
                lblMaHD.Text = r["MaHD"].ToString();
                lblTenKH.Text = r["TenKH"].ToString();
                lblTenPhong.Text = r["TenPhong"].ToString();

                // Xử lý hiển thị ngày thanh toán (nếu có)
                if (r["NgayThanhToan"] != DBNull.Value)
                    lblNgay.Text = Convert.ToDateTime(r["NgayThanhToan"]).ToString("dd/MM/yyyy HH:mm");
                else
                    lblNgay.Text = "Chưa xác định";

                // Tính toán tiền bạc
                double tienPhong = r["TienPhong"] != DBNull.Value ? Convert.ToDouble(r["TienPhong"]) : 0;
                double tienDV = TinhTienDichVu(maPhieu);
                double giamGia = 0;

                // Xử lý logic khuyến mãi
                if (r["GiaTriGiam"] != DBNull.Value)
                {
                    lblMaKM.Text = r["MaKM"].ToString();
                    double giaTri = Convert.ToDouble(r["GiaTriGiam"]);
                    if (r["LoaiGiam"].ToString() == "PhanTram")
                        giamGia = (tienPhong + tienDV) * (giaTri / 100);
                    else
                        giamGia = giaTri;
                }
                else
                {
                    lblMaKM.Text = "Không áp dụng";
                }

                double tongCuoi = (tienPhong + tienDV) - giamGia;

                // Định dạng hiển thị VNĐ
                lblTienPhong.Text = tienPhong.ToString("N0") + " VNĐ";
                lblTienDV.Text = tienDV.ToString("N0") + " VNĐ";
                lblGiamGia.Text = "-" + giamGia.ToString("N0") + " VNĐ";
                lblTongTien.Text = tongCuoi.ToString("N0") + " VNĐ";

                // Xử lý trạng thái (Badge)
                bool daThanhToan = r["TrangThai"].ToString() == "DaThanhToan";
                lblStatusBadge.Text = daThanhToan ? "ĐÃ THANH TOÁN" : "CHỜ THANH TOÁN";
                lblStatusBadge.CssClass = daThanhToan ? "badge rounded-pill bg-success" : "badge rounded-pill bg-warning text-dark";

                // Nếu đã thanh toán: Ẩn các nút thao tác
                if (daThanhToan)
                {
                    btnConfirmPayment.Visible = false;
                    pnlPaymentMethods.Visible = false;
                    pnlQRCode.Visible = false;
                }
            }
        }

        protected void rblPaymentMethod_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Tự động hiện mã QR nếu chọn chuyển khoản
            pnlQRCode.Visible = (rblPaymentMethod.SelectedValue == "ChuyenKhoan");
        }

        protected void btnConfirmPayment_Click(object sender, EventArgs e)
        {
            string maHD = lblMaHD.Text;
            string method = rblPaymentMethod.SelectedValue;

            if (string.IsNullOrEmpty(method))
            {
                ThongBao("Vui lòng chọn phương thức thanh toán!");
                return;
            }

            // MySQL: Sử dụng NOW() để lấy thời gian thực tế
            string sqlUpdate = $@"UPDATE HOA_DON SET 
                                 TrangThai = 'DaThanhToan', 
                                 HinhThucThanhToan = N'{method}',
                                 NgayThanhToan = NOW() 
                                 WHERE MaHD = '{maHD}'";

            if (sys.conn.Ghi(sqlUpdate) > 0)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Xác nhận thanh toán thành công!');", true);
                LoadData(maHD); // Cập nhật lại giao diện
            }
        }

        private void ThongBao(string msg)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{msg}');", true);
        }
    }
}