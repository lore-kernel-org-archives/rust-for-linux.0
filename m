Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593586;
	b=pagDDa6djXOxVbi0WdOCsqH7QdJjL77o3xBmhk7bTTi3Uq889bFxPAztK1sey7hUGF/j
	 W8UFyjWBHo7PKs8JKk3+xvZP8z5UMyg0YhjJEROY/ST6/C3cvqQy66cMRJGgM9U8IR4EV
	 bv60gNU4HEm76BKEfBGeqy5BlR40JgAFBmjwQS2RIi834FFqCYOpobiSh/bVV0iPi8NED
	 OrYAm773Bh0DHv3shge9wMHvuSNGc/mcDqoJym4TFBtL4PdodjguZeuCvs1Wdj0q1vq7j
	 I18O8EEGU7eH/L/NKXF6riV3cuWpHj32KbkSsUKGagPCFRtwC7PhK3f+EL8YoLqCG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593586;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VL88yTFC1caL5WRrEtfqrgjGT/YK4/ZNnMQK0lbSTmQ=;
	b=5co0RoPnoy7I0+komUwHJrByVBWyHVDrrNJcNdSDVigqDIOvkaJ44lr3QWtikGFNDtJb
	 1XrM4fFXZWfvSy17sNCrpLDNVlg1JpMDauidJdiqrlQ9b+LsoO4WLFlaKsmZ1tqtJc33X
	 soxkJ4rThZ5tIn0hPECUuPuLLl4R268mrfHe9kEeAMN2oQ0SHQhuNO6Fs7CjymLjXw+Dw
	 hpHjXN8/ccR4DrvU8C5DbLdDRQUk3kS/i8ytjEjCEa6Y9MuGfmyIwQFIUsJXVfPL1iDLQ
	 erxjaEftJ0qcR/+9HjelF8wRcDLZq3T5VBGvASkc+pbBEwSN0l/BwFKX0uU/zI0IIeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=PNK9BBeb;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B271560A260F;
	Fri, 18 Dec 2026 11:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B271560A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=PNK9BBeb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797593699;
	bh=VL88yTFC1caL5WRrEtfqrgjGT/YK4/ZNnMQK0lbSTmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PNK9BBebEDe6YeJyjx6K4SdT1aYfe8E98WJ1Mozzh5c8VzXJNRanPlUkb8mXp4hyv
	 B7b6C3U6cUrZsa3XB6s5Fs6yDUTvMuaUnMDw5TFOIR1xu1S8V+OPEu4xUfN/UCTYjW
	 0lpnxwooHsgxW6W5Wonle+POUZMOgoOv5Ao2Si2upbM7NUCiMRPFihGG8uQffUgr38
	 M5vFbs7ck4uhh0Ka3kIK1is9qhX1wzfWtVKvazoUCFHS9y2dWkkwmBjzmUMi75ZdNQ
	 iu2BFUXshq9xb2/aqdgVYBzHsCoP4WJibIDeSMq0aAOciMIfybA6u+B5YWUCLU4zMZ
	 L0oV1Vie6iO7Q==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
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
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v6 4/5] drm/panthor: Add CIX Sky1 compatible
Date: Fri, 18 Dec 2026 19:32:44 +0800
Message-ID: <20261218113245.3008548-5-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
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

Set sysc_never_alloc because devices on the Sky1 MMHUB bus cannot
access the system-level cache, so GPU accesses must not allocate into
the system-level cache while keeping GPU L2 caching.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index 94320799d5d7..d623cdbd515c 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -1877,6 +1877,11 @@ static struct attribute *panthor_attrs[] = {
 
 ATTRIBUTE_GROUPS(panthor);
 
+static const struct panthor_soc_data soc_data_cix_sky1 = {
+	.devfreq_disabled = true,
+	.sysc_never_alloc = true,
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

