Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267822;
	b=lr39MMz8aQyTCOd+eEXNckUgNv11ggJK9iWDIQenkKsj5t6ZRsqvwn+HXIefsXYqaRmv
	 rcm25pWZqY4agtsUBscpT/9/ZDWTvUEqk2BpmrRr6yZL6S74sB1UuowtT4J6NK+DltUyy
	 b2SWGxdutRdF02jD1Y69yuO3YUZM+t+UdZgEeUJM/f9EgY7AAhEnJIJpk24Pf47F1L48h
	 4gfrErdz8iug0joo72+DkxZlw2/+1hUqSTFcdm8vNIAWUHfhvOV2bWO15kBmLyzr2FGtj
	 jvYo91/bWcTGiGrMVHn+0C5F/M5MUwCVtrGJstjwjIH4qoJow2/K9M8iBqd/RCZhfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267822;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pBn/9mlRTyXSVJ9rdF/b5supKVvUercAW/fnBkykwgQ=;
	b=wNKbuk4JWpTr0SPDpuTfCL8eTvdH2Z3yc+kVPpLq8IrWfKwYHq1VLfeEgmR947ylikH0
	 POgRvQhZaxD2c22QscTmCAkYrujUTKj40zsQfZw/7cN5e1cSt++53XU7LGkTRiCofxZn0
	 nuXnz+T8+lWAcvrRvoCFBWaNoe1XORlXyITpSS3pRmCd2RIQ6Hho0182pwCXjEZJcEasr
	 ntwshBDPmlOL9rEh45o5m3zeBC4uexQN11T/KayOMdOGBX5dehQEYyLYNcnREt9m/96M8
	 9JTtYh+mxJUT5nelkSxxhWbJCvi3az/96J8+SIY4m+O52wrcDGawsFCkRLscyrpwnZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="CmF8J/PU";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 526AF606A329
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 17:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526AF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CmF8J/PU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 072C61476;
	Mon, 14 Dec 2026 09:03:39 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DA2943F632;
	Mon, 14 Dec 2026 09:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797267821; bh=VHuPna/E04PzxPf9dTWZEaGC0XYzjx1/3Cotpw9kJ30=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=CmF8J/PUtmzLZ6bvq468V4BN6yRjGiWewmvBYojsqeTpGeWanQgHg70j4aAE+pyOK
	 QR2e2zL12rPP4UfL8SXq+bX3PvsOjxKk2JUZ4F5Jf9SQgcCWrjPv4JCZnU/+9HGVG3
	 cAMttLtMzhQ4LKqN4+1LuGeOT7TCJjHPGcmN9Su8=
Message-ID: <7c2fc5d9-53bb-49e5-82a5-ba541dc82446@arm.com>
Date: Mon, 14 Dec 2026 17:03:37 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] drm/panfrost: Refuse to export WB_MMAP BOs
To: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Faith Ekstrand <faith.ekstrand@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Adri=C3=A1n_Larumbe?=
 <adrian.larumbe@collabora.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
 <20261122-pan-drop-dma-buf-hooks-v2-3-2ed42dce9db6@igalia.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-3-2ed42dce9db6@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22/11/2026 22:14, Maíra Canal wrote:
> When a buffer is shared through dma-buf, clients are expected to bracket
> their CPU accesses with DMA_BUF_IOCTL_SYNC, but there's no way to ensure
> they do. With WC mappings, there are no CPU cache lines to maintain, so
> waiting on fences is enough. With WB mappings, a missed sync can leave
> dirty cache lines behind, which may later be written back over data the
> GPU produced for another client.
> 
> To avoid this, don't allow WB_MMAP BOs to be shared. PanVK already keeps
> WB_MMAP BOs private, so this makes the kernel follow the same policy.
> 
> Suggested-by: Faith Ekstrand <faith.ekstrand@collabora.com>
> Suggested-by: Boris Brezillon <boris.brezillon@collabora.com>
> Signed-off-by: Maíra Canal <mcanal@igalia.com>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
>  drivers/gpu/drm/panfrost/panfrost_gem.c | 4 ++++
>  include/uapi/drm/panfrost_drm.h         | 1 +
>  2 files changed, 5 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_gem.c b/drivers/gpu/drm/panfrost/panfrost_gem.c
> index 8c0facd498d7..e5546b5755f8 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_gem.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_gem.c
> @@ -391,6 +391,10 @@ panfrost_gem_prime_export(struct drm_gem_object *obj, int flags)
>  		.resv = obj->resv,
>  	};
>  
> +	/* WB_MMAP BOs can't be shared. */
> +	if (to_panfrost_bo(obj)->wb_mmap)
> +		return ERR_PTR(-EINVAL);
> +
>  	return drm_gem_dmabuf_export(dev, &exp_info);
>  }
>  
> diff --git a/include/uapi/drm/panfrost_drm.h b/include/uapi/drm/panfrost_drm.h
> index 7831c48c59c0..2cc44591e82b 100644
> --- a/include/uapi/drm/panfrost_drm.h
> +++ b/include/uapi/drm/panfrost_drm.h
> @@ -126,6 +126,7 @@ struct drm_panfrost_wait_bo {
>  
>  /* Valid flags to pass to drm_panfrost_create_bo.
>   * PANFROST_BO_WB_MMAP can't be set if PANFROST_BO_HEAP is.
> + * Also, PANFROST_BO_WB_MMAP BOs can't be exported.
>   */
>  #define PANFROST_BO_NOEXEC	1
>  #define PANFROST_BO_HEAP	2
> 

