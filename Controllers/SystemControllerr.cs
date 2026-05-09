using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
// Sửa lại namespace theo đúng Solution trong ảnh
using QUẢN_LÝ_HOTEL.DataAccess;

namespace QUẢN_LÝ_HOTEL.Controllers
{
    public class SystemControllerr
    {
        // Sử dụng conn xuyên suốt bộ code
        public CDataAccess conn = new CDataAccess();

        // ==========================================
        // 1. QUẢN LÝ TÀI KHOẢN & ĐĂNG NHẬP
        // ==========================================

        public DataTable CheckLoginNV(string user, string pass)
        {
            string sql = $"SELECT * FROM NHAN_VIEN WHERE TaiKhoan = '{user}' AND MatKhau = '{pass}'";
            return conn.Doc(sql);
        }

        public DataTable CheckLoginKH(string user, string pass)
        {
            string sql = $@"SELECT MaKH, TenKH FROM khach_hang 
                            WHERE (TaiKhoan = '{user}' OR DienThoai = '{user}' OR Email = '{user}') 
                            AND MatKhau = '{pass}'";
            return conn.Doc(sql);
        }

        public bool KiemTraTonTai(string taiKhoan, string email, string cccd)
        {
            string sql = $"SELECT COUNT(*) FROM khach_hang WHERE TaiKhoan = '{taiKhoan}' OR Email = '{email}' OR CCCD = '{cccd}'";
            DataTable dt = conn.Doc(sql);
            return dt != null && Convert.ToInt32(dt.Rows[0][0]) > 0;
        }

        public bool DangKyKhachHang(string ten, string sdt, string cccd, string email, string diachi, string taiKhoan, string pass)
        {
            try
            {
                // Tạo Mã KH duy nhất
                string maKH = "KH" + Guid.NewGuid().ToString().Substring(0, 8).ToUpper();

                // Xử lý dấu nháy đơn để tránh lỗi SQL khi người dùng nhập chuỗi có ký tự đặc biệt
                ten = ten.Replace("'", "''");
                diachi = diachi.Replace("'", "''");
                taiKhoan = taiKhoan.Replace("'", "''");

                // Câu lệnh SQL (Lưu ý: Tên cột phải khớp chính xác với Database của bạn)
                string sql = $@"INSERT INTO khach_hang (MaKH, TenKH, DienThoai, CCCD, Email, DiaChi, TaiKhoan, MatKhau) 
                        VALUES ('{maKH}', N'{ten}', '{sdt}', '{cccd}', '{email}', N'{diachi}', '{taiKhoan}', '{pass}')";

                // Sử dụng conn.Ghi (hoặc conn.Lenh tùy vào class Connection của bạn)
                // Nếu hàm Ghi trả về số dòng bị ảnh hưởng, ta so sánh > 0
                return conn.Ghi(sql) > 0;
            }
            catch (Exception ex)
            {
                // Debug lỗi nếu cần thiết
                System.Diagnostics.Debug.WriteLine("Lỗi Đăng ký: " + ex.Message);
                return false;
            }
        }
        public DataTable LayDuLieu(string query)
        {
            string sql = "SELECT * FROM " + query;
            return conn.Doc(sql);
        }

        // ==========================================
        // 2. QUẢN LÝ PHÒNG (CRUD)
        // ==========================================

        public DataTable LayTatCaPhong()
        {
            string sql = @"SELECT p.MaPhong, p.TenPhong, lp.TenLoaiPhong, p.Tang, p.TrangThai, p.MaLoaiPhong 
                           FROM PHONG p JOIN LOAI_PHONG lp ON p.MaLoaiPhong = lp.MaLoaiPhong";
            return conn.Doc(sql);
        }

        public DataTable LayTatCaLoaiPhong()
        {
            string sql = "SELECT MaLoaiPhong, TenLoaiPhong FROM LOAI_PHONG";
            return conn.Doc(sql);
        }

        public bool ThemPhong(string ma, string maLoai, int tang, string trangThai)
        {
            string sql = $"INSERT INTO PHONG (MaPhong, MaLoaiPhong, Tang, TrangThai, TenPhong) " +
                         $"VALUES ('{ma}', '{maLoai}', {tang}, N'{trangThai}', N'Phòng {ma}')";
            return conn.Ghi(sql) > 0;
        }

        public bool CapNhatPhong(string ma, string maLoai, int tang, string trangThai, string tenPhong)
        {
            string sql = $"UPDATE PHONG SET MaLoaiPhong = '{maLoai}', Tang = {tang}, TrangThai = N'{trangThai}', TenPhong = N'{tenPhong}' " +
                         $"WHERE MaPhong = '{ma}'";
            return conn.Ghi(sql) > 0;
        }

        public bool XoaPhong(string ma)
        {
            try
            {
                string sql = $"DELETE FROM PHONG WHERE MaPhong = '{ma}'";
                return conn.Ghi(sql) > 0;
            }
            catch { return false; }
        }

        // ==========================================
        // 3. VẬN HÀNH & HÓA ĐƠN
        // ==========================================

        public bool CapNhatTrangThaiDatPhong(string maDatPhong, string trangThaiMoi)
        {
            string sql = $"UPDATE DAT_PHONG SET TrangThai = N'{trangThaiMoi}' WHERE MaDatPhong = '{maDatPhong}'";
            return conn.Ghi(sql) > 0;
        }

        public bool ThanhToanHoaDon(string maHD, string hinhThuc)
        {
            string sql = $"UPDATE HOA_DON SET TrangThai = N'DaThanhToan', NgayThanhToan = GETDATE(), HinhThucThanhToan = N'{hinhThuc}' WHERE MaHD = '{maHD}'";
            return conn.Ghi(sql) > 0;
        }

        // ==========================================
        // 4. QUẢN LÝ NHÂN VIÊN & KHÁCH HÀNG (Mới thêm)
        // ==========================================

        public DataTable LayTatCaNhanVien()
        {
            // Tên bảng đồng bộ với hàm CheckLoginNV là NHAN_VIEN
            string sql = "SELECT MaNV, TenNV, DienThoai, TaiKhoan FROM NHAN_VIEN";
            return conn.Doc(sql);
        }

        public DataTable LayTatCaKhachHang()
        {
            // Tên bảng đồng bộ với hàm CheckLoginKH là khach_hang
            string sql = "SELECT MaKH, TenKH, DienThoai, Email, CCCD FROM khach_hang";
            return conn.Doc(sql);
        }
    } // Kết thúc class SystemControllerr
} // Kết thúc namespace