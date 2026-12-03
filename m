Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308721;
	b=dx5GSWz4nOVZzWl+pN30uHMozfTsUcnU7c8mCIi1DSijPjlj1i2FjSOxx70wB3OL093d
	 72rEtN42+gIaQH7ajFPtzivCp+yeninqfVNCTXaEXMOzQTeiyTJAG83/ciBBwx9EcAas+
	 ObgF3Vb7kuu/xoR6ZwtTa7aYIx60GZpsf80OL58c8mHq1M79A+TUSwUh1PdLTNEwjW+c9
	 BDUo+YeRFC0n7sljWgVPf53Ul3P9RLhxROoq9X3xUpPu+Fbz0vNZOXSnkuTFBv2qcG95A
	 +N5/RZgAk0X0iBW7F716vCrYYyZb/tEBue87Z1Winyp/N2JYOH/+2MoYdpSWhyHqdmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308721;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pw868bEcsXbpvL9qDvIBW5CYMP/a/ScZCMi6oYefaM8=;
	b=4QCmVwXcfum1uAnM90/CHk6u1ZIDUyzzZLJzUsVMJyTva7zdvkvMk+uXWpMHjchPhJPN
	 mpPdHsDwZ+/x4+uub/w4TBDhCENrnTnDo8A/KXI6J48Rygct6NLbne6qINhi6ui3Rt6gE
	 IH/gmnRMyyz+ZBH/a55m6XkbvmcKL+VVrn+cI4jVSTu9Zg4/4QwSp7ZPXdqk7qaopBK76
	 aapwoYFNNOIBzUHv87CCNCnwnUs1k5p34bYT7rgsUfzaPgLLIKQbBxFxZ+YBgOYwhUd77
	 JJQxuwKVqxrckRZBSb4U0ll5uSd1/O9FGdseDD4Nsz0f6ezRO7L1yi4okDgrGzzIuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f59aYGFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA4D606A322;
	Thu,  3 Dec 2026 14:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f59aYGFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D81A1F000C1;
	Thu,  3 Dec 2026 14:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308720;
	bh=Pw868bEcsXbpvL9qDvIBW5CYMP/a/ScZCMi6oYefaM8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f59aYGFcCM7GSUk6mm6hOkbIsT6he0vdJVAkD5SMR0TdOqlkDqkvoXCapPK+Zp9JK
	 ZsxwFTfRiMkxWKzeO6H//1M213ev1klEubp+0Abj0FJtBzAg6bzYWpAcvBLKOfN6+C
	 AX9PuXMkSsM7ETkjD9dg/CVstDwLplJM3cEac48IVv0uUQxG6z5SkjBNZvQ5NjaB1f
	 OVwrUQtZPsFAHwiYVMZYIs0UqgGO7MVO2xfK52PIrDjtGIhTEYmt0kL+ugZAe9yEfS
	 LmzcAZfz/Rl1gRecvj55bnEAORZnM2vkLpS5/cSLSo4/Bjl/eyc1+LWG0X4NFNWG2X
	 USnvmgbVKx5KQ==
Date: Thu, 3 Dec 2026 15:38:38 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Alexandre Courbot <acourbot@nvidia.com>, 
	Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	John Hubbard <jhubbard@nvidia.com>, Alistair Popple <apopple@nvidia.com>, 
	Timur Tabi <ttabi@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, 
	Zhi Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
Message-ID: <axF-3kSu3JfPGDon@houat>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com>
 <axF2hLqWs-uJhuDb@houat>
 <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
	protocol="application/pgp-signature"; boundary="spjbj7nfba6k6zac"
Content-Disposition: inline
In-Reply-To: <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>


--spjbj7nfba6k6zac
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 03:32:42PM +0100, Miguel Ojeda wrote:
> On Thu, Dec 3, 2026 at 3:03=E2=80=AFPM Maxime Ripard <mripard@kernel.org>=
 wrote:
> >
> > It looks like you have a spurious comment here?
>=20
> It is a workaround to get `rustfmt` to do what we want, which avoids
> merge conflicts; please see:
>=20
>   https://docs.kernel.org/rust/coding-guidelines.html#imports
>=20
> (We are trying to get that feature stabilized in `rustfmt`; we may get
> it for the next Debian Stable; otherwise, the next one)
>=20
> I hope that helps!

Yeah, it does. Sorry for the noise :)

Maxime

--spjbj7nfba6k6zac
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxF+7QAKCRAnX84Zoj2+
dr/dAX0VFFlf1fS4VbUdWIVD/gGuD02lkEWSUWbTFrxSEYmoTz7l74VZ/3cWEnlT
6JSbndsBfiApcCCQs1gZoZgYFSXR0J7IvmwzQ+WuY+xucR0IVM/0pEuLzCsvl+Fl
xSbV0tKjyQ==
=5ETU
-----END PGP SIGNATURE-----

--spjbj7nfba6k6zac--
