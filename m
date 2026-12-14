Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285902;
	b=dGUYm/sBR3urYFOraXUQGG/LXwNpSzJkAp0m6BG1+3Bwo6/47ox8qwORamfx+BuBDVLP
	 GEor5bVDS8P3R2/IA+l22VUV+KBirH4QOaeHDkSe6isCqkpOw0V1Z3O95TpkimSGCfUjX
	 P2+pJ5mMCuFs6UdeLNLx8HoWCDGLW0C6fg2R6nz9sJS5ZoKlP31VHEJR6o8L2D2oatQ1C
	 xM/jhzzAFLWteSlEARn/0XtYaLpZV76FIIvuHd+K8yPR03KR6mMnJ20ReVVzM4eDoxl2y
	 5NHaaB7DbpV25wGJ+DLbsUhLNumqLXb+jrKhG6Xx1AX0CMfXjBaSxjwFh30BB2p8kfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285902;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jxdIiw/Po5s4oV03skJCMMgeJ+n2RXQuyYNaOaW9bXs=;
	b=eDvcQnnsNGZYi+Q8nGgX+vY6lqBc4xO+ocKYChCBQfHvgAdychxOabPfF13XEZTdI4rs
	 Si0shbC4Q57dn7Ll6/ofShn/TYiZ+0/wl4IQ9GdyRRTIrRjPj9vS4nXIP1zhDwmHbwnSG
	 JF15XA7Y0daiYhFXYqSEHeH44tSFhPbbo3vGlQweAnheODkHsGYKRHNMN14+NUS13YKSg
	 SERpSXGIVEgASjIkBaIBSrsobEcTJwWWJCpAuHCUJxlWE0avwCAk0zG1VDsHWy+pFZ8HT
	 LqPsQ13plDqGBWhppMg03XWUVgUPy/uS3+U76T5suNK2pyo3PMXNBT+dsJNq0lnNrYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=3j8KUtAt;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C001606A31D;
	Mon, 14 Dec 2026 22:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C001606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=3j8KUtAt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=jxdIiw/Po5s4oV03skJCMMgeJ+n2RXQuyYNaOaW9bXs=; b=3j8KUtAtnlbDYjfqbai9LZTETm
	2Au58bTam952nIQWK7rqNGRxMkmoRfDM6ULL2lvRucClO46iekMz9jLGmkQIjo9GUG1hKWw5wgpoK
	U/luvnPJ/WTg7XaqinxqcdDwqiKxF0GGTj3qmLoxMO+2zsJBJQjyOx7exmFZYedJzPkk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdE9y-005AUR-Gc; Mon, 14 Dec 2026 23:04:42 +0100
Date: Mon, 14 Dec 2026 23:04:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Kyle Stanfield <kylesonfon@gmail.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>, netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org, Trevor Gross <tmgross@umich.edu>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] rust: net: phy: mark trivial C wrappers as
 inline
Message-ID: <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
References: <20261213001621.353-1-kylesonfon@gmail.com>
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
In-Reply-To: <20261213001621.353-1-kylesonfon@gmail.com>

On Sat, Dec 12, 2026 at 04:16:21PM -0800, Kyle Stanfield wrote:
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
> After this change, none of these symbols are emitted when running
> `nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.
> 
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>

I don't know much about the Rust compiler, but for a C compiler, it is
considered bad practice to mark functions as inline, since it takes
the choice away from the compiler, and the compiler is generally
better at deciding than a human.

Could this cause us problems in the future when the Rust compiler gets
better at inlining?

       Andrew
