Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660941;
	b=Qurno8Rjc+zFHCWqugtzhYr44BJ7QHBNzYFNESET3tNvwfZTFEjU71PJOSeS9iOBJFrL
	 pv1WmWZiJatV6HgzjcdGAL+GeiPqjkvjZHH9S2N9Ha/FRxNHy0t3Q+HFEe/iQRN0cUVFh
	 UZuSaqSqtn5JVu2JVUER+TiAgOyYWCsC4SIOKaPkOo+5jsOEv4Daqs6I2toYYfreQg3ee
	 JERH7BSjc/yBL4Dmq53sN2tREI9WXUeofUyQ42YxDSb66kBJ20+bQjQK1sdsdwOLTgyzg
	 +XUujRjNyRFnLte9/Whv30WeVzSx4VI7mL0YYWkEaSw7FGJ6CQ3iDeY3G97019q319g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
	b=VCgHGo+9sHdJD2YiZsPzByz5DERGnWDsEY8ATN8/qQwVXQaLJUBgivAhb3c4F5Iyy5tz
	 gxzEBClgAiawRrgihMsEQkiw2+yT/LgbfuR81xZap85O+aPPg70d9uTAVANg5dkN9EVeR
	 qYpuePFo+WBxcutMR3Megc19B6w5zBoLepTMUWtQKXOTM7pI+mvJai2Eel+dGlqFVReLV
	 GxsjZ4rTkBwHYdmyD3ngiOjQMyZwsoshg5L+PviPpNjb14VCoRIWpRH0JiVcT6yAL162A
	 1ikbeWOn3IU6HfPsqNYahoiTMAOlIHQ/fmapcpH2Hwetv3Q7fCMlmaCRvuP25ui7Y2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzEGMEUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEBE606A335
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 16:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BEBE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzEGMEUO
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so25014811fa.0
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 08:29:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660939; cv=none;
        d=google.com; s=arc-20260327;
        b=po6fxRatAeFGVhQSmXXqYgnyNpRItIDcKA0RglwJ/qavMiDR7yXwBNCxeZVkupn0Qn
         k3h8hNK+l4s9Ju/r9gW39ZNkRcLtVF5aDZNI7sL/jLrbBrhxNHj0Dy5C78prOuF+oC1Z
         4w0knBgJQZvDAx3tRkddg4oPX6RlYZ0pd7Jzlj7RmFflW9s/kshO5Q/AXGSLK31bW98a
         /Hz+PkBnR6lQjdETzZU7SaOW39oPlcZbrE1kHdjNM0w8cIE4yH2eqPCIitEXLce4s+oi
         zpJAnlu0seRPp29/JbQE86BXZ9nFUacQDdHKHvhwKzh4DhebUeaRWCI1Memt3Uu/mUch
         K2IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        fh=qOgjzDAUedj9c1XQYYiaN3XyMnH6Y2ameZkiebbRLAk=;
        b=FKer0pXeRY/TP9pB83pHVIWPjxAHhUrVw+AhHHFArsEs+FuqMTGwK/c92+19icq1rt
         IyGpH1rqM/o988/LM/IUScgNQAAjayG43nYgVnQMKKe26Y9xft3kemEnioFrm15hIrms
         bLCjf0B2p3q32mHvH20Fd3eQT9oVDTiT5OOnMLwkiOlCkM9apL61WdwmNrtbndszHc/L
         YiVAvnTZEhMrtwxrWA4JNZAiGPQs4t8AQh5RUs6EUPUChNnaNqqAZNala1OAe2ro5irL
         qlX3Y2AhZOd8jYZZxTdTrPGGDuZlULsy7JeU17BCTVpebp4bDHYVuUPZZLg50nsmu2Em
         vQHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660939; x=1797265739; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=ZzEGMEUOXlB2o8q/dCEMv0x7nL5JrNuvTWBNRhxdkz+PQmcwa/IGOi3qW6GNT61Xc/
         CDH/14BJKYkhY5+noCR9d3EYN+IqztY3dnjhrhuiE5OwXbaiHs0qX5CChQiMUop5h0lL
         71BwypRvYurcuHVj1j51pyRA72/FvUsV6rLy857UIkfFE3Q9EYs7+Vp5kKWtqi6awC2o
         eDokRndDFRH3X9SpUQSJENdH8tkpdHYr8+sU1qW17B1+3rQr/dwzTGP9G8iJxZfNQXC6
         xrx1lj+Ci+hixo+oHTRzy13b7pXOR7oBSNMUYCRLZkeRvIeZuqlIkG1TMvx2fCGyGJEf
         zRVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660939; x=1797265739;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=hiv4MXZSuxPZBP4wBq2yTbdfQiunPogPsOGYBEPS5B9RvzEqQ+o34t6Npx2ptNLNR1
         DDajHCls9EP9+lazLqLJm+v0FteRVnY8GGZ4rjpqvOD93FTtdvdsnPNbRgNxHHP61m77
         WI0Ci+pfdxdNFozqLDvr8B2p7W43/Z+e98f1gCzEDlUW1zKzR71hDfnUh87PT97XjCWR
         UMcwZN3R7wjJeFvVyONCGomw5I0J0uAp0wE4xW+/zmWrqyjfLgUFpZyec6Wx29GtrNeG
         YJ0LmZSA4h2QbRLJAkUP1DbZ24PtSS/evADLcvNYrFjbuHkt2ipfR/OFvmZM14qjVoiu
         Yh6A==
X-Forwarded-Encrypted: i=1; AL+hErHzIpFETLftkbg/RyFjzjyHuDs97bwkpbuKipKFpI3xSxzh0gdlOjAss5Jrao4ulCt5uQ5fdsNXiB+SE9qfig==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIF03y51ZyXhyUCGIb+pWZIWzcbCb9H+/ytKbOZhHIPJEIwwDE
	4BOdNjGtyKRf7VSnZ7CMo4EAJzzAE2Gqrnp6yyku9NLbdIrMPfjw+80mihPtoIIeEWK5FxysDB1
	tGdSU0qGl/RMEgpdVQOgPlPkzZll2YRA=
X-Gm-Gg: AZFdTZeVF3uU8hRVCp08ryv1EgC+8bwa76WCfg/VGkxPbKiA4rhrt2VzrY0LzC3/tx+
	VDeG1Bh69kWHPfDoQ2xJ/od9G7Z+vXqKC87iIJX+jodMLnrhpFLFTzbAsqvaBGzFHpXBa+QBg0v
	HAotCi+osZb1lpJEccSjADijF6ru8Zou/6v/Hxvb8mhQ0uInJB4Bi+LHjZp7G+W7cdrf2TsmXbq
	MGluAhE2ayJXKWmEGvZSU/I2uRN1tiC21VnntcGDY3urjL80aMsfp9EYwdJr2RS0pIdI2KXOAmS
	K0/rltFuUcdd5m5R4gaaF3VK1L+oe+MJSpJYsmAtHuKiOn4P3zzgKwtQn+HBgM+YAkuWTEPby1Y
	RW4J0NOHeV9RIZO8bN/z6vvPBC3Xb/6A7i0w=
X-Received: by 2002:a05:651c:a152:b0:3a8:380c:9fb6 with SMTP id
 38308e7fff4ca-3b0044f8906mr25296781fa.28.1796660939263; Mon, 07 Dec 2026
 08:28:59 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
 <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org> <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
 <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
In-Reply-To: <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:28:47 +0700
X-Gm-Features: Aa3M54rk71W5JCA260aeQiQBd1oEeQKC9kEvUM7WWvgXlFOMagI6YqIiY_qth-s
Message-ID: <CAO26r3R2NtHBcc-m42XLvhxucXufDne=hd1mS_b8wNbh-=6+UQ@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Mark Brown <broonie@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 17:01, Joshua Crofts <crofts@kernel.org> wrote:
> >> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> >> Would be good for you to get Cc'd on Rust related stuff for IIO.
> >
> > Hi Joshua,
> >
> > That sounds interesting, and I am available to maintain the Rust IIO
> > abstractions and the AS5600 driver, though I am not sure where to add
> > them in MAINTAINERS.
> >
> > What do the other IIO maintainers think? Maybe they could give some
> > guidance on whether these entries should go under the existing IIO entry
> > or a separate [RUST] section, and whether I should list myself as M: or
> > R:.
>
> For the bindings and Rust drivers I'd do something like (only a suggestion):
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 02015eaec312..9f4f09dff554 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12983,6 +12983,12 @@ S:     Maintained
>  F:     Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
>  F:     drivers/iio/multiplexer/iio-mux.c
>
> +IIO RUST SUPPORT
> +M:     Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
> +S:     Maintained
> +F:     drivers/iio/*/*.rs
> +F:     rust/kernel/iio.rs
> +
>  IIO SCMI BASED DRIVER
>  M:     Jyoti Bhayana <jbhayana@google.com>
>  L:     linux-iio@vger.kernel.org
> @@ -13007,6 +13013,7 @@ F:      drivers/iio/
>  F:     drivers/staging/iio/
>  F:     include/dt-bindings/iio/
>  F:     include/linux/iio/
> +F:     rust/kernel/iio.rs
>  F:     tools/iio/
>
> Shame I don't know Rust, I'd offer to help with maintaining/reviewing this!


Thank you for your trust.
It is an honor for me, and also a great responsibility.
I'll update MAINTAINERS in v9.

Cheers,
Coirul

> Kind regards,
> Joshua Crofts
