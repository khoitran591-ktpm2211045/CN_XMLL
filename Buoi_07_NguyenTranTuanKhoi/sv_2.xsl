<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <meta charset="UTF-8" />
        <title>Danh sách sinh viên</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 24px; }
          h1 { margin-top: 0; }
          table { border-collapse: collapse; width: 100%; margin-bottom: 28px; }
          th, td { border: 1px solid #ccc; padding: 8px 10px; text-align: left; }
          th { background: #f5f5f5; }
          caption { text-align: left; font-weight: bold; margin: 8px 0; }
          .tag { display: inline-block; background: #eef; border: 1px solid #ccd; border-radius: 4px; padding: 2px 8px; margin-right: 6px; }
        </style>
      </head>
      <body>
        <h1>Danh sách sinh viên</h1>

        <!-- Bảng sinh viên -->
        <table>
          <caption>Sinh viên</caption>
          <thead>
            <tr>
              <th>Mã SV</th>
              <th>Họ tên</th>
              <th>Ngày sinh</th>
              <th>Điểm</th>
            </tr>
          </thead>
          <tbody>
            <xsl:for-each select="school/student">
              <tr>
                <td><xsl:value-of select="id"/></td>
                <td><xsl:value-of select="name"/></td>
                <td><xsl:value-of select="date"/></td>
                <td><xsl:value-of select="grade"/></td>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>

        <!-- Bảng môn học -->
        <table>
          <caption>Môn học</caption>
          <thead>
            <tr>
              <th>Mã môn</th>
              <th>Tên môn</th>
            </tr>
          </thead>
          <tbody>
            <xsl:for-each select="school/course">
              <tr>
                <td><xsl:value-of select="id"/></td>
                <td><xsl:value-of select="name"/></td>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>

        <!-- Bảng đăng ký -->
        <table>
          <caption>Đăng ký học</caption>
          <thead>
            <tr>
              <th>Mã SV</th>
              <th>Tên SV</th>
              <th>Mã môn</th>
              <th>Tên môn</th>
            </tr>
          </thead>
          <tbody>
            <xsl:for-each select="school/enrollment">
              <xsl:variable name="sid" select="studentRef"/>
              <xsl:variable name="cid" select="courseRef"/>
              <tr>
                <td><xsl:value-of select="$sid"/></td>
                <td>
                  <xsl:value-of select="/school/student[id=$sid]/name"/>
                </td>
                <td><xsl:value-of select="$cid"/></td>
                <td>
                  <xsl:value-of select="/school/course[id=$cid]/name"/>
                </td>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>
      </body>
    </html>
  </xsl:template>
  
</xsl:stylesheet>


