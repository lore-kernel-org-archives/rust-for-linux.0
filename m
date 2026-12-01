Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144575;
	b=q9wJ7az0XYcVLpPy9xHjTSYa0ywoAhiaUabrgeGpWhlIoiuwHMbNuYnwDYr2qFBSsePo
	 uG4CE7Beu03CxTT5gXJJb9/ZqBRuKDPa81PrreW25z/1zQFoWUYh73CJ68U2Klzi1iR9l
	 lOS989yxJacd3pDxiRvYDPh6m9Qdtp1mqRF1vYb1HSDXnGAp5X4JWRsoMkQPUmPPE9hIP
	 OS/EfRjvJI/5P3FyaqVvA18tA18rsIEnGEF9NMfDg4XpjSl7S/QvqpEbXBs4fpyYDAVR2
	 +vv9Fz04Tz6qh3XdEoEzqr0pLjtm/JriXiNi65jEWQA3/KfS9y9AR3gseCxYXwXjXpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gEkgGOfcI7xU/jpS0xowPzvTneQEToO0pRifwKIcRKo=;
	b=WSripek48C06RcDRxW3I+WhigiItCX7XI4svNxvvwUnzFnwT+MCAb8+jRmxYBl0ZTvlr
	 +ah/kQeY5hai9GdzrrFjUB9770V4tBpB7eZ/MYupKEtp1BMl6N3ZovCIuA4GY4YMV8YHR
	 oIx36i1pSzDX7Xr2zwbuOUw/0XBCr1ukcHGBgKmW58PmIHoiviqxiRUpbu2DIlPlkosjT
	 Qf+MrtpQQTSKyeikBtfJykvrFzzZAQr3QHAatGNO1qWAxBnH2fR3pjllTiOJ/3Bv6I2vI
	 71Hl3XO2177oXGcBBUKt7rGi8J5jwyeZytzJcTAPy3V6dvI5g9yaa/xWI4JZL7hdd5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzPmUwh6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD17606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 17:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzPmUwh6
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so1047984e87.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 09:02:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144573; cv=none;
        d=google.com; s=arc-20260327;
        b=A93bRRHxepOLGONYAjL9+EiGlw4gbUyNB6mWvwwIWacDDaHmi0iYCJDFacOJPOgGJj
         9yZQIo9aaJC/Gx2S/GqY42yKaaqKpyteH8uBWn8dBHnEaFf0qxdJiNOgwOYGkcPvlX1p
         LSZ8ab5z+cCQrI2kh4hVg9r2lwveY5QlQDsrEPeL9LxYwIarRSw63FIz8kMjz02RZ5co
         09dVL6Tbh6ma8Tz+kAn1BigX07ZZahYQ80ExAurkv98TMgWHF7swB6L7zTik3NY8OznE
         OYwOHGmUvJPQMf/eEJGH5JYOj7HXbs06fgaHYNdMgBMfH2ETlZCK+WdGnTAP5/5KJucs
         zorg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gEkgGOfcI7xU/jpS0xowPzvTneQEToO0pRifwKIcRKo=;
        fh=I3n7kmEHKIxcvavep8mJojo4soAU6BNN0PESwiZK6zc=;
        b=YToWgG6khHbK+W6Jk6Do1byTolTbL8Tj9aVTZL9XJp5+5m78aq9kUJZtmd+9dRNHCC
         FNA0DSjrz+MshZDQcNzjTLSkz/M7qqpoEE0OGbX6NlQf/orW3Y6J5YUVyYtOMLo6dzt3
         QIlNiYPO3X79i5g1IZTQiaw8DgZjz3usvtwH4GI2oPXjtj8hGHIjjchC9use/QdNEDDO
         vK/SqZIExN5SMZuDNo93G3i3aZs5k0wey3DdRcAKedJV7yYadps6RNUTwC+f4jv58oin
         1o7V7Y0eYW5e/00CIqbgRJUqRvx0k5H/ZdGeJFJP+rJ60CrCrNxznaG3c70GndxsWpJH
         p8YA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144573; x=1796749373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gEkgGOfcI7xU/jpS0xowPzvTneQEToO0pRifwKIcRKo=;
        b=xzPmUwh6nK2jUe1orHwYOV8gaEMkQY6DSAGInOby+1oDc9FUMrLcQryuCLz6fCVWnu
         4PTGtz/EypZ1JnAPB32qSf9hjgjiVjP+gEWSLwQn527IPWgvZCfc83HjYXcXI0diDsFo
         tvyYOIz2BwB9gs4PLUd5ctEXxE2uMnIsbp5vseWDs6oRzkS5uHveKauS7J/Ebez+ZAko
         TZdMjBwDOtUSDwA1ruX2JMx9cxxvzKgZJ6UDSVA8+kHqAWwupNE3A0oi7lOmv1FOuHQj
         Q3lbyjzCt15/ugP9+Kn/Jz1sSutIQaias0WrizwbcUGNxyoT1IqX3i1bAk3oRMTV21CE
         JFbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144573; x=1796749373;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gEkgGOfcI7xU/jpS0xowPzvTneQEToO0pRifwKIcRKo=;
        b=aXmJ01jUkdWp/sCw/R37siy8BhwQParYoz4mGJvYQ4ea2GWnpEy9BMv6AoGja+srKN
         RDzirnNLNnF7v44rM8X0lkhODr7cQCK9DUi5jKGuIbEXFS5uJku+2W9/fZyJUf8vxzxy
         6Dg07oRc3bJ+RtjMUAr3Qia6BnQf8ooK7yxqzUIl42aNZkP5ED6qC40Qyxd2lvK8IGTr
         XSbSIv2pPeI/xwu2ZUP27Go9GiPezWM1tNuofJmXvAVLdN2j/D5vVxrIaSI5/LHQqmN5
         RnPWvymNWEsRSpmC7JtiHm+VPLNd91O/n5XM4z8UHRZfnxORBbftaeg3EodmlWGc/d8O
         hP2Q==
X-Forwarded-Encrypted: i=1; AL+hErEu8jxDD+mUVANOHHTuOwg84rZOCv5ZD4QyN5gb5gABFVz2p+Bo/9KmkfiW0B5fNsBcC22xN3fiH9nY99T7IQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9r16dFQA6b0+Gp95Ee0Z+ZabOnzBEP2Jdqlng6WIXVUKHCsf8d
	YiqFb7U82y26nwK5jmcWmCnGcwmko31+eSxCYhnNkeM7MHozYRuk4izGgSEOUaor1PsIXdQCWzF
	8jzREBCzlBJ3AmsAQtifwBo2QlddCTSA=
X-Gm-Gg: AZFdTZdmrhZ+bdEQHZDdVT8Ip5tbp6moWGRAK0WfpFzhgjm3nG0gExkD0daUvZ+8dOA
	ckm2CBJqKRZ4KiuS4JJ6tOjpAGzo7zQbVrlaIxZ9aJi4zduF3GaOmKZKvQ8xtavTGr6wVIG/DFv
	BmJ2CoM9HU0yu/t3tLrs50/nUseqX0wJLN/FnLIN+CPkHYqK8zQE1mL6fdOyDazb/g8thbM3RkJ
	gVZfEnvvqFcMW7kYc6x8Uo59n9Y9A4F/xDVYOWaWPGaZFBqGXCny21X8Fg3Cy4LGTNEiUoMC2St
	5+u4uOJ1TDOfx3+rFzW1yRkEEcuiyk1Bc4p1wgrAE6cpMS+jmhuwBqH1eCb1h9uQiuYuU2u2ATj
	f3RC0qdxZ9qGjpLMk3QInE3w9y0j6UhNjxRRY21IKeKivLqokvrC6jxk+XAMJRee6hfUtCW1S6y
	5/xgmvYbzj/YlxMzZzGab26hNFt+AWF729A8UflaHhhLpWceoVkqDLTYiepRMQg5rd6I5lIKzEl
	SB6PvUcSIcAPDcbT4GeVfmAx7J3HnDVrbBw7mFEUpK7cLtj50h2wUd7M93kGj0/uGZ4e8Wr
X-Received: by 2002:a05:6512:31d5:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c1bc6b22b3mr14014953e87.2.1796144572695; Tue, 01 Dec 2026
 09:02:52 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117125332.2293479-1-tomo@flapping.org>
In-Reply-To: <20261117125332.2293479-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 18:02:40 +0100
X-Gm-Features: Aa3M54oYWmu3sGBgzukIwjamq1HGFMob-1zHjceTPrMji6WCM-rQ7eIAjxV3hWw
Message-ID: <CANiq72nApmbvD8E1Bm_kxMpb=s3HAZsm0fPtuFCjWiy8qVVfKg@mail.gmail.com>
Subject: Re: [PATCH v10] rust: workqueue: take a Delta<Jiffy> for the enqueue delay
To: FUJITA Tomonori <tomo@flapping.org>
Cc: dakr@kernel.org, ojeda@kernel.org, tj@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	jiangshanlai@gmail.com, lossin@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 1:53=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> enqueue_delayed() takes the delay as a raw Jiffies, which is a c_ulong
> alias. The type does not show the unit, so callers pass a bare integer.
>
> Take the delay as Delta<Jiffy> instead. A caller that already has a
> value in jiffies passes it without conversion. A caller that has a
> Delta in nanoseconds converts it with Delta::to_jiffies_timeout(),
> which rounds up, so a short delay does not become zero.
>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
