using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.quanlykhachsan
{
    public class datphong
    {
        public string MaDatPhong { get; set; }
        public string MaKH { get; set; }
        public string MaPhong { get; set; }
        public string MaNV { get; set; }
        public DateTime ThoiGianDat { get; set; }
        public DateTime HanGiuCho { get; set; }
        public DateTime NgayNhanDuKien { get; set; }
        public DateTime NgayTraDuKien { get; set; }
        public int SoNguoi { get; set; }
        public double TienCoc { get; set; }
        public string TrangThai { get; set; } // ChoXacNhan, DaCoc, DaCheckIn...
        public string GhiChu { get; set; }
    }
}