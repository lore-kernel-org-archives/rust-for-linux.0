Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608618;
	b=EsShCUjX0md9wq8wN50O4b+ezbIIyhQ7UMb9nmkP3a+k1XtiLwqYYWc0GbArfe/ZeWoX
	 8v68/2OKtUHoncQS4dQveBobKYHxVasCZ82dGJ14nb6ujdobSdG4TdbChapUe2bAa/V4K
	 4cmnX+0+wQPWdvFYk2/XqI2cpwJ0xXSuAVURyxprcinbDECDcEZYn0EoL0WoFnFjpgANu
	 p+0CyDcoyL61a5w5yUcV/kw3fH2iWdFOVdCHKpjzwE9jO6tXhn7En9fkdNrYleL8WQ40d
	 loSwidTiqnDd+ucmW43L4SXkFIkZXFCAf9hzmPewlSb/HdSzS7WUyfCoRK735xPRSrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608618;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Tykfeq8kLXn/VFJniG5pZnYMjVX1NTceGgCFc7YlGxo=;
	b=VobY4keb9JkgWNBOvCcwh+sAFPK8hBdrafV2JZHLMTAdbtEkAfo9Ue55wBEgOg0cqIOV
	 5ZrbS2CvjJFoNYI8b0qXzxTpwiQdFlGbkamJ3bbV/YXyPMtqUWvfE4NqeKtOOEqP1MVH2
	 Yogkg3WFPanYp4Mxj0Ry+FCtk2IRRs5Jka3QkoiL7NjZE0PTWFedS3aySlvylkb1I+eEd
	 u2KJG0hGkoqzmf6US3s7kRcX1s0BDLxRTWE3UC/wIoz0c2ir/2sk9n5eNe12GEkQZdy68
	 JT6CYMyv3dCtTirb7S63zW5MjWZ1cdEMT+wYbBmBYkDgvshX/coFdBtrYMlcJyyhzuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=O0qWLTm6;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A24606A32D
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 15:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=O0qWLTm6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=Tykfeq8kLXn/VFJniG5pZnYMjVX1NTceGgCFc7YlGxo=; t=1797608617; x=2112968617; 
	b=O0qWLTm66g/bbe7ulrrTHS8A0nu55k///bXIrFUgdIx8IFGk8NKXYjNbLNUFBN+vXJ8Tyv7/w7y
	XTbQNUOjmTmkejqrJkin33J7ytKzhBvttcdg42f/gRFn2pkU4SuT1qrTlmdw2rhWvJzjs8jZSdrwW
	BeRmWLZppTCADZEpeOwIqTkRZ1ouBVieJ6BG257UmSuisC0sKw6WAPlQo44hwxL6ma+zPRdip/BFe
	pw0Jc0J5z+/V3eXgsir/isxmlFcFsW2u1n4lxhR5qUlcsJlVbPXIiB16ZtfRrq7/if4UkAMpskMkH
	+3sG4KD7GTwBBH59v+1oM7WtX0FxmUqwz9OQ==;
Received: from [179.105.94.163] (helo=[192.168.0.4])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xea7E-00000007pOZ-1NR4;
	Fri, 18 Dec 2026 16:43:28 +0100
Message-ID: <7e9bc733-1b03-4932-bb5d-062e43ba4842@igalia.com>
Date: Fri, 18 Dec 2026 12:43:21 -0300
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
Subject: Re: [PATCH v2 0/4] drm/panfrost,panthor: Refuse to export WB_MMAP BOs
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Faith Ekstrand <faith.ekstrand@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>,
 =?UTF-8?Q?Adri=C3=A1n_Larumbe?= <adrian.larumbe@collabora.com>,
 Liviu Dudau <liviu.dudau@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
From: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Content-Language: en-US
Autocrypt: addr=mcanal@igalia.com; keydata=
 xsBNBGcCwywBCADgTji02Sv9zjHo26LXKdCaumcSWglfnJ93rwOCNkHfPIBll85LL9G0J7H8
 /PmEL9y0LPo9/B3fhIpbD8VhSy9Sqz8qVl1oeqSe/rh3M+GceZbFUPpMSk5pNY9wr5raZ63d
 gJc1cs8XBhuj1EzeE8qbP6JAmsL+NMEmtkkNPfjhX14yqzHDVSqmAFEsh4Vmw6oaTMXvwQ40
 SkFjtl3sr20y07cJMDe++tFet2fsfKqQNxwiGBZJsjEMO2T+mW7DuV2pKHr9aifWjABY5EPw
 G7qbrh+hXgfT+njAVg5+BcLz7w9Ju/7iwDMiIY1hx64Ogrpwykj9bXav35GKobicCAwHABEB
 AAHNIE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+wsCRBBMBCAA7FiEE+ORdfQEW
 dwcppnfRP/MOinaI+qoFAmcCwywCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ
 P/MOinaI+qoUBQgAqz2gzUP7K3EBI24+a5FwFlruQGtim85GAJZXToBtzsfGLLVUSCL3aF/5
 O335Bh6ViSBgxmowIwVJlS/e+L95CkTGzIIMHgyUZfNefR2L3aZA6cgc9z8cfow62Wu8eXnq
 GM/+WWvrFQb/dBKKuohfBlpThqDWXxhozazCcJYYHradIuOM8zyMtCLDYwPW7Vqmewa+w994
 7Lo4CgOhUXVI2jJSBq3sgHEPxiUBOGxvOt1YBg7H9C37BeZYZxFmU8vh7fbOsvhx7Aqu5xV7
 FG+1ZMfDkv+PixCuGtR5yPPaqU2XdjDC/9mlRWWQTPzg74RLEw5sz/tIHQPPm6ROCACFls7A
 TQRnAsMsAQgAxTU8dnqzK6vgODTCW2A6SAzcvKztxae4YjRwN1SuGhJR2isJgQHoOH6oCItW
 Xc1CGAWnci6doh1DJvbbB7uvkQlbeNxeIz0OzHSiB+pb1ssuT31Hz6QZFbX4q+crregPIhr+
 0xeDi6Mtu+paYprI7USGFFjDUvJUf36kK0yuF2XUOBlF0beCQ7Jhc+UoI9Akmvl4sHUrZJzX
 LMeajARnSBXTcig6h6/NFVkr1mi1uuZfIRNCkxCE8QRYebZLSWxBVr3h7dtOUkq2CzL2kRCK
 T2rKkmYrvBJTqSvfK3Ba7QrDg3szEe+fENpL3gHtH6h/XQF92EOulm5S5o0I+ceREwARAQAB
 wsB2BBgBCAAgFiEE+ORdfQEWdwcppnfRP/MOinaI+qoFAmcCwywCGwwACgkQP/MOinaI+qpI
 zQf+NAcNDBXWHGA3lgvYvOU31+ik9bb30xZ7IqK9MIi6TpZqL7cxNwZ+FAK2GbUWhy+/gPkX
 it2gCAJsjo/QEKJi7Zh8IgHN+jfim942QZOkU+p/YEcvqBvXa0zqW0sYfyAxkrf/OZfTnNNE
 Tr+uBKNaQGO2vkn5AX5l8zMl9LCH3/Ieaboni35qEhoD/aM0Kpf93PhCvJGbD4n1DnRhrxm1
 uEdQ6HUjWghEjC+Jh9xUvJco2tUTepw4OwuPxOvtuPTUa1kgixYyG1Jck/67reJzMigeuYFt
 raV3P8t/6cmtawVjurhnCDuURyhUrjpRhgFp+lW8OGr6pepHol/WFIOQEg==
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Thanks for all the reviews! Do you mind if I push this series to drm-
misc-next now that all patches are reviewed?

Best regards,
- Maíra

On 22/11/26 19:14, Maíra Canal wrote:
> This series follows up on the discussion in the V3D cached maps series
> [1], about how to handle CPU-cached BOs that are shared through dma-buf.
> 
> As pointed by Faith and Boris, when a buffer is shared through dma-buf,
> there's no way to ensure that a client will properly bracket their CPU
> accesses with DMA_BUF_IOCTL_SYNC. With WC mappings, waiting on fences is
> enough to guarantee consistency. However, with WB mappings, a missed sync
> can leave dirty cache lines behind, which another client can end up
> writing over.
> 
> PanVK already keeps WB_MMAP BOs private, so this series only makes the
> kernel enforce the same policy on Panfrost and Panthor. As discussed in
> v1, the custom dma_buf_ops are kept, as they're still needed for
> IO-coherent GPUs.
> 
> - Patch 1 adds the drm_gem_shmem_sync() helper, taken from [2], with
>    locking around the sgt walk and handling of unbacked/purged BOs.
> - Patch 2 converts Panfrost to drm_gem_shmem_sync(). V3D will also use it
>    to implement its cached maps, which I'll send in a separate series.
> - Patches 3 and 4 refuse to export WB_MMAP BOs in Panfrost and Panthor.
> 
> The Panthor changes were tested locally on hardware and the series was
> also tested in Mesa CI (Panfrost and Panthor) without regressions.
> 
> [1] https://lore.kernel.org/dri-devel/20261030-v3d-cached-maps-v1-0-0a6a6b363382@igalia.com/T/
> [2] https://lore.kernel.org/dri-devel/20251126124455.3656651-1-boris.brezillon@collabora.com/
> 
> Best regards,
> - Maíra
> 
> ---
> Changes in v2:
> 
> - Dropped the patches "[PATCH 3/6] drm/panfrost: Drop custom dma_buf_ops"
>    and "[PATCH 6/6] drm/panthor: Drop custom dma_buf_ops" (Boris Brezillon)
> - [1/4] Dropped Steven Price's R-b, as the locking changed.
> - [1/4] Added a resv lock across the sgt walk, similarly to what's done in
>    panthor_gem_sync() (Sashiko)
> - [1/4] Stop populating pages on purged or unbacked BOs (Sashiko)
> - [2/4] Move right after the drm_gem_shmem_sync() patch, add Fixes: tag
>    and reword the commit message.
> - Link to v1: https://lore.kernel.org/r/20261119-pan-drop-dma-buf-hooks-v1-0-6c6f1629e7f9@igalia.com
> 
> ---
> Faith Ekstrand (1):
>        drm/shmem: Add a drm_gem_shmem_sync() helper
> 
> Maíra Canal (3):
>        drm/panfrost: Use drm_gem_shmem_sync()
>        drm/panfrost: Refuse to export WB_MMAP BOs
>        drm/panthor: Refuse to export WB_MMAP BOs
> 
>   drivers/gpu/drm/drm_gem_shmem_helper.c  | 108 ++++++++++++++++++++++++++++++++
>   drivers/gpu/drm/panfrost/panfrost_gem.c |  78 +++--------------------
>   drivers/gpu/drm/panthor/panthor_gem.c   |   4 ++
>   include/drm/drm_gem_shmem_helper.h      |  17 +++++
>   include/uapi/drm/panfrost_drm.h         |   1 +
>   include/uapi/drm/panthor_drm.h          |   2 +
>   6 files changed, 141 insertions(+), 69 deletions(-)
> ---
> base-commit: ce335050d9a670491139f5e4337934c3e963e7f4
> change-id: 20261119-pan-drop-dma-buf-hooks-98f7f19f3b51
> 

