<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Activity Badges</title>
                <style>
                    body { font-family: Arial; margin: 2rem; }
                    h1 { border-bottom: 2px solid #333; padding-bottom: 10px; }
                    .badge { margin: 20px 0; padding: 15px; background: #f5f5f5; border-radius: 5px; }
                    .name { font-size: 1.2rem; font-weight: bold; color: #2c3e50; }
                    .copyright { margin-top: 30px; color: #666; font-size: 0.9rem; }
                </style>
            </head>
            <body>
                <h1>Activity Badges</h1>
                <!-- 筛选activity类型 + 按名称排序 -->
                <xsl:apply-templates select="badges/badge[@type='activity']">
                    <xsl:sort select="name" data-type="text" order="ascending"/>
                </xsl:apply-templates>
                <!-- 版权声明 -->
                <div class="copyright">&#xA9; College Productions Ltd</div>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="badge">
        <div class="badge">
            <p class="name"><xsl:value-of select="name"/></p>
            <p><xsl:value-of select="description"/></p>
            <!-- 按级别排序 + 条件显示 -->
            <xsl:apply-templates select="levels/availability">
                <xsl:sort select="@level"/>
            </xsl:apply-templates>
        </div>
    </xsl:template>

    <xsl:template match="availability">
        <p>
            <xsl:choose>
                <xsl:when test="@level='beaver'">Beaver: </xsl:when>
                <xsl:when test="@level='cub'">Cub: </xsl:when>
                <xsl:when test="@level='scout'">Scout: </xsl:when>
            </xsl:choose>
            <xsl:value-of select="."/>
        </p>
    </xsl:template>
</xsl:stylesheet>