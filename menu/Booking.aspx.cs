using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using QUẢN_LÝ_HOTEL.Controllers; // Cập nhật namespace mới

namespace QUẢN_LÝ_HOTEL.menu
{
    public partial class Booking : System.Web.UI.Page
    {
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("../Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                SetupDefaults();
                LoadPhongTrong();
                LoadDanhSachDaDat();
            }
        }

        private void SetupDefaults()
        {
            txtMaDP.Text = "DP" + DateTime.Now.ToString("yyyyMMddHHmmss");
            txtNgayNhan.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtNgayTra.Text = DateTime.Now.AddDays(1).ToString("yyyy-MM-dd");
            txtSoNguoi.Text = "1";
            txtTienCoc.Text = "0";
            txtMaKH.Text = "";
            txtGhiChu.Text = "";
        }

        private void LoadPhongTrong()
        {
            // MySQL: Sử dụng CONCAT để nối chuỗi và IFNULL thay cho ISNULL
            // LIMIT 1 thay cho TOP 1
            string sql = @"
            SELECT 
                p.MaPhong, p.HinhAnh, p.Tang, p.MoTaPhong, p.TenPhong,
                CONCAT(IFNULL(lp.TenLoaiPhong, 'Phòng'), ' - ', p.TenPhong) AS DisplayName,
                IFNULL((SELECT Gia FROM BANG_GIA_PHONG bg WHERE bg.MaLoaiPhong = p.MaLoaiPhong ORDER BY NgayApDung DESC LIMIT 1), 500000) as GiaPhong
            FROM PHONG p 
            LEFT JOIN LOAI_PHONG lp ON p.MaLoaiPhong = lp.MaLoaiPhong 
            WHERE p.TrangThai LIKE '%Trong%'";

            try
            {
                DataTable dt = sys.conn.Doc(sql);

                gvPhongHienTai.DataSource = dt;
                gvPhongHienTai.DataBind();

                ddlPhongTrong.Items.Clear();
                if (dt != null && dt.Rows.Count > 0)
                {
                    ddlPhongTrong.DataSource = dt;
                    ddlPhongTrong.DataTextField = "DisplayName";
                    ddlPhongTrong.DataValueField = "MaPhong";
                    ddlPhongTrong.DataBind();
                }
            }
            catch (Exception ex)
            {
                ThongBao("Lỗi tải phòng: " + ex.Message);
            }
            ddlPhongTrong.Items.Insert(0, new ListItem("-- Chọn phòng còn trống --", ""));
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadPhongTrong();
            ThongBao("Đã cập nhật danh sách phòng mới nhất.");
        }

        private void LoadDanhSachDaDat()
        {
            // MySQL: LIMIT 10 đặt ở cuối câu lệnh
            string sql = "SELECT MaDatPhong, MaPhong, MaKH, TrangThai FROM DAT_PHONG ORDER BY MaDatPhong DESC LIMIT 10";
            DataTable dt = sys.conn.Doc(sql);
            gvDanhSachDaDat.DataSource = dt;
            gvDanhSachDaDat.DataBind();
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            string maDP = txtMaDP.Text;
            string maKH = txtMaKH.Text.Trim();
            string maPhong = ddlPhongTrong.SelectedValue;

            if (string.IsNullOrEmpty(maKH) || ddlPhongTrong.SelectedIndex <= 0)
            {
                ThongBao("Lỗi: Bạn chưa nhập Mã khách hàng hoặc chưa chọn phòng!");
                return;
            }

            string tienCocRaw = string.IsNullOrEmpty(txtTienCoc.Text) ? "0" : txtTienCoc.Text.Replace(",", "").Replace(".", "");

            // 1. Lưu phiếu đặt (Sử dụng NOW() cho MySQL)
            string sqlBooking = $@"INSERT INTO DAT_PHONG (MaDatPhong, MaKH, MaPhong, ThoiGianDat, NgayNhanDuKien, NgayTraDuKien, SoNguoi, TienCoc, TrangThai, GhiChu) 
                                 VALUES ('{maDP}', '{maKH}', '{maPhong}', NOW(), '{txtNgayNhan.Text}', '{txtNgayTra.Text}', {txtSoNguoi.Text}, {tienCocRaw}, 'ChoXacNhan', '{txtGhiChu.Text}')";

            // 2. Cập nhật trạng thái phòng thành 'DangO' (Đồng bộ không dấu cho MySQL)
            string sqlUpdateRoom = $"UPDATE PHONG SET TrangThai = 'DangO' WHERE MaPhong = '{maPhong}'";

            try
            {
                if (sys.conn.Ghi(sqlBooking) > 0)
                {
                    sys.conn.Ghi(sqlUpdateRoom);
                    ThongBao("Chúc mừng! Bạn đã đặt phòng thành công.");

                    SetupDefaults();
                    LoadPhongTrong();
                    LoadDanhSachDaDat();
                }
            }
            catch (Exception ex)
            {
                ThongBao("Lỗi lưu đặt phòng: " + ex.Message);
            }
        }

        protected void gvDanhSachDaDat_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "HuyDat")
            {
                string maDP = e.CommandArgument.ToString();
                DataTable dt = sys.conn.Doc($"SELECT MaPhong FROM DAT_PHONG WHERE MaDatPhong='{maDP}'");

                try
                {
                    if (dt != null && dt.Rows.Count > 0)
                    {
                        string maPhong = dt.Rows[0]["MaPhong"].ToString();

                        // Trả trạng thái về 'Trong'
                        sys.conn.Ghi($"UPDATE PHONG SET TrangThai = 'Trong' WHERE MaPhong = '{maPhong}'");
                        sys.conn.Ghi($"DELETE FROM DAT_PHONG WHERE MaDatPhong = '{maDP}'");

                        ThongBao("Đã hủy phiếu và giải phóng phòng!");
                        LoadPhongTrong();
                        LoadDanhSachDaDat();
                    }
                }
                catch (Exception ex)
                {
                    ThongBao("Lỗi khi hủy: " + ex.Message);
                }
            }
        }

        public string GetStatusText(object status)
        {
            if (status == null || status == DBNull.Value) return "N/A";
            string s = status.ToString();

            // Ánh xạ lại các mã trạng thái sang tiếng Việt hiển thị cho đẹp
            switch (s)
            {
                case "Trong": return "Còn trống";
                case "DangO": return "Đang ở";
                case "ChoXacNhan": return "Chờ xác nhận";
                default: return s;
            }
        }

        private void ThongBao(string msg)
        {
            string safeMsg = msg.Replace("'", "\"");
            string script = $"alert('{safeMsg}');";
            ScriptManager.RegisterStartupScript(this, GetType(), "msg", script, true);
        }
    }
}