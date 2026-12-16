Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424380;
	b=CQgLHvAP8lcOySoxs83ElqCGCr2v82E2+Wy/QTZN3Gx6Pl3lSPCfh3gPiz9TsZhDOVmC
	 pwlSrDS72kRJlIx6b+diBvlaeufiYivSZTRkVJ88QsDsVsDCjGinGsb9ZjuW/n405VKjY
	 jmMUY6q4k49DIePhhB7gN0meKkN8dOuhvO5ffMwY1i7ksIpHX7+KpFaOjcfKJpFyAJPVG
	 wizk11GQMmYzzMBWGBC9DDHeC55URkR+Aptg0UGQxN6t9icHg2+GEF3EsznHGVtsk2T1Y
	 cbfOZkP2U5aoztmRgFhqaIWBaTdvY21yzyG3LT8MsNjdYtViL/eobXA3x8h5eDeY1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424380;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ncbHFvimqBAux0nf1rEDEkx1ogU/NzWCUxPSmYcsR1w=;
	b=SKfM9UYVal+prJZ5dKOeA6AyDgWPklJzPfAO3hzbv/UZlB/cclGTnc8fbpyusyYHDDrc
	 lVcIXrF3DDkRoJjjghN7mmVczbY3Sif49jqrHp5vpahs75WykRY0eb/P5/ucB+2wn98Y7
	 4pedmy4i+z4qhGfwXPdAUyaazRycQqyz9Ln11l3jlKSFcAMsb9MfU2qKtSgMevh4w/LX1
	 mzen1MclES+vqN6rYS9/4XXtwxURL3bPUVej6oLnLr3ZBaAg+6l57qULNOC64/CMDn/hW
	 gbXbfarFhrsRYSSvX1GuCw+Rz7COo+t31KvXvfSwrzLGKD5NsOuFSlok2J8/o5pvUdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=KAS0frIQ;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CB1606A321;
	Wed, 16 Dec 2026 12:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CB1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=KAS0frIQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797424476;
	bh=ncbHFvimqBAux0nf1rEDEkx1ogU/NzWCUxPSmYcsR1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KAS0frIQW4uaMMHxmZy4tmM+1+y/yq4pvTkgYqP490kmLdgpNkrI1Sr/H5TEyN9Id
	 9rMoYKtE4Cc0USVWDIiDMF8HyKKWL7fAi2L/vD1m6bLm+uFBZUm0NRaCP98/lgg1qR
	 N1G0JLUoTzYR76hXKNxqW0UgT7q93QPc9xnPb5znB26YH4vye/zv1MbA7yM+BfcYeS
	 8/WtzKcn4Zh+EvdUhlQ1G7ZS/OSqaUmoEuK64xBA5NNM/dAfNAs7W1JVaWfUwdIYpv
	 Ty1PcW9tr8efXweGEH3W08VwGJChVul5Pfi2hofkvyT44ftGkRb3AomXuvZaCmpi1q
	 NgyR5ol7a/ijQ==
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
Subject: [PATCH v5 1/5] drm/panthor: Add optional external reset support
Date: Wed, 16 Dec 2026 20:32:22 +0800
Message-ID: <20261216123226.1848422-2-cunyuan.liu@cixtech.com>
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

The GPU on CIX Sky1 needs an external reset before the driver accesses
the hardware. Without this reset, the GPU hardware cannot be accessed
correctly.

Acquire an optional exclusive reset for all platforms and apply it after
enabling the clocks on resume. Platforms without a reset keep working
through the reset framework NULL handling.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 drivers/gpu/drm/panthor/panthor_device.c | 11 +++++++++++
 drivers/gpu/drm/panthor/panthor_device.h |  5 +++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
index 9687c59de350..3ae0acf95af0 100644
--- a/drivers/gpu/drm/panthor/panthor_device.c
+++ b/drivers/gpu/drm/panthor/panthor_device.c
@@ -229,6 +229,11 @@ int panthor_device_init(struct panthor_device *ptdev)
 		return ret;
 	}
 
+	ptdev->reset_control = devm_reset_control_get_optional_exclusive(ptdev->base.dev, NULL);
+	if (IS_ERR(ptdev->reset_control))
+		return dev_err_probe(ptdev->base.dev, PTR_ERR(ptdev->reset_control),
+				     "Failed to get GPU reset\n");
+
 	ret = panthor_devfreq_init(ptdev);
 	if (ret)
 		return ret;
@@ -511,6 +516,10 @@ int panthor_device_resume(struct device *dev)
 	if (ret)
 		goto err_disable_stacks_clk;
 
+	ret = reset_control_reset(ptdev->reset_control);
+	if (ret)
+		goto err_disable_coregroup_clk;
+
 	panthor_devfreq_resume(ptdev);
 
 	if (panthor_device_is_initialized(ptdev) &&
@@ -553,6 +562,8 @@ int panthor_device_resume(struct device *dev)
 
 err_suspend_devfreq:
 	panthor_devfreq_suspend(ptdev);
+
+err_disable_coregroup_clk:
 	clk_disable_unprepare(ptdev->clks.coregroup);
 
 err_disable_stacks_clk:
diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 31f9341b5aed..562606be9093 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -21,6 +21,8 @@
 
 #include "panthor_device_io.h"
 
+struct reset_control;
+
 struct panthor_csf;
 struct panthor_csf_ctx;
 struct panthor_device;
@@ -169,6 +171,9 @@ struct panthor_device {
 	/** @soc_data: Optional SoC data. */
 	const struct panthor_soc_data *soc_data;
 
+	/** @reset_control: Optional external GPU reset. */
+	struct reset_control *reset_control;
+
 	/** @phys_addr: Physical address of the iomem region. */
 	phys_addr_t phys_addr;
 
-- 
2.53.0

