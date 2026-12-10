Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796909434;
	b=Zoc8N8FuFBeHMqVSDGmGRhuy/oyEJSoL+Xter72Pu//fJTBmSMbUk1WSh4XwAfn7C+GO
	 Cyys9OEtvbpa17CuV2BEyHeuJpHu65uegISgEJ2nV7ytoKLgifTGeelbXGqn2ZyXuYNTY
	 G3t2T883pqWJBhd/YPnW160YVEwmcgH3pDRDUoG1kmx5SfKytgr3bNAVRKAGutlqafDpg
	 BVRdtm8A54nOQc292iCOSf/QcIzl2GET3bGA7XkTLArrQEjCz99+q+YL2D8/+B5Crwq0o
	 Y0MULrXDyNAHXVZuPL7EdNAoeHKkAl09CobofqME7u6IyuQadn3NmYc79D1WcxMNVVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FIzO9jbF5KT1Rn5Ule7HnphE4GnVfcbkEbVF4/JoR0Y=;
	b=elyOqS4x/ryVQIamNjVK7KjEnhwMKMOCwbFl3OMbq3fW8nn4n2aQadTzlkiS3Kj97+5M
	 c+jS2u1dCaNt3oe5Ooi8hWD+I+NY1BHMzexruHJDjiJZaGZnLWSuYOeSTEs58v3NbG+E+
	 8LEogSFQUrCaq9iSLss1VvRxfbBln+0oZ6IXPg//mLSfZhnXpKfU3jwoh6nBT+ZmYiz8R
	 d8Ir7gnmm2OLK9417suL78NcDl9HnWMMwtByFGRK+6llyUrxJIRVWJ+CpqMU7Tv2Kyy5Y
	 tsIVhabcGRVal2s30zhBagrxQVx1FMg9KjKhubKDK9WndSosn+TWfIhGzSFiDAKQ9Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDJsaYW0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E41606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 13:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDJsaYW0
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3adfe7a31dfso1337231fa.3
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 05:30:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796909432; cv=none;
        d=google.com; s=arc-20260327;
        b=EE/iKFLlysEWjU7mVnpCwW+pNT+9HR+lL1GuTzVocbVTV6uzAuTVrNcaBkgpqIbBOa
         mhTq4PRQGOeTRMyhxuWnlXQYeYrmbAqiMqWteIo2WWrqQs4xfLG1ioGeOnjkNbp352SM
         Ud1fGZjf1B4FLgsYKH97iSrgc4i4wCnhFsnsB5ZFOaNtfU0xJxxnY8IAx5jBPhATBLk2
         xajrUYBfdXXK+mXYLFMZcij68RCBV7VTFeRWhdH7dHsjtt1Wr+VkO8HaxLEmGRslK+Jp
         yh9IJsBdcyt3RzRzp6zCod52skPVCvkeg3wSJQWgWm7lN38YPKEC/9Bz3AdIbHC7I8RE
         rO9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FIzO9jbF5KT1Rn5Ule7HnphE4GnVfcbkEbVF4/JoR0Y=;
        fh=qCXox62mcqbno5ozc0oR4yQA9b0qf7YRPVChhZrc9lM=;
        b=HNtQoig/3bswmRwA2ycteiFIluS3bzNTJuQ8Jb2YRCzFjnkOX/KrYk8FdocaRwDk2a
         GIC4Y6Fi7gzZXXFK+Wf0YPqa78tjBgPUyqdBET1Xc02g8LwyjDzYWLZirqyvEmVoo0U0
         LtoMCrgfh3Uuo814eaY9d/EWQ7ssBUdMcAQmcxQnhd/3R0BqHZ/4FxG/86o25Uhpyf1y
         tAyp7aQdw63M05ITQcqwOqKN6y4jt+spEpPTBIY98LaSYrbHhsqixnWjnGw5QL1P9zEE
         9Mu28KdFSITPnmH6R4/XbbtJlabQGD+vAwxFtgn7w+JdPdlmMybxwjLAQL0+lh8bvRZl
         y+mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909432; x=1797514232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FIzO9jbF5KT1Rn5Ule7HnphE4GnVfcbkEbVF4/JoR0Y=;
        b=wDJsaYW0xrDk6Nrp9pu3oFWKW1xvJ6syn/HqNX4qRlXWhM2KFyIy8PQOhueNAaB+fi
         08zLVc+3aDKa6G8Xx6+k6H0VcUEEEW1sBgEXBGTc3KlYDtRdFJiytxh4lGBP1qV9mZwF
         eQi/IcX9wrSMf3hng2MFHB9a9ToYWtGzE3w+0GNDT6SWPZF33F5oLNP8FVzSYgR7eATi
         P75I2f93r5o57svwrUlJpXZLhdS0zLVgfVtStCqrkvRw8/FTiShuhescKcYbQhVU7MYR
         SZ84BHYQmLg51cENAbcgWRnQHAfP/xcpgW/nI2HBd7JnVoI9BOl5O+St00IauYw30u6y
         XT+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909432; x=1797514232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FIzO9jbF5KT1Rn5Ule7HnphE4GnVfcbkEbVF4/JoR0Y=;
        b=GlEBMpJA0jLUH4LuCBhLACW2DhqpxdMS/HbAoUpL/rT/OQkcaa9opt2WSkVEvjv5uP
         gGlnUTuGj6wIBqJ0/pAcIcx4aykcemqX9dctKwPpCT2LJYNn9flaBzQqTE3mWZ7GpZ/t
         loOdoH1oOygQiXRTcZWRAdBi9VQC1UAHX0U87ccMKmfWiKIHBXG8GcThr09pPd6+g6cA
         5i5KheQ1aI6yhSa8f2Yh3Oh9k2RQe+MgMXocSsCpCKN9tLcS/mrhLGRJB5hxrBx9N+Px
         YJ0if6ga8H3vHmt8T3rCo/AzWOECjkLPvQwn9Lc6ZQUH5S8/yVDM8hEmG819/VLh78Cs
         RjPQ==
X-Forwarded-Encrypted: i=1; AL+hErGePHH7y68BymTQjmlU8NnUDUC91MCuTAmGg6eae0CRO9u+WNSJadO0LIZhFafinzwXBxweVeCigO3MuAUy5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4RX0s017JxBvOoO79v5jbBdiAqIpiHFOvNWP/nZ6G853pFtqV
	3ER+sF1HAPHzd3FBDveZ6BN95eZ1omFYVYjy/QiWnpgnBUXhJBAMzKIuuvMKzz/FMh+HvB2cEf9
	tozBcFXaIiRND3CT/r2Hoq/CgFeIbGB0=
X-Gm-Gg: AZFdTZdguf1p76L1NiNEeikOLT77jt0BBNjidjsYB5rxCxIbGAOkiAyqO6aCytJy7Ap
	yxO2HyBH1IZyunzMapIaP4/7BjnaasegOWS9C7TRk6uwZ0BoCe5etKWpW29KNQNYLzH8uBhNrQw
	C5m8gWzdXYX0PxaRIGH7b+htE9xsbARTkbNJVCDcqpKtW2GSJ2ZUmQ7EOOXJIeOJEyL1DP90Zym
	rjppNrlSRv4e5CVLEZc1i4w1OiGDInsW1r94ffp29S4cR+D6EdJYuywNTw5ZCS9JYtaE8tK032C
	DgVyTOCIkX/RQAxBck1MlxcuDOkfhWpNGu6XzkJ+k1McyEo7IBzTrQXLsIs15KvKNECoadrMcYm
	XNOL3y5rkDfoWEGYDtZEDS28W+aBNkI4184aQxC7XkfoZ3NJq31/9Kz69IbXj1rdSpG151XQD0H
	haJH0esP+wvFuclDr4aSNum+4eZnfCPUIi33dZpN1XGUOUsRlGZLiNMwqqijK3DpDLPXacvf/5x
	/ZmCC+ZMi95i88bghfQGWzwUK6nhVBvmo9QUWu+IWpAk1lxCFX+664xZojzlLOZ6JkjJQSRs0AQ
	ol8INQRl78BCebvKtCU=
X-Received: by 2002:a05:6512:3d8c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c3b855322amr1292578e87.3.1796909431511; Thu, 10 Dec 2026
 05:30:31 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210115726.68522-1-tomo@flapping.org> <DNH1QHQ00UKC.1O0I3H55CY059@garyguo.net>
 <20261210.220618.1920756906143909074.tomo@flapping.org>
In-Reply-To: <20261210.220618.1920756906143909074.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 14:30:19 +0100
X-Gm-Features: Aa3M54qU6gmciCW3PDUKJJg_9isVYXVJ6IohpkKiyA1W6XHe3C0e8AThM0wCjfE
Message-ID: <CANiq72krWiQ1KzkUvEKYpJdrox-rWhHL0=rq9r4-5SAGWj+3UA@mail.gmail.com>
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>
Cc: gary@garyguo.net, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, ardb@kernel.org, arnd@arndb.de, 
	bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com, 
	dakr@kernel.org, daniel.almeida@collabora.com, guptarud@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux@armlinux.org.uk, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:06=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> The attribute changed when naked functions were stabilized in 1.88:
> `#[naked]` before 1.88 and `#[unsafe(naked)]` since then. The minimum
> version is 1.85, so we need a Kconfig symbol and `cfg_attr` for the two
> versions. If that is fine, I'll use a naked function in v2.

That should be fine, yeah.

Thanks!

Cheers,
Miguel
