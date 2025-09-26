<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl"
>
	<xsl:output method="html" indent="yes"/>
	
<xsl:template match="/">
	<html>
		<head>
			<style>
				body {
				font-family: Arial, sans-serif;
				}
				h1 {
				color: #2e6da4;
				}
				ul {
				list-style-type: none;
				padding-left: 20px;
				}
				li {
				margin-bottom: 8px;
				}
				.highlight {
				background-color: yellow;
				}
				.table {
				width: 100%;
				border-collapse: collapse;
				margin-top: 20px;
				}
				.table th, .table td {
				border: 1px solid #ddd;
				padding: 8px;
				text-align: center;
				}
				.table tr:nth-child(even) {
				background-color: #f2f2f2;
				}
				.table tr:nth-child(odd) {
				background-color: #ffffff;
				}
			</style>
		</head>
		<body>

			<xsl:for-each select="XMLReis/Reisid/Reis">
				<xsl:sort select="Lend/@regiooni_kood" data-type="text" order="ascending"/>
				<xsl:variable name="reis" select="Lend"/>

				<h1>
					Sihtkoht: <xsl:value-of select="Lend/@regiooni_kood"/>
				</h1>

				<ul>
					<li>
						Lend: <xsl:value-of select="Lend/Lennuk/Väljumine"/> - <xsl:value-of select="Lend/Lennuk/Sõit"/>
					</li>
					<li>
						Väljumise kuupäev: <xsl:value-of select="Lend/Kuupaevad/VäljumiseKuupaev"/>
					</li>
					<li>
						Sõidu kuupäev: <xsl:value-of select="Lend/Kuupaevad/SõiduKuupaev"/>
					</li>
				</ul>

				<div class="highlight">
					<p>
						Erilised tingimused: Sihtkoht - <xsl:value-of select="Lend/@regiooni_kood"/>
					</p>
				</div>

				<table class="table">
					<tr>
						<th>Sihtkoht</th>
						<th>Lend</th>
						<th>Väljumise Kuupäev</th>
						<th>Sõidu Kuupäev</th>
					</tr>
					<tr>
						<td>
							<xsl:value-of select="Lend/@regiooni_kood"/>
						</td>
						<td>
							<xsl:value-of select="Lend/Lennuk/Väljumine"/> - <xsl:value-of select="Lend/Lennuk/Sõit"/>
						</td>
						<td>
							<xsl:value-of select="Lend/Kuupaevad/VäljumiseKuupaev"/>
						</td>
						<td>
							<xsl:value-of select="Lend/Kuupaevad/SõiduKuupaev"/>
						</td>
					</tr>
				</table>

			</xsl:for-each>
		</body>
	</html>
</xsl:template>
</xsl:stylesheet>
