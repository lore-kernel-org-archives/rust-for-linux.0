Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267974;
	b=r8gmAchPbDEWVggu1zMdNrdxRdAiOhxbNCbpVAzOvrJe1fL7P/jUVuEB+XoIfso2mmmw
	 UFw/XSm66bOCAxEr9LZ10hh3f09BlACHt6lTTMX7/K2Hm1FInVagcgxkyP37lkoXUE4A8
	 DcxM+Auxixk1yL5wz8kqKPqpDmczkvFd0fu5ImkFw/SoV6clCeE5h1a9COSpXw9/hYrE6
	 FCia+zhzHi5MJ6MlzVt7+w1HxK8DSajwZgIoLQ36nvir17wnytDbkG6mJxdKSajkpJMX3
	 Dc4Lu+DDJb/Bh5XaF9WAjIvdQUxz1J6TE7M6PGaOS25KbqvnpVlBItPwMkLWkt6NgEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267974;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UOydYz1p1XRziQkkpYjrmPiGPf7ND5l2x8UqB22WYq0=;
	b=dfKOOxGO9bnRcCdBtQOjwsWmPBGmbImHyLk16++eWeCqR2qjKiMIWhAr53OwXwnZyXkO
	 h2KHxKaTVopJlxq225J+sgULfoc3VMDOTCPrPOIr/2mGRI8TuZAGCWop+vP9qDrCfxdZ0
	 lGgjEe5M93HwZKnSLDvyCV/T+gHbAop0kHMdffcDfJ7wHLBj+7U4ECVnekNMng7sL+lI4
	 eoxDMVYx92eb6hD9i8kS1loDKdvD4wWKKqmNJb5iteVYwfBuckFsFVgG3XXgI6AzW8K1i
	 EG12e5P9q2392CQ6NwyCe/nvStkutB0Rhg2/zxRM5wJT5EfOVD7En7yaWfz/IsPNLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="WA1lXv/C";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E010B606A33A
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 17:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E010B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WA1lXv/C
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F417C1476;
	Mon, 14 Dec 2026 09:06:09 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 362E43F632;
	Mon, 14 Dec 2026 09:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797267972; bh=Arl6gtGJUbznjkvyA39u616pMdJ2pi2Q/q6kNYNoL24=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WA1lXv/C1DWghV4GjowyGV1iDD60QP1b37DU7wssYft0ikKV01cdwzQw/WTaiAcvz
	 fgBkyNsOlMAKXiHblcfBQzOkb8+RCgbS6XDnAoppPwaUJ/B6vqoX8b9GRUqHNOnbyY
	 NQCyeHNvWQuYohhEWZlqBxYgnKZUZCe3msvu/+a8=
Message-ID: <d8f2b2b6-f19f-42a1-a644-a5f332c94366@arm.com>
Date: Mon, 14 Dec 2026 17:06:05 +0000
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
Subject: Re: [PATCH v2 4/4] drm/panthor: Refuse to export WB_MMAP BOs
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
 <20261122-pan-drop-dma-buf-hooks-v2-4-2ed42dce9db6@igalia.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-4-2ed42dce9db6@igalia.com>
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
> WB_MMAP BOs private, so this makes the kernel enforce the same policy.
> 
> Suggested-by: Faith Ekstrand <faith.ekstrand@collabora.com>
> Suggested-by: Boris Brezillon <boris.brezillon@collabora.com>
> Signed-off-by: Maíra Canal <mcanal@igalia.com>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
>  drivers/gpu/drm/panthor/panthor_gem.c | 4 ++++
>  include/uapi/drm/panthor_drm.h        | 2 ++
>  2 files changed, 6 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_gem.c b/drivers/gpu/drm/panthor/panthor_gem.c
> index 22b57ab6f929..730567d97f46 100644
> --- a/drivers/gpu/drm/panthor/panthor_gem.c
> +++ b/drivers/gpu/drm/panthor/panthor_gem.c
> @@ -577,6 +577,10 @@ panthor_gem_prime_export(struct drm_gem_object *obj, int flags)
>  	if (to_panthor_bo(obj)->exclusive_vm_root_gem)
>  		return ERR_PTR(-EINVAL);
>  
> +	/* WB_MMAP BOs can't be shared. */
> +	if (to_panthor_bo(obj)->flags & DRM_PANTHOR_BO_WB_MMAP)
> +		return ERR_PTR(-EINVAL);
> +
>  	return drm_gem_dmabuf_export(dev, &exp_info);
>  }
>  
> diff --git a/include/uapi/drm/panthor_drm.h b/include/uapi/drm/panthor_drm.h
> index a2ff0f4ec691..8f3a3e680264 100644
> --- a/include/uapi/drm/panthor_drm.h
> +++ b/include/uapi/drm/panthor_drm.h
> @@ -771,6 +771,8 @@ enum drm_panthor_bo_flags {
>  	 * CPU map the buffer object in userspace by forcing the "Write-Back
>  	 * Cacheable" cacheability attribute. The mapping otherwise uses the
>  	 * "Non-Cacheable" attribute if the GPU is not IO coherent.
> +	 *
> +	 * Buffer objects created with this flag can't be exported.
>  	 */
>  	DRM_PANTHOR_BO_WB_MMAP = (1 << 1),
>  };
> 

