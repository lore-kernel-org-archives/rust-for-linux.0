Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797380239;
	b=bATKDdwOUJS8hXthMdWhLcaB4lt0Y8TSLJa70c9MGcREIke9y09fAclUL1BWpZz3SLRx
	 ZKavIZ0pgahSYqW0i3mQQLMs0IknDcJYC8rFxXHbaShFxiSEyHDyCdrVpmrohP6dwbmPU
	 ck23+SzY1aZFhfefP7a1qLIng0+JURnPplHnQI4opjvDfz2JfVrkYWaoYprd6NxFljC+C
	 Z2CKaeqn6QBiZLc36btgtEUHn2ZHWdzXTRoGIubKe2tp7Iz/oxHodMFbLGRd2900ML6LN
	 KWYZwPhXsuzSS3cpn96iHxyzBDO7EXkzb8gMb/bdgGfTzRTAwe4gSJ+RLO5EBc4+xmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380239;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Zoho-Virus-Status:
	 X-Zoho-AV-Stamp;
	bh=ANFcKEZlx25dXNH9KkhpqMfqUZqNad18Nb6sQAUAZfM=;
	b=QzhRki8BeXUFgBh9H4ZPoeeB7hSAb8Ijs+mwBsXV+pWvW/9m+fnSfOuyaM6fTbCXjWeS
	 pUKQPV9NTHMPubra789ba9dbYy0x8f6A2xD3tcah/Om7EXJl0T7re8y3+sQHrXtbIMzNp
	 uQGWMxMpeqd9qPQxRk4cWPe8De1qBnOawHJQqh47yStGfPgthFZO3YQaYoMk9vjmsky+F
	 eqGcnmdYrxtDDnvqRIIEdmK22oMkbXqgVeLBP5mVxQDIVbKeqWUG4AGu2IeiGux4185UZ
	 kdRjyAbKxRaP+cDhf0pbxMkK/YlPxFYBUB85RsxHmYrhLuzKaUMw5TO60QhSEZIJAPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Q13FgeyY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B516E606A31D
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 00:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B516E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Q13FgeyY
ARC-Seal: i=1; a=rsa-sha256; t=1797380221; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ah4AQJBNCwXb3lEFYNkTU22eRgM/4Y5mbOZiE7ZsiqG1dvKYFBDo0V/DBeRNOCqVMwjp/NNnQAywpzAackWUBxpeI230uC8c5IU2p8DpgM/wRovUQiAcV9dZbyDggHAAcmg/yyqz/Y9aW8m9rKk+V4tJADLRxpWj6xeKBo2YSTU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797380221; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ANFcKEZlx25dXNH9KkhpqMfqUZqNad18Nb6sQAUAZfM=; 
	b=D2sIGH09BhqP+X8GdT0it898/tIKyll+tEpv1lQjdgTgWgiPZpmDJMq6MFhb4vdhW0+YYXuSHEkI5/LUxkA2gBqn4elv+VjbsuBbb/foGE6THl4R38eVxQC4h7Hd+CWB3JecbPQ8z/HDszZNvXPyY703zfrT1KchU8NfTp6iafo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
	dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Q13FgeyY99lyairGlKmR4bkRCtO7bwXTi54cHHhd1lbRIW1bTLh/iEJSWBbqmombnDkleRtd8y3lPVLIEX4fUpFwYB7Tk3jLJvDEMoURCOEOOd5RrxsT3YtagguJ558y/jU3EhL+5fGRGeVDqsaJQke81fZvo1EuREO0hL2T8/8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=ANFcKEZlx25dXNH9KkhpqMfqUZqNad18Nb6sQAUAZfM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797380220331251.7145584969851;
	Tue, 15 Dec 2026 16:17:00 -0800 (PST)
Date: Wed, 16 Dec 2026 00:16:54 +0000
From: =?utf-8?Q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>
To: =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Faith Ekstrand <faith.ekstrand@collabora.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>, 
	Liviu Dudau <liviu.dudau@arm.com>, Akash Goel <akash.goel@arm.com>, 
	Karunika Choo <karunika.choo@arm.com>, Lukas Zapolskas <lukas.zapolskas@arm.com>, 
	Chris Diamand <chris.diamand@arm.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Alice Ryhl <aliceryhl@google.com>, kernel-dev@igalia.com, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v2 2/4] drm/panfrost: Use drm_gem_shmem_sync()
Message-ID: <ayHYbMdE4IhpwnNZ@sobremesa>
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
 <20261122-pan-drop-dma-buf-hooks-v2-2-2ed42dce9db6@igalia.com>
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
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-2-2ed42dce9db6@igalia.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.355.45

Reviewed-by: Adrián Larumbe <adrian.larumbe@collabora.com>

On 22.11.2026 19:14, Maíra Canal wrote:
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
> -- 
> 2.56.0


Adrian Larumbe
