Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455713;
	b=4FtcG2bgojhP8Rc6Dxxs0AKONiOoudjqDqFPsjxRmx2JQgQx8Z8qN53vbyEHxXPQPeF1
	 OIhmBy+gNKgSSdBOMvYtZKArwNs+CgzOXlikUulNZWnZ2EjHqz8b3OsBRPOXh39JA5wTN
	 ERl1gKE9wGAcn/nKgiKgfpnW8UhBznMGJUnpV5uSgcroy/ZBaqpSYHhRfbHE7Cjff4j7W
	 OV/A9xeuJ2eWR4oyuR8bAcAbSji22RFpeQ55YlHkZWoG4vxrdAR9RK/GzUCUdtVXUIHcd
	 6wWp/lNfNh2AIF8NRebwO3ieM8krPQkQ4jWGfFhBUJB89NiNIYczCJPeoMGKa/U+SeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455713;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=pyEoV16Jjzxvfmb4ckOQSH4h86Z2HZ56DBwLFHAjsHY=;
	b=hzdpcd/0EU+wBbx+IAonYaaewYaxFsBmPfqKoH392/UujSQkhxNERI0PQ77p79wUxj+N
	 W6bF0KrHYMLSUB2CS0uO8LTy4KCirNJVISuBJhqf/iTZf3enBKQUjnqQGRikGnOWVNYI9
	 iQNn6EjJtJnBkTdYwisfkjHy24iB0T/nhsYeNALfNQkU9YOoCrjmAk5PzmhJpB1Z/HXJ9
	 j1kCjZWGMYu+UBpqAHqE5tK3oV4d+H1Kvm6c8XO3afZYtAJJnLxYPT9HQwziYnsjIf2tG
	 AWm0Z0izaGTPC6aDz1+UmX5eA8zvBlkETI1NxUdsMNEVYOFFpfDMhEFoeFSgrC5OSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l+kQJqYn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99452606A33F
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 21:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99452606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l+kQJqYn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5B09B1476
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 13:15:09 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id CDEC33F632
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 13:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797455712; bh=/Xana0WRe5uUFagIYHqi0g4XXiByjCvTim3p2qGJiCk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=l+kQJqYniWhmltOkA+OKHDHRjFKtEwbHGqLoKnP4/yg2PLzLkZc1QphOj6GzjrUs6
	 bhZ6i2ZGvcQIwgNFZJkOROoiCS+TGgIOTgcPjjybeXdlGdfxG6DPfIbtmDXjcUwoyf
	 rPSBNutjUYjWB+Ior0u2xi8vdTQJSy3wNXW2YCXA=
Date: Wed, 16 Dec 2026 21:14:50 +0000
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
Subject: Re: [PATCH v5 4/5] drm/panthor: Add CIX Sky1 compatible
Message-ID: <ayL_Snv46D5WCqrz@e142607>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-5-cunyuan.liu@cixtech.com>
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
In-Reply-To: <20261216123226.1848422-5-cunyuan.liu@cixtech.com>

On Wed, Dec 16, 2026 at 08:32:25PM +0800, Cunyuan Liu wrote:
> Add a match entry and SoC data for the Mali GPU on CIX Sky1 using the
> cix,sky1-mali compatible string.
> 
> Set devfreq_disabled because Sky1 SCMI firmware performance levels also
> encode shader-core counts and are not mapped to Panthor OPPs yet.
> 
> Set sysc_alloc_disabled because devices on the Sky1 MMHUB bus cannot
> access the system-level cache, so GPU accesses must not allocate into
> the system-level cache while keeping GPU L2 caching.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  drivers/gpu/drm/panthor/panthor_drv.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index 94320799d5d7..882a7ec51d94 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -1877,6 +1877,11 @@ static struct attribute *panthor_attrs[] = {
>  
>  ATTRIBUTE_GROUPS(panthor);
>  
> +static const struct panthor_soc_data soc_data_cix_sky1 = {
> +	.devfreq_disabled = true,
> +	.sysc_alloc_disabled = true,
> +};
> +
>  static const struct panthor_soc_data soc_data_mediatek_mt8196 = {
>  	.asn_hash_enable = true,
>  	.asn_hash = { 0xb, 0xe, 0x0, },
> @@ -1887,6 +1892,7 @@ static const struct panthor_soc_data soc_data_gen5_am = {
>  };
>  
>  static const struct of_device_id dt_match[] = {
> +	{ .compatible = "cix,sky1-mali", .data = &soc_data_cix_sky1, },
>  	{ .compatible = "mediatek,mt8196-mali", .data = &soc_data_mediatek_mt8196, },
>  	{ .compatible = "rockchip,rk3588-mali" },
>  	{ .compatible = "arm,mali-valhall-csf" },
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
