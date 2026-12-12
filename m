Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059167;
	b=vx4zGcKGq8GlbjnI2TwPbAl7OWf4FUTTfltJxMh2HEyiPPfRpsMoEW5lPVcIoBXT8lWS
	 WCP5JtCdfE7fQRa+afhhEyGaTX2yqJv7KEtu2Bcgc1SZMw5un1UXy7dlx6S32WCBNwMN/
	 lC6YXACwnZsEvEjcAlWqHa7I4mWjl7QlZ2y+01mFrPeZuzk5d7717PbHYW0P3B2QlTiRr
	 KGiffz2BdRvRLf2b2XumsH1vgbhvLAnSEyLIuJI2eMrky+ymwoJJEbG86eq34F2I5ppGq
	 ITPUHjhtQIgGiXZ30Y/3EG2f1yRHmD6AiDn5up3SPAzhf7F0ZkFtVlba346SCc5kVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059167;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W2VZnmecB52FBXuUaCVNC7os4WlZ0sZnSafqls8g2fc=;
	b=RzvkJkzauEc+uOMRdmguj0LxsEPatNUcdAf8ZWBT2dyREtlW+ILKrqe5DERVqFwYTJ2e
	 Vrnh7jdnhPG2kpzMG1YCXFzhcO7WWL8c0spNtFKCA+iTDGvC7PnYVAFTp3oev2gGYU4GM
	 hLfLiahYEWVR2eefKhwgGDujUGYoEGOkmoDA8TSjv/RZQVtxuUYtb4+FM68h9ypKkMAXp
	 /Zx5/ex1u6hU6K0W5qiUsCHYnB92CNd2OQEp9JlCIEjfNBTpV46cMsg88x3tQV35dYpWd
	 IC9/J9PP8BXSo7HYatR//ahB9auPulCwoIQGFniPRn/2Hj7sY5HggRs+mzZ8PeLwCVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGhuP0LD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64F1606A334;
	Sat, 12 Dec 2026 07:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGhuP0LD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8C91F01566;
	Sat, 12 Dec 2026 07:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797059167;
	bh=W2VZnmecB52FBXuUaCVNC7os4WlZ0sZnSafqls8g2fc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OGhuP0LDEVf/bZoHvGKrkvsKQJbWvab85WQM6Kwdtaxe/SvlLR3Y8SbBssCO4Hm3/
	 PxbJKnIS0p1Zk0fh/ua6Z3yphRAeGvCq/Z4vv8y1ZPX3Rr2GRUuNrqOB5FuIdB9eTE
	 4EMXvTCf/wgEpA0RDll8a3W/7pYSmVL/jHbOz1yc=
Date: Sat, 12 Dec 2026 07:44:29 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>, Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-mm@kvack.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] rust_binder: charge allocated pages to memcg
Message-ID: <2026121206-helmet-uncrushed-fb78@gregkh>
References: <20261016-binder-memcg-v1-0-d659b8ae088b@google.com>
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
In-Reply-To: <20261016-binder-memcg-v1-0-d659b8ae088b@google.com>

On Fri, Oct 16, 2026 at 01:30:15PM +0000, Alice Ryhl wrote:
> Pages allocated by the Rust Binder driver and mapped into a process's
> VMA are currently not accounted to any memory cgroup. Add
> `Page::alloc_page_memcg()` (using `put_page()` on drop so folios are
> uncharged when freed), and use it to charge newly allocated binder pages
> to the target process's `mm_struct`.
> 
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---
> Alice Ryhl (2):
>       rust: page: add Page::alloc_page_memcg()
>       rust_binder: charge allocated pages to memcg

What's the status of this, can I take it through the char-misc tree, or
does it go through some other way?

thanks,

greg k-h
