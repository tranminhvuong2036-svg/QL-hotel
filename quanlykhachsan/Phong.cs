using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.quanlykhachsan
{
    public class Phong
    {
        public string MaPhong { get; set; }
        public string MaLoaiPhong { get; set; }
        public string TenPhong { get; set; }
        public int Tang { get; set; }
        public string TrangThai { get; set; } // Trong, DangO, BaoTri, DonDep
        public string MoTaPhong { get; set; }
        public string HinhAnh { get; set; }
    }
}