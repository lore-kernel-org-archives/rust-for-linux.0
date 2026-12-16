Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424403;
	b=eh/I3xywt13L6i4rwFKULcA5LYwSNGe3lUbIB8TCKLwzBr6XhcuObUJUGg/+gqN3BR3z
	 cC/KnEEn4ZT6FezCZMqvNpo9E0rjTuo8pW59MU7bFIE52jWgNIzFLOMc+0gVGhHJFLkoK
	 6kaUzQ9iBuFqrMzMn7rVTdtASw0/1T8l3Mu4an4RfosMbGcLjJXgof+nA3mwnYRmLa5fx
	 gmwc3v4Q6CCEndRNvv865dgTGuPGn/aMVrG3eTTAFJe3PiV+nKSuF/6yFWO8VpqVLt1EP
	 yW2Tj+wrebU5n6fdBSwvW6dcUKBGv3/7XgjzyLzx88CxKJEyta6KHXfzIGuZXOjs6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424403;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k0nI5nXfEeqX6zeb33rmnGHoumpXrQeqne1S0bS0TUo=;
	b=CKhwN+EkswPrgCTmoM/QeMhEH6T+wiqOUUpdwXE1T2zNAdwO/RrZefHNKWgJ66B2kDBo
	 CGR01QuQDjazA8gihuRSll+/kUQ++AXuLSDQPODzly1pGraArDlJ96hlyQSaiPoymj1rI
	 tzfGy5AS2uMMoSx2/XVq2RQF4+0hCpts0sfkaqJ1htxxrsy78Emn0a2EVGbBNyqcyl8Xl
	 afNjs93gsPYALZWwuHil7OqG6qzEqHjxzz/VU7dS74LSAHOt0Vg/nYDqcfGyfiTfcYCBe
	 RDNH2MEZf3cynDbHBrSCBtAEt/JMeVOjMjZN7jKFZRQ9Cxtr2YBb99qkjgDne7zAx8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=dmMQT5U5;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E3F606A33A;
	Wed, 16 Dec 2026 12:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E3F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=dmMQT5U5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797424519;
	bh=k0nI5nXfEeqX6zeb33rmnGHoumpXrQeqne1S0bS0TUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dmMQT5U5xw4n2UjB4fGAseMmi2C0wHcP+wgPBhsQwy5BVgUWLRSFWg0DvdlsYS8WA
	 o8Um4+IL38AEPj7UMAZ/U/NKnjZm8I7ZMfdwksLWAndhHmPo+oq73X7OJ/d+7JHAxZ
	 IFykX3+m0wfiOasc99Bs1hZFzOQHlRI+eGfyO1ofPWc1p/4sVnyZZi9Uey5QxkywSX
	 JKZkbAOryPeTxMxbJn9eKcD+FWwge3ZnPelRsUrfNf7vA07bcJf5rWEjH0Zj/RGM8G
	 bmyIJyseS0GcFjaCtur4nq/3nm8vfG6MX+/0kRpw70GIBFs/v8Oi6lzgMZYDX1dBKy
	 EoCzVYGOf109g==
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
Subject: [PATCH v5 4/5] drm/panthor: Add CIX Sky1 compatible
Date: Wed, 16 Dec 2026 20:32:25 +0800
Message-ID: <20261216123226.1848422-5-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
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

Set sysc_alloc_disabled because devices on the Sky1 MMHUB bus cannot
access the system-level cache, so GPU accesses must not allocate into
the system-level cache while keeping GPU L2 caching.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index 94320799d5d7..882a7ec51d94 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -1877,6 +1877,11 @@ static struct attribute *panthor_attrs[] = {
 
 ATTRIBUTE_GROUPS(panthor);
 
+static const struct panthor_soc_data soc_data_cix_sky1 = {
+	.devfreq_disabled = true,
+	.sysc_alloc_disabled = true,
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

