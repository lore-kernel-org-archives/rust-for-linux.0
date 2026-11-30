Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048153;
	b=thggG0vpwG2fQv0Z98kDQ+AlLRdMIzQwhERwsVgDVMi/WBnGjxddPEaQfxMOUSNHHel5
	 iKHsILAYXH+cMs4y+9hc42zLQIlbkADBEdbWUCoCiMMHz33CJmzU3FIqCKqq0dcH4oMC6
	 ZvZNz7C9XdkHBxdn4M4n2L5c2BiYpprz0h9lndQ5+SfO9u1FykjXnREXl/5SM8XkcWNu8
	 tCNvslsvLA4d21ic8MiMVYUc/pwLlGAChYPuDQkEOqSDwVl7BukCgWqAD/JOj2ZVXFH0y
	 a7ntuTEWeTVmsEu6mME0R0FLqKlEJ04Ydd/EtoWIi/K+Rv/7ivAoTNWPA5ElpoNPvZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PLl39tTVrDhqCuqMDLNKnTy4tBWMpO0WFmtdSNxv6Es=;
	b=IzvxEVmSecVBS/myZ85PFxCWjqQmgqef/FUXti9AlRg2dcdLfUGan8KKYtvejgWMtC4A
	 Yvp0HwlH1hhXIbXR2D6R3cKz+pJynQxzvKV5XG1IrdBg3iUzhHp+e9gGL6/PTcRZMAeg3
	 5FbC+Oe5nNhz9E+FSXxAAgCRU83Ii/EeOci8GFIXT7fdV7YAiDUOpTiI37hb7bSYMN0H9
	 jErYxFrSFaAL4bodWHak14FnpT0DdF42KfVG5l3YpvOSLNztBmKNvkHq+vxd9OXqqyVsf
	 tT2Ng4nSKEPHWvY6quY/yPZKL1NFDWtmmvsR/L6K3YZpUPmiwWeqK7inekhkXucEMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EDlSTScz;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E07606A32E
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 14:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E07606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EDlSTScz
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso454601f8f.1
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 06:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796048152; x=1796652952; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PLl39tTVrDhqCuqMDLNKnTy4tBWMpO0WFmtdSNxv6Es=;
        b=EDlSTScz2avMO759kHc9c1iIvqsGCKu82SsjJ+EUWHvSLG3en+J/zi7MnDGgUjckrp
         8oh0yXHQEg4xdF6IMcv9XW5DHGZfVnvtKRnprJtnJuH6C1hDN4ObsHtowQfUhT5q3jbV
         H1JgN+jfnx1qzbcJJsqhB7xnOtgpukt404uQzkea6yy0nlJgapiISl8mWaVbKcCQJYcj
         DZtbzku6QkcqsqNulYSphkpbbbsHYdDaMuMB2QoKOGPZnpa2Dyh0GIBtRcBvSjilOu27
         m/5GXj2Bq2mt4xZercXp/bfVYATq20gctugafS6gw7ZsxPbsbdRctkHks8i3XNXiM3a0
         02NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048152; x=1796652952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PLl39tTVrDhqCuqMDLNKnTy4tBWMpO0WFmtdSNxv6Es=;
        b=VCwRuhpY2+EhQW/PBeCuQFOHxW2nfl1/3ZQh8lrTfsQmp5w6tnX0krH5y8XUQ6Fbr2
         cSv0Vlv18j/CMRpBUiQU/qFodIODSHPrtEW9ys6Ntl2+D5USxD5Ypnv+/qDv4SdcIeM+
         y0U0pgko4g+W+4PVstsMNkFSBK44L6JCoU2JPQXqA8S2SDaOrWVN1CFRuktyQsbOYmAy
         sU4WjeUkpFSbGXI3Re14zL/PrDWSIoCkOlU36ujre4SVArZBpJR0k5hwPo58f444SLWy
         TjyRbzWIg1w4Oy8KNuWxPuFj34LCS5YJZR4TgfHWV8EpPCLJKU7OO2yNrgvrMOXCDi50
         rZOA==
X-Forwarded-Encrypted: i=1; AL+hErHm4Yn0vNXKjMcVoYNlN690h08ml2MzTsk2U4XSmRH/7RgB0GgwlYWE6C+fpM7nEwvRbzOMNSpxkgG9dYAyqg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8fcE0DUYXBuDwuqvySSm4oMYhtA7HGpjPUmLoN87JZ6hBrBuGq
	TMJWTXKaBjVrPkIzH64qURy0KwrwbzhbjfziC0kys0dhcmOSLycE+XfUWmLTSjpIE/rTtIoVLpH
	vseO82XBwRkWNZyJ60w==
X-Received: from wrbdq7.prod.google.com ([2002:a05:6000:cc7:b0:4b8:b996:1728])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5f42:0:b0:4a3:8b21:51c1 with SMTP id ffacd0b85a97d-4abb9de7e00mr72214761f8f.53.1796048144628;
 Mon, 30 Nov 2026 06:15:44 -0800 (PST)
Date: Mon, 30 Nov 2026 14:15:43 +0000
In-Reply-To: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130141543.3699023-1-aliceryhl@google.com>
Subject: Re: [PATCH v3] rust: mm: warn once on invalid VMA range
From: Alice Ryhl <aliceryhl@google.com>
To: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	"=?UTF-8?q?Nicol=C3=A1s=20Antinori?=" <nico.antinori.7@gmail.com>, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 04:52:57PM +0200, Ivan Tverdokhleb wrote:
> Use `debug_assert!()` and `pr_warn_once!()` in
> `Vma::zap_vma_range()` to report invalid ranges.
>
> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

(Minor nit: the struct is `VmaRef`, not `Vma`.)

> --- a/rust/kernel/mm/virt.rs
> +++ b/rust/kernel/mm/virt.rs
> @@ -115,8 +115,10 @@ pub fn end(&self) -> usize {
>      #[inline]
>      pub fn zap_vma_range(&self, address: usize, size: usize) {
>          let (end, did_overflow) = address.overflowing_add(size);
> +        debug_assert!(!did_overflow && address >= self.start() && self.end() >= end);
>          if did_overflow || address < self.start() || self.end() < end {
> -            // TODO: call WARN_ONCE once Rust version of it is added
> +            #[cfg(CONFIG_DEBUG_VM)]
> +            crate::pr_warn_once!("Attempt to zap invalid VMA range\n");
>              return;
>          }

I agree with Gary's reply on v1 [1] that we actually want `warn_on_once!()`
here rather than `debug_assert!()` + `pr_warn_once!()`.

The TODO in `zap_vma_range()` specifically exists because we want a real
`WARN_ON_ONCE` here. Fujita mentioned on v1 that he already has a
`warn_on_once!()` patch that works across all architectures (including UML,
ARM, and LoongArch), so I'd prefer to wait for `warn_on_once!()` and use
that directly instead of this change.

[1] https://lore.kernel.org/r/DN59EXEWINPV.3UUBOIK6EROAC@garyguo.net

Alice
