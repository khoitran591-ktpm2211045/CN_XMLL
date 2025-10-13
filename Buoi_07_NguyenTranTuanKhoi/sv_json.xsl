<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<!-- Giao diện XHTML: bảng hiển thị Mã, Họ tên, Ngày sinh -->
	<xsl:output method="xml" encoding="UTF-8" doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd"/>

	<xsl:template match="/">
		<html xmlns="http://www.w3.org/1999/xhtml">
			<head>
				<meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
				<title>Bài 2 - Danh sách sinh viên (JSON &amp; Bảng)</title>
				<style>
					body{font-family:Segoe UI,Roboto,Helvetica,Arial,sans-serif;margin:24px;color:#0f172a;background:#f8fafc}
					h1{font-size:22px;margin:0 0 8px}
					p.hint{margin:0 0 16px;color:#475569}
					/* Table */
					.table{width:100%;border-collapse:separate;border-spacing:0;background:#fff;border:1px solid #e2e8f0;border-radius:10px;overflow:hidden}
					.table th,.table td{padding:10px 12px;border-bottom:1px solid #e2e8f0;text-align:left}
					.table thead th{background:#f1f5f9;font-weight:600}
					.table tbody tr:hover{background:#f8fafc}
				</style>
			</head>
			<body>
				<h1>Bài 2: Xuất dữ liệu JSON — Hiển thị bảng</h1>
				<p class="hint">Danh sách gồm <b>Mã</b>, <b>Họ tên</b>, <b>Ngày sinh</b>.</p>

				<table class="table">
					<thead>
						<tr>
							<th>Mã</th>
							<th>Họ tên</th>
							<th>Ngày sinh</th>
						</tr>
					</thead>
					<tbody>
						<xsl:for-each select="school/student">
							<tr>
								<td><xsl:value-of select="normalize-space(id)"/></td>
								<td><xsl:value-of select="normalize-space(name)"/></td>
								<td><xsl:value-of select="normalize-space(date)"/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>

				<!-- JSON (tham khảo) -->
				<!-- { "sinhvien": [
				<xsl:for-each select="school/student">{ "ma": "<xsl:value-of select="normalize-space(id)"/>", "hoten": "<xsl:value-of select="normalize-space(name)"/>", "ngaysinh": "<xsl:value-of select="normalize-space(date)"/>" }<xsl:if test="position() != last()">, </xsl:if></xsl:for-each>
				] } -->
			</body>
		</html>
	</xsl:template>

</xsl:stylesheet>


