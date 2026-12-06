Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565390;
	b=xgoakWXgComSGUsmGw2Mc3CACJ4rT2sVbgmXc8aEEvjh88vUHRvsk7jfbfdQ8BLI3Hhm
	 R/bsvU29EPCJdtOw6uxt6wZT0bleMlVXB0sf4DigdL8Q3/I+dveWCXp63vnw+tJ/SAlLj
	 d5Gix24I4QSi0JHTkcDOUkmIwk93DrkCWti5VG05CwLc8mBL1skDjTJUVGVtXCm4d6Agw
	 I7tdLJpeWJDMI3acyv8JedF6pRkNVQ8MHtIRWGLFT8/PU0b+DPtpDyt7Jhq9eMxA5OpS0
	 5VIn9nPSKp/nAqbJ1cG7uaE+mybICAQ2gml2xfn5w3eRIjqZT9S2bumFKSRm1UlWsBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
	b=MUJdZYhBmI/PFZLGY9PxycUyFRfteXuDC4anv4IWLgA4yXteNI6ZIi/+ph79y9L9ZpVQ
	 a/siPYeJVNAxnkiKc01YbGVkHvRWyOcoADmRsyvQ5h7z6TzsDIhprYf6onxVKCZ+z1Bjm
	 8jruJI7w3VefoIpM6eLTwHiGgHjuwMS2tkz4e+7S67opsvbQc5cCfMS9GjYUdOVb8DueD
	 NXTJkokNxIQzPFu61bjnT8FPLH/7yOuCUVs4apHb0CBBeTuUzW2d2IO+QGqG4YhpGmUL1
	 udPSEw3fvdf9SFvUcmoyBQOzVv1luIHqElMLFQPQT+MI/Vm1Q/hcP8NbPFEIFeIYhdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Z8JwArI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4642C606A321
	for <rust-for-linux@vger.kernel.org>; Sun,  6 Dec 2026 13:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4642C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Z8JwArI
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8629ef8613aso975012a34.3
        for <rust-for-linux@vger.kernel.org>; Sun, 06 Dec 2026 05:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565389; cv=none;
        d=google.com; s=arc-20260327;
        b=cQKtC+jR7rV7Uil6bRu8x8/3w5bSBMNsLITYr1H67zXg7/PBZO+l5RQZQ1LYRbAmoO
         omrknqRhanp52Puxaa5nb9c7LhnUceXvQmec3Nt/jVaz1Lj2n82dZfFfGN2iKdigMpYs
         yEyAGl5qAPgL8wIFBOS6TYEIIxeoVndaG3bxRbhUQPQaOv2i+jLw6Drl851CHOCKmHKC
         /PPlnkIHYBvyoGxWe4QUH6ejJ7F/8ZY4b2luCd3Ha+DRfJi/Ox51K5Q86dSVBrWuku3E
         003x8Q6vqGHHDPRdnSU7DbugtCiWsmcCMBz0TtTKy+y6vVQnGhxD0ldrsNMeCznAh/RV
         v/cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        fh=OVedUWn8j1e+vcMW1FLwWIPCKiQcVprNGKm0dLLV33I=;
        b=KwgZ/9SbuaqcB7ab8Kg/aoh/+rEoxLzZXEqLzaD1FXHuAzmel9nb3rLMlnD2gmE4Nc
         MbPt4C/GZkdOVUPA5hwFVakyl2x8pVpk7EiBCDCfRC9YF6dmP3T3RarZZkZxoAWu+3O8
         90rsO2TTnIjNh8pB08sljIo+ljzAIZtd8s6aXkyh2moT3c6DpRYJI43aA9+dJB+5HDR9
         67fRxYabFlI1G8LW0cye4qkqAksvZF0TTSEl8tjMH0owBOiZy4PLoDfY6MQTTna/t/AR
         Ft5k57H4G3kFU9BCTlFoy3SQvZR4360l6ITCEp8hnJWXfgHzRa1dMuzY+ECan6v0tOSL
         1jpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565389; x=1797170189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        b=0Z8JwArI6UexZyRI3UiUZUD5QqnRdGD2ohXo7QgN+0vk4SGmnjopJgCs6LoynZlFzX
         iwYYF2RnbM8GevOVubCQwH2cOo6ipizpwbWNVhB4P0o7qcYYQu6MufChpEnFoLp86hFd
         EsnPZ1Pdieyf5gf9UShmKbkBwPAHyKPNrYpS3BQZN5NgMeKvxN4wwgcfV/vPAYRZip3b
         pkdVpSXgiuVzEzVAXBFPJ3Zjx1XGQCvIVyW/zhJLLpy04I+qQsJmsCpKHNXSVPaKA6F/
         fdGRMxwsNzzX0hhu/P3urT+1KTVobVk5btQ1tPPozcSX+cL+KxsGVEI3WeiNX5Ux238e
         buwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565389; x=1797170189;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        b=hDpvbACit5zxWlv9zO8flblx0nrALPx5TY/JufC8cqYnEPkGh41E3MG7+HmzJySzil
         FIAiI6CTETnnky0DCzQHoNJB4jB+mXMMl2icq0dR+kIHeMpGTekLb0w2yFZ4v8nmgBKF
         ngxv8wMhignqnhH0iG7OeZjFFov4tqZeNcZD+3BZnSoB6ztTb+KOJpGPOTAl6vEVS8ia
         0ZgbvfZaE0SR4deinhZlIXjRqDGWklft4j5q7wejcBDX18YuQYMiAf5ok2WjVLR7UJTB
         7j+ZsD2OXn52YtDDtCR/h6/fzhC/VNrQoOMxyZR0zTw9cOorN9v2/V5Ka2mzeHKAYqCL
         moiw==
X-Forwarded-Encrypted: i=1; AL+hErEAfJEhISy3ni0sCVfE08TnJOoIoXliUeUbog9f/2OIy62wIHNSscIAdkXuG4TYphTZoPWMQAYMgR0svJQWlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8745S3uQ6WIvbWLOQieUFwGZGlxtZw9S6sHcqKB8q7SokXTd9M
	iRMEJoNgxEcBeQtGIu9r8YiqTiB2y7TBMHPcdfrgtf5iDxc2bI9r1ZTe/p9HPn22zmhA4w26er9
	t1tYmmD2mtAlVcnVOuYxIGoW0Mp04G40=
X-Gm-Gg: AZFdTZe4m3wvWru5vCsMBrS0X66kAT+J0LGAwJXyUYfTiGF4c8eGf3B67XS8UHwf/4u
	ISjQOQ0dAR4ICx8tSwZ3nK1VjXkGfvFBAo/ecduzSRVDvTy4mdk5JwioN0l5LyWm08qAClPhrQ1
	MJwWlJGt27h3b/KuhmrMiSzrP/mXcZhloeDSqMH4KJAmvOp3xPiWi2b/+7f+4pfywo4s/0Ur/zd
	/Ceh26bVf5huHjsXZMu1zW52vYrszSDsj8tTDpZnsG66iRz2T/Fm4g1CuNOjue5f+Xco87Mds3M
	yI4pWSfeH3F89jp1q1htiZYAUYQe+7fQOyaBua+lDlsdmjF/g8Kl+lyZZnmgm4mnXKXdj5IkppP
	pfx7wwKWGfZfhWYKiFfUQhgcsGreE09Zsict3H1BD4iPuBnst9YCht3dG2GBfKRKa5vAnkzF3CZ
	ugC+V9G8CbDOZxvqDxNIzmMyArM/8TiSzYzm+YnzJ0FVjzx5zmzhoaup9T
X-Received: by 2002:a05:6830:2683:b0:80b:6f52:3629 with SMTP id
 46e09a7af769-863f891c5fdmr7973021a34.1.1796565389272; Sun, 06 Dec 2026
 05:56:29 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-exp-phy-rs-maybelocked-v4-0-16f9a10bb579@gmail.com>
 <20261126-exp-phy-rs-maybelocked-v4-2-16f9a10bb579@gmail.com> <20261130.185431.878720321458571811.tomo@flapping.org>
In-Reply-To: <20261130.185431.878720321458571811.tomo@flapping.org>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Sun, 6 Dec 2026 22:56:17 +0900
X-Gm-Features: Aa3M54qZMjeZuozwhmwN1Tq6p2x-by8hvN0JcOGl4Pe2WLhsaZeOjT0C5O1_H3A
Message-ID: <CAGAB6641jTt-M4tQLHweGge69kq3urAehKJwwQn2QcXUWOCxog@mail.gmail.com>
Subject: Re: [PATCH net-next v4 2/2] rust: net: phy: pass &Device to suspend,
 read_mmd and write_mmd
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fujita.tomonori@gmail.com, tmgross@umich.edu, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch, 
	hkallweit1@gmail.com, linux@armlinux.org.uk, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:54=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> On Thu, 26 Nov 2026 23:08:33 +0900
> SeungJong Ha <engineer.jjhama@gmail.com> wrote:
>
> >      /// Overrides the default MMD read function for reading a MMD regi=
ster.
> > -    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Resul=
t<u16> {
> > +    ///
> > +    /// PHYLIB calls this with the MDIO bus lock held, so calling [`De=
vice::read`] or
> > +    /// [`Device::write`] here deadlocks.
>
> As sashiko pointed out, genphy_suspend() also takes the MDIO bus lock.
> Maybe say "methods that take the MDIO bus lock" instead of listing
> them.
>
> > +    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u1=
6> {
> >          build_error!(VTABLE_DEFAULT_ERROR)
> >      }
> >
> >      /// Overrides the default MMD write function for writing a MMD reg=
ister.
> > -    fn write_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16, _val: u=
16) -> Result {
> > +    ///
> > +    /// PHYLIB calls this with the MDIO bus lock held, so calling [`De=
vice::read`] or
> > +    /// [`Device::write`] here deadlocks.
>
> Ditto.

Agreed, I'll fix everything you advised in v5.

Best Regards,
SeungJong
