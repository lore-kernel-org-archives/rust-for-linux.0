Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798588742;
	b=awtQmjksm+1jH2x+4nsp2o7LdAlLMB3udMPVbn13RtRLLrLYwoMkGohFO15Q47ARQ4xI
	 8ox3aHFzREAY0AV4P8q0YJRxMOvk0uqKgfJYYqKC2qItjmAgN5ihGngsWDRGyNpx9xplm
	 nt0kbaGFMBZQZsa9pEvGtc2j0xEweHlN0Bj/ZGm22sW99ZdQN805IzNGVlDQOAv/NRImC
	 NFYsh2g/S02ddpfhD31MRL6hMGhBoDtWDDn7t7BbtpNHhncmVyXz9g276U0HdU8bbegcf
	 fuAwz4YZVFHN5eUEnMy+VoaDfQ/bwdnT2ZHH5bsukc3OBvsPxd1OjS0QQZIUerzul5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588742;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Zoho-Virus-Status:
	 X-Zoho-AV-Stamp;
	bh=n3DuWFBT/b09Z2R2ExKpF4LF+lH3668zQRzt1wG9DtA=;
	b=xHrD/SDzG8QbhfT2CfrIdS3haCy5nq9L5KRsyqFOAUW36i4cHOqWurMR99dtA867nQes
	 zpZ2CZqQ2N21soe2J9eF3woHrZHRZvlLAY+gLkfjnZCMCrzjekSo6Qwf9cPVSdAP/0rgQ
	 Ntd6vB5ZItgRzIC1FWYK6kzBDvXy0yiQ1irR1TLpF7vmUf1jnq8pS/fZNvvlGgOOGuDHB
	 +4ILI8v/ph1bbNCgFltIbTwj3Dr6LTQIb9plH4KPyC64sddE4XA8ZX8wZx1YnqtwNJyfk
	 92zv5p12xs/7HjyAWZx63CRMxN14oWLtSWZEn3HWyTTRvh28JOAS2zWIFrkf9plb2tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Y+1VabfY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3743F606A31F;
	Tue, 29 Dec 2026 23:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3743F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Y+1VabfY
ARC-Seal: i=1; a=rsa-sha256; t=1798588705; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Yt09HZj/McCgsc4irL/aHOGBtO4tCSFmYz6/jYyWKCkQMT4Zaj/VTxULm/OpcwgQFf4bMk4Cd6k6NMt1vWPFKFrO2YsReSWyW/cUyPjf1zA16EGhsiLe/aZmp7CzE0/9WMwgwnum1KY+OLuQT3gW2MotzXeu2GPg3fkJIZWph3s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798588705; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=n3DuWFBT/b09Z2R2ExKpF4LF+lH3668zQRzt1wG9DtA=; 
	b=fYoBOr0XGnDGylSe63AhKsPhEgDOHQ6PYwpaxIXyToCNACehPKAx4Q4Cr2zBWxH8MF5qQRagqODJxIkhSxVuXNiTkaInZegRoHSO9I89PJhl+aiNxG7auk7WsR88CdzlQ24e91shR3QFpHfQUkzMIPKutDd+ymMGfel2RIqTNT4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Y+1VabfYPA/+tMgc/eywpGHpIyWer5rz7LLU0BkhjjRr36682019LzcV2Z3oWtAPDGeUpYNfGVQYXCiAft6/VvGtxq8oRKpkMVY5ThvUrCw6wtKf1TmY5qlXD7hgFVv+RvR2cCrp3CRGM4MW0fgxxQq6eR7MU2855fVkDj4N1Kk=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=n3DuWFBT/b09Z2R2ExKpF4LF+lH3668zQRzt1wG9DtA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798588703342182.3978803125999;
	Tue, 29 Dec 2026 15:58:23 -0800 (PST)
Date: Tue, 29 Dec 2026 16:58:22 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>,
	Alvin Sun <alvin.sun@linux.dev>,
	Sami Tolvanen <samitolvanen@google.com>,
	Daniel Almeida <daniel.almeida@kernel.org>
Subject: Re: [PATCH v2 1/3] rust: drm: gem: add mmap() to DriverObject
Message-ID: <azRJHo9dTfQKCBdb@um790>
References: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
 <20261229-b4-mmap_callback-v2-1-cd95df2112e7@collabora.com>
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
In-Reply-To: <20261229-b4-mmap_callback-v2-1-cd95df2112e7@collabora.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.585.1

On Tue, Dec 29, 2026 at 02:39:27PM -0700, Deborah Brouwer wrote:
> Currently Rust DRM drivers have no GEM object mmap() hook.
> 
> Provide an associated function mmap() with a default implementation in the
> DriverObject trait to allow drivers to create an mmap() hook.
> 
> Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> ---
>  rust/kernel/drm/gem/mod.rs | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
> index 00e38e10e58d..9c799482c4bf 100644
> --- a/rust/kernel/drm/gem/mod.rs
> +++ b/rust/kernel/drm/gem/mod.rs
> @@ -114,6 +114,13 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) -> Result {
>  
>      /// Close a handle to an existing object, associated with a File.
>      fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
> +
> +    /// Called before a GEM object is mapped into userspace.
> +    ///
> +    /// If this returns an error, the `mmap` system call fails with that error.

By the way, I don’t think sashiko is correct that we should add the inline attribute here. 
Since the default implementation is generic over the Self that implements DriverObject,
there is already an opportunity to optimize the code without the #[inline] hint.
I checked the assembly for KunitObject’s mmap_callback and the default mmap() was totally
optimized away. I also checked the assembly to see how Tyr’s mmap_callback would look if
Tyr didn’t implement its own mmap() and I found the same result even though Tyr is not
inside the kernel crate. The compiler is already optimizing this default mmap() even across
crate boundaries, so the inline attribute would be redundant.

> +    fn mmap(_obj: &DriverAllocImpl<Self>) -> Result {
> +        Ok(())
> +    }
>  }
>  
>  /// Trait that represents a GEM object subtype
> 
> -- 
> 2.98.0
> 
