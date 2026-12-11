Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993429;
	b=EzwF3s8kur38V/S6YNyGhhkAW1cOH4mJ8m1XFf7chw2aLFfMrR9rzT89CMqrrGTZfzip
	 xxnHtzWKJWkM5zIK4n4eG54qdoFHQy2/3i9zUlwZyNlWd/pT7Gvj9x8YjL0FMkQPkorm9
	 GpX+dUlevOhfPol0SGJbPV38lg5VU+kXn4ekmYurp2WoUlZ5/SWM51vgabC8vSlcSHMwK
	 BiHLfMcpl2VCaifKAloKd2m3McFZGpJMAghxl6CxPXr5SAgL8fWKyHeIf9nLN8F8qU+0X
	 csEhl9HLgptBliYaKmgofrG9SHwl24sH8IsFADpVPnp6Cp6DyflF2Xc4sJctAR9T17Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=;
	b=IhlcRQM6CsWX83+EtvsbQaDm9WKu84zx1Uz6nz6KjP6pDv9TvlL4n2sd5VX9PPQGcKYI
	 BEafS+rkxuJTbbXpmCdmYBuinm+RzgR4p/egHQHLIk4aJPZ3IS7HrYb0Md18T6j+RIcUv
	 OC8cOuxIkUYXfknbTicIDximXlAEt+Nt/2IPp8MME09zHXcB1Q1kbWGEkfo5qwXqDtv/V
	 8M87S94UpCBiWsAMsqGExBCAGKW6ZmUv458ts+ct1z3KS9u8kqY4nyzFovB0W9RMVAaOW
	 IGNnR6GoAUdBsnM1LR6xxSCLubNOHh/P+sFxnf/sh8Xdn5yjnmuWAeOcmIgnsNbFOow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AVWh0mqd;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA46606A31D
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AVWh0mqd
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so637925f8f.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 04:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796993427; x=1797598227; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=;
        b=AVWh0mqdrwsBw9usr2q5B8bJh18XeZkQo/XTAcCb4Axa2iFGRrI06afXG6VRl4nlra
         IxDDcvQv9tiUBHDwzFzJKULCtXyAQWb0Ol8tMWcCdH2YNdoRXzwueY1GY70O2DJkmoM0
         1+bwP5dlRdv4KrX/yehEh+8XQiHK2QaAef7HwaKUOKnJbxn4CxvJnZuSXm4Pe6JKvscw
         /uFz9cU8eZCtCPhvTz1HG+N+8cM+gnt49Sj1CeIQldnC3KTrDtwyPYTOKOQNA6JtVaHD
         3hVigbVwfEmYHws0XZUtn0ZjFKXZQaFrmBQiR/xvWPCL2UHXK5yKbBqoZmH1C14m4B3C
         Vs3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993427; x=1797598227;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=;
        b=mtKy/KHAKJYX407B1lm1DugSKaScvKx/uwFZ1RWuHllJR3dSi4LPMcIoV7CAO1So8B
         8dsxXDZDawh0f3HYUb/7bQLyk6wfM1ng26rDP7qZcJjLmUEFk94uVxwcNSIDpHEKGVNH
         7jwwr0EcVHeKO/tcLxuptx3dvrsGG3ZmUk1LZ+BEYAXH7c3T4UolQJZTXUNKE+XekelQ
         rEDYzXXKPphFmdizGJWbzHvLqZsf0MjHRGfTS92ZGINeesOKtC3jlTaLNFg6pBiXlg68
         s0lx0kU7+YwSHWZ3fRAtcZ6PXJNqhR6Ts71nCYV0l7Mekm7kFSEMvQwgABKg+1HTxrJp
         rRIQ==
X-Forwarded-Encrypted: i=1; AL+hErGDdUF+3QccD1scYrU0348kPzVoatEH2aUrtT246wQLY+GgKgRgPTXM+/q/XeX3k7if35qNBmmDalY26oFaHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/SkOVuq2C9VZGNK2Saanyloyl/noVyGAH8Q5jXXRAH9aa3aF6
	WxvLnfGOUZTbHRLJeKkhDwUAZpUq2Y2v2IhsD4eVmCqNZrJbsu/ruOUJOP28nywgmRjycjLzs/u
	ueZu0VWWjVQAsZ+/ZUA==
X-Received: from wrbdn1.prod.google.com ([2002:a05:6000:c01:b0:4e4:46f8:6b70])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e012:0:20b0:4cb:c4a9:d4ba with SMTP id ffacd0b85a97d-4e339d664damr3248513f8f.2.1796993427433;
 Fri, 11 Dec 2026 04:50:27 -0800 (PST)
Date: Fri, 11 Dec 2026 12:50:26 +0000
In-Reply-To: <20261211120006.199386-1-tomo@flapping.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211120006.199386-1-tomo@flapping.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211125026.517049-1-aliceryhl@google.com>
Subject: Re: [PATCH v2] rust: core_builtins: Implement __aeabi_uldivmod() for arm
From: Alice Ryhl <aliceryhl@google.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: Alice Ryhl <aliceryhl@google.com>, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, ardb@kernel.org, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chrisi.schrefl@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, guptarud@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux@armlinux.org.uk, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, nathan@kernel.org, nsc@kernel.org, 
	julianbraha@gmail.com, linux-kbuild@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 09:00:06PM +0900, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
> example to format integers. The kernel does not provide it, so the
> calls from core are redirected to __rust__aeabi_uldivmod(), a stub
> that panics. As a result, printing a u64 value of 1000 or more, such
> as pr_info!("{}", 1000u64), crashes the kernel:
>
>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>   ------------[ cut here ]------------
>   kernel BUG at rust/helpers/bug.c:7!
>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails
> to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is a naked function written in
> assembly.
>
> Naked functions were stabilized in Rust 1.88, and the attribute changed
> from #[naked] to #[unsafe(naked)] at that time. The minimum Rust
> version is 1.85, so add CONFIG_RUSTC_HAS_UNSAFE_NAKED to select the
> attribute.
>
> Add two KUnit tests on ARM. One formats a u64 value. The other calls
> __rust__aeabi_uldivmod() directly and checks the quotient, the
> remainder and that r4 is restored. The assembly has no branches, so two
> cases are enough. In the two cases, the high and the low halves of each
> register pair are all non-zero at least once.
>
> Any 32-bit architecture has the same problem. Besides ARM, the only
> 32-bit architecture that supports Rust is PPC32, where core calls
> __udivdi3(). It is not fixed here.
>
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Looks good to me! I checked the AAPCS register/stack handling, unwind
tables (.ARM.exidx), Thumb-2 interworking, and kCFI/mitigation
considerations (this is only called directly, so no kCFI preamble is
needed even if Rust+CFI is enabled on ARM32 in the future).

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
