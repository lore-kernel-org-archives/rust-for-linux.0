Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424402;
	b=XDjffa5RPMWWn4WCH/NWs9jYWh1bFnfjLsXaWHZM3NPGJjI98eTkwFJ0Qq5LpXfa29sL
	 qEkD+kQib7y2v4UHNwGkWtgFfhCUE+t0VX2jI+nI5FXkQu0/yHzyHoZZRn9FlRX/H5MzL
	 YNvEyd54ySf1cjv+4H83Pd8b+CozzqZWAo3U2Fa2+0VtEYIiJn7COSkfIMKxoGj8D5Ocm
	 hR7dRBWrbmwQRXHDqY1frHkjTQ7DTouBegExMGJX8iUsXlx6qN9Q/NoYPg5fpqF3ogPYq
	 yOqDsbMkAGBzY95AGarnOfrZxo3QoLk/evSwtqJdiw6pa82Al5GpNC7QQGRmZ45fy7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424402;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DT1KwjupOHpGKFw/POSbMQ1uGXtQNeri9fiT1StUegg=;
	b=eMzbPTO0EAIpj2wi25zQasf/AtLmJxtk6MAGz45fWIjC9VHEIvUkAzi6BDb5hYKStWWk
	 syMTEaEB4cNT+m56llIf689ekUF6hYWJv2LFg+1itnAy+ybg1Plsl7S6A3qz4YjDLFWL9
	 WMzuxDlDaGTX6agHlTicb3Q84mGNATf6VOzik1k9m3eGEyg9cwwNkUdZwwnzSYNmc4ST3
	 fR0LQHNth5LWPXQWLG9puDtJqtp0sbshx6HLXB35DvS7JpJALWN7EQ1bZJjTrFJ78odWk
	 gk9YxDSSBfXGle8Y+yWt0y7vAuxwIg76sukaU51hmXVRy2b/42V5oTtR+2jlmJ5kzpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=SfhKDWKd;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFB2606A31D;
	Wed, 16 Dec 2026 12:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=SfhKDWKd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797424505;
	bh=DT1KwjupOHpGKFw/POSbMQ1uGXtQNeri9fiT1StUegg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SfhKDWKdAG7dm/CxM+am+pU5vApwUvMp4LIHlXuqrbpbyCGJ2x597ScMNZR/Fu0Tv
	 VL2QrjsrjCDWEQq5eAsyR6cKaVyn/xMspctfkgysj77iK2YU+JELmKUg0bvtROUDVn
	 4ne/Jw8iwsNvr+1lOoRWgTSzvArPChJOyNIYNygoujCIS3Tra4o4+A55Y/HcX4XQ/E
	 o4k9CCBPVyxFL7bv5sVCZ/DSbMNm7PA/OJ+rdoO2Vba6iTyjT4tAr9F87zJqpnrCS0
	 qh6OPWoDJK69RYPe1qpU1cvf9uc8f/iok82/RvFCQi6n3Xyk17trv+PEDq3ZDW2yx1
	 Er89GMuPj1lNg==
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
Subject: [PATCH v5 2/5] drm/panthor: Support disabling system cache allocation
Date: Wed, 16 Dec 2026 20:32:23 +0800
Message-ID: <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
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

On some SoCs, the display controller or other devices cannot access the
system-level cache (SLC). When the GPU renders into buffers shared with
these devices, GPU accesses must not allocate into the SLC, while still
using the GPU L2 cache.

Add a sysc_alloc_disabled flag to struct panthor_soc_data. SYSC_ALLOC
registers are available from GPU architecture 11.0.3 onwards; since this
implementation configures them before L2 power-on in
panthor_gpu_l2_power_on(), it currently supports architecture 11.0.3 to
13.x. When sysc_alloc_disabled is set, program all SYSC_ALLOC registers
to NEVER_ALLOC for both reads and writes.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 drivers/gpu/drm/panthor/panthor_device.h   |  6 +++++
 drivers/gpu/drm/panthor/panthor_gpu.c      | 15 +++++++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h | 12 +++++++++
 drivers/gpu/drm/panthor/panthor_hw.h       | 31 ++++++++++++++++++++++
 4 files changed, 64 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 562606be9093..ebe57d687ea6 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -50,6 +50,12 @@ struct panthor_soc_data {
 
 	/** @devfreq_disabled: True if devfreq is handled external to Panthor */
 	bool devfreq_disabled;
+
+	/**
+	 * @sysc_alloc_disabled: True if GPU accesses must not allocate into the
+	 * system-level cache.
+	 */
+	bool sysc_alloc_disabled;
 };
 
 /**
diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
index 2e1b00e86cde..ebd278665618 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu.c
+++ b/drivers/gpu/drm/panthor/panthor_gpu.c
@@ -13,6 +13,7 @@
 #include <linux/iopoll.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/wordpart.h>
 
 #include <drm/drm_drv.h>
 #include <drm/drm_managed.h>
@@ -64,6 +65,19 @@ static void panthor_gpu_coherency_set(struct panthor_device *ptdev)
 		  ptdev->gpu_info.selected_coherency);
 }
 
+static void panthor_gpu_sysc_alloc_set(struct panthor_device *ptdev)
+{
+	u32 val = REPEAT_BYTE_U32(GPU_SYSC_ALLOC_POLICY(GPU_SYSC_ALLOC_NEVER_ALLOC,
+							GPU_SYSC_ALLOC_NEVER_ALLOC));
+	unsigned int i;
+
+	if (!panthor_hw_sysc_alloc_disabled(ptdev))
+		return;
+
+	for (i = 0; i < GPU_SYSC_ALLOC_COUNT; i++)
+		gpu_write(ptdev->gpu->iomem, GPU_SYSC_ALLOC(i), val);
+}
+
 static void panthor_gpu_l2_config_set(struct panthor_device *ptdev)
 {
 	struct panthor_gpu *gpu = ptdev->gpu;
@@ -320,6 +334,7 @@ int panthor_gpu_l2_power_on(struct panthor_device *ptdev)
 	/* Set the desired coherency mode and L2 config before the power up of L2 */
 	panthor_gpu_coherency_set(ptdev);
 	panthor_gpu_l2_config_set(ptdev);
+	panthor_gpu_sysc_alloc_set(ptdev);
 
 	return panthor_gpu_power_on(ptdev, L2, 1, 20000);
 }
diff --git a/drivers/gpu/drm/panthor/panthor_gpu_regs.h b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
index 60819c4ace42..f85a0b15fcc3 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu_regs.h
+++ b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
@@ -4,6 +4,9 @@
 #ifndef __PANTHOR_GPU_REGS_H__
 #define __PANTHOR_GPU_REGS_H__
 
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+
 #define GPU_ID						0x0
 #define   GPU_ARCH_MAJOR(x)				((x) >> 28)
 #define   GPU_ARCH_MINOR(x)				(((x) & GENMASK(27, 24)) >> 24)
@@ -115,4 +118,13 @@
 #define   GPU_COHERENCY_ACE				1
 #define   GPU_COHERENCY_NONE				31
 
+#define GPU_SYSC_ALLOC(n)				(0x340 + ((n) * 4))
+#define   GPU_SYSC_ALLOC_COUNT				8
+#define   GPU_SYSC_ALLOC_READ_POLICY			GENMASK(3, 0)
+#define   GPU_SYSC_ALLOC_WRITE_POLICY			GENMASK(7, 4)
+#define   GPU_SYSC_ALLOC_POLICY(read, write) \
+	(FIELD_PREP(GPU_SYSC_ALLOC_READ_POLICY, (read)) | \
+	 FIELD_PREP(GPU_SYSC_ALLOC_WRITE_POLICY, (write)))
+#define   GPU_SYSC_ALLOC_NEVER_ALLOC			2
+
 #endif /* __PANTHOR_GPU_REGS_H__ */
diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panthor/panthor_hw.h
index 8d61a1099aa5..ae4b3d1d53c6 100644
--- a/drivers/gpu/drm/panthor/panthor_hw.h
+++ b/drivers/gpu/drm/panthor/panthor_hw.h
@@ -4,6 +4,8 @@
 #ifndef __PANTHOR_HW_H__
 #define __PANTHOR_HW_H__
 
+#include <drm/drm_print.h>
+
 #include "panthor_device.h"
 #include "panthor_gpu_regs.h"
 
@@ -105,6 +107,35 @@ static inline bool panthor_hw_is_devfreq_disabled(struct panthor_device *ptdev)
 	return data->devfreq_disabled;
 }
 
+static inline bool panthor_hw_has_sysc_alloc(struct panthor_device *ptdev)
+{
+	const struct panthor_gpu_id *gpu_id = &ptdev->gpu_id;
+
+	/*
+	 * SYSC_ALLOC is available from arch 11.0.3 onwards, and is currently
+	 * only programmed by panthor_gpu_l2_power_on() (arch < 14).
+	 */
+	return (gpu_id->arch_major >= 12 && gpu_id->arch_major < 14) ||
+	       (gpu_id->arch_major == 11 &&
+		(gpu_id->arch_minor > 0 || gpu_id->arch_rev >= 3));
+}
+
+static inline bool panthor_hw_sysc_alloc_disabled(struct panthor_device *ptdev)
+{
+	const struct panthor_soc_data *data = ptdev->soc_data;
+
+	if (!data || !data->sysc_alloc_disabled)
+		return false;
+
+	if (!panthor_hw_has_sysc_alloc(ptdev)) {
+		drm_err_once(&ptdev->base,
+			     "sysc_alloc_disabled is only supported on GPU architecture 11.0.3 to 13.x\n");
+		return false;
+	}
+
+	return true;
+}
+
 static inline bool panthor_hw_has_gpu_discover(struct panthor_device *ptdev)
 {
 	return ptdev->gpu_id.arch_major >= 15;
-- 
2.53.0

