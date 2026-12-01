Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144991;
	b=Gr8eIRX+U0CJW+RvUkQEzQtBhiSLawU+yMFaWCa70LvdgbPrOxHwCOCn7Rq6xG0raQdB
	 iqP4LrnzQRuBEeIkMR/Eo6/dHPyM0ybztpRw0XvdO64Fj6kLQPF/d6ZSg5Ca+gsCRKAsg
	 UaJg2SzACm4nnNigNo4UORIi8rmTsrZtFAtgjmgPZ7qgt/YD7XCl+KBbvBJu0oKzNKTzW
	 VKa2XOvcJsCl0/dEd8nQBkHLQ4xM+8D6pnAys/DVVjJjkZ5ZZAXPmu1ynqtrWo9C2HsDf
	 8PgpPC1CYkoNkg6/R5MJ8Cy4vLThglLNC/DkWeZ0r356yw5R/ItGn86VPsCNz2gduyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
	b=wMdAMdxi0qsBTKcBt9xE2RmhbkPPTDnRN4OFsyLu7oKZBgSo6DzfUdhNHiJtYltABwsX
	 bQY7IrFKzAg3edIr6AdxD2wCoQrzoR4BqArqOaztnntLt2oZJ8zi2m8IfsyZmoxjoOkqi
	 TecOZt4iNt32oKwxLx2DHKNQwYV+awMVZ/17WJZ9C8BTGN71W4685aGRVH6Z+4BgGklDu
	 Ivwzv1c6oD054jkg4o1LWOLRj75GYqHJZcpHYIw390VtNra3SW8EF9IHAWuhwACyHlZMi
	 Zv8WHtpKFXxXXxy9vvkxunfM2cpF7MBwKmSlrpeJebHoJcS8INvKGCX/Xqe2Q++xOLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2NoJ2bl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC228606A330
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 17:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC228606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2NoJ2bl
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c14f7768acso9859284e87.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 09:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144989; cv=none;
        d=google.com; s=arc-20260327;
        b=iQs7kD2Q/aD7iaR/sUODC46mEnD/FeyG8/S22RocciXuQE9g0SBcuffpN+dDNFjWU5
         8db8HcFuoezCrkn1LEQFFCBCWyghXKCx99gqcNHoTg1dC6DK+AMO2HXD9Aq6/C8WCqTT
         buJGYd84DgrGffc8EN3ta1xxRyLrzmT/EJPs/16XC/JA+ZUjBG0yGxW96hC85h3VbzWh
         3LhXQWoRK71KHv84L9Aq35pz0SMX1xY7Xma59yRAy3vlnmnK6o8ZGMa1HKLkEA/t7NNA
         HBPB/FfnjrdJhViVGOhNI+GkAzzPUFTWyLa70IW/oc++rmz5N6jxE7aX+cGlljxBvFda
         TgCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        fh=YlNNsm5bPGXh+C9tCAPI+857pW0Ec29v9D7GcmJtj+Q=;
        b=IVj9dXFrC30MRnj1Xp/jWXDdPMU45XTxHFYXTFptTPlYncXJhh2j9ZgQb4/F+zeM5h
         HoKs31vVLdW3gfG9kr9UCDmdKW/QKc3+GIqQQRil8sHqbeCJVJ/AD+4W9GdQDUF0BmTh
         CXamv9wAOGdkq12qthE9xjhlxg41r4sPmnQ7EUV+IKzlFI0Dm0odcSrE833xBa3a+bxo
         2khUflUWexV03GKN9pF5qKwRz/aUlrQH9gejGsJkv5M0hByPZhmUoGAmz3mi8WLWu0xL
         aCWugi4sq7TfkNCCRPAcn3ECXH/pfDG08HU072MhUGbyMcU/4mPfmHXaRDf+uqkBgtVt
         EuGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144989; x=1796749789; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=V2NoJ2blKFCgnidm1NAmp1qI9vC9ohy+sy8SzCov3aZ0eq44NpOnuclimRUEo/krnU
         oeGrkGIjHc9MRPPwEIsMdCfit/WTaTk8ryuO6Jquwn5scdYK14uWyt4SUecs8yU2NY2e
         yx3PV7fsPr9fyIPcL12XkvwQ07abNA9ppP+/xPli/eWQTShSEGmFewkbFyt7cMIGogtT
         Pc917o2piUoyqPtg5gc0BGPcNQ5xaRk7KVRVkjICHGffkMtmcnbW+p3K404Smqnj6XYM
         9MjW5AOE797f8mDusP99bZRkdGhNCiUS6JWHb7s+5i2GP35A3e8yAI19GUui/EXvT8xN
         ixJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144989; x=1796749789;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=hf/00ANW6RGd9rRgYCYTcI7HbofhnB5WYJkblBG/uiTE1juZFyRgq3eV1xsgLJcDoh
         QWWtNVgxoYZGu3krX5ajUpaYRhboCyHgezDo32oZugiwwa4N/2NbhARuIfBSokk/1ITU
         ckeFN9SI0F94WwhMM7EqMOTFAhjR875ulgsrxEveRRw8OhBed8g0R9IJw9gIeBagg3ss
         O7pcIlYCAQ5iBeUGyCJFa98hbCAmXXHlojdubvgyvyOKeewggJBKZFOXzn9ieI0sv3HB
         4WzgPbTC7TxdYivoUo3nrCNNfTOrLcjn8YxeuxBH875sKHdOw5aKOTPO9ZMd1LiigEJf
         lS7w==
X-Forwarded-Encrypted: i=1; AL+hErEMWTmGNE+KO8fZSqX3FqIQttWF29dHjzNfbx5bsHaswOAUlDvdtwxnkUjuuzmtrtK+EGIfFEQFhpTLleLs1Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OTB6yBOsqPtP6n7zXONJkK7BuqVh65TOUW/iR5+gmMRkdJ3yr
	KQV+WVajNOnxuVtPzg+DNm6InII7njeGpoSpspT6eZTtFnSQ1hhNBW9Q69NwaSFfaX+5OCfhs2/
	MVsC6+VqfD7oGdegwbmgAUYQLU2JtVjY=
X-Gm-Gg: AZFdTZfDU5jQjY5RRrW/Rcen39+sbj5qojjWzvF5Tu8m4dU54ddBTBTdtqbcS63LE8G
	oyX/ISeStR4eZMWCx9NeNKxIxxfc5uPs2FtByu/82j05/29OgmkcVEvW61ewQd1ImH4Vt2UDdLZ
	vfY38KwxXnDWSPeuODQCR03qlEMddw/QpyPVrBPbVj6/zt4phU83XzvZy76p4Ze0WMUK9MTU79+
	0kixsfum1YdtL8d/AJmkqB6H7rYE0z9z4U8RYQgDGCplsBycxB39F38Tba/tgWOQitU3IS18pDR
	hJRJq3DD+q2gXVajyaMX5hWaTda5UZZvVBbFR/RfR+KtdmtcyG50pOcovKgf9lH4tSk8bkplqaf
	axJ6obpLBb9TY2YXPVPl536IlyN+1nriJz+TM
X-Received: by 2002:a05:6512:3054:b0:5c3:4bd9:3910 with SMTP id
 2adb3069b0e04-5c34bd939c7mr3191831e87.44.1796144988778; Tue, 01 Dec 2026
 09:09:48 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
In-Reply-To: <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Wed, 2 Dec 2026 00:09:36 +0700
X-Gm-Features: Aa3M54ou8Jekbr048mk-L1KbZkRTYM1R8WaIZBEMfwKN1Wzl1ieFrKImazr32ek
Message-ID: <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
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

On Mon, 30 Nov 2026 at 18:42, Joshua Crofts <crofts@kernel.org> wrote:
>
> On 09-Nov-26 16:57, Muchamad Coirul Anwar wrote:
> >  create mode 100644 drivers/iio/position/as5600.rs
> >  create mode 100644 rust/kernel/iio.rs
>
> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> Would be good for you to get Cc'd on Rust related stuff for IIO.

Hi Joshua,

That sounds interesting, and I am available to maintain the Rust IIO
abstractions and the AS5600 driver, though I am not sure where to add
them in MAINTAINERS.

What do the other IIO maintainers think? Maybe they could give some
guidance on whether these entries should go under the existing IIO entry
or a separate [RUST] section, and whether I should list myself as M: or
R:.

I've also Cc'd you on v8.

Thanks,
Coirul

> Kind regards,
> Joshua Crofts
>
