Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727183;
	b=SKiZUWt9SM84SEzAjUKuUKhvRUTKdngq3xICf62s4mTLOq4Pld8DqxV9h1JumqLa/WMC
	 R/VWV6qkT9p1OdZdIuKph5AFJRbkE4z0euNk+mzPvL86Gthmq3q9ALuBx7aqDfYVUP/uT
	 GviDZ2cwVIGtWW3T91u4LEwq+3f01nrenRw/BmME1Q8sw164/TQc690D0vur77sKlai5j
	 aLCzbKi2X13zqOQ0jsn0I8paKAh5kLZeAmuCIqBq2TVfBocrCXEq5+s7UjRfWt+ByNXTG
	 MlYrpmZEUVVrfjTCdhOWSXvNOS9NXs8Ipssy569P75AySZ6VpaUcyz3FHnGYA1V5cGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y6F204cyIve2ZaV5TzfZE0BVQUG4BtOwNwaaEJgUzOY=;
	b=JlGRZBmdVCqccBbvyoUId1AgUx5gbQ1YEm5rxJ/AlOmiSQ4RKzAf6RjmFk42PSvkw1nw
	 mjq5rC7KaCEpDPi/Zfc2dAp7/bPAzk3BnhqQHQhLLQyuzsNYT1Z4nNpVrTAnpL0pL3ySX
	 R9eSajvE/THXtqAUruvFUxLdl6oopV4aSYvwDqUvu9Qf/cVOhVzfGRxNUfaWGkCP+eXWt
	 k4bn2kwqo/QBY1HX0SrtCXB/5T6NUpLl80i5FWl1lUpVC7H6JN/G3g/MWiHcFLMY2ESAS
	 DKnKy1ZWNBEdw/seAPJMndxbDAp0IG68izMfJ99DVlDwbICXAogrHwLr99fxku6BdIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImQUvikk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2D5606A32D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 10:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImQUvikk
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso3691411fa.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 02:53:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727182; cv=none;
        d=google.com; s=arc-20260327;
        b=NlaUQTV9w6/GcHVC+9cZiZws/YkyeQVOoA8qzd0zhruOqV5Ufv7y2DYBSxSQODsSyf
         tuAPXhHfCIKGe+lvxy/EC+4OFf0VjgNrjMlKbD4F+klhXEzu21pyWLuWT8V2vqjj4BIH
         NkU07skODoA2DqaItTduZy0FB+qFHjq1ebvGKo317S4tOxMeQa8ni1Pxp5ChE95IcEm3
         ShPOmd4BFNX6bQncXp3Xu41g+ECMy334h2lHVbQwNhxl/bvc33qTYhZE7pShAtilPGM8
         6kaFU0RacPLib+OBqO9hjtV1e+rcb5rQfgjBGtLbNcbCGcqbg3XQc1wlu6nbtEmG01sK
         uCxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y6F204cyIve2ZaV5TzfZE0BVQUG4BtOwNwaaEJgUzOY=;
        fh=ioWTm7aEBCvm2Ql6FpnAb30sNTxmIghnYl+pXJx/4Ng=;
        b=mp2HLQamG1AQuVIQ0KfuoTotVdlbPPIQE8yjINlLDNG4v2C+Qwv58wFOEJl7L4sLaC
         VcqocxKiwbVu1cxuf5l5oNidA3MUzd0gWNBuPZpIUHAhmZTVSCj2rliWseWQhqySi+c6
         pUrwJEu4OuIxx0PxyVrxMnAPTMjpMK7oQnf5lTIwfvwxG4TaWcXlM4cGYEHu3KRnRm+C
         2k+X9COS+EC0/Xh0iPmwca2BfFVeG+SMJ0OxK9cv9xwliYwCXWi42syjjJcPIDKPyWYL
         su8tMGWD9RqOlC6ElTBR3S8zeiUDQbwYyab29SLSPqOCmv309I1CgaBzWRLakrX/415K
         60kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727182; x=1797331982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y6F204cyIve2ZaV5TzfZE0BVQUG4BtOwNwaaEJgUzOY=;
        b=ImQUvikkGwEOMwuXrxdovJN5XOKAtR9SPUo5K9FMA/uxdpYXj6IQzyM6wCMXSkN4v8
         bq8i6AQIM4/YOwXV13YN3kKlnezer0TVgiD4jfH0Z0IUHYjevUn9HdqO5xi2/14vrLQu
         OibLD8GLUuT0Q0zjpFYCa+tjko0+T5NsGGuc2W8+MkLtYriGfi7sDBOMM5eATHZzqC+B
         CRcOAzqqreMwicw7IdFs3mcoBwtfBkYHfmtroKhtEBcTZ4/1G5IsvbgxQiEnCZZl6+9W
         RmMOwEWyXu3Q6UUEbaM5ZwevfZ5WRcnIf2tx5IXZGCDMCrCg4qutBoaoubWNdJlMGIhR
         RIzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727182; x=1797331982;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6F204cyIve2ZaV5TzfZE0BVQUG4BtOwNwaaEJgUzOY=;
        b=WQ3eNsH0AdGgmWVWFuz2y/hB0NMjhLXbYBcn3KEHKpR9FhJDn104UcP0tEj221cte9
         NCAcV+AqMufZdSX3A7Cyiwe8u9e8HgeThb+mRtn9gJt4Vqf1IHHnzM4fd4a2KRbf/YjB
         4Xl3dEAszxPrYILWErdosGSnayzYRj4n/Gaf20X+c9hH0ao5WjdFYZhOMcBcvuK2FEnC
         1D1wfjb0jNxJ6QXZY9IUu66H/OcjdOuvYs6Yd3z7P8D5hjZAGFwvyQpkcdq55Nd+3dg3
         RJtSZ8GKDvaah5RdHpn/WMqlOVRUhhJGh+oIh5gZNQOWuMdoUXc/Efg5KaH6vOcjl5BJ
         01yA==
X-Forwarded-Encrypted: i=1; AL+hErFDYQj8NZRhxEDVQ0Kgk2bj70KSkAkY3wAndOhUaWDSgjMt8z3U3wpSWYuf8jeAzs3PfjszZE15RdHrVzb9MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJl7kfSCnRf1zcEj6hT+N4P0adOwMW9RfNdYIenrAzhn+NQuLD
	jIFtNw/6CXxOdJ92IwLTuD1tBniF+ke3PvQX6uDT81n4gLrCfF+kKr6C8Sn5QVb9gAc8BtDAJ0S
	tp7AQR3QOh21/1N7QolbyspgeJY2rml8=
X-Gm-Gg: AZFdTZd5bERqv0cxKZ4cue/Ryp/unhnzOVG58mCauj3bPBh5vXviwPTAn7Hp78hPhgR
	cr9dC8yTJro9sWwxaG8IRB4dOYUrSVLNgYvJSv0iVkskozFIG+KMbg7ZgEfc+yn4fXkwNQCLZki
	Pt7DY/+WvrLEASrGsMlecyoNwy0EXTJU+7zXeyfPDg8VVWdSlf+9keS0Rg2vcsl28+uSa67SbID
	ubLnAU332cFiss5UXVqus4W2UIHrwDehD1IXySey65PcQubcMsr5yiaHC/wZvQgol4QZ7wPu37R
	LsjXn9IexhSPnEQOao5tkx1DUuuCZ1nhIrfvuaTEj/2GDVVnzIGhxg82F/Qsp3SW0ix8W9BbwC9
	d7JMcUeyG+M9msBTMu5ewBT0iQ+jUlz/fSLbGkrP4JmM63mOqrd8VhMCxlaRPrZ9kfgSebDgRAj
	s1eysWT2QuN0GX5ynwxOjLiIPkHig8h529MxfeqMxnHQ2qSDC2qd407TPKfCr6WqT9DztyqmEYf
	ZxM3U0CO7gv4yb7h9q2zq2pdHh9qniwKhkTOPq39rK20t/KG1f1MEIVbyReTOgUpjPPrgtY7S9A
	FAMUHBGvKuuL5b0DCw==
X-Received: by 2002:a2e:9cce:0:b0:3ac:dec0:158e with SMTP id
 38308e7fff4ca-3b00df59d1bmr22655201fa.2.1796727181459; Tue, 08 Dec 2026
 02:53:01 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
In-Reply-To: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 8 Dec 2026 11:52:49 +0100
X-Gm-Features: Aa3M54pcQhZxzPEXAT2rIOaBxKJ6cimI7Cd36TXb_QxL0UdR3MjghKCt_GvBDF8
Message-ID: <CANiq72kAntqRsFqoqN1MO9WvxhAgzoQyqfuqZ80JWvci_MtssQ@mail.gmail.com>
Subject: Re: [PATCH] rust: num: remove narrowing `uX_into_uY` functions
To: Gary Guo <gary@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Yury Norov <yury.norov@gmail.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	rust-for-linux@vger.kernel.org, linux-pci@vger.kernel.org, 
	Gary Guo <gary@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:18=E2=80=AFPM Gary Guo <gary@kernel.org> wrote:
>
> From: Gary Guo <gary@garyguo.net>
>
> Their functionality has been superseded by the `cv!` macro. Thus remove
> them.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
