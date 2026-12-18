Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593578;
	b=Eb8FIqREt7eNqMeX9z9Ej8VTn86o6c/jGX/CNcEj2kQLrB3Ev81Wx9bFBCEZ2dsYE+5P
	 c4DhMLAGCpRGFqmSXCmIsynVtsYqRBB96nIXZF2K927EaQWu3WrXq2Q6MzdE1oErlLmul
	 1j2Ur/gEljm27nUP1bxXh1fPpPfK8itp4Ez0rfIKnLwbQPysEHJL1OelXOpJ02a+4UeUy
	 45fy64J6+6vdsi/ANKWFKYxgoECwzNxCx0tpi0JlueQNv1vZGE2vHy3wj3L6FD13buQJI
	 G7KbeZ1eLt0YJtfTUCzrpowd8OWzmtauVYd4QhirTq8FIwdQ9Cjt4VbLcFYVkc7ivEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593578;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dOdm9/yFk8DVIQTRFjYEFIR0pkYFzRegnyT3hlaGpIw=;
	b=2Re5Y/zgv5ljwsHo+NKftsA4jLHj2z5h9cZYvnkSki0P4YbXQVMAcHZAn8yKeLHp3J+P
	 /IO1p9p9HAJUhyBZwnrpWiPqq+kHzSFzMXM6JOdPYfRM8astPFCwRmyGmT4nvfPzZAFV9
	 iLiydScv9QtCJnRySiW/Md29XYWU8HWzbb+2p9x4amyEZB7BBKuvyv2ciyjzpIuyh8fo7
	 Ikskpesr8oGrJyOFpUG7yYDvM6q5/NhnNvVTtE7g34LWpW0MpP/Q/WEGFETuyB9WmkFqC
	 +tQU/VGTuO3q/853+PLnECXCE2CH/nY397xzwBMisz1LuXhi4cToHbb3hG+OJpfcWsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=hPxDyOHw;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE689606A68A;
	Fri, 18 Dec 2026 11:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE689606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=hPxDyOHw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797593689;
	bh=dOdm9/yFk8DVIQTRFjYEFIR0pkYFzRegnyT3hlaGpIw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hPxDyOHwJw+O6+wTMn74JHx8ZexXNNh2+8puuvZ3xneeuvdpECBqAwIHrsbHRuSqt
	 GJCVaEs29RvfJ74Kc6tdXU+4L1N7W2/ilq38fjvrksdD6czSjCeM6H2P2OfpCLVdeV
	 WxkNaoweHWjGdvvWLB+UHz1HZeVNzxwmuKM2UdIgLvhHjheShL2IelRfWIldDMmDt1
	 QUcH4xIMqMUqrXSkhDeHqZuL/qIk9Gb+0GsRTmm/RblNG7eSuOxKGHJqAwIZhfTbzX
	 i0tYtl1RleAnsBDHW7g/fU/w+Kt9c3WX+hrsK+vHR4bTgqIeffMaGNJM96daSVs5Ev
	 8aoVkUkU6tNJQ==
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
Subject: [PATCH v6 1/5] drm/panthor: Add optional external reset support
Date: Fri, 18 Dec 2026 19:32:41 +0800
Message-ID: <20261218113245.3008548-2-cunyuan.liu@cixtech.com>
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

The GPU on CIX Sky1 needs an external reset before the driver accesses
the hardware. Without this reset, the GPU hardware cannot be accessed
correctly.

Acquire an optional exclusive reset for all platforms and apply it after
enabling the clocks on resume. Platforms without a reset keep working
through the reset framework NULL handling.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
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

