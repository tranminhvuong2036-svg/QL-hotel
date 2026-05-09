using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
// Sửa lại namespace theo đúng Solution trong ảnh
using QUẢN_LÝ_HOTEL.DataAccess;

namespace QUẢN_LÝ_HOTEL.Controllers
{
    public class BookingController
    {
        CDataAccess db = new CDataAccess();

        // --- QUẢN LÝ KHÁCH HÀNG ---

        public DataTable TimKhachTheoCCCD(string cccd) =>
            db.Doc($"SELECT * FROM KHACH_HANG WHERE CCCD = '{cccd}'");

        public bool ThemKhachHang(string ma, string ten, string sdt, string cccd, string email, string diaChi) =>
            db.Ghi($@"INSERT INTO KHACH_HANG (MaKH, TenKH, DienThoai, CCCD, Email, DiaChi) 
                     VALUES ('{ma}', N'{ten}', '{sdt}', '{cccd}', '{email}', N'{diaChi}')") > 0;

        // MỚI: Cập nhật thông tin khách hàng hiện có
        public bool CapNhatKhachHang(string ma, string ten, string sdt, string email, string diaChi) =>
            db.Ghi($@"UPDATE KHACH_HANG SET TenKH = N'{ten}', DienThoai = '{sdt}', 
                     Email = '{email}', DiaChi = N'{diaChi}' WHERE MaKH = '{ma}'") > 0;

        // --- QUẢN LÝ ĐẶT PHÒNG ---

        public bool TaoPhieuDat(string ma, string kh, string phong, string nv, DateTime nhan, DateTime tra, int soNguoi, double tienCoc) =>
            db.Ghi($@"INSERT INTO DAT_PHONG (MaDatPhong, MaKH, MaPhong, MaNV, ThoiGianDat, NgayNhanDuKien, NgayTraDuKien, SoNguoi, TienCoc, TrangThai) 
                     VALUES ('{ma}', '{kh}', '{phong}', '{nv}', NOW(), '{nhan:yyyy-MM-dd HH:mm:ss}', '{tra:yyyy-MM-dd HH:mm:ss}', {soNguoi}, {tienCoc}, 'ChoXacNhan')") > 0;

        // MỚI: Cập nhật thông tin phiếu đặt (Sửa ngày nhận/trả hoặc số người)
        public bool CapNhatPhieuDat(string ma, DateTime nhan, DateTime tra, int soNguoi, string trangThai) =>
            db.Ghi($@"UPDATE DAT_PHONG SET NgayNhanDuKien = '{nhan:yyyy-MM-dd HH:mm:ss}', 
                     NgayTraDuKien = '{tra:yyyy-MM-dd HH:mm:ss}', SoNguoi = {soNguoi}, 
                     TrangThai = N'{trangThai}' WHERE MaDatPhong = '{ma}'") > 0;

        // --- QUẢN LÝ DANH SÁCH CHỜ ---

        public DataTable LayDanhSachCho() =>
            db.Doc("SELECT * FROM DANH_SACH_CHO WHERE TrangThai = 'DangCho'");

        // MỚI: Cập nhật trạng thái danh sách chờ (Ví dụ: Chuyển sang 'DaNhanPhong' hoặc 'Huy')
        public bool CapNhatTrangThaiCho(int maCho, string trangThaiMoi) =>
            db.Ghi($"UPDATE DANH_SACH_CHO SET TrangThai = N'{trangThaiMoi}' WHERE MaCho = {maCho}") > 0;

        public bool XoaKhoiDanhSachCho(int maCho) =>
            db.Ghi($"DELETE FROM DANH_SACH_CHO WHERE MaCho = {maCho}") > 0;
    }
}