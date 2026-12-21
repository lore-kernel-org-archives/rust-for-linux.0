Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866136;
	b=Z1mb8ARq2OWCo3/dHNibUrdighy1G7T5Nt4n76k6tN/EScwaPVd8KYAcgIlhH7FGNDo3
	 7FQ6XJpQpfpPOkWtzKMBZ4R4TgoILh3BCNGBWyShsKE6r8IOdmpIDDyGmRuQlyMe/DU6b
	 wog2WsZ7YnFaMmQRoGlkhpKiSs1kAw7Jy6RhGGOzaQEti/Nn6rP5wzOtmzgiuK7dFj45+
	 pykZx+FhgUSCLdJTIxF9AVqsZyffd72qeAFIC7vI9RDDPvsOTWwH74Grxr7tjFUTrKfG3
	 G6jWIBnzZ612LLWS5qQkHCcVtSISYgYg0/dA+V/jN2NOp/7UGEH9u94HXGzY1ZljjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866136;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qpryVxD8SWR58vq+kvRJDWDausk3n/q7Cipuls6CgjU=;
	b=mQtVQIn+3tnnWymEqPTyhilv8tjhT31XTS+Ix6A3xns1gN28RCzsx0fWaaueLhfNKvMZ
	 bbi86dvrHPwhEzRI7+lAm9XOEDA/d3ym63Lu+SAF5HfDo4qDOAqzZ/7phttt4AJmfj8rE
	 +pL6lVsmRWyI0tL8Oc5IXqgxUuaoyGdnadkR14dcPOtuvAukLgituUW8W5JwYRBz4c4rQ
	 HEJKTTekHH2J/Mw7ZE9IbNpfkK3EgfJVOHKG1HuaioKtCEYN5jrwJ5Sqm/tkrEj+Y/W03
	 vrn+iVYFVfUR+A4dne2GhcQD2GQBz2UR3GhsuzWRLpkGzev3CKK5rhlrJT1HfxmOR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NxyKMY5F;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CE75606A33B
	for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 15:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE75606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NxyKMY5F
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D46A81576;
	Mon, 21 Dec 2026 07:15:31 -0800 (PST)
Received: from [10.57.64.114] (unknown [10.57.64.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 154FE3F85F;
	Mon, 21 Dec 2026 07:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797866134; bh=/Pgg/6ELV1apb+pAREKG7sy1yXOsQ/cHWWccq3uNe08=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NxyKMY5FU7QBH75TE2Dia0MyxBYr9L97MomJTjWFSo3YFwBBUdhc9LP+6Y9xVz7jF
	 tb36e/72GGm+Ea3qnkuuYH/a7izKNsRHCnk28aKkj94/1bY03iWCPADoXjVmCaYGSf
	 eiiBpcEgBLFKQtUbQ5DeXC6ME5zBo+C/EMCm/zUQ=
Message-ID: <8c38a3c1-04a7-4240-8c7f-1df8cd4b5c96@arm.com>
Date: Mon, 21 Dec 2026 15:15:28 +0000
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
 <7e9bc733-1b03-4932-bb5d-062e43ba4842@igalia.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <7e9bc733-1b03-4932-bb5d-062e43ba4842@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18/12/2026 15:43, Maíra Canal wrote:
> Hi,
> 
> Thanks for all the reviews! Do you mind if I push this series to drm-
> misc-next now that all patches are reviewed?

Please go ahead - it saves me the bother ;)

Thanks,
Steve

> Best regards,
> - Maíra
> 
> On 22/11/26 19:14, Maíra Canal wrote:
>> This series follows up on the discussion in the V3D cached maps series
>> [1], about how to handle CPU-cached BOs that are shared through dma-buf.
>>
>> As pointed by Faith and Boris, when a buffer is shared through dma-buf,
>> there's no way to ensure that a client will properly bracket their CPU
>> accesses with DMA_BUF_IOCTL_SYNC. With WC mappings, waiting on fences is
>> enough to guarantee consistency. However, with WB mappings, a missed sync
>> can leave dirty cache lines behind, which another client can end up
>> writing over.
>>
>> PanVK already keeps WB_MMAP BOs private, so this series only makes the
>> kernel enforce the same policy on Panfrost and Panthor. As discussed in
>> v1, the custom dma_buf_ops are kept, as they're still needed for
>> IO-coherent GPUs.
>>
>> - Patch 1 adds the drm_gem_shmem_sync() helper, taken from [2], with
>>    locking around the sgt walk and handling of unbacked/purged BOs.
>> - Patch 2 converts Panfrost to drm_gem_shmem_sync(). V3D will also use it
>>    to implement its cached maps, which I'll send in a separate series.
>> - Patches 3 and 4 refuse to export WB_MMAP BOs in Panfrost and Panthor.
>>
>> The Panthor changes were tested locally on hardware and the series was
>> also tested in Mesa CI (Panfrost and Panthor) without regressions.
>>
>> [1] https://lore.kernel.org/dri-devel/20261030-v3d-cached-maps-
>> v1-0-0a6a6b363382@igalia.com/T/
>> [2] https://lore.kernel.org/dri-devel/20251126124455.3656651-1-
>> boris.brezillon@collabora.com/
>>
>> Best regards,
>> - Maíra
>>
>> ---
>> Changes in v2:
>>
>> - Dropped the patches "[PATCH 3/6] drm/panfrost: Drop custom dma_buf_ops"
>>    and "[PATCH 6/6] drm/panthor: Drop custom dma_buf_ops" (Boris
>> Brezillon)
>> - [1/4] Dropped Steven Price's R-b, as the locking changed.
>> - [1/4] Added a resv lock across the sgt walk, similarly to what's
>> done in
>>    panthor_gem_sync() (Sashiko)
>> - [1/4] Stop populating pages on purged or unbacked BOs (Sashiko)
>> - [2/4] Move right after the drm_gem_shmem_sync() patch, add Fixes: tag
>>    and reword the commit message.
>> - Link to v1: https://lore.kernel.org/r/20261119-pan-drop-dma-buf-
>> hooks-v1-0-6c6f1629e7f9@igalia.com
>>
>> ---
>> Faith Ekstrand (1):
>>        drm/shmem: Add a drm_gem_shmem_sync() helper
>>
>> Maíra Canal (3):
>>        drm/panfrost: Use drm_gem_shmem_sync()
>>        drm/panfrost: Refuse to export WB_MMAP BOs
>>        drm/panthor: Refuse to export WB_MMAP BOs
>>
>>   drivers/gpu/drm/drm_gem_shmem_helper.c  | 108 ++++++++++++++++++++++
>> ++++++++++
>>   drivers/gpu/drm/panfrost/panfrost_gem.c |  78 +++--------------------
>>   drivers/gpu/drm/panthor/panthor_gem.c   |   4 ++
>>   include/drm/drm_gem_shmem_helper.h      |  17 +++++
>>   include/uapi/drm/panfrost_drm.h         |   1 +
>>   include/uapi/drm/panthor_drm.h          |   2 +
>>   6 files changed, 141 insertions(+), 69 deletions(-)
>> ---
>> base-commit: ce335050d9a670491139f5e4337934c3e963e7f4
>> change-id: 20261119-pan-drop-dma-buf-hooks-98f7f19f3b51
>>
> 

