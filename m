Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436070;
	b=VhX3ua1zWMLWOtnpfB3uIqcXLFLEBciPmGblWLtREKuNcxGZhO41LEoLPBnfemDFCT9d
	 vLHQAUJYn2TBvoo9Hnxn3oSke8o3K6dM/ZNXMZ3iib7suiOGoJep05ReslPoQTImZFdzb
	 FNnEmlHkeLEjnEKPRA3XIm0cAd5CEOJgFEroHVQN6HZRo4ekpQEZzdMVQIIGlAeEBwlM1
	 /qQzBOmtx5ayLLkWpVwZYMEA0jY8Smw3e/YQ4R8gtQv6Bql5C65C8zokIx2QceDb6HuBF
	 SiMxQ5e9+iPhhh2B60OmQLU5WP4xNDMLjCiLfH+JY+gj7EzvVp+JrEi7e/ddiXMfIew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436070;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-ID:
	 X-MBO-RS-META;
	bh=IkWJ1p+nSKHuyRaERQlNXyScUV+54CyDBW1h6ijmsz0=;
	b=tktkvU3SY6cVX5xoNX1EvOuh1kHIs7eLSXBSuwxc9YJrwY1QM2UfuL/dogi7z+AQfja+
	 y0+ab9UG8o16IPvWnnql+fIB6qHEtZAYriz3VF2WWO5a140EbzTrwGaWp9S5/ucxhxV8w
	 8m9DIA+GFPRvpLvtTsN0lyFLH0wtuEQvLQ6K9vSNbX23xK654rSSFNzGfa0EwVrBmW+ar
	 rSlb1hTVhbjuDU3C1jPrJLeksjJ/DAIsoID4tE20z55jOHKiUHWK+ZccrufS87uZBrmYI
	 LImFOipIW751FrFzo3yHSUyzsPyy4iCZTGGfEX4d8v8rLmgx3xb+hss1omzB3GLec3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=GA5jcXse;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D4C606A682;
	Wed, 16 Dec 2026 15:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D4C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=GA5jcXse
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jqJG82QDtz8vr5;
	Wed, 16 Dec 2026 16:47:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797436064; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IkWJ1p+nSKHuyRaERQlNXyScUV+54CyDBW1h6ijmsz0=;
	b=GA5jcXseck200RsHGzSVkBv/QaMDtFkbrhDyhHe7vcGNLIau0gJYSA6QfKcubeFRBiCGCL
	TYrQdVPKhCdZlWWUaqdJXIho81LfE4aJAgRyhS7tgK8uzjXrWdgIGfv8RXVWZzgSydvfY2
	gEMwJg8dtyN1KmTCD01q91QtbnMPPQvXuXouRIefGeKPbus2GhPCU6BvEJbcsi2ORf2ezc
	Df6zlS9AnTVNG3vtM15yRlp4eu+N7FRCH2aILtNAPIoXuDbRjAIPKCPYCexHjLtn7IQsNP
	si3dB90DkYInuppYPm/q+eo5DOQo+swVA8nnO+LkD485tZ73wVR8BDVfQrHp8A==
Message-ID: <81ba8763e7b10996394e0258eea14b8655a0c41a.camel@mailbox.org>
Subject: Re: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers
 as inline
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Kerem KIRMACI <kerem300yt@gmail.com>, Sumit Semwal <sumits@kernel.org>, 
 Christian =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Philipp
 Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Alice Ryhl
 <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Andreas Hindborg	 <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Daniel Almeida	
 <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, Onur =?ISO-8859-1?Q?=D6zkan?=
 <work@onurozkan.dev>, 	linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 	linaro-mm-sig@lists.linaro.org,
 rust-for-linux@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 16:47:41 +0100
In-Reply-To: <20261215150558.1359-1-kerem300yt@gmail.com>
References: <20261215150558.1359-1-kerem300yt@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-ID: 75af41cba218d99d547
X-MBO-RS-META: fc1dbc7jro4ep5x4zsoqka33koeay4pd

On Tue, 2026-12-15 at 18:05 +0300, Kerem KIRMACI wrote:
> When building the kernel with CONFIG_RUST=3Dy using the kernel.org
> llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
> trivial dma_fence wrapper symbols are emitted in rust/kernel.o:
>=20
> =C2=A0 - Fence::lock
> =C2=A0 - Fence::as_raw
> =C2=A0 - <FenceGuard as Drop>::drop
> =C2=A0 - <Fence as AlwaysRefCounted>::inc_ref
> =C2=A0 - <Fence as AlwaysRefCounted>::dec_ref
>=20
> These methods are thin wrappers around C dma_fence functions
> (dma_fence_get, dma_fence_put, dma_fence_lock_irqsave,
> dma_fence_unlock_irqrestore) or trivial field accessors, while callers
> such as Fence::is_signaled() and Fence::seqno() are already marked
> as `#[inline]`.
>=20
> Mark them and FenceGuard::deref() as `#[inline]` so callers invoke the
> underlying C functions directly without going through Rust wrapper
> trampolines.
>=20
> After applying this patch, running
> `nm --defined-only --demangle=3Drust rust/kernel.o | grep dma_fence`
> produces no output.
>=20
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

Acked-by: Philipp Stanner <phasta@kernel.org>
