Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267809;
	b=Oy4POvSKZ52veqUs8gmOxah3ZppMNL0YSw6r1EZbTcJK8YtGFPxrW31WSG67T+VVTCOP
	 y31/lp/12DKG90iVZBIcXOh2Tymn5g3RJOg6N/s+tk4NlDpnz/zrMqQ1U7FqTN5G44eNp
	 AaUS3hRluomVPhC1sNfJXVutQH1GT2a+fiy7mCRXwlGGcNOtT2NlSWj/1PgNe4gTsxU23
	 egG8gV8pO147CmA1J6olYD0R3swaXNaxNpuR3E8g503etDjVpKBqtjJW4ifcXiXbisAKw
	 bSazYIasNm5Q94iIGWWGPg0t0IbcCJ7n5bvPRaGgZqKDSHMmnGboUIthQMg2sLYPLgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267809;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fwmGEYlWgsm8QzvRjdYcOdLXmfCrO2PWC1L4b4g5EOA=;
	b=N23BAaHt/J+2p/p5H78i9tKh06p474K6Ze0OTAPGsmwjq5/n3Ui/vaC5xdgENoYHoeCo
	 1nsjWLCW6IgKG+1pYnyy2nKOl+Cg15XeTFVVXfyPoh6udmWYFxnmGREi7NusUoFimeu/t
	 TcOmh5k2Z03uNe2TwINtvg+buz0CeY9mG3GOJB3RiUSkyhUV1rLyT8Ihzw1NeG0KK8xvm
	 IrZx5Hl9bP2dlIjnKcIbTFxoVsrrx6ORq7Gu6ze9A3SK6Zcs8uLHNUc97yKBZkeIeNZWY
	 pF3M+f6EoReSKvxMfDXpV5tDgzj4X0kYCauechrdCIMv+hbElxmS9tFO6kRFujsrq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Kp04uN3S;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6344A606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 17:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6344A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Kp04uN3S
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1B7F71476;
	Mon, 14 Dec 2026 09:03:26 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D27163F632;
	Mon, 14 Dec 2026 09:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797267808; bh=jTvqozXdy1lPoNffEXyg0QSPcGHtD811vGbDDNK6s8Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Kp04uN3SaOLK6KczysjI1TgNcLaVtGnnGnpXNczhDdK/BlRpUEElgO6IxAS0d40/j
	 gL8q36xhpQWcs95uwgdBzU+WUsaEAF9rOXLV3T+l/lY3zfhPEbkiZhwLWa08InAzFR
	 N9DKQPXtCTQbuAF7yL5oyYi5iTx4fytCgOoA/5HQ=
Message-ID: <3f9408f7-2c5b-413b-b5a3-25bf88005f7b@arm.com>
Date: Mon, 14 Dec 2026 17:03:24 +0000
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
Subject: Re: [PATCH v2 2/4] drm/panfrost: Use drm_gem_shmem_sync()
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
 <20261122-pan-drop-dma-buf-hooks-v2-2-2ed42dce9db6@igalia.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-2-2ed42dce9db6@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22/11/2026 22:14, Maíra Canal wrote:
> panfrost_gem_sync() walks the shmem sgt without holding the resv lock,
> so the shrinker can purge a BO and free the sgt during the walk. It also
> repopulates purged BOs, allocating memory the shrinker can no longer
> reclaim.
> 
> The common helper drm_gem_shmem_sync() has the same functionality as
> panfrost_gem_sync(), but it also handles the mentioned cases. Translate
> the Panfrost UAPI sync type to the common shmem type and use the helper
> instead.
> 
> Fixes: 7be45f548976 ("drm/panfrost: Add a PANFROST_SYNC_BO ioctl")
> Signed-off-by: Maíra Canal <mcanal@igalia.com>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
>  drivers/gpu/drm/panfrost/panfrost_gem.c | 74 +++------------------------------
>  1 file changed, 5 insertions(+), 69 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_gem.c b/drivers/gpu/drm/panfrost/panfrost_gem.c
> index 518f24549b9d..8c0facd498d7 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_gem.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_gem.c
> @@ -555,84 +555,20 @@ int
>  panfrost_gem_sync(struct drm_gem_object *obj, u32 type, u32 offset, u32 size)
>  {
>  	struct panfrost_gem_object *bo = to_panfrost_bo(obj);
> -	struct drm_gem_shmem_object *shmem = &bo->base;
> -	const struct drm_device *dev = shmem->base.dev;
> -	struct sg_table *sgt;
> -	struct scatterlist *sgl;
> -	unsigned int count;
> -
> -	/* Make sure the range is in bounds. */
> -	if (offset + size < offset || offset + size > shmem->base.size)
> -		return -EINVAL;
> -
> -	/* Disallow CPU-cache maintenance on imported buffers. */
> -	if (drm_gem_is_imported(&shmem->base))
> -		return -EINVAL;
> +	enum drm_gem_shmem_sync_type shmem_type;
>  
>  	switch (type) {
>  	case PANFROST_BO_SYNC_CPU_CACHE_FLUSH:
> +		shmem_type = DRM_GEM_SHMEM_SYNC_CPU_CACHE_FLUSH;
> +		break;
>  	case PANFROST_BO_SYNC_CPU_CACHE_FLUSH_AND_INVALIDATE:
> +		shmem_type = DRM_GEM_SHMEM_SYNC_CPU_CACHE_FLUSH_AND_INVALIDATE;
>  		break;
> -
>  	default:
>  		return -EINVAL;
>  	}
>  
> -	/* Don't bother if it's WC-mapped */
> -	if (shmem->map_wc)
> -		return 0;
> -
> -	/* Nothing to do if the size is zero. */
> -	if (size == 0)
> -		return 0;
> -
> -	sgt = drm_gem_shmem_get_pages_sgt(shmem);
> -	if (IS_ERR(sgt))
> -		return PTR_ERR(sgt);
> -
> -	for_each_sgtable_dma_sg(sgt, sgl, count) {
> -		if (size == 0)
> -			break;
> -
> -		dma_addr_t paddr = sg_dma_address(sgl);
> -		size_t len = sg_dma_len(sgl);
> -
> -		if (len <= offset) {
> -			offset -= len;
> -			continue;
> -		}
> -
> -		paddr += offset;
> -		len -= offset;
> -		len = min_t(size_t, len, size);
> -		size -= len;
> -		offset = 0;
> -
> -		/* It's unclear whether dma_sync_xxx() is the right API to do CPU
> -		 * cache maintenance given an IOMMU can register their own
> -		 * implementation doing more than just CPU cache flushes/invalidation,
> -		 * and what we really care about here is CPU caches only, but that's
> -		 * the best we have that is both arch-agnostic and does at least the
> -		 * CPU cache maintenance on a <page,offset,size> tuple.
> -		 *
> -		 * Also, I wish we could do a single
> -		 *
> -		 *      dma_sync_single_for_device(BIDIR)
> -		 *
> -		 * and get a flush+invalidate, but that's not how it's implemented
> -		 * in practice (at least on arm64), so we have to make it
> -		 *
> -		 *      dma_sync_single_for_device(TO_DEVICE)
> -		 *      dma_sync_single_for_cpu(FROM_DEVICE)
> -		 *
> -		 * for the flush+invalidate case.
> -		 */
> -		dma_sync_single_for_device(dev->dev, paddr, len, DMA_TO_DEVICE);
> -		if (type == PANFROST_BO_SYNC_CPU_CACHE_FLUSH_AND_INVALIDATE)
> -			dma_sync_single_for_cpu(dev->dev, paddr, len, DMA_FROM_DEVICE);
> -	}
> -
> -	return 0;
> +	return drm_gem_shmem_sync(&bo->base, offset, size, shmem_type);
>  }
>  
>  void
> 

