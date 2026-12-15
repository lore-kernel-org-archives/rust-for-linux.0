Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295130;
	b=tU+e0oFdR9CZ952hbVj+c7aCTk/Ub4pxzEpPrCQIqS0WFKNtRg6+Lo4jm6shOrnrsQBd
	 59hNdrVYVNEX3MLRSiZIDiQR9N4GNFD+RZ6PzjGWkZR8oXuXJAiJ0EEXg09PYNFbKcn5f
	 3OVfn7JLzcIlRLoycPaE1OKlXfSUCrRzOmlGaHByX5zKqBWs9+NYqtfcJJOvP+GOg8Nn2
	 qQs8qypDTEXzTOUvjgzBjtLkRiaaafw6UUO60V1sEwEYdGMURP1KaVKgK584ABxHbHfYN
	 JgT45vwFiWqliAwzW362MszLxsQRtHZyEZPMgcTZDBWulaqmCUqKKXl2AfOv/6leF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295130;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kVK63PF65xemrNecGKbFfNL1X0byKEsO3+oaI3WzfQ0=;
	b=3YLNFFlT/jc/Ay+LiPm+aZyBRkb+wp3oFaqhjvlDSi4corwoAUiJw3ZHb5xIW+nl099f
	 pLhuaEMhuJYT99anuc3NicWr/ZmYSzkQT5IBzlxqPg5uPYE4LfybiWrzd5NP4WT2nDBTB
	 aENNZHiy/JQ+H7x5szerGxzHK8f91J63DlytMoDHf8FFhLle0Dw2csV5lQGYJvkrbyUrO
	 9qgC8/F9GvSYb8/3qrZRlrQ20CEgbqhvgBJNdrK9LIEh5A4KuXd6SmVAOGT1Kr0WQfkzN
	 GiBellcqIQNHrLLhhqgewc5DyjTvIW4AfdQNWC8SCREz2LccPdul7R5ciJj1vSZ2b+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihYHcCnN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF504606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 00:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihYHcCnN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC1961F01566;
	Tue, 15 Dec 2026 00:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295130;
	bh=kVK63PF65xemrNecGKbFfNL1X0byKEsO3+oaI3WzfQ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ihYHcCnND4f1EV3+aA/I5PvHP5Ts5J3+45EPs6rwvQJjdhFAxdul/ZRt9pS8h3vXb
	 4vofOC8w7yaIJ209UlNOyDMIZDGLX34L1esmefAqH2vU5B66G39vlhNcKNG0QilCuk
	 jj8rpNXg1UMtlvu3QoMkbzr3DmePvd0CpbW3yj9vH/QVyj6/gkal+enHvVFzC1MSEV
	 nT1lv9lmzwwCtJ2yLxnfWvWd7lw5ZGdqoLZT9wn54Ud19i/QbdlVEFS+IbWodkRUjL
	 CgLTOfMb2NYBnTLm+fXXXKrqbNJ4cxz35UUH69fUnP2clrHVpvaVFvQQlPsqsz2ujl
	 Ega5o0AB9iiwA==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.phl.internal (Postfix) with ESMTP id 1D551F40066;
	Mon, 14 Dec 2026 19:38:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 19:38:49 -0500
X-ME-Sender: <xms:GYwga8D3Ecfewy-Cl7dgsVumxi6-CmLr7k0HIiZ8yt78J1jn-Opr1g>
    <xme:GYwga2ezM9ALxAx-q7XnI9Nmi-BSzwyoUKqjy9MGPTc7AgOuS0-zW5qC0V1qrYln_
    FuBiDhhXF3JnWSGEqmTPYrFHcep_3hMSUOyrl6Tm3dTYIbzBd1y3qM>
X-ME-Received: <xmr:GYwga2z2y-Nejy-ArnRSPZBN2uyfW8_GpEludV3an8iIms-UOXE1Y4GKXNBISYEP76j_myJw9ynhxZhbVI49bB8S742XbQuK>
X-ME-Proxy-Cause: dmFkZTEJMTOv07GniRiwtMiQg8HbJUylJPvSDBasB9AmKCHRd3Dm0YBTfgt7O7UnxGixdm
    7uqPLXtDId8N1CbWT03H19mJBsUzTrDC9NXi9bKQlLyWczhSKkj19CqSBVjBXIMVDkgZOM
    g7wYT4CAz6bJRec2SX0pSqbi/H7930m7foU/OhPs7hj8Nrv1xKaTgk4bBwkmuHKy7jeGrR
    gAPNES+Ig6KewxkT9nRgsLXC7j6z/xWhIlJgEitwyqflc4iHKQ4+Qq0f8y1EDY+7enXmjv
    5I0fWcxRi7YEJMJxkgd356Wlrz7kO3qXQDWWma/vlOQO6KOOjHYffYTOINC4JE2SV3UqWB
    gbLk8WoTDpVjSjLfaHroElY9K0Q3ibR6dhSV2gMR9NEI7MWN35YJE/7LL7RrU5GlnRIDR6
    Hzp0/SGOFNCEoT6+ajzfYaVyKKCGnsRfXpzkfXJI+IOsqASVfRvXwZB5pc1NpMAVt6aYJO
    46Jcl7HLwVbUIh6y9ENzjJzRylMLBfznEY0Ahv5o31S0+A4LnfG+OZK1XA2H5OIML0OiOG
    IhrzkVZchvfU4pv2FPnN4s5Eo4BrDCpRBXAKCsfq7wmrO/SHaGQDOMf2AQhfb7gAvVqzLj
    NbIpvkJi2/9t8avPXfs8+CtcZtgBjOl8VDctVMwAuYADTNQPGQeH71T3q1QQ
X-ME-Proxy: <xmx:GYwga5NRsCUmQw9VJCtlDD2hirHjRAkZ1BLUY7fA2G0IKuGhOC8nUw>
    <xmx:GYwga9Yf0NRZysDcz0Tujs8Hj-Xj5rGcyej8phUsSIQUNRyBsy9whg>
    <xmx:GYwgazoKNqvgoxEMkYskxw96gSWW6V8x6IZtwlExx0n309xyMR7rDg>
    <xmx:GYwgayxrCUcxkd9rae9CVQDF1eF7i1QeHdvzahKpG05CidIeT-2PKQ>
    <xmx:GYwgazIBribEBnie1OhpGoHOPRBnS8YzgirjHg_pRjxE9AjKcUkfDLsA>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 19:38:48 -0500 (EST)
Date: Mon, 14 Dec 2026 16:38:47 -0800
From: Boqun Feng <boqun@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Gary Guo <gary@garyguo.net>, Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Miguel Ojeda <ojeda@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Wedson Almeida Filho <walmeida@microsoft.com>,
	Martin Rodriguez Reboredo <yakoyoku@gmail.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rust: sync: condvar: call finish_wait() before relocking
Message-ID: <ayCMFwlgei6NFoCJ@tardis.local>
References: <20261126-condvar-finish-wait-v1-1-296b5a05045b@google.com>
 <ayAfScldC2BpU4qS@tardis.local>
 <20261214214340.1448666-1-aliceryhl@google.com>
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
In-Reply-To: <20261214214340.1448666-1-aliceryhl@google.com>

On Mon, Dec 14, 2026 at 09:43:40PM +0000, Alice Ryhl wrote:
> On Mon, Dec 14, 2026 at 08:54:33AM -0800, Boqun Feng wrote:
> > On Thu, Nov 26, 2026 at 12:32:00PM +0000, Alice Ryhl wrote:
> > >      /// Performs a single non-exclusive prepare-to-wait / finish-wait cycle, calling `schedule_fn`
> > >      /// in between. Non-exclusive waiters are all woken by [`wake_up()`](Self::wake_up).
> > > +    ///
> > > +    /// `schedule_fn` receives a [`WaitFinish`] token and must call [`WaitFinish::finish_wait`]
> > > +    /// before returning (e.g. before reacquiring a lock).
> > 
> > I think we should be more accurate about when finish_wait() because of
> > its subtlety, we want to make sure 1) it must be called before return,
> > and 2) it must be called before the `schedule_fn` doing any thing that
> > might be blocked (i.e. we need to restore to RUNNABLE before we go to
> > the block path).
> > 
> > I also tried myself a bit to see if I can come up with any type-checking
> > solution to capture this "must be called before blocking" requirement,
> > but no joy. So I think we can ship with the current design and improved
> > documentation, but we might have a choice to rework it a bit in the
> > future.
> > 
> > Thoughts?
> 
> Sounds good to me - thanks for the Acked-by!
> 
> How about this wording?
> 
>     /// `schedule_fn` receives a [`WaitFinish`] token and must call [`WaitFinish::finish_wait`]
>     /// before returning, and before doing any potentially blocking operations. This ensures that
>     /// the RUNNABLE bit is restored before the thread goes back to sleep.
>     ///
>     /// As an example, if the closure acquires a mutex, it must call `finish_wait` before locking
>     /// the mutex.
> 

Yes, thank you! @Danilo, feel free to fold this change when you apply it
into your tree.

Regards,
Boqun

> Alice
