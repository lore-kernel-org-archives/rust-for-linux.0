Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447428;
	b=Zb7/l1ahxZbY1kV/GhtgjIhMPKUS8+8N1veVLvQ+bN5UiEH5rHLSD6uOrvBBWSopyl0L
	 gMaDrt15V01kSfTCnB2Axz/Htj4N+aQr2MA6rPQbDIXM6DBivhrO75muzHrBuq8+j6A+X
	 85ANh65+fZEORTNe5HQwFhP+HruWugfqWTIsshZhScEjPwO2Pz+juYJ9ieRbybBH4mWVm
	 wJnOQQoYcBHjDg72nPosrNDG8P2xGKs/zhWiJ1OZHIJm8U7Xg3Ve7/4F9sbxf40S53Pf5
	 MWKtn2Ku1YtmyW7rfiYFjE4EAquy6SLBl4hNExiLTMGzenNd+u+S1anksep4vdDBd4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=+RXOWNcoE9fCR1w668gnMmT8fovdZVnFounA2bDx0+g=;
	b=G2Vc2CgBf0sLS25jpQv3Y0lGnoJ/BnYGvV1SVuV7lNTzR7dZ9dOf/dpdN+gbu9CN89f3
	 5mD/UmohLyNtASpkY/Wo45afmyqUfpfWV3bXd0itFFsa59MyMvmoIortAjWuMZklzH+Us
	 Tunf1Yeock3ytUG8+PT66ha+Qz0jOytx/1VouTTBa+TRp09nZKvvJekwztgstqfeUU7Hk
	 9w1IeTuJWiKP/DVR9RRfPlhR0vyifZjH+B5G6cjEyEPpDPvNSlAUAfE+Y5j0UxOYBQr8w
	 xv7H9Zm2WP54H2x4XXKJ/X/o4KM8ztgWh0FFPx+5/UMVnOYvsijP7SiWP6JtbpdzUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMllpye3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7FC606A320;
	Wed, 16 Dec 2026 18:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMllpye3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7598B1F00936;
	Wed, 16 Dec 2026 18:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447427;
	bh=+RXOWNcoE9fCR1w668gnMmT8fovdZVnFounA2bDx0+g=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=lMllpye3hQpimxM05ZheWIZpQMEG3MjfRFheUmt3NhdCIb9Gkem2L7h+jzCiadimt
	 5hUfSj6Mk0luB1M7dGE7l6vruSd7CntQGo61n3D/wALJJ1RZ/COMaGn/QGS3YY5F36
	 ORCO5Hq2qStP5KW130tGD7IMHVaWihAtWGSdBaPvQLo1HVOWswFf3XqRexsy/V9NMn
	 EylQqdnSr2zS2fLroGgVJBO7gWIiOgyTG56jj1SdPKGpjkC9WyfBt7JHvh5i2whnzW
	 /HNPiCOHpY680g6vDAinjyzxyOi6LXBWeJhWXE9W47IIn602aZ47gu6hbGSlbyI1W5
	 5KBt7m8b2E/xw==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Kerem KIRMACI <kerem300yt@gmail.com>, Sumit Semwal <sumits@kernel.org>,
 Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>, Philipp
 Stanner
 <phasta@kernel.org>, Danilo
 Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Miguel
 Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn?= Roy
 Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Trevor
 Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers
 as inline
In-Reply-To: <20261215150558.1359-1-kerem300yt@gmail.com>
References: <6rerm1tU7fF4g2Y_vIcWOb0ois5p3-uE20EYAcM0kVA5Unum3ACB_31VaoqxFsof_b3Jc-vMu85_cn033v0OGw==@protonmail.internalid>
 <20261215150558.1359-1-kerem300yt@gmail.com>
Date: Wed, 16 Dec 2026 19:34:11 +0100
Message-ID: <87mrq5nkgs.fsf@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Kerem KIRMACI" <kerem300yt@gmail.com> writes:

> When building the kernel with CONFIG_RUST=y using the kernel.org
> llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
> trivial dma_fence wrapper symbols are emitted in rust/kernel.o:
>
>   - Fence::lock
>   - Fence::as_raw
>   - <FenceGuard as Drop>::drop
>   - <Fence as AlwaysRefCounted>::inc_ref
>   - <Fence as AlwaysRefCounted>::dec_ref
>
> These methods are thin wrappers around C dma_fence functions
> (dma_fence_get, dma_fence_put, dma_fence_lock_irqsave,
> dma_fence_unlock_irqrestore) or trivial field accessors, while callers
> such as Fence::is_signaled() and Fence::seqno() are already marked
> as `#[inline]`.
>
> Mark them and FenceGuard::deref() as `#[inline]` so callers invoke the
> underlying C functions directly without going through Rust wrapper
> trampolines.
>
> After applying this patch, running
> `nm --defined-only --demangle=rust rust/kernel.o | grep dma_fence`
> produces no output.
>
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>

Best regards,
Andreas Hindborg



