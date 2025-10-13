<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:output method="html" encoding="UTF-8"/>

	<!-- Keys for efficient lookups and grouping -->
	<xsl:key name="kMonByMa" match="MON" use="MAMON"/>
	<xsl:key name="kNhanVienByMa" match="NHANVIEN" use="MANV"/>
	<xsl:key name="kCTHDByMamon" match="CTHD" use="MAMON"/>
	<xsl:key name="kHDBySo" match="HOADON" use="SOHD"/>

	<xsl:template match="/">
		<html>
			<head>
				<meta charset="UTF-8"/>
				<title>Truy vấn quản lý bàn ăn</title>
				<style>
					body { font-family: Arial, sans-serif; margin: 24px; }
					h1 { margin-top: 0; }
					table { border-collapse: collapse; width: 100%; margin-bottom: 28px; }
					th, td { border: 1px solid #ccc; padding: 8px 10px; text-align: left; }
					th { background: #f5f5f5; }
					caption { text-align: left; font-weight: bold; margin: 8px 0; }
				</style>
			</head>
			<body>
				<h1>Truy vấn dữ liệu từ quanlybanan.xml</h1>

				<!-- 1. Danh sách tất cả các bàn -->
				<h2>Danh sách tất cả các bàn</h2>
				<table>
					<caption>Danh sách tất cả các bàn</caption>
					<thead><tr><th>STT</th><th>Số bàn</th><th>Tên bàn</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/BANS/BAN">
							<tr>
								<td><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="SOBAN"/></td>
								<td><xsl:value-of select="TENBAN"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 2. Danh sách các nhân viên -->
				<h2>Danh sách các nhân viên</h2>
				<table>
					<caption>Danh sách các nhân viên</caption>
					<thead><tr><th>STT</th><th>Mã NV</th><th>Tên</th><th>SĐT</th><th>Địa chỉ</th><th>Giới tính</th><th>Username</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/NHANVIENS/NHANVIEN">
							<tr>
								<td><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="MANV"/></td>
								<td><xsl:value-of select="TENV"/></td>
								<td><xsl:value-of select="SDT"/></td>
								<td><xsl:value-of select="DIACHI"/></td>
								<td><xsl:value-of select="GIOITINH"/></td>
								<td><xsl:value-of select="USERNAME"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 3. Danh sách các món ăn -->
				<h2>Danh sách các món ăn</h2>
				<table>
					<caption>Danh sách các món ăn</caption>
					<thead><tr><th>STT</th><th>Mã món</th><th>Tên món</th><th>Giá</th><th>Hình ảnh</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/MONS/MON">
							<tr>
								<td><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="MAMON"/></td>
								<td><xsl:value-of select="TENMON"/></td>
								<td><xsl:value-of select="GIA"/></td>
								<td><xsl:value-of select="HINHANH"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 4. Thông tin nhân viên NV02 -->
				<h2>Thông tin của nhân viên NV02</h2>
				<table>
					<caption>Thông tin của nhân viên NV02</caption>
					<thead><tr><th>STT</th><th>Mã NV</th><th>Tên</th><th>SĐT</th><th>Địa chỉ</th><th>Giới tính</th><th>Username</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/NHANVIENS/NHANVIEN[MANV='NV02']">
							<tr>
								<td>1</td>
								<td><xsl:value-of select="MANV"/></td>
								<td><xsl:value-of select="TENV"/></td>
								<td><xsl:value-of select="SDT"/></td>
								<td><xsl:value-of select="DIACHI"/></td>
								<td><xsl:value-of select="GIOITINH"/></td>
								<td><xsl:value-of select="USERNAME"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 5. Món ăn có giá > 50,000 -->
				<h2>Danh sách các món ăn có giá &gt; 50,000</h2>
				<table>
					<caption>Danh sách các món ăn có giá &gt; 50,000</caption>
					<thead><tr><th>STT</th><th>Mã món</th><th>Tên món</th><th>Giá</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/MONS/MON[number(GIA) &gt; 50000]">
							<tr>
								<td><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="MAMON"/></td>
								<td><xsl:value-of select="TENMON"/></td>
								<td><xsl:value-of select="GIA"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 6. Thông tin hóa đơn HD03: tên NV, số bàn, ngày lập, tổng tiền -->
				<h2>Thông tin hóa đơn HD03</h2>
				<table>
					<caption>Thông tin hóa đơn HD03</caption>
					<thead><tr><th>STT</th><th>Số HĐ</th><th>Tên nhân viên</th><th>Số bàn</th><th>Ngày lập</th><th>Tổng tiền</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/HOADONS/HOADON[SOHD='HD03']">
							<xsl:variable name="maNV" select="MANV"/>
							<tr>
								<td>1</td>
								<td><xsl:value-of select="SOHD"/></td>
								<td><xsl:value-of select="key('kNhanVienByMa',$maNV)/TENV"/></td>
								<td><xsl:value-of select="SOBAN"/></td>
								<td><xsl:value-of select="NGAYLAP"/></td>
								<td><xsl:value-of select="TONGTIEN"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 7. Tên các món ăn trong hóa đơn HD02 -->
				<h2>Tên các món ăn trong hóa đơn HD02</h2>
				<table>
					<caption>Tên các món ăn trong hóa đơn HD02</caption>
					<thead><tr><th>STT</th><th>Tên món</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/HOADONS/HOADON[SOHD='HD02']/CTHDS/CTHD">
							<xsl:variable name="maMon" select="MAMON"/>
							<tr>
								<td><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="key('kMonByMa',$maMon)/TENMON"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 8. Tên nhân viên lập hóa đơn HD02 -->
				<h2>Tên nhân viên lập hóa đơn HD02</h2>
				<table>
					<caption>Tên nhân viên lập hóa đơn HD02</caption>
					<thead><tr><th>STT</th><th>Mã NV</th><th>Tên nhân viên</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/HOADONS/HOADON[SOHD='HD02']">
							<xsl:variable name="maNV02" select="MANV"/>
							<tr>
								<td>1</td>
								<td><xsl:value-of select="$maNV02"/></td>
								<td><xsl:value-of select="key('kNhanVienByMa',$maNV02)/TENV"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 9. Đếm số bàn (bảng 1 dòng) -->
				<h2>Đếm số bàn</h2>
				<table>
					<caption>Đếm số bàn</caption>
					<thead><tr><th>STT</th><th>Tổng số bàn</th></tr></thead>
					<tbody>
						<tr>
							<td>1</td>
							<td><xsl:value-of select="count(QUANLY/BANS/BAN)"/></td>
						</tr>
					</tbody>
				</table>

				<!-- 10. Đếm số hóa đơn lập bởi NV01 (bảng 1 dòng) -->
				<h2>Đếm số hóa đơn lập bởi NV01</h2>
				<table>
					<caption>Đếm số hóa đơn lập bởi NV01</caption>
					<thead><tr><th>STT</th><th>Số hóa đơn</th></tr></thead>
					<tbody>
						<tr>
							<td>1</td>
							<td><xsl:value-of select="count(QUANLY/HOADONS/HOADON[MANV='NV01'])"/></td>
						</tr>
					</tbody>
				</table>

				<!-- 11. Danh sách các món từng bán cho bàn số 2 (distinct) -->
				<h2>Các món từng bán cho bàn số 2</h2>
				<table>
					<caption>Các món từng bán cho bàn số 2</caption>
					<thead><tr><th>STT</th><th>Mã món</th><th>Tên món</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/HOADONS/HOADON[SOBAN='2']/CTHDS/CTHD/MAMON[not(.=preceding::HOADON[SOBAN='2']/CTHDS/CTHD/MAMON)]">
							<tr>
								<td><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="."/></td>
								<td><xsl:value-of select="key('kMonByMa', .)/TENMON"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 12. Danh sách nhân viên từng lập hóa đơn cho bàn số 3 (distinct) -->
				<h2>Nhân viên từng lập hóa đơn cho bàn số 3</h2>
				<table>
					<caption>Nhân viên từng lập hóa đơn cho bàn số 3</caption>
					<thead><tr><th>STT</th><th>Mã NV</th><th>Tên nhân viên</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/HOADONS/HOADON[SOBAN='3']/MANV[not(.=preceding::HOADON[SOBAN='3']/MANV)]">
							<tr>
								<td><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="."/></td>
								<td><xsl:value-of select="key('kNhanVienByMa', .)/TENV"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 13. Các món ăn được gọi nhiều hơn 1 lần trong các hóa đơn (tổng số lượng > 1) -->
				<h2>Các món ăn được gọi nhiều hơn 1 lần trong các hóa đơn</h2>
				<table>
					<caption>Các món ăn được gọi nhiều hơn 1 lần trong các hóa đơn</caption>
					<thead><tr><th>STT</th><th>Mã món</th><th>Tên món</th><th>Tổng số lần gọi</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/HOADONS/HOADON/CTHDS/CTHD[generate-id() = generate-id(key('kCTHDByMamon', MAMON)[1])]">
							<xsl:variable name="ma" select="MAMON"/>
							<xsl:variable name="tong" select="sum(key('kCTHDByMamon',$ma)/number(SOLUONG))"/>
							<xsl:if test="$tong &gt; 1">
								<tr>
									<td><xsl:value-of select="position()"/></td>
									<td><xsl:value-of select="$ma"/></td>
									<td><xsl:value-of select="key('kMonByMa',$ma)/TENMON"/></td>
									<td><xsl:value-of select="$tong"/></td>
								</tr>
							</xsl:if>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- 14. Hóa đơn chi tiết tính tiền cho HD04: mã món, tên món, đơn giá, tiền -->
				<h2>Hóa đơn chi tiết cho HD04</h2>
				<table>
					<caption>Hóa đơn chi tiết cho HD04</caption>
					<thead><tr><th>STT</th><th>Mã món</th><th>Tên món</th><th>Đơn giá</th><th>Tiền</th></tr></thead>
					<tbody>
						<xsl:for-each select="QUANLY/HOADONS/HOADON[SOHD='HD04']/CTHDS/CTHD">
							<xsl:variable name="maMon" select="MAMON"/>
							<xsl:variable name="gia" select="number(key('kMonByMa',$maMon)/GIA)"/>
							<xsl:variable name="sl" select="number(SOLUONG)"/>
							<tr>
								<td><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="$maMon"/></td>
								<td><xsl:value-of select="key('kMonByMa',$maMon)/TENMON"/></td>
								<td><xsl:value-of select="$gia"/></td>
								<td><xsl:value-of select="$gia * $sl"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>
			</body>
		</html>
	</xsl:template>

</xsl:stylesheet>


