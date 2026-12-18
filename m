Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595137;
	b=H34qW5JndTYmlZ15SaQvog0CDFR5p6ph94i/sp2iLK3kXywxZ8jrK4SdjGEed/djbXt5
	 Z0p8jZzgMPBG5MzzYFhmxYcI8OW83l3D73sBCy603enBBwGOW8xWiEonETgiXLgt4zgNc
	 pQOndTDWkjve+tSMyyGHJzBocuRVCDa0tZTeNXkGDjJGnQZdEd4VN38SIYArK/AoOGxNU
	 HJPwtZksKteVTW2nC4aNmlqzQOqvhjfGQuAsNOovr4Yckgu8fCCoXQWiJzbNHFDJPR9Mf
	 4XbZqg4NMjT35J+5E5QDqqSMPHLohKCVfs0HAtFdIyOyb5EPmI5WJAaUDXK56ZyFfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595137;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=UCAyYn6Ia22vN+mqwwevqm88xuZs6AkPCNa7YOEAgnE=;
	b=Ys3Lg+wU/6O7KcZVmDxxO+6HNFLEig++BDL2N7WExRoOh2Cw6b7zdJlJXJladVMjJCfI
	 8Kij9PiV1/UkJFaK/kGlTDSEh6iuZefWxeCD2LTjFYXtGkiatUs8Uh7TWzsifU4OQ/Rcv
	 VODL/WtjxIuNTVBUAD73EKFAzsLiSxRV55U8sTHzSxN57zrZnENUkCUUK0p65UUoXzGUD
	 xDyKoDeASi0tV9lk/F+hA4cWv7n7wt0nAdAP5C8p64yKPFGQEf+sBI2hZ2C4OW4nGggEo
	 B4RVHhC2gurm/zoqo7gqsgCf01QBA/sWXmEdgNvPdrFoTD92IX41SQB0tsliL9YX1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VpsO2GuE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02E2B606A334
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 11:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E2B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VpsO2GuE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B01DE1476
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 03:58:53 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 30B533F632
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 03:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797595136; bh=7eTtgnUnnvb/VdYzYyR/3epzB1OGgmBaBKXPvLzChnU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VpsO2GuEuKc/oWqj9fk8UUgRoy66xYXeytBuMlE8GpmYwOfZW4ojZwVkt//sx35eZ
	 E9AR0wAOEpV7UD+bDmJnKpLznc2LXuV88+pqroB4Ot/DJ1RtVPP8pxGFl08Z1Ofp+k
	 yXspmIp0vY15Wfsg0IrHjZ/fLmet4/m5O8HWdk5w=
Date: Fri, 18 Dec 2026 11:58:34 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v6 5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Message-ID: <ayUf6gUYQ3f6jLoq@e142607>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218113245.3008548-6-cunyuan.liu@cixtech.com>

On Fri, Dec 18, 2026 at 07:32:45PM +0800, Cunyuan Liu wrote:
> Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
> external reset and GPU power domain.
> 
> Keep the node disabled in the SoC file and enable it on Orion O6.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Do you want me to include the patch if I push the rest of the series
via drm-misc-next?


Best regards,
Liviu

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

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
