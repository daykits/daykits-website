# DAYKITS — Website

Website giới thiệu sản phẩm kỹ thuật số, viết bằng HTML, CSS và JavaScript thuần. Có thể lưu trữ miễn phí bằng GitHub Pages.

## Chạy thử trên máy tính

1. Tải hoặc giải nén mã nguồn.
2. Mở thư mục `daykits-website`.
3. Mở `index.html` bằng trình duyệt.

## Đưa website lên GitHub Pages

1. Đăng nhập https://github.com/
2. Tạo repository mới tên `daykits-website`.
3. Chọn **Public**.
4. Tải toàn bộ nội dung thư mục này lên repository (giữ nguyên cấu trúc file).
5. Vào **Settings → Pages**.
6. Trong **Build and deployment**, chọn **Deploy from a branch**.
7. Chọn branch `main`, folder `/ (root)`, sau đó nhấn **Save**.
8. Đợi GitHub hoàn tất triển khai. Website mặc định có địa chỉ:
   `https://TEN-TAI-KHOAN.github.io/daykits-website/`

## Kết nối tên miền get.daykits.win

Bạn phải sở hữu hoặc có quyền quản lý DNS của `daykits.win`. Tên miền `get.daykits.win` không tự động miễn phí chỉ vì dùng GitHub Pages.

1. Trong repository, mở **Settings → Pages → Custom domain**.
2. Nhập `get.daykits.win`, nhấn **Save**.
3. Mở trang quản lý DNS nơi bạn đang quản lý `daykits.win`.
4. Tạo bản ghi DNS:
   - Type: `CNAME`
   - Name/Host: `get`
   - Target/Value: `TEN-TAI-KHOAN.github.io`
   - TTL: Auto hoặc mặc định
5. Thay `TEN-TAI-KHOAN` bằng tên tài khoản GitHub thật của bạn. Không thêm `https://` và không thêm đường dẫn repository.
6. Chờ DNS cập nhật. Quay lại **Settings → Pages**, bật **Enforce HTTPS** khi tùy chọn này khả dụng.

Nếu DNS đang có bản ghi `A`, `AAAA` hoặc `CNAME` trùng cho host `get`, hãy kiểm tra và loại bỏ bản ghi xung đột trước khi thêm CNAME. Không xóa các bản ghi email hoặc bản ghi của tên miền gốc nếu không hiểu rõ tác dụng.

## Thêm hoặc sửa sản phẩm

Mở `script.js`, tìm mảng `PRODUCTS` ở đầu file. Mỗi sản phẩm có dạng:

```js
{
  id: "my-product",
  name: "Tên sản phẩm",
  category: "Công cụ",
  categoryKey: "tools",
  description: "Mô tả ngắn.",
  details: "Thông tin đầy đủ về sản phẩm.",
  symbol: "✦",
  art: "purple",
  label: "NEW",
  version: "1.0",
  downloadUrl: "https://example.com/file.zip",
  price: "Miễn phí"
}
```

Giá trị `categoryKey` nên là một trong:
- `resources` — Tài nguyên
- `design` — Thiết kế
- `tools` — Công cụ

`downloadUrl` đang để trống trong các sản phẩm mẫu. Hãy thay bằng URL tải xuống thực tế do bạn quản lý. Không dùng liên kết giả.

Các giá trị `art` được hỗ trợ: `purple`, `cyan`, `orange`, `blue`, `green`, `pink`.

## Cấu trúc thư mục

```text
daykits-website/
├── index.html
├── style.css
├── script.js
├── CNAME
├── README.md
└── assets/
    └── favicon.svg
```

## Lưu ý

- Repository Public nghĩa là mọi người có thể xem và sao chép mã nguồn.
- Không đưa mật khẩu, API key, token riêng tư hoặc dữ liệu bí mật vào repository.
- GitHub Pages phù hợp với website tĩnh. Chức năng đăng nhập, cơ sở dữ liệu, quản trị sản phẩm an toàn và thanh toán cần dịch vụ backend riêng.
- Nội dung sản phẩm trong website hiện là dữ liệu minh họa. Hãy thay bằng sản phẩm và đường dẫn thật trước khi công bố.
