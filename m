Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584932;
	b=H0KCy7XmKFVYjbWBXZUrs8dFEoSk8tDEdai1McQi7bYi3L36Jk2aEkNOtpVN781OSPa2
	 DyDr28QNWV5CIJ17b4EtzAxoaiqRfs5gL+xwDR5fCMjmNQcDrU2tyMCH5YXECUmWbC+yr
	 vzu55GqhkVc8C5Pu35e88Ghizt5CnNF3G8WyriGVRI1L8TqpwtCxXoYye20Oyj89XLLpT
	 p4oju+ZMwHkhi4nOfMcw6T+O4EILlXvkdO1Rp5g08JSQB+sko64yxier5rZpBZTs/6EWn
	 VnY/xcDlNTr2gkgnSwTIrg3U0hT0r9M/id/JaMz4p7rQZ4pBxVSe740OhRDNPgKZs2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584932;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=EuNgFqISOOkzMw5uuWVLuOyZeBFwvFfNVNCBSEs60L0=;
	b=UvjetWhhD72XyryR20LInYaA451lweadPPjk3SRlaACKQfRRFRjG8/+uEFDNuXWDs5S/
	 D7yNeKUj+ghKtAVDnnSZjAu9zQxgFY9db1LzbtTGwh67k8Ux+ARJwBkiP+Krf916IF904
	 ST+ko53L1MeLvaPipOhhfGPOQ7wApRE7PZi+w1S1qT9GuW+85Gb+EkuYX0pCmqqf4cUcE
	 THTTDj8V/IvXVg3kW0R3BNYoP7NCDW0YqTFHgHvIoRrG4WQT0szS9nvAtncusaQ6rr+Sx
	 gCtjdvTPr3TICDq16roVP8yPhG2NY5re/rt/iuDpjqxNRUCN3wwyxnBQTnvaB3kZBlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=jJDKVICA;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F2A606A32D;
	Fri, 18 Dec 2026 09:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=jJDKVICA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=EuNgFqISOOkzMw5uuWVLuOyZeBFwvFfNVNCBSEs60L0=; b=jJDKVICAYO/rUAb0C+DDAJsCN4
	mw+O9pxWWJXYbW2vSeM2wuif3VYP/ZOY1/9WpnzAKiIbWY/RyNiDJwa5yttFY6iPs+s4wCnEGUsc3
	gBco0JGXijWcu6TE/49EI4sdh/finjWjXInscitjhNYGHmktEF9swkAnA9UPl7qPRuEw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeTww-005qmT-8V; Fri, 18 Dec 2026 10:08:26 +0100
Date: Fri, 18 Dec 2026 10:08:26 +0100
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
Subject: Re: [PATCH net-next v2] rust: net: phy: mark trivial C wrappers as
 inline
Message-ID: <9315ed7b-a5eb-45b3-9c37-a0ce9a26b6e7@lunn.ch>
References: <20261218003816.72696-1-kylesonfon@gmail.com>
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
In-Reply-To: <20261218003816.72696-1-kylesonfon@gmail.com>

> After this change, none of these symbols are emitted when running
> `nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.

Thanks for updating the commit message. Things like this is a nice way
to learn a little about Rust.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
