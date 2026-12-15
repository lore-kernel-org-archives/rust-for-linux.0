Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302086;
	b=uGVxLyO9aQS6W0HGihPqsi5HZQnJTAaN+7d2ioQvUYLqUzSLeNGS0SOi2gHzA79X8o7R
	 39Fe1MefPEMkqVF1GPOsQg5xastHKQY4H8x9PQEMfAjmTHOXwE/SmQaOuT1wvfF0LFttQ
	 d0PEih1JUT2vLHJJUl+vWFKtm/OUcbO3mJkNeWwcWySxBdaxRNGQJ7vTeZHWqh/hyUpA9
	 cVZOfqm4gN0T+hViWhIgeGT08XSjOS/ZACH3gjxZFs6pPUvbAAwa4AIe/xhECyhL1IKeO
	 RgRnivUwi0hGks4R1i1/N2ZR4+GgMJO3Tx3nn0StDcTKBeg1QvxfvEhkCYV6W5v4YcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
	b=h3rgEyc6Oeeof0EPBc/emKkTvPhFiZQpsIgh7j6+BUjWDJfDWe7niRX/tQFWc+zuKpGW
	 htGTNto3pyLhWLqWVHJfvZzs8krkmzZBO7Y5hv1sFvnPtEOnyIwYREFb1MbIEPjK9HIXx
	 HMrc+bCC71BQlJltWMw6RQ0K3mWD2ljSRGerhHXZQk5ygi2P8PSlBLmUiX9NM1SHG7d6+
	 eim8jXLlGeNPKxVdjN38OchWtv8EZ5RsPsShc2rnKqZ3zrw661TMEJt1SUCvrMNVDNHCc
	 fxnLoCCYAW7hTKRr8fdpL4GzOuv7CIXqsAlQmmWN//AQNvlMiPNswyii8NOKR6aeC6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnuX5tZS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A50606A32C
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 02:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A50606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnuX5tZS
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so414171fa.0
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 18:34:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797302084; cv=none;
        d=google.com; s=arc-20260327;
        b=niH6nQwWeGc4q4R4QQoXgopGsHlnde+sqpWw6M5+D3mzoDbRmE6NyE3PixwCY1v31c
         v+H9STnj1VCaWifKeIWn8VEyvLj0fB6rJr7PHVouZDc2P/LgjJf8gokcDvdFZaMwCPYB
         Ax8+VgaSFHyIyMNQ2HNmf3HSw1bb3RKcyeu35Kluv92dsrVxeSAerayv6aDuPbUfHoJ7
         PPDGphmChlZTsCFfWGQPTg1BbWQGif7hOyZHMaWIcfWmsQZi9n+e1vg2HSGd6gwm6plm
         6xpaGoC9aPHE/BCPe1ygzcV6ovqGX3rRPkSRaT3RamjRPylDwyv/BR+gFNvdX0TjGPvv
         IgVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        fh=6f1NOKI0O+O0rUWRDeUdWm2QnAPzxbdTjHpme8u68zU=;
        b=VhznNqUkGVNf1VAwcVb+1DOq28TrXLpMsfPisOlAVTMlhGP/wmoFRqsm3ZXK9LBIIT
         QgK/PH9WM6t81o62V/cPW1uYiyROBOKEPOrgKb2Jxs4QzRbyQejlM9NNTCbtef8XVK9i
         oqecwifz74ivrIgsaFijnynVdxXirsuSml6r8MFBqDqVQtrk7bC/mDy+ChucjU/n4+3w
         nYSgCZ2Fp81Aa0IiRf/9mLJtpfrg62DG0QPy64eSVBsIdlgIXzy8DzF2SuoTz0d5VGkm
         uPio6AOrizY7iIlFyE/BHPBY7skQFo+U66CTuF6YmGZPDVUaFD2Ugvv/Svz0jIT1i39Z
         KfJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302084; x=1797906884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        b=HnuX5tZSPyseg41Lxi9mtD80oOp6PaJLTPN0RE0Yq8oWDdENlr3WaQikMRxwDzyfhU
         l82U5n3g7qKUX69lZP6SDsa/97F22whFL/aFr5RxoPI/ltE9XoiE2dvgA8tytVfU3rvl
         3QqdMeZjro7MlMm7KDsBV30N+4qbbJkb3/o+vyMUqa9XJnlFPamAwrG6jjAbHQErOLcX
         JFBPyCI3cunyjCQ5s58URNTdh8CjBFoauVdWsetu0OmT8lfSoMx3aEhEydFChPh+As2r
         hYiKmUh6KKyxGM5BlnH2ofVEH/5F1kjMTwdsM8PauZ7z5svgdF2LMc+pweUNjg34L7pX
         b3OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302084; x=1797906884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        b=zCGM9NiDHbAkoEWBw52zs3AxrkXGKnK/Eeidt5wJ01yLtg3DKGnggSzrDGey5MB/lS
         yGTLGn7u3c8Z3rJyw1uwzLDIvD9luN0KaanGfnc0iTbRgHX+DCemwO3nUw5PkqJyPlPF
         1Yirug4LHo+Pd0bP+5769fNkiUEWw9M1+RmDCnEFK/MZwsDxXm2EeBoZy7D96GWexS/w
         W58tx/9rZZjikHT1mLTfF5Fs6xy0NAyClGQ8QPAV1vgczKOZDkTE3J27Hc4hR9ZXp214
         lvfpqHzHoHO1JOdm2FDbw4xXOjJtZRDi8+7zkd3tyBM9Z5zLZV+523jx3KM351TZfnMl
         xURw==
X-Forwarded-Encrypted: i=1; AL+hErH457Q212jyDpWz5qLNfYr+p6/XxCXqV/oBBycQTbOPNQWoCVMKr6zT+dpKeNyOHj7emBeYqap5Pmqhd4EIsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl7bt76qZsvSk1Vsa6js+5ZIId2IdF2ps6k31biUJh2zdp5YSj
	gV6btfqd3MKWmhXFcFs+JfGVktv8I1eDUgjPOLauOOakQcC2xAjprOqF8TugiaurxSVtGquoaxP
	e9JXZ49kYPidHPxUgOEirzZvFmQfCYng=
X-Gm-Gg: AZFdTZf2OUq/8KAqmaDLIxQumWWpvXiqk7GvVLhwhIVrRJF5iltv5DHRlIH+zliBliE
	8IYd/ma04SovZP+r1Zv3aB3hsfYwBpOrAUKenkoO1+6nDEb0q39NBiObxaoG8ApiAI1PTdojo5p
	movB8H93aMoab/rrWE4O7q5ke4Iabcx5PQj4sqPdDuuthIjrGr33xGu3bENfRssW79jXQzM4uHc
	x94DcfHTYXgOcYOfnIhNh3Tf1+/L5Lx6NE5VHa1QjQ2dpkkJj/9YH7bF0axV3hQd1Ji7WtqpgPc
	R+fT2HUBtiq8Ji5hI0AQ8XoX7u+M5J6MNsqw7hwCr8gIiAICI0D4Yocpt8/nBd4TL3iraEnA7H2
	gC4rnmAEss4Yiy9IEigIOmfjPXwgMb1zAsN/S6JXD9nca+eQ8PGA+QbX5WRNcoW7UE6NBvAWChx
	Esvd0KZQYHLs1okZvhG0JxituGRCsABhynizmUQP7SM9CJ1v/BXgEUyU0c6DKJz9iIj5KMofCMx
	PbDgY/kLvsMT3T+9E02K8Hfid6KtyAvFLxnsTMgIMYqDWQfRZ7CXE28RYURlWnAvHEAM9I/
X-Received: by 2002:a05:6512:2382:b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c53e903abdmr306930e87.2.1797302084195; Mon, 14 Dec 2026
 18:34:44 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213001621.353-1-kylesonfon@gmail.com> <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
 <CAH5fLgh4KLsRCXBZmgQbfbuJtStThjVDag3fFyi6oLOProrF3w@mail.gmail.com> <c9a97ce7-3ac4-4674-9323-258bf17bfbf5@lunn.ch>
In-Reply-To: <c9a97ce7-3ac4-4674-9323-258bf17bfbf5@lunn.ch>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 03:34:30 +0100
X-Gm-Features: Aa3M54ojn-WOcZRjBOwfv12F6AK7gpAafjMJygjvPo2Dg3kjU6nlxqW7oycv924
Message-ID: <CANiq72kTWC-NJ1p3_kUZ6j_dau0BLmvrzymHes_NqtKDyHgEng@mail.gmail.com>
Subject: Re: [PATCH net-next] rust: net: phy: mark trivial C wrappers as inline
To: Andrew Lunn <andrew@lunn.ch>
Cc: Alice Ryhl <aliceryhl@google.com>, Kyle Stanfield <kylesonfon@gmail.com>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Miguel Ojeda <ojeda@kernel.org>, netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Trevor Gross <tmgross@umich.edu>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:02=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> From what you are saying, the using compilation unit can see into the
> provider compilation unit, see that the function is inline, and so
> inlines it in the user compilation unit? The linker is not involved.

Yeah, the Rust compiler generates something on the fly (the metadata,
in the form of `.rmeta` files) that you could think of as the
equivalent of "C headers", and some things are kept there (e.g. the
bodies of `#[inline]` functions) so that they can be inlined into
other translation units later on.

Cheers,
Miguel
