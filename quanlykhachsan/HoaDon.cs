using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.quanlykhachsan
{
    public class HoaDon
    {
        public string MaHD { get; set; }
        public string MaPhieu { get; set; }
        public string MaKM { get; set; }
        public double TienPhong { get; set; }
        public double TienDichVu { get; set; }
        public double PhuThu { get; set; }
        public double GiamGia { get; set; }
        public double TongTien { get; set; }
        public DateTime NgayThanhToan { get; set; }
        public string HinhThucThanhToan { get; set; } // TienMat / ChuyenKhoan / The
        public string TrangThai { get; set; } // ChuaThanhToan / DaThanhToan
    }
}