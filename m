Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993021;
	b=hEXKO3AeypFdHwe2CWYD/SvvT6RNQ8l8CrEb1wFL1LExEo4wt4gBXiPWV9ARSE4N5Mn2
	 R51YNrcZjaKoNgHgdrRa33LxdiLjRf4j7lyZZSBlarXC2PU9yAZHm20XIhrdEfc4u2SXc
	 l8Mka1/TGZoE4w1Xtk8X0/elsmcmMRFTdgAmEd6yn5CHx7fQ0Z1+x4JX27gk3Cigz7+FJ
	 fRf2qw74vDEevFzaqzxlEaThVzLA/y4TlYK3vJ32qCaTP66QFgILgUjiF49w5YACQomvl
	 l6/T3Za6StIL3m9p7iZ+VRJNjIGBvvEH6RfS9jjcTBMaGetd//WCCb2ZqBNJhu7l80g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pp2uOr6cXOqvW2NuMy6I/HhYTqs+95DZDY5mLzMAX4k=;
	b=2iN9qzEi3C3zskl1B33XndCNuwJyqJ2hR0LOkzZnx3jndGsPlQOZDjSftGIsYmw7oVkN
	 09ZGgxupBjZ67+XmT+c4wT2QmQrvMxd1elMReXXF9w2rAPozxflns7vo/RZ6rMHtNmvl8
	 RfV1IXRQEqdDWug/bdKHjl7vnyD5slK5/3jxeXqY55Rp4Hcfm+0fpDF6R7Gp5YQMYPiHJ
	 yk1JxYMO6K0cSSkySXcZe6c1tGsrIHPnZvS9/PP4yWS7UyOqdXYjmmSI8Z6/XHmTOCZYe
	 QfKjLQQpwWzYhYP26GISnqmWYpufFVSVda9SmwiiLyoiT5NiL9uni/nObBBT6X6x9NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q6/1uc/T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36CC606A325
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6/1uc/T
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b033c5a4bbso576091fa.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 04:43:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993019; cv=none;
        d=google.com; s=arc-20260327;
        b=bgUnEnhMkGm9xGFOOo5xbeCTR1Xlgz74/arfYOsL63PWqwxwd/c3iOo26IjJuwy2wE
         who1KzSN1lnDDFOP75TWvh5mSZNDiLzwQaCa0BxUKg28OluANbvMBiFSs03hhs4H62Gc
         uIrUXuAegviozudE4NXzyg1BcM5JhP7hhvEgl6lvGugNPO9nQT2R9XL19bnb9g3sbWQc
         Hs6GsWKajoABX/kaEEZ9ilaFqdd9sPfgRJn6jvsLUfB7pN6EVtqM1hVYDkkDJiGR0vPM
         Cs654ZPgSdfxzJ3M5H+Y9bflWxOQL0ctEIn6fc6cUtMVkGmDyCA5Qri+IqHQ/loUyseg
         YI3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pp2uOr6cXOqvW2NuMy6I/HhYTqs+95DZDY5mLzMAX4k=;
        fh=OnEzuaxB1BV45LZci8py8IHavgNwLOkm76hrTlmoD2s=;
        b=Vpv2zNUHXpiBOryXTwfQ5OZ5llPPex8n6EeqClCtzv9aYHT94k448rZvNnhnKNx/PP
         lSCNEWH3xR/Gp5IYLyb83G7zrY0eujSuEsCNAd7wj2o+FfLlA9SVmDxSPW/D+HiAdrru
         xkhPkOOArbag8W9YcNr6ENqH6ho4A1mJJX09SJy+gLQiMcq7BpgwNE8+jBUrta35f/n2
         Nidv+19Jk8fRdGEQfXVI2thCnrSmxFnYPtxQDAqaP6rM3SC9LWiRcrTFqSUkKQQfTibk
         9camhLMg1pbMqOBT24MvySy4ficxGpl6WyDW3KDn9jm87Za7oHPVguGCJTzego5EgGN6
         /2pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993019; x=1797597819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pp2uOr6cXOqvW2NuMy6I/HhYTqs+95DZDY5mLzMAX4k=;
        b=Q6/1uc/TbkpeUC0hMHRHeaHlqDoauvQ9zoBql2JtB9VPeEScNv6SV1JmK5rANpEdnm
         O0AYPvuDxmJ/vPS/teFyKqB+kxit2wcErU4dAmr30G9/m3Xv0FejP4CJHDkRVvV2pQ1X
         Tco6qGNcgB7KIYk2VIyZfNp9YUVudA0TYMDhEclUFoDfllTerB6vyuPRiVF7Z3k7WJb4
         WqmGA2RGp0y8TffKQX4wHkODTdMQqsUouyt/6+MZbVxqBN1sXONYPCGv0EoolOkXcFks
         Eq6faMvI+hqGddM1l6m16uopGQapU15X9PEaDgHvRUvbvacC3nydzI+poCKOQwABtu5w
         H1hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993019; x=1797597819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pp2uOr6cXOqvW2NuMy6I/HhYTqs+95DZDY5mLzMAX4k=;
        b=lK+pLHy0oV9pwlflRp2vmoR9wSwh433vj4Tmt+cRIx0XYL1jZXCeelTkn+kBtuaPMB
         Avk9ab83yrPq5X2sVl0sUmsBXkzaVpeOhyV/JdpW8kz1ddrLSAY2C4x89pcaPD/G0n8r
         QaD5Z/PdL/4wtriW9KeEw9iz4QvK4C4angrCAtIHAhTcf0lCvZKjDWvGtb9fGfrcK8+v
         qdlvlUAB4bEbK6Ic+qv9rTDsBlSxQPxi+UGTXLw/G+5ytxy54am8OEmjEac9+4ZXguHb
         rZ/P9q8pbjo6Iyf5eF4eR7ElwhukOnaKqkMsTbC4CChln3Wnn4330757h5laC1/Tyq/s
         Tq7Q==
X-Forwarded-Encrypted: i=1; AL+hErGTcg/2vfwmlKyX4tSr+b1c+K9IWiGeIhI+VIgQhCDUvbBVaLArPFzfIUkJGtZ1Uvjh/m8+ORnHvk64v732KA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLiWalsuHLb9w+R+bQvRBH40DuMV8os6wE2m5Fr0XrxdIZ9BN3
	wihMIm8VwhFfXcOFibnLyGRUBXs99bN0g3jDvt1H3gU4PzYzzub9NPiBealKgV85muSlfrobBqC
	LpSG+AcncbXtkZ1Slk9k12VeAgeZfLfU=
X-Gm-Gg: AZFdTZeViJI2yfYe6kcsx3x1VZCxFWt7JgnnAONymVS2La58zUSz7TH110vvV/QfZIA
	UQu6gm7D1AjOQTKz3Tj9StV1BFom8BGtkSNcqh1kF7Nc5irXYkcD6GYZght7PPsLJCASynpKlSU
	yzNHrlZl4NRgKhySmIZ5PLHNhrB92B+QJMY6AmqwSfzFcih3o0Wm6RXdwhk0O8BjBGji80KZeOc
	8Y3YKdI0ahqEoFedyBDVcF08AYftY6ffiB0HNZdFzXEYvDDOgwhRZn37AQ5tCFfhdnAGTyVdr4Q
	BHOQldEwCJKIfXrGG8fLkGHw0M5F4D3hyvb13PlxiGmlv9ZhGX4xOlnFnqJDr8eBLginSMWdGiy
	1WO91ngpZpSJuGX5gybD6orUONZqQEE55DCB1W4S1FjMjf4ST8KLzvT2QI5dLNbDG8jwd8QZgpa
	4UGi0mmTRQkgpi3eLjg7GobydHq/MYxuIL+0eQNqgiq7Aot7MuuKy5IQSVCB0O75qhILcepBgOG
	LgC72GdMETLFYG3Xj6+O2BYCJlwqD++g2gVnsBT6EbBnDY+q32rEGNb89vbaMN4DEECvMUW
X-Received: by 2002:a05:6512:a96:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c505568bc4mr716690e87.6.1796993018609; Fri, 11 Dec 2026
 04:43:38 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184615.3706992-1-gary@garyguo.net>
In-Reply-To: <20261210184615.3706992-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:43:27 +0100
X-Gm-Features: Aa3M54oDAzFNgbwsj35wC_fvD_7BXQusVADGWxak1U4A0LyktuaRYRvCFG_iuMo
Message-ID: <CANiq72m-0Esz_RHjxQLGBonRA_1n4gD8--Q2rjxyh12SvycVYg@mail.gmail.com>
Subject: Re: [GIT PULL] pin-init changes for v7.5-rc1
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:46=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Hi Miguel,
>
> Please pull these pin-init changes.
>
> This round is mostly cleaning ups: a notable thing is rustdoc rendering n=
o
> longer place `project()` everywhere on public structs even if all fields =
are
> private.
>
> Self-reference feature is introduced in last cycle. It is already heavily=
 used
> in the DRM Rust tree; and it seems that it works well. A small issue is s=
potted
> about Clippy giving a `multiple_bound_locations` warning, which I persona=
lly
> classify as a false positive because it fails to recognize that these bou=
nds
> come from different places (some from user and some from the macro); this=
 is
> fixed by normalizing bounds to where clauses which I think actually is cl=
eaner
> anyway. The self-ref feature is also now properly documented.
>
> Best,
> Gary
>
> The following changes since commit aebb7274476403040d582c61478df8f4a7bf9c=
d3:
>
>   Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/Rust-for-linux/linux.git tags/pin-init-v7.5
>
> for you to fetch changes up to 98b967db628db1ecb25441201c47a8af608663d5:
>
>   rust: pin-init: internal: normalize bounds in generics (2026-12-09 14:5=
8:15 +0000)

Merged into `rust-next` -- thanks!

Cheers,
Miguel
