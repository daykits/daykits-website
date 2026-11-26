/*
 * DAYKITS — Product catalog and interactions
 * Chỉnh sửa mảng PRODUCTS bên dưới để thêm/sửa sản phẩm.
 * Đặt downloadUrl thành đường dẫn file thật hoặc URL tải xuống.
 */
const PRODUCTS = [
  {
    id: "starter-kit",
    name: "Creator Starter Kit",
    category: "Tài nguyên",
    categoryKey: "resources",
    description: "Bộ tài nguyên khởi đầu dành cho những người yêu thích sáng tạo nội dung số.",
    details: "Một mục mẫu để bạn thay bằng mô tả sản phẩm thật. Hãy thêm hình ảnh, tài liệu hướng dẫn và liên kết tải xuống khi sẵn sàng.",
    symbol: "✦",
    art: "purple",
    label: "FEATURED",
    version: "1.0",
    downloadUrl: "",
    price: "Miễn phí"
  },
  {
    id: "design-toolkit",
    name: "Design Toolkit",
    category: "Thiết kế",
    categoryKey: "design",
    description: "Tài nguyên giao diện và cảm hứng dành cho các dự án thiết kế.",
    details: "Mục mẫu cho danh mục thiết kế. Bạn có thể thay thế bằng bộ icon, template, preset hoặc tài nguyên do bạn sở hữu.",
    symbol: "◈",
    art: "pink",
    label: "DESIGN",
    version: "1.0",
    downloadUrl: "",
    price: "Miễn phí"
  },
  {
    id: "developer-tools",
    name: "Developer Tools",
    category: "Công cụ",
    categoryKey: "tools",
    description: "Bộ công cụ hỗ trợ quy trình làm việc và phát triển dự án.",
    details: "Mục mẫu dành cho công cụ lập trình. Hãy ghi rõ hệ điều hành hỗ trợ, yêu cầu cài đặt và giấy phép sử dụng.",
    symbol: "</>",
    art: "cyan",
    label: "TOOLS",
    version: "1.0",
    downloadUrl: "",
    price: "Miễn phí"
  },
  {
    id: "ui-components",
    name: "UI Components",
    category: "Thiết kế",
    categoryKey: "design",
    description: "Các thành phần giao diện có thể tái sử dụng cho website và ứng dụng.",
    details: "Thay mục mẫu này bằng thư viện component của bạn. Nên đính kèm tài liệu sử dụng và thông tin phiên bản.",
    symbol: "▦",
    art: "blue",
    label: "UI KIT",
    version: "1.0",
    downloadUrl: "",
    price: "Miễn phí"
  },
  {
    id: "productivity-pack",
    name: "Productivity Pack",
    category: "Tài nguyên",
    categoryKey: "resources",
    description: "Tài nguyên giúp bạn sắp xếp công việc và quản lý ý tưởng hiệu quả.",
    details: "Một vị trí mẫu cho template quản lý công việc, checklist hoặc tài liệu hướng dẫn.",
    symbol: "✧",
    art: "green",
    label: "PRODUCTIVITY",
    version: "1.0",
    downloadUrl: "",
    price: "Miễn phí"
  },
  {
    id: "web-presets",
    name: "Web Presets",
    category: "Công cụ",
    categoryKey: "tools",
    description: "Các thiết lập và mẫu tham khảo cho hành trình xây dựng web.",
    details: "Thay thế bằng bộ preset hoặc mã nguồn của bạn. Chỉ chia sẻ những nội dung bạn có quyền phân phối.",
    symbol: "⌘",
    art: "orange",
    label: "WEB",
    version: "1.0",
    downloadUrl: "",
    price: "Miễn phí"
  }
];

const $ = (selector) => document.querySelector(selector);
const productGrid = $("#productGrid");
const searchInput = $("#searchInput");
const categoryFilters = $("#categoryFilters");
const emptyState = $("#emptyState");
const dialog = $("#productDialog");
const dialogContent = $("#dialogContent");
let activeCategory = "all";
let searchTerm = "";

const categories = [
  { key: "all", label: "Tất cả" },
  { key: "resources", label: "Tài nguyên" },
  { key: "design", label: "Thiết kế" },
  { key: "tools", label: "Công cụ" }
];

function renderFilters() {
  categoryFilters.innerHTML = categories.map(category => `
    <button class="filter-chip ${activeCategory === category.key ? "selected" : ""}"
      data-category="${category.key}" aria-pressed="${activeCategory === category.key}">
      ${category.label}
    </button>`).join("");
}

function getVisibleProducts() {
  return PRODUCTS.filter(product => {
    const matchesCategory = activeCategory === "all" || product.categoryKey === activeCategory;
    const haystack = `${product.name} ${product.category} ${product.description}`.toLocaleLowerCase("vi");
    return matchesCategory && haystack.includes(searchTerm.toLocaleLowerCase("vi"));
  });
}

function renderProducts() {
  const visible = getVisibleProducts();
  $("#productCount").textContent = visible.length;
  productGrid.innerHTML = visible.map(product => `
    <article class="product-card">
      <div class="product-art ${safeClass(product.art)}">
        <span class="product-tag">${escapeHTML(product.label)}</span>
        <span class="art-symbol">${escapeHTML(product.symbol)}</span>
      </div>
      <div class="product-body">
        <div class="product-meta"><span>${escapeHTML(product.category)}</span><span>v${escapeHTML(product.version)}</span></div>
        <h3>${escapeHTML(product.name)}</h3>
        <p>${escapeHTML(product.description)}</p>
        <div class="product-footer">
          <strong>${escapeHTML(product.price)}</strong>
          <button type="button" data-open-product="${escapeHTML(product.id)}">Xem chi tiết ↗</button>
        </div>
      </div>
    </article>`).join("");
  emptyState.hidden = visible.length !== 0;
  productGrid.hidden = visible.length === 0;
}

function openProduct(id) {
  const product = PRODUCTS.find(item => item.id === id);
  if (!product) return;
  const hasDownload = Boolean(product.downloadUrl && product.downloadUrl.trim());
  dialogContent.innerHTML = `
    <div class="dialog-content">
      <div class="dialog-art ${safeClass(product.art)}">${escapeHTML(product.symbol)}</div>
      <div class="product-meta"><span>${escapeHTML(product.category)}</span><span>Phiên bản ${escapeHTML(product.version)}</span></div>
      <h2>${escapeHTML(product.name)}</h2>
      <p>${escapeHTML(product.details)}</p>
      <div class="dialog-actions">
        ${hasDownload
          ? `<a class="button button-primary" href="${safeURL(product.downloadUrl)}" target="_blank" rel="noopener noreferrer">Tải sản phẩm ↗</a>`
          : `<button class="button button-primary" type="button" id="downloadNotice">Chưa có liên kết tải</button>`}
        <button class="button button-ghost" type="button" id="dialogOkay">Đóng</button>
      </div>
    </div>`;
  if (typeof dialog.showModal === "function") dialog.showModal();
  else dialog.setAttribute("open", "");
  $("#dialogOkay")?.addEventListener("click", closeDialog);
  $("#downloadNotice")?.addEventListener("click", () => showToast("Chủ website chưa thêm liên kết tải cho sản phẩm này."));
}

function closeDialog() {
  if (typeof dialog.close === "function") dialog.close();
  else dialog.removeAttribute("open");
}

function escapeHTML(value) {
  return String(value).replace(/[&<>"']/g, char => ({
    "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"
  })[char]);
}
function safeClass(value) {
  return /^[a-z0-9-]+$/i.test(value) ? value : "purple";
}
function safeURL(value) {
  try {
    const url = new URL(value, window.location.href);
    return ["http:", "https:"].includes(url.protocol) ? escapeHTML(url.href) : "#";
  } catch { return "#"; }
}
let toastTimer;
function showToast(message) {
  const toast = $("#toast");
  toast.textContent = message;
  toast.classList.add("show");
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toast.classList.remove("show"), 2600);
}

categoryFilters.addEventListener("click", event => {
  const button = event.target.closest("[data-category]");
  if (!button) return;
  activeCategory = button.dataset.category;
  renderFilters();
  renderProducts();
});
searchInput.addEventListener("input", event => {
  searchTerm = event.target.value.trim();
  renderProducts();
});
productGrid.addEventListener("click", event => {
  const button = event.target.closest("[data-open-product]");
  if (button) openProduct(button.dataset.openProduct);
});
$("#resetFilters").addEventListener("click", () => {
  activeCategory = "all";
  searchTerm = "";
  searchInput.value = "";
  renderFilters();
  renderProducts();
});
$("#dialogClose").addEventListener("click", closeDialog);
dialog.addEventListener("click", event => {
  if (event.target === dialog) closeDialog();
});
$("#themeToggle").addEventListener("click", () => {
  document.body.classList.toggle("light-theme");
  const isLight = document.body.classList.contains("light-theme");
  try { localStorage.setItem("daykits-theme", isLight ? "light" : "dark"); } catch {}
  showToast(isLight ? "Đã bật giao diện sáng." : "Đã bật giao diện tối.");
});
try {
  if (localStorage.getItem("daykits-theme") === "light") document.body.classList.add("light-theme");
} catch {}
$("#menuToggle").addEventListener("click", () => {
  const nav = $(".desktop-nav");
  const opened = nav.classList.toggle("open");
  $("#menuToggle").setAttribute("aria-expanded", String(opened));
});
$(".desktop-nav").addEventListener("click", event => {
  if (event.target.closest("a")) {
    $(".desktop-nav").classList.remove("open");
    $("#menuToggle").setAttribute("aria-expanded", "false");
  }
});
document.addEventListener("keydown", event => {
  if (event.key === "/" && !["INPUT", "TEXTAREA"].includes(document.activeElement.tagName)) {
    event.preventDefault();
    searchInput.focus();
  }
});
$("#year").textContent = new Date().getFullYear();

renderFilters();
renderProducts();
