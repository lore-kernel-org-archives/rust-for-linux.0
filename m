Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300144;
	b=v5zZTGVjO2nbCGW20/hnOlvnMgKKDPOgYqTrCpvEbMPZRNPOEvXu3R+i6/vmSdMQowig
	 U2SaPFQfOng6pa8OufTp2p6nDr4kXehny00h33hNz+mR97PPc/8vMJ/OfMxlXfjyG6EuQ
	 kEWanHoN3FmwhvO8+Y0PSqAWBQ6RnvjwEzNu4dPDNbppaKhEc9OBwVWEA9d1BVaI85pLS
	 A493N506yTHJQliwIqRVjlzI+S/P6iOj9CR2HsL/oIDC5O76Zr3CshMPNaHkaG4EocTc1
	 hBst7huVAi3Qq+pPVGv0tmx97MYywE67ojLQR5e1fq2VuADSJpBHanOoTy3QTvymLKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300144;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=fo7y+k6re14kyjkpmOyh/Mgbx2srOMRWCqFrJ2f/4rc=;
	b=uvURIUIQ9ls3MUs5YIaeyaoqeMlLcMB7LfBUbEyMZCHBzzc3CO+50IBTdYdSUrxSJpw/
	 e2FhiyJjPwFyLyXDEnjD4h6KFb/otbySnm6+Gv4CvSklGn5RMGXrU4nMCCjAKINJ6dXMv
	 L7lkiCJ0UddpHFzvzlW8J5NMJARjQARxu+jc6iOr/DIPYWPG0iTy55fSTkw5Z+E7HC8KS
	 IvAA30eSTld7nyKbI2ryR2AeeNg5elHqnAGOLPm2wIab9Ak4Orjm5zxRyRbTYqwBiu0Fw
	 K0f8NR1fgZLZgxVxXvpFyxhRYmtU7StGG7hjeTGs1SFUfT2+pqEH+rTs9nXY3NVnYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=a6pmmKIp;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA40606A31D;
	Tue, 15 Dec 2026 02:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=a6pmmKIp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=fo7y+k6re14kyjkpmOyh/Mgbx2srOMRWCqFrJ2f/4rc=; b=a6
	pmmKIpI2sakWXhVUQ+yNAN0ddclNEpHEUYvRrejPeic+Htm+m4GOzLV5S2oXWZjUrGg+N/IIxZqjE
	FNHdwBb+Cd4OJ/Cfn+faEyO3QxQtZH30uGrjjRwdm6/vlyO/ZVEFkgsKZsmxZAhihNTSC4Tnwe0Xr
	wnb6ZuJzVEZ/X0Q=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdHrb-005C4M-9Y; Tue, 15 Dec 2026 03:01:59 +0100
Date: Tue, 15 Dec 2026 03:01:59 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Kyle Stanfield <kylesonfon@gmail.com>,
	FUJITA Tomonori <fujita.tomonori@gmail.com>,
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
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] rust: net: phy: mark trivial C wrappers as
 inline
Message-ID: <c9a97ce7-3ac4-4674-9323-258bf17bfbf5@lunn.ch>
References: <20261213001621.353-1-kylesonfon@gmail.com>
 <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
 <CAH5fLgh4KLsRCXBZmgQbfbuJtStThjVDag3fFyi6oLOProrF3w@mail.gmail.com>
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
In-Reply-To: <CAH5fLgh4KLsRCXBZmgQbfbuJtStThjVDag3fFyi6oLOProrF3w@mail.gmail.com>

On Mon, Dec 14, 2026 at 11:54:02PM +0100, Alice Ryhl wrote:
> On Mon, Dec 14, 2026 at 11:04 PM Andrew Lunn <andrew@lunn.ch> wrote:
> >
> > On Sat, Dec 12, 2026 at 04:16:21PM -0800, Kyle Stanfield wrote:
> > > When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=y, the following
> > > trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
> > > vmlinux:
> > >
> > >   T <kernel::net::phy::Device>::read_paged
> > >   T <kernel::net::phy::Device>::resolve_aneg_linkmode
> > >   T <kernel::net::phy::Device>::genphy_soft_reset
> > >   T <kernel::net::phy::Device>::init_hw
> > >   T <kernel::net::phy::Device>::start_aneg
> > >   T <kernel::net::phy::Device>::genphy_resume
> > >   T <kernel::net::phy::Device>::genphy_suspend
> > >   T <kernel::net::phy::Device>::genphy_update_link
> > >   T <kernel::net::phy::Device>::genphy_read_lpa
> > >   T <kernel::net::phy::Device>::genphy_read_abilities
> > >   T <kernel::net::phy::Registration as core::ops::drop::Drop>::drop
> > >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read
> > >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::write
> > >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read_status
> > >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read
> > >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::write
> > >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read_status
> > >
> > > These methods are simple wrappers around C phylib / mdiobus functions.
> > > Mark them #[inline] so callers invoke the C function directly.
> > >
> > > After this change, none of these symbols are emitted when running
> > > `nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.
> > >
> > > Suggested-by: Alice Ryhl <aliceryhl@google.com>
> > > Link: https://github.com/Rust-for-Linux/linux/issues/1145
> > > Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
> >
> > I don't know much about the Rust compiler, but for a C compiler, it is
> > considered bad practice to mark functions as inline, since it takes
> > the choice away from the compiler, and the compiler is generally
> > better at deciding than a human.
> >
> > Could this cause us problems in the future when the Rust compiler gets
> > better at inlining?
> 
> The reason it matters here is because the symbol's user is in another
> compilation unit.

This is where my missing knowledge of how rust compiles things is
showing. In C, if it was in a different compilation unit, it cannot be
inlined. So a global symbol is required and the linker gets involved.

From what you are saying, the using compilation unit can see into the
provider compilation unit, see that the function is inline, and so
inlines it in the user compilation unit? The linker is not involved.

There are a lot more C programmers here than Rust programmers. Is it
worth adding a better explanation in the commit message, for the C
programmers like me? It can help avoid questions like i just asked.

	Andrew
