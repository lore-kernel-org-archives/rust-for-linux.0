Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724081;
	b=wo7XpdOeiYyALxRk8D1ivSY/RfvmrKe+uZRsGMeJbordwAskYcawhakfm6JBlqdWvkoh
	 RyesB9QjqwvBOuax2vUBeZh7g/Quhq4phRuUYjfRQkm2eVxc0bTNRfTs/KEZmyEz5+4v+
	 qmhzvLluxb723PfBaoUBal0HrMype/cgMu+uO5CGLa387EXM364mhf/itceBAe9qgRx21
	 6MoPt4AcO82horyeB0pHA+Vikmjx9NVEqfBvn16jBnlWQvVOPAYq59N64qUI2BxdJmTOG
	 xkYl4GhbUfPpqD/E3BmBWOb8yr2Tku1vBLZFFYrKoFkpNC2DxK0st4Ql75vI+JhUjrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724081;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGHjZZb01s//+FHZsg85wITdJCCurRihxWUJSHBj4ag=;
	b=vkubNo5W/O655YIhd/GobyXAmsNWAx970XNjIGftp4pNFQ13BIPOKpTIUarEPsSQZe6Y
	 R3BQvD+Jfqw+MgR1pXa8Ce1RAvwi6Gw+zzd4D7BHDtvuUgFIKgkyNCHUqo/BNCg0BRaJJ
	 6vZW4r+AzJ4n+NF59cpk34533G44JKtTvlujkIYLNeDb0ajbJafZA7q0QyIdhMq6HAIMb
	 N4+3qpBc5D20CZgLAoZW/7mJ+4i2pTNX65LNaqcKMLiBQTNykq66IG0Z+3fGVXXG+5rVq
	 J2YXAygABKMfzVCulV9MeI9LXBErBLs19K6PNkSpgOE0hExrF8JdxMTwLMxaRmyAO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=EHU6GXyH;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3F3606A32D;
	Tue,  8 Dec 2026 10:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=EHU6GXyH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796724185;
	bh=pGHjZZb01s//+FHZsg85wITdJCCurRihxWUJSHBj4ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EHU6GXyHAHs44c36121QR8I7JQ3aMV+RkGnxeFkUkidKE/bZcsErA9tANZVP4Kyaz
	 XR3gwyy4vvRVRX97sf8qFCHlELzLKZ4laq1lcEnA8CfsL5T1eUWY7qtFUgvVpYjNIe
	 SBcD3TODQcnvY5HZiRuLPl0w9KD+h7OWod+X9GlAtBODnzPtHkk4ELO5cv3dRSyIwE
	 mJO/yYaGkPBt9R+GSD0P7pM7MBx1ZYWWmpIPEcB5PgpMoeD/8IrWgoIFPpYS7/ZY1/
	 JwjOprSuYoodddgByy9Hqt2AecBDQwLOuvNwQNH5C2blnbTqWxzykiIiCyPPRBL6/K
	 Yb8oye0jZjtkg==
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
Subject: [PATCH v4 6/6] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Date: Tue,  8 Dec 2026 17:58:58 +0800
Message-ID: <20261208095858.1370000-4-cunyuan.liu@cixtech.com>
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

Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
external reset and GPU power domain.

Keep the node disabled in the SoC file and enable it on Orion O6.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts |  4 ++++
 arch/arm64/boot/dts/cix/sky1.dtsi         | 16 ++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/cix/sky1-orion-o6.dts b/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
index e39c87774c12..853c9c6f202c 100644
--- a/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
+++ b/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
@@ -52,6 +52,10 @@ &fch_gpio3 {
 	status = "okay";
 };
 
+&gpu {
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_hog>;
diff --git a/arch/arm64/boot/dts/cix/sky1.dtsi b/arch/arm64/boot/dts/cix/sky1.dtsi
index 0a820f45feb9..d5d347964ad7 100644
--- a/arch/arm64/boot/dts/cix/sky1.dtsi
+++ b/arch/arm64/boot/dts/cix/sky1.dtsi
@@ -762,6 +762,22 @@ ppi_partition1: interrupt-partition-1 {
 			};
 		};
 
+		gpu: gpu@15010000 {
+			compatible = "cix,sky1-mali", "arm,mali-valhall-csf";
+			reg = <0x0 0x15010000 0x0 0x480000>;
+			interrupts = <GIC_SPI 237 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 238 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "job", "mmu", "gpu";
+			clocks = <&scmi_clk CLK_TREE_GPU_CLK_CORE>,
+				 <&scmi_clk CLK_TREE_GPU_CLK_STACKS>;
+			clock-names = "core", "stacks";
+			resets = <&s5_syscon SKY1_GPU_RESET_N>;
+			power-domains = <&smc_devpd SKY1_PD_GPU>;
+
+			status = "disabled";
+		};
+
 		s5_syscon: syscon@16000000 {
 			compatible = "cix,sky1-s5-system-control", "syscon";
 			reg = <0x0 0x16000000 0x0 0x1000>;
-- 
2.53.0

