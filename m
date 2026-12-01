Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154624;
	b=iDDITVD1mBpIIcOWI8arS4Dv1FT0yc7ROyRTzmm4Hxo5t8JUNAKf8JyBUHabYI4kJjKh
	 tGATpzBUxnk+WRKkmYowiOjSPgtdQc6JnA4CEIB/BLEQyVMYl05hFcFBGD5Vlx1JBGw48
	 ibdL/LeZK4l5M94Zdd8pdgKdJXfNQ4AxQqI8Hkji1jAC2XHx/bod6nTeuIHEc345HjzzH
	 ywPTNAoB0df2v+ZwNUSi/0xMw8NvJeqaaM02dwNxIFuqD5EQJS77C8gAgZ4G/ZIT0czlA
	 v3ueg2KqXk7gAIuQuzB68MeinWGFGjbaiCqeYRgctjPSAm2RFWqsDjL0YWBGa1WS8xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154624;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vLyTlZoAblYV3xyAYxrpVy98p3aWb8HLBEMqarFEIrI=;
	b=4+xl2NUCUcPgwQUNqmYveztEzQsGpL9hXRFemzpfaupjaJ0+VibGfLL5TcWPELxgz55K
	 n3vAoAR2DCZ7+E4MYJTf6FCsllOR3VylVzl8Z7fPGfpvBtqgnsVMDAi/YfzSz6CZZfVJb
	 kMhTL6UUBWkLuyeMysIsmmWiCxlnv+A1sS3UCwUZ9TqJxyE9AhGAp7RoOzvX3jPzqhCPy
	 A+jxuk56Fuq8NAvix/S2fbf5fBHDgHA4zfWA04cM/gb3IS+s0AJ3S2RrHso182NCWxnAn
	 hAaQFGqcAPdAIaKC52fduWp802wtjTuG4Fh8+jmPy8wViepiYHKJ3O3xeLbPD0ikDpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRR3cRK0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 63B94606A31A;
	Tue,  1 Dec 2026 19:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRR3cRK0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CEC1E1F00893;
	Tue,  1 Dec 2026 19:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154624;
	bh=vLyTlZoAblYV3xyAYxrpVy98p3aWb8HLBEMqarFEIrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FRR3cRK042ZnADSD8P9N2aAAMkLfli7C2QIf/iBn42z7rPX7rUa0lmNv4RdBfkfcF
	 PtgCTnoNc4v2AywcQ6Fr6bb7hBtBN97aGBrP12jeQRrOk37KUanP4ieDAn2nrq+Vc3
	 1bTdIPlt3JsaeWoUd1hu1aqWkCi8ZSETcnzFn3emHLPG2jJOYADwPki8TW9yN2HOxv
	 j96PtLtjbIFCyMHuxU7pvfPiB8uO0DUH6p5sRf0ACG7tM6AZKFgbu2wW4qnm6SKGYp
	 pEb75piO9FF5xQeoBxXHLTqngnRXIz6AUEiySNJv9R5hKbMLjTbQoKK3IwqhB6EuuU
	 /SuxICHaZhU9Q==
Date: Tue, 1 Dec 2026 14:50:22 -0500
From: Joel Fernandes <jfern@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Gary Guo <gary@garyguo.net>, linux-kernel@vger.kernel.org,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: rbtree: remove redundant comparison in
 find_best_match
Message-ID: <20261201195022.GB3176878@joelbox>
References: <20261121131618.909529-1-jfern@kernel.org>
 <DN9FXWVI8BZA.239XP1VOMW6YJ@garyguo.net>
 <CANiq72ktP3udQxB9n4fqNqXDwAEQdgc9iwfMmo1S=rxKNSVzkg@mail.gmail.com>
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
In-Reply-To: <CANiq72ktP3udQxB9n4fqNqXDwAEQdgc9iwfMmo1S=rxKNSVzkg@mail.gmail.com>

On 12/01, Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> wrote:
> On Tue, Dec 1, 2026 at 2:46 PM Gary Guo <gary@garyguo.net> wrote:
> >
> > Can you put an one line summary of the above as comment in the code?
> 
> +1, I also suggested adding a comment when I mentioned the patch to Alice.

Ok, I will add the comment and resend with Alice's tag.

thanks,

Joel Fernandes

> 
> Cheers,
> Miguel
