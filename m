Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588387;
	b=Q8P0/Bxa/wOCu2pCKooWQBFtOLSHu0xqlESl5yeKxbU8upNovRwhQ7/yV7H/DjtCi/NU
	 +i2EOVhOjnrwwmJc2A5KQ6IXitVOuxKgfMdJYvlmM09cOCnu/NTb4Fn7vzFmljym1fyvu
	 GXYCsF1vRsatpF+JwDcNEqWzlJaPUDaXibEBZsH6yokGmOGy95YNS84ygDjaAgiI//szo
	 cxDU7VNQBr4sL9bwnBpzYB4hNDyZRTwE/bs/e802zQ2o7ETHCM3tQOScBVWp99nA+S53r
	 24rY6ZjDeblWxv45L8XktaC/WVxwpN6jg9BZijNykfjMRg9LctGTPREMyxP7wDBnFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=yCLWyrmGYIHHPCof6WV8kaNAn3ZCLldnM5kpNAYZgGY=;
	b=yUjz8wjspTkX+Qh4/i0kkjNF1vqm8XJC2nmsUHAkpU/JBmH8TLJXpkxCammIYgQxpo74
	 5PQshQYeCHkTPOSDv6RAolnCpqH18ZMq+h7UQeXGVqNdRahiianeDqSPlmbepbO0SxnZg
	 XXlYGB/nHmlxqu3k1c6C2wNyI5+f3Q0mER2GV4qoH8QOV2TS66K1UbjXklaKU+dHB13WE
	 HYOi/ZxO0z1b27n7ggavGsYiNAElooK8qYApLSx6cqDkgWEvQGiiQJGAyzkLWpIvkPuWh
	 JKozK+Ags1e5+JUtcj/x0gzG6goHvpkfxsnLyc4HSCRfJHxY4LTF20VgU8yv0jJYwxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bcv6mR3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41E1606A331;
	Fri, 18 Dec 2026 10:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bcv6mR3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683561F00AEF;
	Fri, 18 Dec 2026 10:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588387;
	bh=yCLWyrmGYIHHPCof6WV8kaNAn3ZCLldnM5kpNAYZgGY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Bcv6mR3gSLhs896KS23BPZZWBX+65AO01EFQaD1Ko2u7ffJgQxEfUw0MIMiQwpM30
	 geU5SPRCMcBp9LY4FvyqBGrnh8pkdOt4bvHlD0qQB+muQLHbQjPAArXQ1fnW657uTK
	 KNA3WpIDdYbk4MqX9wdwhKK1MU5ULZUZ/IWfpOAo2IIyjUz1qUKnMW4BSN6GvYXrHF
	 u11Q2nLRDJ80IhR4rb23pjPiMsGfRaAg06XJaka6G6oeWSxy1cM5eeEinqxpxHCPY3
	 Z2g8pNDqB6hYgvTkz62YAYgmSMNMUvcdrZT/UMUD0E0MwpiJzaO5UPnsKXHPf992cq
	 hnnaJC8mJ0/sw==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Kyle Stanfield <kylesonfon@gmail.com>, FUJITA Tomonori
 <fujita.tomonori@gmail.com>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Miguel
 Ojeda <ojeda@kernel.org>, netdev@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Trevor Gross <tmgross@umich.edu>, Willem
 de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Boqun
 Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6r?=
 =?utf-8?Q?n?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, Daniel
 Almeida <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?utf-8?Q?=C3=96zkan?=
 <work@onurozkan.dev>, linux-kernel@vger.kernel.org, Kyle Stanfield
 <kylesonfon@gmail.com>
Subject: Re: [PATCH net-next v2] rust: net: phy: mark trivial C wrappers as
 inline
In-Reply-To: <20261218003816.72696-1-kylesonfon@gmail.com>
References: <4H4FXIcd8ntAIPBQxWfMIFJ8N5S0kaeVg77RUTVwr3t0hCNZbfHY4JagiY1lWEdpaOKyw3eCBSANs6mxczvNEQ==@protonmail.internalid>
 <20261218003816.72696-1-kylesonfon@gmail.com>
Date: Fri, 18 Dec 2026 11:06:13 +0100
Message-ID: <87cxqyoqcq.fsf@kernel.org>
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

"Kyle Stanfield" <kylesonfon@gmail.com> writes:

> When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=y, the following
> trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
> vmlinux:
>
>   T <kernel::net::phy::Device>::read_paged
>   T <kernel::net::phy::Device>::resolve_aneg_linkmode
>   T <kernel::net::phy::Device>::genphy_soft_reset
>   T <kernel::net::phy::Device>::init_hw
>   T <kernel::net::phy::Device>::start_aneg
>   T <kernel::net::phy::Device>::genphy_resume
>   T <kernel::net::phy::Device>::genphy_suspend
>   T <kernel::net::phy::Device>::genphy_update_link
>   T <kernel::net::phy::Device>::genphy_read_lpa
>   T <kernel::net::phy::Device>::genphy_read_abilities
>   T <kernel::net::phy::Registration as core::ops::drop::Drop>::drop
>   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read
>   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::write
>   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read_status
>   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read
>   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::write
>   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read_status
>
> These methods are simple wrappers around C phylib / mdiobus functions.
> Mark them #[inline] so callers invoke the C function directly.
>
> In Rust, each crate is a separate compilation unit. When compiling
> a crate, rustc generates metadata (`.rmeta` files) describing
> the crate's public interface for downstream crates.
>
> Without `#[inline]`, non-generic functions are compiled into
> standalone symbols in vmlinux in case a downstream crate
> calls them without inlining. Marking them `#[inline]` places
> their function bodies in the crate metadata, so callers in
> other crates can inline them directly during compilation,
> without involving the linker or emitting wrapper symbols in
> vmlinux.
>
> For C readers, Rust's `#[inline]` here is analogous to
> defining a `static inline` wrapper in a header file instead
> of a `.c` file with a forward declaration.
>
> After this change, none of these symbols are emitted when running
> `nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.
>
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>


Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>


Best regards,
Andreas Hindborg



