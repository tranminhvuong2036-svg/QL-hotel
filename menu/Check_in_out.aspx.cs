using System;
using System.Data;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using QUẢN_LÝ_HOTEL.Controllers; // Đồng bộ namespace

namespace QUẢN_LÝ_HOTEL.menu
{
    public partial class CheckInOut : System.Web.UI.Page
    {
        SystemControllerr sys = new SystemControllerr();

        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Kiểm soát quyền truy cập (Security Check)
            if (Session["User"] == null)
            {
                Response.Redirect("../Login.aspx"); // Quay về trang login ở thư mục gốc
                return;
            }

            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData()
        {
            // Lấy danh sách từ bảng CHECK_IN_OUT, hiển thị các phiếu mới nhất lên đầu
            string sql = "SELECT * FROM CHECK_IN_OUT ORDER BY MaPhieu DESC";
            gvCheckInOut.DataSource = sys.conn.Doc(sql);
            gvCheckInOut.DataBind();
        }

        protected void gvCheckInOut_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SelectRow")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                string maPhieu = gvCheckInOut.DataKeys[index].Value.ToString();

                DataTable dt = sys.conn.Doc($"SELECT * FROM CHECK_IN_OUT WHERE MaPhieu='{maPhieu}'");
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfMaPhieu.Value = r["MaPhieu"].ToString();
                    txtMaDP.Text = r["MaDatPhong"].ToString();

                    // Đổ dữ liệu thời gian vào TextBox DateTimeLocal (định dạng yyyy-MM-ddTHH:mm)
                    if (r["GioCheckInThucTe"] != DBNull.Value)
                        txtCheckInThucTe.Text = Convert.ToDateTime(r["GioCheckInThucTe"]).ToString("yyyy-MM-ddTHH:mm");

                    if (r["GioCheckOutThucTe"] != DBNull.Value)
                        txtCheckOutThucTe.Text = Convert.ToDateTime(r["GioCheckOutThucTe"]).ToString("yyyy-MM-ddTHH:mm");

                    ddlTrangThai.SelectedValue = r["TrangThai"].ToString();
                    txtGhiChu.Text = r["GhiChu"].ToString();

                    // Thông báo cho người dùng biết đã chọn phiếu thành công
                    ThongBao("Đã chọn phiếu " + maPhieu);
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string maPhieu = hfMaPhieu.Value;
            // Thay chữ T (của DateTimeLocal) bằng khoảng trắng để lưu vào SQL Server
            string checkin = txtCheckInThucTe.Text.Replace("T", " ");
            string checkout = txtCheckOutThucTe.Text.Replace("T", " ");
            string status = ddlTrangThai.SelectedValue;
            string ghichu = txtGhiChu.Text.Trim();

            if (string.IsNullOrEmpty(maPhieu))
            {
                ThongBao("Vui lòng chọn một phiếu từ danh sách trước!");
                return;
            }

            // 1. Cập nhật bảng Check In - Out
            string sql = $@"UPDATE CHECK_IN_OUT 
                            SET GioCheckInThucTe= {(string.IsNullOrEmpty(checkin) ? "NULL" : $"'{checkin}'")}, 
                                GioCheckOutThucTe= {(string.IsNullOrEmpty(checkout) ? "NULL" : $"'{checkout}'")}, 
                                TrangThai='{status}', 
                                GhiChu=N'{ghichu}' 
                            WHERE MaPhieu='{maPhieu}'";

            try
            {
                if (sys.conn.Ghi(sql) > 0)
                {
                    // 2. Tự động cập nhật trạng thái phòng dựa trên hành động (Logic nghiệp vụ)
                    UpdateRoomStatus(maPhieu, status);

                    ThongBao("Cập nhật trạng thái Check-in/out thành công!");
                    btnReset_Click(null, null);
                    LoadData();
                }
            }
            catch (Exception ex)
            {
                ThongBao("Lỗi: " + ex.Message);
            }
        }

        private void UpdateRoomStatus(string maPhieu, string status)
        {
            // Truy vấn lồng để tìm MaPhong thuộc phiếu đặt phòng này
            string getRoomSql = $@"SELECT MaPhong FROM DAT_PHONG 
                                  WHERE MaDatPhong = (SELECT MaDatPhong FROM CHECK_IN_OUT WHERE MaPhieu='{maPhieu}')";
            DataTable dt = sys.conn.Doc(getRoomSql);

            if (dt.Rows.Count > 0)
            {
                string maPhong = dt.Rows[0]["MaPhong"].ToString();
                string roomStatus = "Trong";

                // Logic: Check-in -> Đang ở | Check-out -> Trống (để dọn dẹp)
                if (status == "DaCheckIn") roomStatus = "DangO";
                else if (status == "DaCheckOut") roomStatus = "Trong";

                sys.conn.Ghi($"UPDATE PHONG SET TrangThai='{roomStatus}' WHERE MaPhong='{maPhong}'");
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            hfMaPhieu.Value = "";
            txtMaDP.Text = "";
            txtCheckInThucTe.Text = "";
            txtCheckOutThucTe.Text = "";
            txtGhiChu.Text = "";
            ddlTrangThai.SelectedIndex = 0;
        }

        // Hàm hỗ trợ hiển thị Alert nhanh
        private void ThongBao(string msg)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{msg}');", true);
        }

        // Định dạng màu sắc Badge trên GridView
        public string GetStatusBadge(string status)
        {
            switch (status)
            {
                case "ChoCheckIn": return "badge bg-warning text-dark";
                case "DaCheckIn": return "badge bg-primary";
                case "DaCheckOut": return "badge bg-success";
                default: return "badge bg-secondary";
            }
        }
    }
}