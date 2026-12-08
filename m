Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724497;
	b=OnmdkcqSGgNQA/p5dU/TMEudUkA58Pvmeq34SRVZHJmL6BaVRb6f6a7N8E+M/I+6jtG4
	 w5gg9dimac3wZ892oDBrhgss3m631J0EbkO1M89TwM5RC1HbCNnG11RgR3pOHA2zOaQT4
	 UNoFkXUmnRDOuhLQfg1oPG4g8P71/5cAkag104LosoATmiL0KStvlGQxGBUUxRUDpGkWS
	 LiPslXo8ZEb6Xh3FemJnkKNpUhMZjbefsWmNZGAvjDUSxUAz6dlGSYCVtwphXkUByzFSQ
	 5ZeiT7JRZKVs+3ArDqG9r+WobSX9OFD6M5/Gtyzv5alqCl4lAClP94K7zP4jeC5dD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724497;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NOYicY5EM8Qig5HCutwyCuW/fA/emXoNeIhb0NmC2TE=;
	b=CTxY3mc05l5rFkYPhjiy6HG+EFVkyki+2wFNBcdkF4W55ZDgS2fuEQEL4Zwf3nxB8fub
	 qySUsgHRB85N46Y1C8r1lAFo/kv+se78uc+LyjbES4LZTXC+jjGlbOkwFme90sDA4YUR4
	 aSrHydsuTerVKyqn0M7ApgokHAt69eVT5VzqaQ9CgXshjKCYP2MAQMZRnRLIMvRE7pl1D
	 TCE//hS3wCpdrbKTz5jCFqXfuJx8hy78kN+rLQwx2IhRqz48/tlsr0NC8Wgw27e05WBth
	 Pst2mn3JoPWQzIFIXvDlD92dpaQQE7A578B/OP3Wi/19O57z8OlzbkNJwtwA3PMJkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Mhzm5bPF;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A17D606A339;
	Tue,  8 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A17D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Mhzm5bPF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796724161;
	bh=NOYicY5EM8Qig5HCutwyCuW/fA/emXoNeIhb0NmC2TE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Mhzm5bPFEmZBHsTC7n4MbU0qj8STbd/t/yyPKfV1PzqKaHfqpW4TX441wN7yJnnY5
	 6mzUHYwrPWWtGbjGj1/0pp4Ny8o48fbZSWSU+s086InDMgUz54bIk7VfpI+tObWLvO
	 wyFOGzbnmW4xQbq5yOCG3/ruOMlsgiybiqmq0WSWxtOcPbEWhrHHg1NZ0GiojuCCNY
	 ctAISjF4tJdY9XqS0J4JJdBBZsmdXWN9qTD6OsurXcEFTHwlTdVPPJO4kmQKdUB2xB
	 +seZjtcvfrdllb1dgmwQzXeS07E6M05Hatsu27GwrlLpgDbVQ9kCgq/2Zg5LcJUw87
	 hi7T5afCSIdVQ==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	will@kernel.org,
	robin.murphy@arm.com,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	daniel.almeida@collabora.com,
	aliceryhl@google.com,
	p.zabel@pengutronix.de,
	daniel@fooishbar.org
Cc: akash.goel@arm.com,
	karunika.choo@arm.com,
	lukas.zapolskas@arm.com,
	chris.diamand@arm.com,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v4 5/6] drm/panthor: Add CIX Sky1 compatible
Date: Tue,  8 Dec 2026 17:58:57 +0800
Message-ID: <20261208095858.1370000-3-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a match entry and SoC data for the Mali GPU on CIX Sky1 using the
cix,sky1-mali compatible string.

Set devfreq_disabled because Sky1 SCMI firmware performance levels also
encode shader-core counts and are not mapped to Panthor OPPs yet.

Set imported_bo_no_sysc because devices on the Sky1 MMHUB bus cannot
access the system-level cache, so imported dma-buf buffers must bypass
the system-level cache while keeping GPU L2 caching.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index 94320799d5d7..64ce795af6ab 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -1877,6 +1877,11 @@ static struct attribute *panthor_attrs[] = {
 
 ATTRIBUTE_GROUPS(panthor);
 
+static const struct panthor_soc_data soc_data_cix_sky1 = {
+	.devfreq_disabled = true,
+	.imported_bo_no_sysc = true,
+};
+
 static const struct panthor_soc_data soc_data_mediatek_mt8196 = {
 	.asn_hash_enable = true,
 	.asn_hash = { 0xb, 0xe, 0x0, },
@@ -1887,6 +1892,7 @@ static const struct panthor_soc_data soc_data_gen5_am = {
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "cix,sky1-mali", .data = &soc_data_cix_sky1, },
 	{ .compatible = "mediatek,mt8196-mali", .data = &soc_data_mediatek_mt8196, },
 	{ .compatible = "rockchip,rk3588-mali" },
 	{ .compatible = "arm,mali-valhall-csf" },
-- 
2.53.0

