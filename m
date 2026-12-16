Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417976;
	b=GM/8DZsvtvAKtY5QJsRph/0mOcL7cT305jrypsE6eXw9fmK1r4sx8nb+nT2kos+qO1pV
	 ijZHgDvDjo5+Jy/iBe8OJ9mDfh/pIEDanGjBE79iLA3DC1mo3X8Su0mCowDRnHRYpfI3S
	 oh+h+LCHBZsnbXf2MRwh2BMo+VLK5bAEjpBvrDgn6t9rahIv2xTSBeRV4XY4jrAT83Vbl
	 aaLOVOhZUJg7B32p2z4ACnHYbBpKE0g+ZiPdWn8mBcNE1+nHdasA7SK9/yDE2WyL8rk2P
	 YLIPtOVgQ0jH7Bs+t9AouXOzB127xZIugGPUQ1WJxTqbCtCzmXrJxkMrkIGfMvJdJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417976;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LC064u62a3Q5h4Y0Dsy6YsSaJcFl/EgW7kz8DmBLO3U=;
	b=gl1JfMwGBPREwYOm9K4znod0h2cTu+GROY9qoqwEe2LsyPTb4PY8r5e29lhSY3zp5eBT
	 K+Hz6izJxBZyPLae0V/e1q0odLzuda+N1ZjD1KBSYofsxs0T8liV3AelJd7ctf+5OfnO/
	 I3P70i4rGzgNjN9jKgmyDU9Y/BFmf4uuKxXoIpGcQyYCQ9igx076sDLJO2mj8Mn0bxJKC
	 SZ3JRlwq9IG4d6B/1UVx54lkRS6/bAa8x4AAXQklf54aAadKFQo4uQTFsxJXuUeMpdknh
	 /zEsriKdeaFn08LrCyd3YaT4Ni+xd04rBLpV54itFaXwzKHT3OSnkbDeUy/WJUD0N6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=JrBDbhup;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AB0606A321;
	Wed, 16 Dec 2026 10:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AB0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=JrBDbhup
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797418080;
	bh=LC064u62a3Q5h4Y0Dsy6YsSaJcFl/EgW7kz8DmBLO3U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JrBDbhup57aQjmN2bptAah6cq0cCiemj2I7kqqfH2StEwetQ+SCWCVyRO18TWjGV0
	 uNgKMa140TFmvSLM034+vXnHmBlx5QEPxsRXOuptTLiPXxw5ve8rwEq0uSuzMp3QCV
	 tX8F0xX013uVJz171osOr0D/EaAUfFfL/gi8HcXIvGx/Ju7IuqaU37p/HTlLo9Lhht
	 tW4ul68GdiNr+BsenrVM62I70rOmzwcybPvKKJebPfpcsxme4RMBGHXcqjezVmvN0N
	 4kj/shQm32UzryFLziKPba6MhclezczQA7sj8p04gM0Tb7nqzcTmesOFyz0wgMT2V2
	 Ot6c2lepgtFjg==
Date: Wed, 16 Dec 2026 18:45:57 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: Will Deacon <will@kernel.org>
Cc: boris.brezillon@collabora.com, steven.price@arm.com,
	liviu.dudau@arm.com, robin.murphy@arm.com, joro@8bytes.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	gary.yang@cixtech.com, fugang.duan@cixtech.com,
	daniel.almeida@collabora.com, aliceryhl@google.com,
	p.zabel@pengutronix.de, daniel@fooishbar.org, akash.goel@arm.com,
	karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com
Subject: Re: [PATCH v4 1/6] iommu/io-pgtable-arm: Support PBHA bits for
 AArch64 stage-1 PTEs
Message-ID: <ayJr5cvD3BzQ_4cP@cix>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
 <20261208094420.1363742-2-cunyuan.liu@cixtech.com>
 <ayAUI5iDhXGD_vRi@willie-the-truck>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayAUI5iDhXGD_vRi@willie-the-truck>

On 2026-12-14 16:06:59 +0000, Will Deacon wrote:
> On Tue, Dec 08, 2026 at 05:44:15PM +0800, Cunyuan Liu wrote:
> > ARMv8.2 AArch64 stage-1 page table entries provide a 4-bit Page-Based
> > Hardware Attributes (PBHA) field in bits [62:59].
> > 
> > Mali CSF GPUs (drm/panthor) use ARM_64_LPAE_S1 page tables and can use
> > PBHA together with GPU SYSC_PBHA_OVERRIDE registers to control the
> > system-level cache (SLC) policy per mapping. On SoCs such as CIX Sky1,
> > display and other bus masters cannot access the SLC, so GPU mappings of
> > imported dma-bufs need to bypass the SLC while keeping GPU L2 caching
> > enabled. Clearing IOMMU_CACHE would also disable GPU L2 caching, so
> > PBHA is needed to override only the SLC policy.
> > 
> > Add IO_PGTABLE_QUIRK_ARM_PBHA for ARM_64_LPAE_S1 (rejecting it on
> > ARM_32_LPAE_S1) and define IO_PGTABLE_ARM_PBHA() and
> > IO_PGTABLE_ARM_PBHA_MASK in <linux/io-pgtable.h>. Reject non-zero PBHA
> > bits in arm_lpae_map_pages() when IO_PGTABLE_QUIRK_ARM_PBHA is not set.
> > Keep these definitions in <linux/io-pgtable.h> instead of
> > <linux/iommu.h> because PBHA is an ARM-specific page table attribute
> > used directly by io-pgtable users.
> > 
> > Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
> > ---
> >  drivers/iommu/io-pgtable-arm.c | 21 ++++++++++++++++++++-
> >  include/linux/io-pgtable.h     | 13 +++++++++++++
> >  2 files changed, 33 insertions(+), 1 deletion(-)
> 
> We can't really support PBHA, as we don't have a clue what the bits end
> up doing and, even if we did, it would be an SoC-specific property that
> would need to be described somehow by firmware.
> 
> Will

Hi Will,

Thanks for the review. I will drop the io-pgtable-arm PBHA patch in v5.
Instead, I will disable system-level cache allocation for CIX Sky1 inside
the panthor driver(by configuring the GPU SYSC_ALLOC registers to NEVER_ALLOC
for cix,sky1-mali), and drop the iommu recipients from v5.

Best regards,
Cunyuan
