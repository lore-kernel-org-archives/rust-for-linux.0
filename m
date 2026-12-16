Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415211;
	b=P1gt0P2SQU61botGskAaZTAoq0L/dznVaX9XHdzf/4uXEJ1dTNKNlY1yPt7PQ6r4uBW4
	 gAHSjnSEQOBdiScSPU2zQAsuVwNsOOqtWrIf11OGOKEzJgmf3IfKbdBXQ6rk4Qdde56L7
	 iOsDltLsp0b2A0CYv5EktGWVGwIsn8vwuTYSc0q971Sfo/ugmOc0Jp2RYhuKKYGp/EyKV
	 VXMNWsRqbw1oZGZbUOh42qmV8FGJwgqpcpoLBD23DzhWsXonmXTlCe4OTG/SNw3xGYi1q
	 mE9Ls9I4B5WJ4E6mDzHUaEQLuJpumfV3Oah6vq2UWW4po77OHZNapTmGbA73QfUZngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
	b=n8nCjxwfDyG88gf26Dz8cOqVWw4mTP5C7FjjwysVtFh6pjMx8n9ZbW3liyFiKkv7JyxM
	 lyJ3GfA0fgtk51yp2Z0f9cxRE0uMDhwGXgoU2X+6zkubu+15G3CFqjOsBRKRuq6G/u/s+
	 pm+6gmVRjKo6uKK6C9iofups7Fg0FMTe8rgXOeWs7MDsfTlrgt9P313EpeGHE0OSYlQgu
	 G128XrWdWOBhwkui58mI+W/aPFyOR0DN4a5NJNzBqykf5lJZ09nHF8gOAeX6jpVzHnwo8
	 NLdvG7A4Y1KVf3URb52grHSZUVwkzyC4MtZKeUJYYr05FMMNxWmgILPynYAQ6vxk4hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgSGPfcX;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9153606A32D
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9153606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgSGPfcX
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd84319f38so12737935e9.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797415209; x=1798020009; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
        b=PgSGPfcXhPZiy34in86BalXwMBaEkt/Y11x4JbKZKJiP/gQmenjNzXthSEFCBswY2y
         AVMnL3mh1zEHoXPFRRSu8pbKQ0B5+ETYQxNV4gp0PJUmQsXE/reMs8NIQ6+N8c1VCMw/
         jKyKzZoUSTLHwCq7sOCJ3Dhk9awDRiW4E7cPZJKFZ7SecRrRyIH7NDHuJ2f6TLUvNhc9
         dyu0MZHJsUkXXoOHubh6hMc61oNMT7Pat63XkdIiMnY0hyPu49nKwVnjWP25faKklqRB
         1ospsL/5VCHDHZ6DexNlQaG0QxGOxcwLSfW+RflVojdBBcmCtTL7eV9m9mSKiKs/rHIz
         sPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415209; x=1798020009;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
        b=Vd5btNlrbuToEv6j4jQZdVtQR82+bMW9/08lBGpca+hrODCFXGPmFdKY+3nbz7sB4o
         45FZpvnD7mbLN92TtT7/Wm+reIM1usEjNTQj8S6bdEbTq1z2ke6zi1dNpKmktdZkMYGk
         Hqwg7WUyFjgeWRNSk5TOOc+RkDsA+SfIGW21UjuqaUS49UERphqlGgPatD2iODoduPWR
         AVfdDen/UxBoYK//P+RW/PxdaknknaIDttvkaG+pDeN29VY4IeDIIH7Ra1v/BRlXT79/
         8ABtEaNY8C2VPtfKmKlzXvv/pGm26jIdlz6QdnjqiKGjY2Sf0yHmImMZGZIt2wREukJQ
         DibQ==
X-Forwarded-Encrypted: i=1; AL+hErHzZ3YRoVq03yC3O0Jwf8cnekzXYIz8P+m3jfq7Eis0PLxQMEIEs7p3tzKA6aVW7zKkVnWIs2hi2Ty7HVDkSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG70VyL1HDsbTwlpwzKFNX/9Ej/51EF4n7yMP7jTINhaQOD5bv4
	tmt70WqSVVfLPCv/61xSbi24E+viTfHM/KQNMjE8hvqxVHT+1nOjAI+7IXFqEJPnezQDVSIGpDx
	xOeBmVmUSN7FWbHy7aw==
X-Received: from wrry1.prod.google.com ([2002:adf:fa41:0:b0:4dd:ba26:dac9])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8519:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bd92e49c77mr35943505e9.32.1797415202236;
 Wed, 16 Dec 2026 02:00:02 -0800 (PST)
Date: Wed, 16 Dec 2026 10:00:01 +0000
In-Reply-To: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216100001.652348-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers as inline
From: Alice Ryhl <aliceryhl@google.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Sumit Semwal <sumits@kernel.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 06:05:58PM +0300, Kerem KIRMACI wrote:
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

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
