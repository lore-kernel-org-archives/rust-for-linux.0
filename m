Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029912;
	b=ooawoc/3Cq7Croj3HYwYiWVdECL0Ldg7gtUx+bLNSooCmY0Cl18hQXvTJGkW/HITWWgS
	 EJ9VRwHaJaLYI8U+9sJh5PrROJVGMXVmhI59XUkR1IQYj++e2sWEEPcVr0iV7jsflAGy7
	 6W1oqlShmOqSTD4T5GoYE+NzP+eourzIOpohUI1WPZJnUwgh5DgU0R6eDmp5YPrPWobjo
	 EgrHTpufQN8McfpALpepYsZhsJ4bhMvKQA6GOmO+phfBKel3OtjK1hW9WDe50k0R7U5fr
	 BIEJlsc9XQbaJjfqIuxVHyM+HLm9Jvvdkprw5haS+idYR0DHRznamlurRhY0wWlCJFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OGAvpUEkaVkO1fygeVUjY75hv2xb9iZ4OuhDdS37Yx4=;
	b=KLUxhGPvQZS6Bxe3bZTAEsfqxwKbiqz/tL2/0o9kvAHVjAUio5gGQRI81qXbb8lK+sX7
	 6qzvgVo+ozXOiTeRyhZ342Ot6WzvoerJBnImtNfxM6psk1AqpB6fNznU6brgPCeg/hMlZ
	 wqvH7e803Th5wquUTQFFBTS9f45PF290N933xzboDvR0Z+S9IPI/xgiKqMYCZ76KO2daK
	 96nki7SPav0UyG65nZQLjD1oZiWOf4IkLbr36XNxgCuOLTBiXYK+GZF6h0ps/Kch0b5Rd
	 H/Rw/SrAqbRxg/xsGMj7SkmW0EAuJw01cU5xMa7YPuUFY7AAFIvwawrBRa/EW6ficsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvjN0Tsy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A596E606A331
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 09:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A596E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvjN0Tsy
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so6183602f8f.1
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 01:11:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029910; cv=none;
        d=google.com; s=arc-20260327;
        b=kptQZUpY50cR8wf/tdZGMMGuRiH4y4Lc7a+H2QTc7b127nbx6RJ60xCyNdXZtjf+h8
         5hoEMIfQiTj9OByn3UA19Rg0LZvvGptm+OiggXNtWCKVE0moy8WW/UUkdZd1ZJJg9H8G
         SyI9PH69LPMTHRfVzkVgntKJADRayCcl0TrTQYleKHeaVerShSR50cheZlHCVevozELf
         vgIIYwoB8H0W39wxgf6/UtTWlgcD5A00btMqUIEeVPzA53hXWyD/j6PrmfiVwrGbrrI2
         9DJ5rbLO2WdGeAykgBgCTrQ1cgbWPdcbHJsX6+6aupRuK0b5inxDoXF2SM5FdcGmC58h
         RpRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OGAvpUEkaVkO1fygeVUjY75hv2xb9iZ4OuhDdS37Yx4=;
        fh=mjM1hVPEILZiWdZ/B4IWxqHPL92Tjwh64hGjAzOkipI=;
        b=Rtnm/Nwl+eAkzkfSxpFMriAVmzyADqa0JPXLqKaH79I1lLsGbTNn53BqEGAazXBcSF
         QTyCpCacN/yiBsFjSB5hnBMYtGdg/KPLaBTFSngWGZl/reayXgYJ2KxzYaRjCr8FxcHQ
         rt8yrWzvx7FrVkjZlArej9lWIdesamLAPIfNBxNq2N9YZv4ok1b/eXLZ3iHc1U0SkHN1
         Mb4H4ar/Xr42KhrMDgTCu7jJy+HWxxS04GnQdlpGxwGDDx+K+RPRDPK1KuM4Prpoe3W8
         fvZOGgmlumxy01Duy/HNkZ/XczyUqxQlqoEbDH4l5Orl6aW6foOkt9ac3c3MvG0h0Wkp
         bXug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796029910; x=1796634710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OGAvpUEkaVkO1fygeVUjY75hv2xb9iZ4OuhDdS37Yx4=;
        b=JvjN0TsyE02BMEVxMKOx9VkO4wc1hW0xpT2omb8j/nPlcxmuYZPPo+93kMUOd8jrkP
         53WxBcXiZIXF0G5VW/1yuN67QM0WIJEwcwEYlKKddfx4vMnARSRbkX2cMFcGehDH/5Gk
         epfd57hwbDX7QYInoPH6KteKAZBt5eR+x9JGbfn5xSo9JjM2igmHvHOIQ7aawA/XS74n
         0rqG36VpCxPwTBakk1io44pKKJaLH/nWqRRUpmNiHDdIdkZ93bYXurzWAzlW1AhIszRX
         I505oLTIFr6Tm/pgZz3BSoM/8PVjrdfzDtdVDDEIvKl8BeoNu/qWnobADUjRaRffaKtF
         Bzug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029910; x=1796634710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGAvpUEkaVkO1fygeVUjY75hv2xb9iZ4OuhDdS37Yx4=;
        b=S5ubDacfOZjT18PGunHn4qExuTD0muKNR3keHRjRj4YZiKE1yluaSBi8uZT1QoCaF8
         iymZEpoubrDY/LaFGARrhAhUwIJq+mNbC52OuPrw6YQmRX7Mnh6VRaGVmYCdc370yugx
         FCTxliIjZ717bLUthLlnZL9O5fmvrO7/W1AMsBstKSuTJKqTy2OaMG2tBxM6TemsuXo6
         1qbTILVmYyluDrLdu7mob9iGvc6z8T6Uh/ozt7vgP2NXVR61iRFEXl2mS3cJ08sJ4y85
         0gDB5/W4RxP0vxIXzgr0xou6whNNSLL53KusT2kryXu6u9pjDpvbsxBKowp5KMngp8dG
         Sw2g==
X-Forwarded-Encrypted: i=1; AL+hErHOgA/O06Qt8cepNnoB0vAY4jmCsxE4ZQrYI2I95Z5brY6Jb6tbaEyVQNziSwRwwyiOfdtdEMHrGjwvfVs49A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/pxMvGH5YznRYLdc0QfkwykVJncih82d9j5VjA7XjOXH/+wbnY
	KtTUl+/m8Kd1UOWO7tLZCmVme1S3z4TJP66NH/XfsfD+Y6FE39feHHEcQXSY7yoWS9UA4Qk45Mj
	onHgfh4DgbOje5INPHRZAqHFYLq2N7cVqRiD4louE
X-Gm-Gg: AZFdTZcA8R6xgSX0BmdVz0gxGI+OqtwxGGgNgfVZ53CsuTnW9KukDJQJJUQkyOFr5R/
	bKxmdC3QqI1Q2Z5rvfLMG85HjTxfJH09EWVgfx/WDXeLPpWrMP/c/00YKrDmI2Jte9JDiuDkCjp
	B2CT8UV8bTHMNYmOh7ac17EK/2tkoO7mcOy1yvycB1ZS6GHC0JJgp1CCMW4f9Fm28kN+rdGnp+6
	++6Y6g/kmG6FM5tKoe6tMGQPObYnnBj4zO4MN0VOyZ1g1F9NFgT7nPSOp+tGE1elGjSNlmVDrBf
	dv6mfGuPEp5Exs7ZLgo7KIKEpWGqALNL4W70fCw92QpdhjpH1TOBPr/IUZEFlyBJ8wAE65KLC63
	+8CoX2UtNVeAjF715HsgAGbDRVAqIzOuTy2LqMghm7P4vPjPosUPJcLEgAZEalrF5coet8l7PnE
	z69mFwCWif/e/L3lhK/QMwdzg3W5sAxkfesGXiaWzkyOcu
X-Received: by 2002:a05:6000:2f81:b0:4aa:ba0f:c1a with SMTP id
 ffacd0b85a97d-4abb683bca6mr62028484f8f.40.1796029895142; Mon, 30 Nov 2026
 01:11:35 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGdLfDcLoYY+TNb7W0=_skPY9f4D9ELo30csgkRS+8gXdRfYOQ@mail.gmail.com>
In-Reply-To: <CAGdLfDcLoYY+TNb7W0=_skPY9f4D9ELo30csgkRS+8gXdRfYOQ@mail.gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 10:11:20 +0100
X-Gm-Features: Aa3M54q_joTrQGZCYnRuQbw3B0OtpALT-5LHFUAB8-xPQcR5hLDQyqFBPWKwQ-w
Message-ID: <CAH5fLghMN5SCB72_xhA69aQm21MdcUe1TX_J8ojayDqj5FY4wA@mail.gmail.com>
Subject: Re: [PATCH v2] rust_binder: unregister shrinker if binderfs
 initialization fails
To: "Poil Zero(Shengqiang Zeng)" <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:46=E2=80=AFAM Poil Zero(Shengqiang Zeng)
<poilandgginchi@gmail.com> wrote:
>
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
>
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Poil Zero(Shengqiang Zeng) <poilandgginchi@gmail.com>

Seems like a valid fix, thanks.

> +    /// Unregister this shrinker and destroy its LRU.
> +    ///
> +    /// Must only be called after a successful `register`.
> +    pub(crate) fn unregister(&'static self) {
> +        // SAFETY: `register` succeeded, so `inner` points at a
> registered shrinker and

This patch is still broken by gmail wrapping.

> +        let ret =3D unsafe { binderfs::init_rust_binderfs() };
> +        if ret !=3D 0 {
> +            BINDER_SHRINKER.unregister();
> +            return Err(kernel::error::Error::from_errno(ret));

Error is in prelude, so this can just be Error::from_errno().

Alice
