Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798657618;
	b=s7LFwHiYYhw94U+B/unJBkfTMdrWoFZwOgqDLHF8EzR4u0eFVcAMlhHpGZfwI7DJBJJT
	 4xqJO4g29It+RG4HXp15FDcsTLLB6NErFkyhMt76At1TDrOyw0Zch3Y2g/jSm6kDSzCN+
	 4wfW+mtC+/Vcmxv/VCWT4UlUsiAcHYZfHGYk5Fgh20Djv6lb7BxD0Of8/zQIJ+cjZsuVq
	 LsYg0aA96PPuOEF55vfm4YlNI8Ao0nhts72x1IlpE2/DHKm1nXgOzx9yOwSB30pE52P89
	 B7b9HzGKLP5LuESdEjVJAmXy7OxjuXZ5DBcouVX6WLECgb1js9bt+m8/sTThfHGL3ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657618;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp;
	bh=P7OIG30wyjekkEUKZAdz4iLfbQjp9rg5e87Cm9fD6WA=;
	b=NZ35g6hOYuThZcoPDhed3iecCUIHpYMJ0SJ0BsCE6Ps6LSTg8rP92xO9hZlQyc+ido2g
	 3bbQ77rluYZ2O5wjZTDFmVe6IjNQnlEQoayi6UB7dbjU8i4VuFeT1qlcJboJTjjPSNBBD
	 KqRpEYfhAxhklWbbwsjXXnOMHF8fmFY/j2RtpbBm0u9YCgvVaUnlILvi5OmaMwjBqmBwQ
	 QcRM9f6xEXRE+p1yAmIc9Nw1DfL2wdD9mhiQUqPZtuLDsf3O53BKxf9crwMoFlZMYrPho
	 uzqa2GovipQcoB6RueXSjzNBjjzyNfFHEcC8NH9MpO9Hj1hYPmoqFnQUzLkhdvO6v+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=N2Ifs+An;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.10
Received: from sender5-op-o10.zoho.com (sender5-op-o10.zoho.com [165.173.182.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53702606A31F
	for <rust-for-linux@vger.kernel.org>; Wed, 30 Dec 2026 19:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53702606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=N2Ifs+An
ARC-Seal: i=1; a=rsa-sha256; t=1798657585; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=iMdkIpBF7CjMiDfgtqEf2N9C6bJqBoU3fr1aZcsORvEasnVufnvnK5/yypKcUJbbRTwVDA+pOxKrXmYKt4oVOyBklP3+By56/R6J9seHPtP+EvWayvbYAhX+xTdqPid3Wm3Xws/BQLplI1DIt7KRuVJ+3WdO83d9eo3vr4rO4MY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798657585; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=P7OIG30wyjekkEUKZAdz4iLfbQjp9rg5e87Cm9fD6WA=; 
	b=GZbmSQ1ti8umx2pGKyKioxv0LKD9qZqsypKjYDloKwgaBpeau7M5s44nNb4AwKcMj+/dZSSRx9AoNTEwQFqhoFe93SUAv4pkCw/S/mwxbBQ49x+l9nevlL94fiH68mz8nn6qWlF6dxz6nfTgAoQtdDQv9n5jhtb2TflOkWzZERw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=N2Ifs+AnXgxpnpizlv65xXDogsh0zI1mHV5epBpgAAQXASFDpsRUuzBACbXBCJ361wMLGLE+nDeEqIGQYSpKojqb5JaTvZ6hvvA2rtk5a0J1r/hp5neBiCSumSKyZx2hCZQiu2G2R6GvFT54jlbp4aD7f/uzch2Xm8rUCl8Anbg=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=P7OIG30wyjekkEUKZAdz4iLfbQjp9rg5e87Cm9fD6WA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798657582484256.46147568653726;
	Wed, 30 Dec 2026 11:06:22 -0800 (PST)
Date: Wed, 30 Dec 2026 12:06:11 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: airlied@gmail.com, aliceryhl@google.com, dakr@kernel.org,
	ojeda@kernel.org, simona@ffwll.ch, a.hindborg@kernel.org,
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org,
	daniel.almeida@collabora.com, dri-devel@lists.freedesktop.org,
	gary@garyguo.net, lossin@kernel.org, lyude.paul@maintainer.cc,
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: Re: [PATCH] rust: drm: gem: shmem: fix function name in vmap SAFETY
 comment
Message-ID: <azVWI3ayhO1I7l3J@um790>
References: <20261230071646.460677-1-tomo@flapping.org>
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
In-Reply-To: <20261230071646.460677-1-tomo@flapping.org>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.631.81

On Wed, Dec 30, 2026 at 04:16:46PM +0900, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> 
> make_vmap() calls drm_gem_shmem_vmap_locked() with the DMA reservation
> lock held, but the SAFETY comment says drm_gem_shmem_vmap(). That is a
> different function, which takes the lock itself and must not be called
> with the lock held.
> 
> Use the correct function name in the comment.
> 
> Fixes: d055768429b3 ("rust: drm: gem: shmem: Add vmap functions")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/drm/gem/shmem.rs | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
> index 2a07990ef366..2524554107aa 100644
> --- a/rust/kernel/drm/gem/shmem.rs
> +++ b/rust/kernel/drm/gem/shmem.rs
> @@ -196,7 +196,7 @@ fn make_vmap<'a, R, const SIZE: usize>(&'a self) -> Result<VMap<T, R, SIZE>>
>          let mut map: MaybeUninit<bindings::iosys_map> = MaybeUninit::uninit();
>          let guard = DmaResvGuard::new(self);
>  
> -        // SAFETY: `drm_gem_shmem_vmap()` can be called with the DMA reservation lock held.
> +        // SAFETY: `drm_gem_shmem_vmap_locked()` can be called with the DMA reservation lock held.
>          to_result(unsafe {
>              bindings::drm_gem_shmem_vmap_locked(self.as_raw_shmem(), map.as_mut_ptr())
>          })?;
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.53.0
> 

Reviewed-by: Deborah Brouwer <deborah.brouwer@collabora.com>

