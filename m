Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429192;
	b=cZKjWmK6WYl3/7k8p9YNVCOdCnqgwTY/xXd6JG2Ccl52BRRsqkPSI1b8tJNCoTFzdnHk
	 z0H305cv3o+5uCe4WnliJjPCfleaPEXOBAgDMJAOW9wxG6g2jA2Ha2WcKijXNuHqGI8NJ
	 J67gztP1/zwxfTd3HuChWjwvqtO+oj6HanOHwj7lFohkzyrmV+S1R64OUgT8p67JQKJm6
	 /523Z8L8ffoeCDdkN9LFxVOvQ1+OMb+TpLQrSiDorCCEqboSI4NAZ3W4AtCm57Oc/118J
	 aIoyvMG5tVrEDbdjc2JowEs3ygqdNnsR5fcpsM3jLL/PPwXaJzzy8S76/rSk3k2AgIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429192;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=r4GrW6xbJiwqa+xBUUDCyIcsiqMxMmdS2WAGfySaois=;
	b=qxTJwHxl5gh3/TIlShVBM5f4qQdoQoVl8UADRFSHINgF0o2L8gwraDDRinjaKRfsXntA
	 lery/KEb9YVQiq0koK3nLEkjx916FHFbilsor4TjidxYgPrRj6u8pl2rKQBsDTvw6WOOA
	 5vc0WW90l0ihTTeh9YlcyEqSXSpTQy9YwUSf1Uxc57BxKu6OPPwhzu0U9TLXVDAmTwz7G
	 XJ821U01oDChkBrMmqjId+ylNLfYof4BN54K5BFDGMGG2zA4L27LM25o02DIWJV+O03FO
	 YrEYWxJkbrVdh9NnVrffMaodjL67lFKDyd7ry2sq3zwmGZctNsBtLIONjg9Tgwj7Pzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QjqeyBwu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 929A2606A324
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 13:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929A2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QjqeyBwu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5300B169C
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 05:53:08 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id C000D3FA21
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 05:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797429191; bh=IIzersbEzNd94Uv738S4hwlX/1GhYSnLrwGjQy8cepk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QjqeyBwu4Yh1O+3NigUqgl7f6GliTs7MRIJ3e5+ouZOi6MV1Wn/yS2tPtc+2mn10H
	 cfNHKud9qtulWOu1Ch4KeIgUdq1rv0NwhbzS2nYgfG0peimNsEYlVcV2/vk15lL6qx
	 /+yVkprTfx85LtbdfEzM9MWW4WImPrhitcKKSArk=
Date: Wed, 16 Dec 2026 13:52:48 +0000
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
Subject: Re: [PATCH v5 1/5] drm/panthor: Add optional external reset support
Message-ID: <ayKXsKwgLwrOk8U9@e142607>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-2-cunyuan.liu@cixtech.com>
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
In-Reply-To: <20261216123226.1848422-2-cunyuan.liu@cixtech.com>

On Wed, Dec 16, 2026 at 08:32:22PM +0800, Cunyuan Liu wrote:
> The GPU on CIX Sky1 needs an external reset before the driver accesses
> the hardware. Without this reset, the GPU hardware cannot be accessed
> correctly.
> 
> Acquire an optional exclusive reset for all platforms and apply it after
> enabling the clocks on resume. Platforms without a reset keep working
> through the reset framework NULL handling.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  drivers/gpu/drm/panthor/panthor_device.c | 11 +++++++++++
>  drivers/gpu/drm/panthor/panthor_device.h |  5 +++++
>  2 files changed, 16 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
> index 9687c59de350..3ae0acf95af0 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.c
> +++ b/drivers/gpu/drm/panthor/panthor_device.c
> @@ -229,6 +229,11 @@ int panthor_device_init(struct panthor_device *ptdev)
>  		return ret;
>  	}
>  
> +	ptdev->reset_control = devm_reset_control_get_optional_exclusive(ptdev->base.dev, NULL);
> +	if (IS_ERR(ptdev->reset_control))
> +		return dev_err_probe(ptdev->base.dev, PTR_ERR(ptdev->reset_control),
> +				     "Failed to get GPU reset\n");
> +
>  	ret = panthor_devfreq_init(ptdev);
>  	if (ret)
>  		return ret;
> @@ -511,6 +516,10 @@ int panthor_device_resume(struct device *dev)
>  	if (ret)
>  		goto err_disable_stacks_clk;
>  
> +	ret = reset_control_reset(ptdev->reset_control);
> +	if (ret)
> +		goto err_disable_coregroup_clk;
> +
>  	panthor_devfreq_resume(ptdev);
>  
>  	if (panthor_device_is_initialized(ptdev) &&
> @@ -553,6 +562,8 @@ int panthor_device_resume(struct device *dev)
>  
>  err_suspend_devfreq:
>  	panthor_devfreq_suspend(ptdev);
> +
> +err_disable_coregroup_clk:
>  	clk_disable_unprepare(ptdev->clks.coregroup);
>  
>  err_disable_stacks_clk:
> diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
> index 31f9341b5aed..562606be9093 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.h
> +++ b/drivers/gpu/drm/panthor/panthor_device.h
> @@ -21,6 +21,8 @@
>  
>  #include "panthor_device_io.h"
>  
> +struct reset_control;
> +
>  struct panthor_csf;
>  struct panthor_csf_ctx;
>  struct panthor_device;
> @@ -169,6 +171,9 @@ struct panthor_device {
>  	/** @soc_data: Optional SoC data. */
>  	const struct panthor_soc_data *soc_data;
>  
> +	/** @reset_control: Optional external GPU reset. */
> +	struct reset_control *reset_control;
> +
>  	/** @phys_addr: Physical address of the iomem region. */
>  	phys_addr_t phys_addr;
>  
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
