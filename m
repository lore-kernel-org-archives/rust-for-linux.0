Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993139;
	b=bjxD0QOlAC+9Wg56xzWY/GoUTd9lQYGxR18APPR904OIrdZpSXyeggLePzCk0kgvyCR2
	 Y2ubpgYnyt8WXJ0gzqgVtLwv27irMAFZ1Is0AyTNpY7YZl+cFqPwR1Od0rZ3LzCMEU4DL
	 jW5/u6iYKRSEQGBFRuCIsRkR6C4ES+NhXv0c/d7+k3bldCfjzeOALuGjJbK8cQOuMabhX
	 5yBtYFAEWl8O1aqgFgCRlzNd8gWw3j8ygTmXvLIrivS2I+KFuMhmYjAfoSd5z3dLPciDg
	 lOv7t6nPnToNODHxFy2do1ky2Rh423P3wo+RT6d7AYtof0LDQ8WNLsVZOOdRML1izOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WWHpIwXlOZFzTOybCWJybRm57BhnTPMmM6ouPww24rw=;
	b=fIPtZPdjXUKCznsxK4bl3fatkiJegqjGKZ0/TVmClLh4EBS3rjugSFYYIJwD8bngOzG/
	 IPcQj3LTSQQpkO5xOa2vC18MwhssuXk7SWxfOrsklYlluC6KYY2YCnl+zq5pvnJc/Ki/H
	 rZsDrVBKD2j1sDJMeTAGSPmi4D4EpYTwQ9Uv0VsBHG81ps+Zig3AbTdDqSm678d/QL69H
	 H1pFqzCyoGUdjjgUSunqP5BX0dd7PJtEK58OwseqQNbbc2veYbuy7z/NekZNMJ3Biu0Tv
	 1kDXAyU3Kk9F4kk+X0oO3rc090529lDeuVrx1eObs4BXO2xfShhgPDXOd40mOUmfvlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETVGG8ju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03279606A32E
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03279606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETVGG8ju
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so964041fa.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 04:45:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993137; cv=none;
        d=google.com; s=arc-20260327;
        b=Wodxcr5ercpj7y0gJH01QKp9lARQAOJdFuZFk2QhVVfi+xnIQ1EqeB8ttTEeW8Fr/l
         5a9nCt47i54wGkkNaUYYa4dFQ5CkvYzKCE4fBNLzWbjd5CVE6EfSXJSyVS488zRDSY3x
         5+IXLW4wYQ2PXsYl8obggYzrDHkuo3GliIs7Iq9H5O9/CpMSWjQqyooLGGP8NDsCX2iG
         FQWckgo3FZIGDY4aemt+pdSBCvF5m+77VtXUSXy/ndRqfBcnIUvf8oFkZBClm5uwXPIi
         CjTzm6oH+RCZuR9ziJ17wGLViAljgPsmREdPGsQA+fE9xMEmYo6JZqobsUnwtE2a0R0+
         PsJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WWHpIwXlOZFzTOybCWJybRm57BhnTPMmM6ouPww24rw=;
        fh=d4LjPwYhNWQdIjcqJEzjrsPhLLi59y+Hy7T4e7n6abY=;
        b=T9NLPsN4i65yV9cZLUMTL3Uf+C8lWt3Zh2ArCWHi3P9Z3FN4Lp638DS1TcKuBx0PsJ
         vEDk5Ry/iCUEHtnMSkBW0h8PKczo6BatUMtsT6zUvDw/H3M3g5ndwgKr/IgbdQzDw123
         BkjrMZOnOw8CMGWRqTSJeMhrx5F1aBjp0b+J9/ACP2Hxq538zinlSNDJJhFfpXf79IZ6
         SniYBt/yHYq+fQg7jcCiqGE9zEmEVXXoQu2zzKzt16XW6mrIP9D9xABSq0LZsyHSBPz2
         eJGLdBJvBcO8vl7s0zENqxAaSzzwmRcgvqoPNcr1hCQoR2hCONhwRenlRK+JsHhVnVMX
         pkpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993137; x=1797597937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WWHpIwXlOZFzTOybCWJybRm57BhnTPMmM6ouPww24rw=;
        b=ETVGG8juzQzTF3+5cBV9zNueTQDt7/Xmg1BRCr6WFygVa59tiRyF/N6q1qUGPyLvtO
         BV437jnb0ExE/Xbu0MKml0nd/VK6t/46YIc5k3Fo1San2Sb4fAASXV/lRI/frLZBRMoh
         inrYmckI8RkZsomF2ogwMHGdQfPGXdW7ymmUACVBgFobvZOIwrDAYSvjLmC6I7iadorH
         qMP32LM2yKAS4l92jKwcu8xE0FsjTfQT7X8pH7cZOlewU4KknlfdO7nJyC7PSX4grCDX
         1IN7RneFx1UGPdZF0m10QdCnfjPER3bo/B6JFuyJZT7dhcmAHFADvrhHrzD9Xxn0RzTl
         oXZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993137; x=1797597937;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWHpIwXlOZFzTOybCWJybRm57BhnTPMmM6ouPww24rw=;
        b=O+/pAyEYf6ayCkK64ANpn9a3B7Q5f/DExDGI6sVhjkVRfsMPYQuenooe2qvs+/F5e3
         b/e5PawSGEdFbKbUhybLjnXOUWRts4hHtZXF0119Te0WsTiFim5tKNWGh71GTiaUXFoM
         FYs9nCDsoAqOBXupfnYw5p2Q8TQyfgGswvs1IVzt2gDWqHDfNRCQCSflDdourWr2MBXf
         dy/CDNiA1FEst7JYQHIAY4qIP/3YZ0odII0vjTrIRUY3XYhMMc08mE6laKxDDQ2vUQNT
         sQ6HFI14DXXK67kCZ0djPtTZ9yR2dPUuLnSLB0FADwsVAJuYsTItTR4R02/VkZ8TX8k7
         LRPQ==
X-Forwarded-Encrypted: i=1; AL+hErGQR4d1c8J3PoY/oSrvQpwLTBIetWAlKwvaFZ2CjbcayyWY9OQt8kBz7RVkuI4WS42z2Zxoviaif2uqvl3SSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5sPgY94Zf+5y9TeD4nIKXucb7j89f/VUkKY/W1acl5+G1eoqy
	fF69KOCQ2u0AUyKJAE17NY/KtWxQDynyUFbcuMs7aGjfAc3utdsTrVgdQaRiQ9rMsc4DITYjQzU
	fn6XkdqzKbulHIVMe8RQa0Ogg6npEc80=
X-Gm-Gg: AZFdTZca8C54ZYwQfUBLECYs6zOSFp+ROE/elhKoc/4+5Wx90K8MJwy7qnfRGFucYhx
	oeMWu8AffumJF5CB6T2+H6muqFKkpg5AbSoc9cszKS0TZT2uDDTsNeNSN7xIYuK2NkyqlPtt/dC
	pFNtRYKpSab5LhLLc3WwTHEWcYXCq0t1ahlfSCkkBXa17O52fX2EMdqeTtRniAyrXDYOacrVkJg
	KPAowL6Eh5TfD7dgvfu/a+f+t4DiQX8a1y5+sCpQHjjNSew2RAE9nN2Ygw3xRpIF38U48T/iWjG
	s+I2IcEJQmO3whO/tRx1j+6DcxnhafNyRfY7DYN7MKoj2ubkRK5E5H7Fe0lAf7gJt88HtvSR3Ne
	TTChaGdRy1tgf6xtPhK7aGGkM5idN9GET2vwBNBQMzYXkkBcziQFIWjcxYBJV08vM+87s2Jet37
	6yJJ3jETsTLvU1KenbpHFHgOvfF3xKsM7xtAMrQ7z7KBM3lvIgtfsV/HWaK3Q8fx7KahC6O+yaJ
	0/2we1nkcV7Dzob9LeAsMedXOZ0Z7H35RefBvMqSr9ejsq0/vf/EHHEK7sjhHFqULMKNHtg
X-Received: by 2002:a05:6512:3052:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c5054d4d15mr724940e87.2.1796993136741; Fri, 11 Dec 2026
 04:45:36 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019105744.2943249-1-linkmauve@linkmauve.fr>
In-Reply-To: <20261019105744.2943249-1-linkmauve@linkmauve.fr>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:45:24 +0100
X-Gm-Features: Aa3M54rilAH5tlHS5lmmwkLxK4gx14PeEkigcoiR33FLQ1FlA4NwjV51t0auljo
Message-ID: <CANiq72mZSUniwq_pxkG2VSPaLnuCEwikiATqvyw3+3T_s+OJ6g@mail.gmail.com>
Subject: Re: [PATCH] rust: num: Add inline annotation to Bounded methods
To: Link Mauve <linkmauve@linkmauve.fr>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Yury Norov <yury.norov@gmail.com>, 
	rust-for-linux@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 19, 2026 at 12:57=E2=80=AFPM Link Mauve <linkmauve@linkmauve.fr=
> wrote:
>
> It was previously generating a ton of very short functions, such as
> <<kernel::num::bounded::Bounded<u32, 32>>::shr::<17, 15>> or
> <<kernel::num::bounded::Bounded<u16, 16>>::new::<16384>> on use.
>
> These are obviously better inlined, although I wasn=E2=80=99t completely =
sure
> between #[inline] and #[inline(always)], but the former worked fine in
> my setup so I went for it, we can always adjust it later.
>
> Signed-off-by: Link Mauve <linkmauve@linkmauve.fr>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
