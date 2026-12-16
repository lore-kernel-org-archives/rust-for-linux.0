Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411963;
	b=UDpSN1MQXpocOoGNDDHl2noTt76/Irnp7TI0DdShJbrHzKf5D8LqiEVIwgs/4tYd6OIH
	 ddXiFq31aaIypIqajKmRpizGcEiuKC3HBgBneiVhqGBBf9g/gLpcL77+yLyYl8bsVoFGK
	 5HGAe9KSm96J14uhhzHgRyMYI5xSHIzIyqxeNRdoc6gtnc9/c9Oy8uYpAPAfV5sxQcHpd
	 DCVixqNdVO3rXcwJ179PV1EQYM0m6I/4ZTEVT0Has9T/BrfiySnzbikJKXpv4Ape0wnti
	 q1cZfzZZtKmle1RJXetTsph4SlBTgq5PnbyG3nu56ZWtPJhUHRE+Q7BXWghfH3/xiTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7k5Tn8oD/O5kexm1S/7fGtxg+jWROx7HuEoZIo2lVuI=;
	b=lPKAZo6FaDCpuR+4Jti3/z+uy4da5y3S/ZMyluOCp658AOXUP/T01VHqCECD0KoGKA+7
	 n1wufMAlHePbg5tPdIIOvor0lPUk1xYNJ9gVVxnTW6apksgTNPAI8eayxXJlLBQAHfLZm
	 mRmnRyy2KLxEQ7u71xqqY1pj8Terd5t62OTtqgJ3MWXdoBgs2i12VlWY+L/fvAGHmWp6/
	 M0HoavdYykR00d6TK5tDbT9rigW4IQOo+28kWjyr3zCe55kyfwYf7uz5NPZJIZdpMfS8D
	 EEtIENLw6weBbzgYbZ5C9iLjLdnKzOJB8qTUZgZCkdBTL+2P7qh5GyfyfyE3rT8BJLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WY9Vh/06";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942B5606A31F;
	Wed, 16 Dec 2026 09:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY9Vh/06
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990231F01566;
	Wed, 16 Dec 2026 09:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411963;
	bh=7k5Tn8oD/O5kexm1S/7fGtxg+jWROx7HuEoZIo2lVuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WY9Vh/06kLDFdLul/GuoeYRtErvDfHlP5H3X8Gs64dHr20j7pbqyomiicmoYHBsTM
	 fK0Fn3r7p4Sc+NHT3BnmYXwrER4+kZDhzfbvA6TgPGmP+DypGOtwERz6XhllXQIDpn
	 RA1KykLH6dE+iaGh4dKrMQZgrKu/AomkGE/bgEWc4Ky5rF941fphTx77CWYCHtbDRs
	 wb8dUs50i6O1kJpqnLSWRiX439pVd9B4gCFyLHd8QhRnVUlrktzTv/qrsgTlLDXS2n
	 u8/AafvsCbHUkUpf0Uaxr9iOL62wCEB7Ormut++obMUFROutLuKcf9OgHmg9ToSn5G
	 WAH/mbB+AVPGg==
Date: Wed, 16 Dec 2026 10:06:00 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, 
	rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
Subject: Re: [PATCH 1/7] rust: of: add Node type
Message-ID: <ayJUJtU-BgbDzyQd@houat>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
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
	protocol="application/pgp-signature"; boundary="5nn5psm5abmw7fza"
Content-Disposition: inline
In-Reply-To: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>


--5nn5psm5abmw7fza
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/7] rust: of: add Node type
MIME-Version: 1.0

Hi,

On Wed, Dec 16, 2026 at 09:44:19AM +0100, Albert Esteve wrote:
> Add a Rust abstraction for `struct device_node`, the device
> tree node type.
>=20
> `Node` wraps `struct device_node` type pointer and implements
> `AlwaysRefCounted`, allowing owned references to device
> tree nodes to be held. To do so, add C helpers to make
> them always accessible from Rust bindings, independently
> from the configuration.
>=20
> This abstraction is needed for subsequent patches, in particular
> for creating drm_bridge instances from a device's node.
>=20
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

The best practice right now is to use fwnodes and they already have a
binding. If we're going to build a safe abstraction over bridges, it
might be best to skip device_node entirely?

Maxime

--5nn5psm5abmw7fza
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJUdwAKCRAnX84Zoj2+
dp+UAX9DNF6zTwSEVZPnfMPdHEdNcSyC4PDPYcV+UY5Tu/fvS0qzymmWtHPxKsJ1
DOwUhvYBgIB8Sla0dwjEHCDQ1gKkubUASd+fbQ2YTc9CDH7LnD8MMdgqZhPWmzRZ
O4soGg+fPg==
=Owmt
-----END PGP SIGNATURE-----

--5nn5psm5abmw7fza--
