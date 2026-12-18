Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593588;
	b=tHfAMfVTqKzxZiLLnpyrSvGUTBbAa8vGYsXCKJrYS4xdumicI3BiwrIo2HSPFJT6BVXR
	 CdlXKoOBMuko5anbU0yBpsRAyLB13B/uqthPrHIjbT7HNBH7p5TFC2c1tF9b3WU/lbZX0
	 44AAp7afWSnoqBEYWAvpA/NDdk1SwuqeZtrFttnmKMLl46ipIeeJdm/iyWQXNlOtJKwBe
	 t1bqv3iKXvT6OgewZ88jyi+T6BkEu/85xXOrHAP44vHIjKRwWskOOhA+YeDcEQIPsTwBF
	 ttXAqAvt0qGyatxo+Q7ZSm9sAGjkIqL5jEKFcedTuuwRC5fjmzyPf8sEVyEgNB8t97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593588;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGHjZZb01s//+FHZsg85wITdJCCurRihxWUJSHBj4ag=;
	b=oZIT/KR070dGc4H9dXF1qOTm1Ksc2mScO9gX9CIIehfJrwFLVy3Xbbjg8cTQYAQwJQAv
	 WbHmbLu25KmXPXUhPliglAFBPqUaa3zUVtOIqhTfy60JO3HcnzHiVpP5GQ3C8cJQdvOSy
	 GFPsSvPpYw0+JewTdWkTrJG2h61ssoXVksRwZnmMosVg2cypM5O5i2uVinBrKlgbUPi35
	 /qW1bBtv3IGUd2VkiRa3TdDefj2Z/yp6rd4ANaPskYcdx/5AGnC0N1cJZeLH55hqaaIZ7
	 ISWdXlnN+gLdw8uPDHJ4ynIzzsXfa4EebHKQD9HJe5J/3PqqmFQXwmSnne7Q2me9fpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=hP8TVi3J;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C0A606A331;
	Fri, 18 Dec 2026 11:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C0A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=hP8TVi3J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797593699;
	bh=pGHjZZb01s//+FHZsg85wITdJCCurRihxWUJSHBj4ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hP8TVi3JGE7NxT6lePVJNWVptfOdALU7mzJdkNh5Q7N53JxOI7cTMrDAgF2r2wHiQ
	 z1qruFGM6enh6c8fu98A+vxSdP+B49NkQbrn80PSwW+zewmk7WfuSBKxt+IaFMr2ZE
	 RM6ADuQKz/WqivMWJZwl+tgW9BqWpOQB5xoL5OupnINnACxchDiFvilc0pv1pcnqGa
	 O419kd6+4A84VmECMvRg8INGsdL07TBIp771OQNJzd5SNfcWGcRrjyrGC2z23l8cIq
	 uFmm6e/IHFjL/pF6Xs4ol5JZCHLYpsQU20SWtRLLP3wR2XoKYaU5y1+KFUQOZOMNLf
	 LifksVXLCKB9A==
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
Subject: [PATCH v6 5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Date: Fri, 18 Dec 2026 19:32:45 +0800
Message-ID: <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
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

