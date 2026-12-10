Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898001;
	b=DAhJMc5FmTA7bd5nn/yAG813HdcVV5Oxh9cpFf4NN82CWrIUDF4okMICp6kn3/zdYC6P
	 hv6iXsVFwg5n42d+U6Gisemv19hvpQLtQAVLGJYP9X38hoZ4Ndyi9dSVvAAjuupyyTsfb
	 w5TUfnAnpVa2AmLO0EbaReQa21xmJOr7kk7n/eWQYRCq+YSSfZOrP5MmYVVjDczkbrUn9
	 mytHdrzeKm9cV4oEyX/Zg2SHLN6e0aknpM6oRjRQ0UTd2ton8q3OO0PZDRC+N4Kv5s5cl
	 vi7TLExDCgDzGLIhdzMZDe+nPhPdTdi0vKPoG4hWhxrYS3Wi0ecQX5Q5V+P9lvshwzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
	b=OGnYOrfr3U7rthLCFqjbGnBmRbqARLEe9lKsPwlEdZi3sWSr7tr1JdfSlzKn3GouJoty
	 6mhSfSi+Focz05zJr7qXt76lwokmrGqPSkuVVyfvV54D620EEuE5uh8RtJeNFixrATucs
	 y+/mL0R4i9WSNALvJ2qXyGpdAc8R4YT5wA7hWIEtnh3ko+cWaDY78LpxIHXH4xId58rjK
	 XEwrW30h4IeZ8psZIF+ZaaE33gCCVvyx+P8uiJwz0vc7Glskz0CKUUV8mcja5kZT6AXYt
	 dwYt0l+Urww2ad2agblTQn8fbgBi2GMDXrWj0OXv6+IkADmUXRTU+Aqo/h+zQehY+7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3B5um4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07A6606A697
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 10:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07A6606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3B5um4B
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b022afe9ecso2135721fa.3
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 02:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897993; cv=none;
        d=google.com; s=arc-20260327;
        b=aOfMQ09sjuwgNTGe3ZbcZIreJTabGvX19ZF2C+Zh4N30Zp+4gIQkyqgiM8ajJ0HkDs
         tRSeLrrtjnSQw82s0MyLmsAo95vRFZanGtoC6mUMQo1eNcIgoo9rKXWi0TUqF58rzdaf
         BKZ9UAlAKmefiP446Mb/Oo9yHDkVeVmGi8LRmRM7VUda56XLXuoHOsafZ8W4lp/wmGqb
         oMrJtG+/gRrbh6S/hS1hTxJN5Fh0kZFJQpeb4WS7/QwvHFYOE9cF4p3rDDfyrfwaKHSi
         m7xvH9Q9K2onO0nQ0ws8YK/exwDdR5HM/ejfV9IOEQC/DTVRFl7m/ksni5MoFx4ecp+D
         c2cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        fh=RcsZQFko0R1AP6rddUgwts/UDlIwBEEYzot5tPYJG6I=;
        b=LRipwIAUE936B9yVi4+fIP2JfFlXVrF5pkTMXOHxdhU44VzE8ThI8on81VV1R4JgHU
         5MKeOLG0lWnKl2EP54y4OD01gb9WCicdpjd/A/U8KEbJvRjLZndaBgqIK/9fO6zVAbd5
         IdRHwnqq+3yv2BuWwcuQZVN9ryhxmCjyJbwdf41JWwz0eZBFQGFJat2XAaQkDQ/cihLH
         R4CNI5CezkQCSzlr9WwmltWuxifLydf1PEkfV75qI3YuHhoUypbFVRdvpie3OWea3PBX
         Bsvl9vM1gFBxlhfRPG4Zp9WZCSIZGx2rL8C6RKnI6GDIEKOdskq/4VmNE+DJ5pqT2Nnz
         /5jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897993; x=1797502793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=a3B5um4BqcS5P9nsGaicjkbMezNpRRPT+sxFmfD4Weombm1x9AcBQ2LBB0k93NR6ms
         eRUghbDyJPJkRn4H7k0lw0sOnCEcK1UdrM6e7Wkrn2/H2BQ+o0cNOWGP0QDDulqSl0Pl
         EDgAP847Pwpr67Pge3VlnwA0vOteb2fEzDAnEVh4f0xFpGciaXPEZ+smLJaPxb8YXrNS
         ufE4bQGAmwltW5HpBUiWKTTlmPix4616kqY//yPJiOeVQqlHgxD/fU8gorucYz2w3BHT
         QQ7/jxvDkn4lZoOQVG0XY6pHjgy6XDWKRXewzmm5kfP8lI3hM05ZOFk3acjfhbhlQsjG
         h5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897993; x=1797502793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=1YcbEU2mioKLefHtLVPAzbyiaPQNfcoH2+6byUbZbu81Tiq91xvVn0b8jMpCelifZT
         gHlkpcCRq1T4GehxnLi/b9+l0O8SGfjwXVvke9/Ueb4zFsAOdQe0n+qmLYWeITjOoI/9
         XcTLGHxYD4xEgfyxwgumnNtGM/JHt0aREBjMEY1f25Y+klXAiKmQo+G8FH4Q3KVSwflR
         WmPqY3FMkrDfPBByK3ptTROf9JNH/1++FodaIifuN+8kRuj3+BcPJbgW7wGSob5ifKKO
         1X7n69FeeCbGdU7KntMGepgOh7LB26lHj4YlaF7XPMkdCVpKMoboKKLGTPigt+/FoN5Y
         IBNA==
X-Forwarded-Encrypted: i=1; AL+hErEHmXmt8DSMtcNbDZyFstNd0g845Tm5XsSpcwftYIfxRSowp2eu6qVTPGozjMGyilAGWFcWtY5ItiTvoOrHVg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG24BJ7yLL+anVa/gdpUJ9r7GIC+MdZjsnRks7iKNvLFSmptNqF
	p/aT5DJqFuNLK9xD7Kk/Y5PKTTQG6EjfoRlZCzNM8ZxW16CDl/zLRigc6yOvA5Ok8UNE8HsbYI2
	tARsPb/5zvsRwYSV9g4MlWAaV2FuJg2s=
X-Gm-Gg: AZFdTZdEuags0EvS4QPpY8N8Cg76esJ8ppziUoKumIuaYvENfP+Qk9sSMWcR1F1NGSZ
	b+dHlBmIDhpDTKIziCbG3bV/TayEE3wE70li+MNWKwGtiN3L1uCwnonm5V9JP/wWRlc+aT8UQzw
	KsRWBDLAZZJ1AjD4Wmk3VdaA5pfpJ0yaxLSlvTfbsdY4s+YC2HnH/0bGK8OZ5nFqb4ntPdH0/WM
	t/bIhRQAtMXkjoLNtGuHA2ObmuQx38h4S/z67WX5LEGHxIWhr883kahVHPhjq1VunnubTPmIVOn
	Dw9UwYP8XUHS8PgEHsHZq82Fu1l8+1xbhc6D/HCUyv7FPC4eUG0rNHHhdg0wx4z5i+iAToTbGDL
	CVEabXppi5ANkQVh9yObSdk61DNZB9Ce51AJbDWJUGhh3BgDV+Gx0v2Ffn8YE0JcJYPJLf7v7Yz
	sobF56Ui/5TVDONZc2eCv0gznH/vfwyQrTVsGHG9I//o12461jHrjsubVK/uzC7InAUUyDtPssU
	bWXxrxlqlK43hAdH3frL3/5ipkAipn7bRHuvsquxuerYO1qx/JtkgHf8Rmibx2S7IrJ17PkqR+w
	wvNz7EFPPQ2O7kYD1/0=
X-Received: by 2002:a05:6512:1095:b0:5c3:9e05:140 with SMTP id
 2adb3069b0e04-5c3b8577f7dmr1246676e87.3.1796897992690; Thu, 10 Dec 2026
 02:19:52 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com> <20261209205805.GA795583@ax162>
In-Reply-To: <20261209205805.GA795583@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 11:19:41 +0100
X-Gm-Features: Aa3M54ofvRIwf7oVpB0H632lMSYyDEZHYqAT752kf6_hiWbaO03tBVtElcNx-h8
Message-ID: <CANiq72kotKAMxXH7bMZpDvxerZXDw=jYFJ0=QF4sDVA7ViE2xw@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:58=E2=80=AFPM Nathan Chancellor <nathan@kernel.org=
> wrote:
>
> Yeah, it seems like bindgen would need to implement the equivalent of
> '-fexperimental-late-parse-attributes' to make this work?

I see Janne tried to pass it to `bindgen` and it seems to work, so that is =
nice.

I added the entry with a couple references to our `bindgen` list:

  https://github.com/Rust-for-Linux/linux/issues/353

Cheers,
Miguel
