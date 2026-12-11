Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993918;
	b=ewCB4pZUoV970iVMfK+ZzguUVdwq9HD1KZxAniAzv0of+xI3gLlN8+/5Rr5tQDBqANv5
	 n3TCCV9eRSKdB699xU3uJ/6XxvcqzfjS5t9rdbbU0eCmMeF402go9JmG44sRJXnvBfckh
	 72xdW+247BhFpsiRrHLqfsRoAMzqjAWfJtjYYMr1HoE+00tzfZBSESCw/M60JnSiCa811
	 BLRRC36l8urgqDmcsCh4C+xLDbBMrEwlG+v8+Zfd657lfgeg0L2eAPYJw49OHMShVD+Z4
	 03RoNywFh8pChwRg9+xWg7VDab6MfmwR3cXruU7FSZdvPQWleUr3VdBEHt6oQqJoncA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
	b=n/sv1+El+EPxwYUHnRdhoYV2Jufr/MaBghBVeZbUgZVyVqIxN4vvbA1JYsRQXcyxXFPU
	 bCHkbMD6oBn1SexltWZFzJibA0Re3+68zbGFB3CWOl5DUG24ppXd8SgS5tWu/1WiRJQuQ
	 ab4L8vCLJjF9sQZENSY2VFv1qtgD1mABy6LZ/l0/SVd8CL3vL3PhUYGeC8jwIfF1eEDxz
	 HjI3y7SOI4xKye+UdELBCeKd63hbQYKavpujgzJ2CatBr8R1BjXjtpLa+9avAbnv+Op+Z
	 Ug9KYMHFwqJClyWAjDl8UWOxpWnC+w68U78s5zokw7q9y6YUtgowoBVecw59TzXMAtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNou0plG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BCE606A325
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BCE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNou0plG
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b022afe9ecso578081fa.3
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 04:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993917; cv=none;
        d=google.com; s=arc-20260327;
        b=Gn4xPcSMWh/KLAmiHcLWl01Xs0xkaSXkDxvEeTcgx2xPKbSbzah3YbbB+cSaS9oFr6
         0OV/0CCahJBJ4HHq9x5LeCGJmyoDcOL2sv9fukR3jAaYUtxqBdJkqQjuW/BfdevkjEIy
         LjVik9sy0O7Kg+o5LUWAHOP1pX2zoc6Qo5Iq8tXcsvGVf04XdaiEmneIIW1zYkJCPrmD
         POfrOUpvQoD+9AfYeA7o3Vz08v5vCUoceIOoKwUTX0mHdYR7toCIkDtdgLAmHqudzv78
         E8OWE0h2tNShP9wy9Hf47PfylxfUj11X/WtdaRVCcqpdeDlv9hhy+plWGV0bTgI3ZqX8
         jieA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        fh=fcglbUFmZZIIE0yHynwvqxc/dEhehc1Fm/ZYVHP+C8o=;
        b=m/A0iLr2JY1Pj/A07NikQRlemxyx2awiIRfiOBMvONqacRZoEIhImgMLHAiLXV5NX7
         GwpSIXQABRXkbnqbMM+fSz0KrbpwLX5CIzxmIqwsIb8MU/+EvBCk80ZAK/qWKPaigFNn
         831kyv4TJh/AZ/XYWV4Pn8nkCxdR45FlE+PEV2KDjLkTDDvyqcgX60dcvRru7TkjL089
         0R8Vf52lCaUzKYGPx9gFEZMkLm3iRAzPByQcVegHhGh3DBljxKYRpvgZT+HjGihUp837
         JXSe0hWKDqVBjDOHcMU4Rw+z9b2uXvwhqUQ3P1wW0qkFoJ6Yp00+x84yZKl8tK93eleC
         PN6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993917; x=1797598717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        b=wNou0plG0Qagxa2CytRFN4otgOjEXP59hnNFxnxv1EA+0s1Vy0hfaD0YxR64lLRfad
         fcJ8c2H9JRBPqn4Z9n7Ln6qpo4WBsEM6PXBwTLCkNCHocjvw8aZAKVP7IoELXMaWdog/
         uhkFjzXgdVhSs5HjpGMxhbohklkjP/g9HNhf+f6PAz9iDAoGUeHKKKAVh+00VmNRhXCK
         7yIbjtYPW735KfkvQF6O6eObENrG1Xk3GZ39ZU1RdkxFlZIWV0/wgDOebqORrZj7F8aK
         mF4ezO1F7hmAKmbIBkulUDW1rLISboHUFW01L84xOMRrq++kBpqizrYCUOgMIiZmW9hU
         mpJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993917; x=1797598717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        b=En4nDFUCVKZf8F/vt3jMqIfQWE0VkHFVdO3KT6c4yuWGjRQ5hhIxQ4/dBk8MwpacGG
         ohWYLN4E8w9ne8HvRgzU48hZtp5H0MOp9o0eXBxH5diAU8FDUto4ILBH+qMJZcmpT5JB
         jpaa7Fe3+d2hbzAZbQPqEebqNrkm8aixicBQWQVGHaqWSchKo70BXnC/ENNt+olmieY3
         +dHPNG9t0USwTaWbBhCq6pmkhuCrejbFw7XEou214c1pcKKP4xmCRv4lY1uQJEB58QSn
         frG+3NWZPuSrfyyIJIMBkKfWhWChs88OViUmxTkAXhq6exSEh9T2G0YxbMVHaCI7FwW8
         v4hg==
X-Forwarded-Encrypted: i=1; AL+hErGL+vZlsf8lSpzJcrl7p16D4KslmIiMtPpWYx0Pz4HaAOGbw6Ke4gHNNN7Amb15MVKo6IlODs5VgAM/S94gFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uENSOky43sPzc6oqAraPR8Fq1KuhklVzElmrcM4bhKh4LbzVGb4
	mgCdmGi5mN+MdLWWzaQ7r/naornj7XwULctMKxlXIO2hCO1ZTX1h/pGYgYN4i99DxhIj7wj1YVF
	NdCVx5v9J8nIX8dtoSy+bm6I5dyyTNdo=
X-Gm-Gg: AZFdTZf/3B7IJmKRNxQEe/ZAUjDKzHjaRWiKc1lmraQT6LGfjOWl+7n98WepKYOO0Ve
	rfGFWL5QkHf4da5AU2TDiyM3BL55637DyXCyia5JewJP2JXWwCw9/Wbb5OJen+C22XtGt3Vo6Yq
	9iaH2rrNwsPaK+wgH+YDVUP/bnM+v5keP2lK7bAXdaY32n4vEQGiMINYON5FUMyinl4LJA1YnRs
	FOTWxms39q6i3nEwAi/fcm4eaT4aOLY0FmhEI3V8xPsKF2EwMwyNuWgLFjyxVSokPzVawRz1PqT
	GhPkBVEluZmuUP3h/wsm8maY7eL7rr0lAPgTaMrlxWf2n8rlyiODEjfCT6fkW7/XVydUJ5AKAEf
	1g5+YGBLm2qTT+3MR6hRH/jEuYgl2UXAPOxRkM2eoHQe7rSYFR+rhVTo1PyXx/C8UlJXbAmOcMh
	62DZNcyF3w/7JpfWmeF1QjJkRY7g7H2fvketFkArd1krrANXN9OC7Kev1KoIWBbISgCOSbK8siB
	vkxr7/o+f1FcwQ1FkfYJd6ilUpZvYsvS8VIlYPM+aPqi/pNLjGaC8gi55PCFf6WM6a/qMzu
X-Received: by 2002:a05:6512:ba3:b0:5c3:9015:772f with SMTP id
 2adb3069b0e04-5c5054911e5mr740118e87.1.1796993916567; Fri, 11 Dec 2026
 04:58:36 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260828122444.475-1-nils.lehnen@proton.me>
In-Reply-To: <20260828122444.475-1-nils.lehnen@proton.me>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:58:25 +0100
X-Gm-Features: Aa3M54pnwVAPPakow2V-ciuD9B31DNaVgY5ud0e9Nl9Fh-QwihQ_larY-ZtztQ8
Message-ID: <CANiq72krV5wNHFjDwmzMGVLM7pkMYn6SoNjDfi_u=xqayz2iCw@mail.gmail.com>
Subject: Re: [PATCH] rust: of: replace `core::mem::zeroed` with `pin_init::zeroed`
To: Nils Lehnen <nils.lehnen@proton.me>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Gary Guo <gary@garyguo.net>, Boqun Feng <boqun@kernel.org>, 
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Onur Ozkan <work@onurozkan.dev>, 
	Moritz Zielke <moritz.zielke@gmail.com>, devicetree@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Aug 28, 2026 at 2:25=E2=80=AFPM Nils Lehnen <nils.lehnen@proton.me>=
 wrote:
>
> From: Benno Lossin <lossin@kernel.org>
>
> All types in `bindings` implement `Zeroable` if they can, so use
> `pin_init::zeroed` instead of relying on `unsafe` code.
>
> If this ends up not compiling in the future, something in bindgen or on
> the C side changed and is most likely incorrect.
>
> Link: https://patch.msgid.link/20250814093046.2071971-7-lossin@kernel.org
> Link: https://github.com/Rust-for-Linux/linux/issues/1189
> Signed-off-by: Benno Lossin <lossin@kernel.org>
> Signed-off-by: Nils Lehnen <nils.lehnen@proton.me>

Applied to `rust-next` -- thanks!

(I didn't hear anything, and it is fairly trivial, so I have picked
it. Please shout if you disagree.)

Cheers,
Miguel
