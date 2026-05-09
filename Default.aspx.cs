using System;
using System.Data;
using System.Web.UI;
using QUẢN_LÝ_HOTEL.Controllers;

namespace QUẢN_LÝ_HOTEL
{
    public partial class _Default : Page
    {
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // BỔ SUNG: Kiểm tra nếu Session bị timeout thì đẩy về Login
            if (Session["UserType"] == null && !IsPostBack)
            {
                // Cho phép khách (GUEST) xem phòng trống, nhưng nếu cần quản lý thì bắt login
                // Tùy vào yêu cầu của bạn, có thể để trống hoặc chuyển hướng.
            }

            if (!IsPostBack)
            {
                HienThiLoiChao();

                string userType = Session["UserType"] != null ? Session["UserType"].ToString() : "GUEST";

                if (userType == "NV")
                {
                    LoadDashboardStats();
                    LoadRecentBookings();
                }
                else
                {
                    LoadDanhSachPhongTrong();
                }
            }
        }

        private void HienThiLoiChao()
        {
            if (Session["UserName"] != null)
            {
                lblWelcome.Text = "Chào mừng quay trở lại, " + Session["UserName"].ToString() + "!";
            }
            else
            {
                // Sửa lại đường dẫn dùng ResolveUrl để tránh lỗi 404
                lblWelcome.Text = "Chào mừng bạn đến với Hotel, vui lòng <a href='" + ResolveUrl("~/Login.aspx") + "'>Đăng nhập</a> để đặt phòng.";
            }
        }

        private void LoadDashboardStats()
        {
            try
            {
                // Các câu lệnh SQL của bạn đã rất tốt và chuẩn MySQL
                DataTable dtTong = sys.conn.Doc("SELECT COUNT(*) FROM phong");
                DataTable dtTrong = sys.conn.Doc("SELECT COUNT(*) FROM phong WHERE TrangThai = 'Trong'");
                DataTable dtDangO = sys.conn.Doc("SELECT COUNT(*) FROM phong WHERE TrangThai = 'DangO'");

                if (dtTong != null && dtTong.Rows.Count > 0) lblTongPhong.Text = dtTong.Rows[0][0].ToString();
                if (dtTrong != null && dtTrong.Rows.Count > 0) lblPhongTrong.Text = dtTrong.Rows[0][0].ToString();
                if (dtDangO != null && dtDangO.Rows.Count > 0) lblPhongDangO.Text = dtDangO.Rows[0][0].ToString();

                string sqlDT = "SELECT SUM(TongTien) FROM hoa_don WHERE DATE(NgayLap) = CURDATE()";
                DataTable dtDT = sys.conn.Doc(sqlDT);

                if (dtDT != null && dtDT.Rows.Count > 0 && dtDT.Rows[0][0] != DBNull.Value)
                {
                    lblDoanhThu.Text = string.Format("{0:N0} VNĐ", dtDT.Rows[0][0]);
                }
                else
                {
                    lblDoanhThu.Text = "0 VNĐ";
                }
            }
            catch (Exception ex)
            {
                // Log lỗi ra màn hình debug nếu cần
                System.Diagnostics.Debug.WriteLine("Lỗi Dashboard: " + ex.Message);
            }
        }

        private void LoadRecentBookings()
        {
            string sql = @"SELECT b.MaDatPhong, k.TenKH, b.MaPhong, b.NgayDen, b.TrangThai
                           FROM booking b JOIN khach_hang k ON b.MaKH = k.MaKH
                           ORDER BY b.NgayDat DESC LIMIT 5";

            DataTable dt = sys.conn.Doc(sql);
            if (dt != null)
            {
                gvRecentBookings.DataSource = dt;
                gvRecentBookings.DataBind();
            }
        }

        private void LoadDanhSachPhongTrong()
        {
            string sql = @"SELECT p.MaPhong, p.TenPhong, lp.TenLoaiPhong, lp.Gia, p.HinhAnh 
                           FROM phong p JOIN loai_phong lp ON p.MaLoaiPhong = lp.MaLoaiPhong 
                           WHERE p.TrangThai = 'Trong'";

            DataTable dt = sys.conn.Doc(sql);
            if (dt != null)
            {
                rptPhongTrong.DataSource = dt;
                rptPhongTrong.DataBind();
            }
        }

        // BỔ SUNG: Cập nhật thêm các trạng thái phổ biến trong quản lý khách sạn
        public string GetStatusClass(object status)
        {
            string s = status?.ToString();
            switch (s)
            {
                case "DaXacNhan":
                case "DaThanhToan":
                    return "text-success"; // Màu xanh
                case "ChoThanhToan":
                case "ChoXacNhan":
                    return "text-warning"; // Màu vàng
                case "DaHuy":
                    return "text-danger";  // Màu đỏ (Mới thêm)
                default:
                    return "text-secondary"; // Màu xám (Mặc định)
            }
        }
    }
}