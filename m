Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797380195;
	b=Mo9CTqc143utz76Aint8JWd/ZCWV1H4ohJ0OoW12w0pwguQqzeX7DAj2Y3ZZFwqxhmvJ
	 68uoTzoen3WIGwo1xMlLfbv9qotatBq/M0kjs3fFJpRsBjPepm0t9a2KA3CNBknbdRhjb
	 bRV0VUUHVmQiuWzLzKffelMvE442MoFAM4y9gkxDMOMUcDxUIfIwxY48KSx7cHR4erXz4
	 pGG6DOhpD08THKj0ao8GU0dqKc8Z3kKfPrG+xHvf2YWyhC4P1Qcv+MGxPfTE5N3NRMBPy
	 ypmNxGFNpr18dTMDJXeLxlMVf1QbH6niM1w9LjJ0B+DKx7o9jb1WqeIZgqoayryJl+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380195;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Zoho-Virus-Status:
	 X-Zoho-AV-Stamp;
	bh=M7KIjNVaY4reuiZMGxfOR2REQqy91qbF3eKMkeHJW7o=;
	b=jWOhLkFKOTRH9pdIWPa2Fwk9VQAClgYVda/7fYdEq3vkrSJfo9QD5hFF4O4v1Djg6uPA
	 sB83GGLcNEp6hib3pGCR6cwvqncmFOiUtovIhw7Xp6i6fELdXZxVw6JsLfe1Si8Ws5V14
	 i1x3d/crpCLOBMMlNXNaxvFvKU/YaG4p2MRWtLRHCstA+M4mrX5TNuWE/4uEjcJdEvBuD
	 Fkcyx/BkQjdrNJp0Ctfl7wihmLZM6K0aOeuR55og68l0RMMhdh2vQl8fk4b/F/zX9Ioml
	 XSPYoV6fAt9fn2LGLoubvPKAyooUuiXR0X0v1pCA2FvVN5peMv2GyzYCm7jpyS2fA0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Q9mJv1cD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD1F606A31D
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 00:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Q9mJv1cD
ARC-Seal: i=1; a=rsa-sha256; t=1797380175; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MT0V5ajvWxrXmv/0FFifYXC8vI1drW11Ds1rf9+lMbpW7yHs+g02WjFyyqR5GPHrKAoW+s8yVZrDxhj00TT+ABYF/IamyLiltuyE8x7mboZYkGvR2+4khvd0y6E7mfHbQhWPdnWcAa0+HgNjzQoFYPcerd1h3vT8V/xK9u73wNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797380175; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=M7KIjNVaY4reuiZMGxfOR2REQqy91qbF3eKMkeHJW7o=; 
	b=TpBi5QJTYt08J7N5ycftRhhZDEfIQUdw8KQMuH2y80jFlTsqx2T+ZSc7iS87rkNYtuYzsodKWxdTYteAtup60q/I5I6tUrSGKDMiLzhbzE8eAS3CvXwuVNcYXH8SZrATEFTLWHHzRhkETYED9jcb2LioW05X64tDpRfgMnXs2Fk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
	dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Q9mJv1cDsz0YidYwY6m2I3rtGh3E+35pvFI7ozruKBExilTdDnWC2BQ6O2Pb77T2M+bQxa/vjxYwZ5pHyaD4C2XVqf72p5Tr7cELk6uAr0svzo0V85SVKxKUZFZuL3ytOBzUEjPuWuHMcUlV272wd40BhxN/eEa0kg9wy9UChCo=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=M7KIjNVaY4reuiZMGxfOR2REQqy91qbF3eKMkeHJW7o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797380173603510.6988584667673;
	Tue, 15 Dec 2026 16:16:13 -0800 (PST)
Date: Wed, 16 Dec 2026 00:16:07 +0000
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
Subject: Re: [PATCH v2 3/4] drm/panfrost: Refuse to export WB_MMAP BOs
Message-ID: <ayHYPtW2lyIVhBb-@sobremesa>
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
 <20261122-pan-drop-dma-buf-hooks-v2-3-2ed42dce9db6@igalia.com>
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
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-3-2ed42dce9db6@igalia.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.355.45

Reviewed-by: Adrián Larumbe <adrian.larumbe@collabora.com>

On 22.11.2026 19:14, Maíra Canal wrote:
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
> -- 
> 2.56.0

Adrian Larumbe
