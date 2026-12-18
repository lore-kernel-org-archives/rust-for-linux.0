Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597809;
	b=mM+fNQS39JoDlF7Hjuvj4J19JriZgLVYxDGrWyluuFAq6y9EbtRx+YhG1mnM/TSnwigs
	 OxNCECvQoY6FltatIscmPYU5UEKt43e4LAAgF5PnRMf7+JE1zTI/9VIH+GyIpeHpWngDw
	 EZX6BA9LgJtqEi+8Gw3/P4dSHs1MmSSSe+ZZ6RarA3vjtWl08w8oO+GZpJeFyI1YTqrok
	 u5IdXz9GlR6Jl8NcjSjGRFwSUvu5pd9nFqUhjg4V+qt7OwyTbMBMVWGFAqPsiJetv4yzV
	 WA9TOK6O8UQ4VpaAS+dZLKVdEc05V1MsSRZJa5KD6IBds77P/xUDf3ISNmoRK+H2wDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597809;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RCHYEN8LcRBzeMkDMXqDAP3ZeNUeRkuWfOc2KZvtDSY=;
	b=NSSqVMkiT1BbtOpU6AdzBaFfGnesYdwt0B9D/Dk52uDCQNiZkY8Lnmu95qYtZGkzM7A9
	 FLMOYViDVEtw0rSJ3Aeblz6K7v8zG7VTNhN6bQtHwsSMn0xsK5zcPJX9WATb9vcTesq0M
	 /hkvFOeTFDvDf4oNNW5YUWaMFgA0EAVpSyj48V11T9JzqvmfeuXM5ZLu7r82okkbNVo3Z
	 M9HiApPf4g+hlzNNy2LD5h8XARXsIIWfLsAxNrew8Hsg/tOaFp/+kFN+nobXGW+kKhDzD
	 xBGHr76rbN4nzR2LZXOd2Ig9cOFdRCMEd/hwkC8gI1SVmJgzgz5K1dIUufj/lBdUKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=H4hTOSSZ;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8418606A68E;
	Fri, 18 Dec 2026 12:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8418606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=H4hTOSSZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797597913;
	bh=RCHYEN8LcRBzeMkDMXqDAP3ZeNUeRkuWfOc2KZvtDSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H4hTOSSZYw1qhuATtlHBkAQe3Sr+A7SZGex/1lrH20XL7EPQVgqc3/Jr20tn4pVBE
	 NPSlR8i1Sw9GC5HMPfDOVz/pEJs5edtYyq32xUE8i3jk+vEpDIRKuX9F8WeZOqzkUb
	 oqo9fuI3uPp0HFSC3qFOxa61u3qEXOVJFx/3Ga+rZBTHMKOELFwQD4gttgwKWSrDRX
	 Mz0hDwyrMKsneY/Mo1dVcN8JGCzxtMnHNDOwNiwCPWPMjtRg/cuy5pa6A2smFYkmYa
	 PHQllV0+YCYHSubYMoN3dj+TuVm/Xvyqp05t5qtzmNevU5r0GsmF+csk48SPEW9+6B
	 kHdQ57+1SDSTQ==
Date: Fri, 18 Dec 2026 20:42:55 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com,
	liviu.dudau@arm.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, fugang.duan@cixtech.com,
	daniel.almeida@collabora.com, aliceryhl@google.com,
	p.zabel@pengutronix.de, daniel@fooishbar.org, akash.goel@arm.com,
	karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v6 5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Message-ID: <ayUqT35vCO0mxnt2@gary-System-Product-Name>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218113245.3008548-6-cunyuan.liu@cixtech.com>

On 2026-12-18 19:32, Cunyuan Liu wrote:

> Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
> external reset and GPU power domain.
> 
> Keep the node disabled in the SoC file and enable it on Orion O6.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>

Reviewed-by: Gary Yang <gary.yang@cixtech.com>

> ---
>  arch/arm64/boot/dts/cix/sky1-orion-o6.dts |  4 ++++
>  arch/arm64/boot/dts/cix/sky1.dtsi         | 16 ++++++++++++++++
>  2 files changed, 20 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/cix/sky1-orion-o6.dts b/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
> index e39c87774c12..853c9c6f202c 100644
> --- a/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
> +++ b/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
> @@ -52,6 +52,10 @@ &fch_gpio3 {
>  	status = "okay";
>  };
>  
> +&gpu {
> +	status = "okay";
> +};
> +
>  &iomuxc {
>  	pinctrl-names = "default";
>  	pinctrl-0 = <&pinctrl_hog>;
> diff --git a/arch/arm64/boot/dts/cix/sky1.dtsi b/arch/arm64/boot/dts/cix/sky1.dtsi
> index 0a820f45feb9..d5d347964ad7 100644
> --- a/arch/arm64/boot/dts/cix/sky1.dtsi
> +++ b/arch/arm64/boot/dts/cix/sky1.dtsi
> @@ -762,6 +762,22 @@ ppi_partition1: interrupt-partition-1 {
>  			};
>  		};
>  
> +		gpu: gpu@15010000 {
> +			compatible = "cix,sky1-mali", "arm,mali-valhall-csf";
> +			reg = <0x0 0x15010000 0x0 0x480000>;
> +			interrupts = <GIC_SPI 237 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 238 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH 0>;
> +			interrupt-names = "job", "mmu", "gpu";
> +			clocks = <&scmi_clk CLK_TREE_GPU_CLK_CORE>,
> +				 <&scmi_clk CLK_TREE_GPU_CLK_STACKS>;
> +			clock-names = "core", "stacks";
> +			resets = <&s5_syscon SKY1_GPU_RESET_N>;
> +			power-domains = <&smc_devpd SKY1_PD_GPU>;
> +
> +			status = "disabled";
> +		};
> +
>  		s5_syscon: syscon@16000000 {
>  			compatible = "cix,sky1-s5-system-control", "syscon";
>  			reg = <0x0 0x16000000 0x0 0x1000>;
> -- 
> 2.53.0
> 
