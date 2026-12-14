Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288857;
	b=yUtwugwMuX7M3TYweLHgGmSPchZh9N9KgjC6uFjz9liy6bZOrPNQdLBAWYaXAmiYzlXc
	 y2kxIiD4KIVWCjoQpevB0QRQpk463qSoK981xVQnCM3ocj2OB6XzNafEM4kYZpGbrfCxb
	 xXuoks6TeLfiJVZQziaoAIziiK08LmHqO4jcHubh1jnriKbVXmqFOYEM0BMssRxsVHlct
	 zf/L75LrklA31fkb04cdeekGzRsGSF1OegZJzkC9lK823fcqkzOCudF0u4/2aXYOnDiGx
	 AtKrifOoSHaBwoxB6SH9420azz2mcR+htDO5wgRZI3x8UlhhMRMDyb/ofIceEJDP3Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
	b=dP2+uVotw0j5zRzLhPo86pVvhYkCVewfHbu03Yj7tNrdHLQwqvHBv3mJo3cnx9AyGwyA
	 AlR2bwPLuswDQtSOzN6BH16U9qBfVOFA1QfidZD7lPTuIWs7yio/5Hk+w1+uyX+D59dXv
	 c3Nntp1byl1pX0DZ4OXqv33JwqOWXWUTWqRMcjaTj5k57TrKup3qHcLwWO2nkYeM/BMHY
	 dIIontG4i3kWV/M8ccTtdYIjN+PsMtUqz0LwRFY2HAqGovi0X6av2yiiIIQnfTOgjB3mT
	 47zL8FBV+/7NbdKURPkRnEN6UkK4Y5Q1fgKk/9WsRFYbygBK3qXxFuC1prbw2JYj0ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvG6g6GC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12108606A321
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 22:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12108606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvG6g6GC
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso50926f8f.2
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:54:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288855; cv=none;
        d=google.com; s=arc-20260327;
        b=q3lr3NwarUyGySyUmPo4FtqGZc2b8Tz+DtObbVSImJzvczV2s4XLuEz0dM6UeWQ94F
         arsGQ5NNOoPIqowq6RcqZOKwrZlaAzQbTA/nFbAKWhQVwDmeJTnfYz/4HtOXWpS6CgML
         jTT0M2OswqnxXl7cSVYuoSXu4f9PrNBnc2q27wejL3LACVpyw02dT7X8nDJACXZ2Ac8Y
         suXpXXGqy18c4UhNL5P2HL+c9VowzX01hKVxI3HRp/LT3BYtozO9QjzuT5AUCb5T2aQe
         iDM5v5N3+Atl2R1GJVLOhbLC4Av1xnd9ZZ2jfMZR1R7oGgMHAgeHR1Ahwl4ECtVZYeDV
         4d1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        fh=Xx3lQJ6Y/l4MF3E5ZjsnbWl+OBhVnQW8XWjJhhsIcL8=;
        b=GNFLfhDOHSq/XQUOpyyW7KWtTlnSzwTKUa3g+oNDGlnK9x2pTGKAS8sfanUptEyoeU
         QPivDX7KxftoZOrp43PiG5TT7rWF1vhl1rulNlu9F+5AVPkKi0Pu9rt1kpDaXjG1ShPa
         YAcvsGyktJcklqTADL/tD/gYjRwZMXN+b2RneLYMTbAceNTqmlgU9EgQ+ZXKIXt14ufi
         P/A8nfTRLx5miWwSAD/grNWqeuqNJafwzBttlaNJwT1e9YnQD75Z2681XddVT4cirOSf
         kn0+OG/Z9isP4DnjxV0pYmVGf5N2HQe0J+orTgmaHpy3ScU/zoWwvdLUpdsOl7qmF17R
         5rGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288855; x=1797893655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        b=JvG6g6GCEC8kp5cxd3Kz/ikcVzSkBtb9oF2pmu5AErgk19TfUiwD7GI200S8k5FDgh
         PtTRfdp7WXdD/C+YpQkHx1BYhsQjN5eCb5ApEA7bnqQIKhcHrAcluMP9YTUWO7UBw46a
         lC9VuXzpmoOV6WMLNHxQSz8+0Tt0fZgVra88bpfzWSUqO2AsNxSuviwiF2tfqNAEsojr
         fEjwZewQloW0k6GJfrCVz56TzmCLF6S7olFPSRvpQUBbkPZWaxDoreD2UgeKfSBzhM1u
         dCQAz0kX7IfZHs5mEzXCIIjA1qW6Uqu/Q7aIWmAQ8Mg5qUtwTvy3JwaNPLYAGJa7GdKZ
         BjJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288855; x=1797893655;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        b=M1szD6Ge+z8E7s2+RARHfMBY+INnNWIEqn2sM6E2wE2L9t4XdQ2mnVH1SnOAfoaxaf
         0Wl7M5XJKkh7SAmO157jKBTti8p+tW3Jg7UOLFLbofIbuqYmga2w/JQF2NEsmXcNpT6n
         RtbwlymjUFd3Z6YZKVXG2Ac0RdPztesT6KIVHetVff0rz6vJaJXlhBRg1E1wZbfAsh4X
         yoaQnDt74+TYFNCq8T3osnsLVQv5N8l8Asi+yg68hGt1hhwq7wDym1sHfczzKWMi+7fz
         BwJ1iuvQY9PfKHLyVvue7UQBkDb3pIIU2Y2VaVQb5PeEuoJMQJYTu77fgI5vSjTnyNLl
         G+gg==
X-Forwarded-Encrypted: i=1; AL+hErHI0D91yeR+f9c2w8nGHTMpq4ea254ZNxBwhhQuQKEBOZx3nXgKDX1ZPGIxQbqk0eFmGPkjb5gxAZ/TwGAF2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEy5vTpj5kOozJnRgD5p6rRyRfFrSFvsJ4pmWz6U6a0e7yNjW7t
	/6b2Z/n/S+wn7JRPqB5N6AWPOci548i2hd28h6nVMNK6zlKGQkjgjSq4260La/sUFenyibJUoPE
	Cjx4sTYrWurrS9hQwn4iPZ90YffjIVSDc8MmqLTLC
X-Gm-Gg: AZFdTZfP4E3YQ1OMledrrY5nx/A5nWEe/UlKg6vLQ9I65FtsJqpP6NeHbePpEI0S1vG
	Ql60I/pNUg/G2aa+ykoVOwKk1TkvzXvsWQSCMwJG7Kkm6v6V9D5bRqI7GKMzQ6gNPAnD2Pc7Ztg
	0C5n8QwimTSt7zqXXbW5klKyaFbUvGvjvepcDLNt6MZJ20VaLoA3Voz1+nSkMHvp+k9VFe0zI9N
	Zt3dtrk9XH3CbLEPLU1VfzyqosPTAJGCdv03bwCMELtUnOdWIAtexVPME4hQDAJZEKNMPVH6k2+
	d6HBwj+GwezQNOl+polnuDnM/mzMVNFX1wLD7jpOWneCoCA/KzltNuzMzdlUf2L8l21zsvn+01e
	9SfqRY0zt98EHdldGQOvo60ujojuQlB2+Z0Ff+VHo5eZoZ3Tu7LYGvuzMpybA/ZYQFwcequYc3h
	FCtcsCeoaa3nABPUvjqXJrwKewNy3v6qReoARN+Bbslfd3wqzFWwtTeTU=
X-Received: by 2002:a05:6000:22c9:b0:4a6:4f35:336b with SMTP id
 ffacd0b85a97d-4e921f24cdfmr247047f8f.5.1797288855131; Mon, 14 Dec 2026
 14:54:15 -0800 (PST)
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
In-Reply-To: <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 14 Dec 2026 23:54:02 +0100
X-Gm-Features: Aa3M54rvMzv1pgliM-Kxt0O4k6_uc16LOvma5HKOXOjMhK1Xsi0OCk3Ip2qEyJQ
Message-ID: <CAH5fLgh4KLsRCXBZmgQbfbuJtStThjVDag3fFyi6oLOProrF3w@mail.gmail.com>
Subject: Re: [PATCH net-next] rust: net: phy: mark trivial C wrappers as inline
To: Andrew Lunn <andrew@lunn.ch>
Cc: Kyle Stanfield <kylesonfon@gmail.com>, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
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

On Mon, Dec 14, 2026 at 11:04=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote=
:
>
> On Sat, Dec 12, 2026 at 04:16:21PM -0800, Kyle Stanfield wrote:
> > When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=3Dy, the following
> > trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
> > vmlinux:
> >
> >   T <kernel::net::phy::Device>::read_paged
> >   T <kernel::net::phy::Device>::resolve_aneg_linkmode
> >   T <kernel::net::phy::Device>::genphy_soft_reset
> >   T <kernel::net::phy::Device>::init_hw
> >   T <kernel::net::phy::Device>::start_aneg
> >   T <kernel::net::phy::Device>::genphy_resume
> >   T <kernel::net::phy::Device>::genphy_suspend
> >   T <kernel::net::phy::Device>::genphy_update_link
> >   T <kernel::net::phy::Device>::genphy_read_lpa
> >   T <kernel::net::phy::Device>::genphy_read_abilities
> >   T <kernel::net::phy::Registration as core::ops::drop::Drop>::drop
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::re=
ad
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::wr=
ite
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::re=
ad_status
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::re=
ad
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::wr=
ite
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::re=
ad_status
> >
> > These methods are simple wrappers around C phylib / mdiobus functions.
> > Mark them #[inline] so callers invoke the C function directly.
> >
> > After this change, none of these symbols are emitted when running
> > `nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.
> >
> > Suggested-by: Alice Ryhl <aliceryhl@google.com>
> > Link: https://github.com/Rust-for-Linux/linux/issues/1145
> > Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
>
> I don't know much about the Rust compiler, but for a C compiler, it is
> considered bad practice to mark functions as inline, since it takes
> the choice away from the compiler, and the compiler is generally
> better at deciding than a human.
>
> Could this cause us problems in the future when the Rust compiler gets
> better at inlining?

The reason it matters here is because the symbol's user is in another
compilation unit.

The symbols absolutely can and do get inlined without #[inline], but
without the annotation, Rust creates the symbols *just in case* a
downstream kernel module wants to call it without inlining.

As an analogy to C, this is more like choosing whether the function
should be a `static inline` function in a header file, or whether it
should have a forward declaration and be defined in a .c file.

Alice
