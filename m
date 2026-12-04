Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396174;
	b=WSa147XrQPQpxmKEZ1tyqeM8/gUQ+0MSDFVUmirQAaY+LhZAu9JnY7/koe70/brAIqv3
	 +ADBKjPEXX6kiZHVSOHxogoFfCeA3ebapA0JzHh6WuhgaQhMbJyt9OAtbuPSCn2RmgYy5
	 4kD9P2i5DAMK24JAdJxwDk5y9UXXwcy3+cPDtCleIBijAJWfEW0HGqjBFGWFPbxHt5TXy
	 C9vmO4OV2OX1YC5L7Wvum76OVm+9jdkzZS9PYb5/AqWX8yGuPIjsFcbTfzqnO2zUeMVPn
	 Zz9a/aJXaLM9wkst5zDRUSjbqDejK1Hqo1lAjwkgSYQ0bPC7sKiNl2PW/Aj82SWYeog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
	b=smTUk0Ezxd2CcDMO8+zWm7gCSiA7W/Wz1IzFXTWzbCVdx4QYZSVNo3ae1DDjL1B4T/3n
	 sF3FFSbfhyrtjob+U4j7oj87jnRx5nExR3qOVDOuMMSaeI7swKTcFrRm1K+ENKBorAvzc
	 a28gfJR055R0BkPQs0sej+Q3gN0RweiDxPDVHvos6E1sENMTnLIVlJ8Ap6z8E5d9KU02v
	 jenrYDQr86N4q7P79pK6n7ZiiYetSyAyWnAteSCP3iHMskMnGVfdlxo6FZb6/trKlRKRz
	 6QtGumnaJjng35APT1mTdaxxV9Qt4R42p8Il47liUKljHEQ5UguBFCZnPyR7JaG7Z/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="aA3G/hsP";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334E7606A6AC
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 14:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334E7606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aA3G/hsP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so9279485e9.3
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 06:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796396172; x=1797000972; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=aA3G/hsPdVuNeg0DJTmjpO7rysJrI1RBrDy5Z5AazYoZGokOasvya3kuPJznANrYcE
         4B7x8YLqFwPjT9fV/eqXJ9Dzn9ZGLWuYX+kxkDSl8YV0bfiViA4G1M3n1vYV1j8MmEPA
         quhDpgdqXp/k0g7PHOQY+vRcjz1EF8OwPHxQkfW91sPCPfTsV0PT+4nr+flXKAmOBdKi
         IdWOu8Ezni5+1wySgWIO7UmrWnSBGn94sEGpNScRuGdTDXu6qP2kfRrPTFuUj/eaPSew
         FQ65K+vSp52MaINdHLd97ykiTRt6EVfZJXi94upUr634X+vnMqsOLb8FN8lG71feVJJ8
         FZhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396172; x=1797000972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=Y/QgKPzXUulo0iUwCy1OsfhVBKbJ0ZYC1VuoWqDn4U5uDfW1vVj7iLKs7S87UgjgC4
         4uEkBFps2TbWEHwAag5j1AvAL5DDm6mJs5+vIo+gGpMKIg9AY2xo7pFzoDlyigB/A1g7
         kt1QDezfIg8tBP9kXo68NbnslOY18XR0RuG0RIs8Ecuwu/RGPaoRhDTa/PACdnGAOxrO
         ZHZPUKgXioSFvK/0aPevQE5FTuXCtMAneQyFa58cyRCysKN4SeA0zFML4/fsAQBdKp+C
         ISRkrIF41agDOPuMKkqeJG3L0gZ/Kw+pF623Z3eFzF72b2jxeUVV/hpwaMSpTlAzXhNz
         s5QA==
X-Forwarded-Encrypted: i=1; AL+hErGFR3rCPAU2CNkmr1FSQCZ0U2xJfr4zAqvbWBH+Ph/U9GD1GxXQTV3KFSrZNjs8RM6RkNiA58Q4YuUOOsXn2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+9PNnzqgZjL2wpwBRRQFxUkbbiOI3qaF4aofN0beGnMNnjKHuK
	2QU8FFJ8OOcc6McEYAv03bWlBxfg9v9xjt8SCVaF+Tz8ya2TnXYB91WyMRQg+HaqBAM=
X-Gm-Gg: AZFdTZdJCPe2OmNIKSt7KCfAPMhFQfqxxZDhsFZUMh8bos0I5wgsHT0FYcjIhxR8wvc
	dIMaIBhPivQl/CT815kIatEaQzhqRhCxmqzfjm7P3C9amsLfn725D/ZRqX55CbAcwHqsU6b4WHa
	iOTNj2lDhKYUNz4Aabq7va9YBPKonqB15HBBJlD5x2lGwbeAcjQbZTXJn9/APUp7YO6hZTZBP3I
	yvSFaGM8q2VAH3zhzbxvVzlnU17ahbemcYKiLTyBQZM9wpWgvJXBH5x82+cbvu0kHrN9m+zfxQ5
	9Y59RyHtsoX4ih3HGtApsjTmJZAdxDz5YDGdmiFCX3T4DFhsIY9owTrcW8rjYspIX+MGyn8lCW1
	0jjGgSBZBiZo5QhND9NWfGr+TLoYKie8864+vWi5yFAI7Zk7Zr5uaVjpEZWJIebsBSCb+m9nmRd
	lgQZqqsk6xNqrU7zRCE0rlO2HlVKq/gLWnB40G2w1ZxQKW/J2w2Q/k2OYHKjo9gTgfZVFdniVde
	Oal9NleNOehq+l+j0l2to5E5ETDQVhem5FgAb7NfmRs60BA5m37JxWTW+wx79WCFlIH/2EVCrTc
	BXVFwVPjGvHzDbgAjzJ52BA6Pi5wgRnLjCNobK8av7BO2fuV4mDL67hW7F3rd89LpSQYo1DwyEA
	8ihQQoWeMIXu89mIrtnABEOz+08gawU34IDLq
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr46150975e9.27.1796396171586;
        Fri, 04 Dec 2026 06:56:11 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeeef5176sm26952705e9.0.2026.12.04.06.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:56:10 -0800 (PST)
Date: Fri, 4 Dec 2026 15:56:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
Message-ID: <axLT1tUkIwtwx4W7@monoceros>
References: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ix4uzfxd66drmf5n"
Content-Disposition: inline
In-Reply-To: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>


--ix4uzfxd66drmf5n
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
MIME-Version: 1.0

On Wed, Nov 04, 2026 at 06:20:18PM +0000, Lorenzo Stoakes (ARM) wrote:
> A typical kernel build consists of a frustratingly large amount of time
> spent stuck in single-threaded bottlenecks.
>=20
> It turns out that there's a lot we can do about this and doing so
> significantly impacts kernel build times.
>=20
> This series makes allmodconfig builds up to 36% faster, incremental builds
> up to ~70% faster, and noop builds up to ~90% faster.

On top of next-20261130 a build test with ARCH=3Dm68k of mine experienced:

	cp vmlinux vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	gzip -9c vmlinux.tmp >vmlinux.gz
	cp vmlinux vmlinux.tmp
	gzip: vmlinux.tmp: file size changed while zipping
	rm vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	m68k-linux-gnu-strip: 'vmlinux.tmp': No such file
	make[3]: Leaving directory '/home/uwe/work/kbuild/m68k'
	make[3]: *** [/home/uwe/gsrc/linux/arch/m68k/Makefile:107: vmlinux.gz] Err=
or 1

It built fine on retrying (which I guess isn't a big surprise).

I didn't try to bisect, but it seems to fit the other errors reported
here, so I just throw in my error, too.

Best regards
Uwe

--ix4uzfxd66drmf5n
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsS1IQACgkQj4D7WH0S
/k4pVQf9GaknatzHtEUZLl4OcA0dZad5ZhSE0DcQGKQjU1atSYzwbnkhKNNTWYnV
QDDyHPl5FOSQO1BFWWkoscGCVJ87EvIoNisfqOXlXaZpAtl1gVNFIupPnq9NqH+I
WCosWrGBwRvZ6PN2pNppvrC1B94T8IibjcPZ0/bkFJUIybx9C/1/1Q6P16yYjxZp
yUGzTCQjauKkwdxPVfuwj/gRsTPrOF+rDS4PeVgiCDTwEaX/JVH7Zk9zA1NEVunm
DPC+J+kT8nmTSTHuizukjq4sLi+/I6MS7fYTdvJb8rQVGkjw3NZiEg5Yp8RZ1NBK
0Gs+BJa4HyMF4sdfz95cMgv314gLqw==
=BbP1
-----END PGP SIGNATURE-----

--ix4uzfxd66drmf5n--
