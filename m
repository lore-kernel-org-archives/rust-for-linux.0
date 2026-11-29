Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966814;
	b=v8nnFD9ei4CKltEnkt4gw5ivCOF0Qunt5r4QKpERjVCmnks/lXn/c3zcUzNjgcG6M2Ey
	 BvI3yXt6y68z0ez75VURq6Euktb17Yl+JdVke1k2X7hyHfKjNJJ+mTa/+m87bkEIMnTGv
	 OPRmWHFBWseyEsu/savAc5d15MW5MDBvI+0lRPp4engTzcW62vGxiBQc/IwYL6Zkymjv+
	 yvNf391wUnjOh4ycpItO2oF9LRY+bJ5W6C8opI/Lt6qIWPSuaAkROeYFD0tf4qiqsvuBV
	 1MeoPo2exg3SM0WaIsIwhl4pbQxm8OepV1omZO9/BwNsCgf20Z3Q4TrO+qTxh9N9Few==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
	b=V7PvkxAeoil8lgUJc6EANA9zelrTvyIbYr9NiA59yKoL7c7Xeh1VNXejyeGh9/oMCUxH
	 GFKw3VfQlmM0KxKXW0FfzArSOT1CfxrlDBRnCpw8x9IVKtS2XkQ98tcik3DTKyuVosu2+
	 4O8JDYMh3937ne4+EJVSjvw+RcWSLtSUT2HGvNNvNLmgzmtxEFzZGt5LS2Y6BbXKugLJa
	 GrszOJigj26Gv+CUcWXnTvcOPiXlh+YlG76+DsHkvFf+PKfd/QGpI1QMcewQaIfRWnqH1
	 RQQqaLHrGXROiLTkg8ela4XcbEs4DNO1uNCQLJFwthmUH/HnerTw6gHS6t+KFAfVogQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU5dOGzd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4E6606A327
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU5dOGzd
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso6557229e87.1
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 07:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795966812; cv=none;
        d=google.com; s=arc-20260327;
        b=n5rHfNzo5254kG7rC3wJAIicUtAPQcfrWy9+tkItgTP5Qj57p0WB/elhDPBt+28u3+
         5YVCtd3AnwuxRkoCalaNx9KWuB6B13R2oTBLfUVIfeW9Msvoyt+0hnWt+BrvSX0n4JxQ
         R5+9tM9BSe51SQGZ6fCnVTdbp8tFF/fvCAwgp5GNKrRgdlvxCivbQYO1DeceYQ5GN/Z4
         oGcKd7drsYtM3vxYSGiwr+Vv7+JZfIvbdJpN1P/8GuqG3tC0/L+FGIXB1LuKql3KNb5g
         /xhba0/FascWXR6+a1THLWcEuG7xs2YfWI6m1Ys3zuHadEjROqPbWhTYobTv+hQyULCi
         P9iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        fh=I1jKa934d51n7M3KNeI9GG52ikuaQIkGxAyehTJdPbk=;
        b=UxaoC5t3tRXV1m+ctKI7yLKZLgQzL4M72TVSsxsC7TLMYtLiqm8f35sqmt8M4BbqPM
         tAvEkS+Iv8Ov+2UOCa/DbxT0o2W93xMm8R5lwfSokd14Wk4+BaCNdHTQ/J7WGGJDsfat
         k2AVYdzINvbfICGursr9DIbtbvk7hPgIQilsYmCh9ZbfWl0R22TrH7w05U4T4gxUrXKW
         Tv5Um8rlRjzkDnELanr9y20/okspN+dIGnYjbojnopiZ/FoVRaxasWhvOWYMh/WrjhCn
         TRL8bGHDrCqCT/L6Vl9qDlXb2HYjRsNm6W42iDqExk+izI7WNNZIog94GDbGkcMN6VdE
         pKQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966812; x=1796571612; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=CU5dOGzdBPToouiizxd3KxiULsa4i/8yxQwkJaa5puATr1x/GlfFVxUz81txlcSWeB
         5GvG642wx7xQHry06SZL+chd7CKXHjtDz4BQTU5sGIVjKXHAXIqw/Njnjlgy9+icoSHm
         TijUCbkJjcKl4I65QWeQ5EjuGPN94fklNFsFn7o35DAkUyL79coux+t7X2EnNQv71h6A
         ntkPW/h6weOWF4RUc7pWYB/Vg3N4wYGKFvkhusx8MZg8Ct5ooHyBc4x0V30MPAbU5XKt
         EYN1aZAICcThezDBaXPPnf0meX7deqFO61gW7BnsWX1oPdrmKtAFH2O5GtsmZNLhkUaw
         6Zxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966812; x=1796571612;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=it9C/iTC8cKefHhqzVNUg4VemZ/VaCl6ekmB1JhTjefcdGbO02wZ5WfW5akTEp4dh3
         taD1ZqunjbXddowLR1TOMwTH7Xf/M+Owz5oNK0bjd21+xjY2NiwCzR2xIClIRohvESIk
         XLXoccxe9zAS8wGUjlJeTu2zS8aHWSnyOu48XiJuKoOatkI/29VLjMMFB/vgh7SETV9R
         yAMRlXajHoJa/1aCBPFGpgG0lGZ+njMkoXCkRAPkiV+tmunnSDpMl34hx3yiuqWt0PKT
         923uSX2xtwvIiVM5OXE/Xbel/htqeainofWzZcjX4hGDqkRlvbo+ha/1Xyls4NxpwfYn
         ttLQ==
X-Forwarded-Encrypted: i=1; AL+hErHgm79/IfTCiP5A052ySKaeqV9u3+QeQzvFt720TndU9sdNWQsrDgK7sgDSJICPyBUa8gZm0h/uRR3QHr6dlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/nXq4YIKx/Fd8UR2o87l3wGzlkY9+nhUocSRYINdB8ZrxnK3Xk
	nKyIs5ihrz7xVa3QoyaazfKDjyaf+NzTAGA1CVMcrIzVDONK314SBPHcNbmDjLExjwyM4qCGr+p
	syZR7Dgbf9JrvGK5orDyoobr7+bYiAHg=
X-Gm-Gg: AZFdTZfESNgKor2b7S9Q5aiF4yi7JxA8/yHR/pxbFQaY6JlMF3l/cE7gQtubaK+5z5A
	wuYDPVkemTGTFx0LczLdxIv5lbzJQPc9KDewIYXQJun6lxd0uF0AVXffr55b291TaLndEmnH1WN
	KPSFdmnOvrO50gFtVeqAJxKtD0kuoA6ZFa/nf54/iebxhwXOdMWymPnVGIize7quWiNKAQV0Ele
	sA6NQ0sFYuNPkz6v9K7XwB02F9JM3Ppr1gCU8Yvfikwo1MzObyW9xXnMRLFB9r62IDELLtVI3B/
	D3FXrfp+a6GWH1CP4rG8eEoNPdouy4QUguEQRf+l6pLYVYIQIFqeoGYV00c6dEkDMxJgIhn3DcE
	j+HQEfqQ2zL4KbVo/t6MnvskBNEp6mq5xpKOxXeM=
X-Received: by 2002:a05:6512:3da5:b0:5ba:3fbc:272d with SMTP id
 2adb3069b0e04-5c1bc7d651fmr8765916e87.33.1795966811993; Sun, 29 Nov 2026
 07:40:11 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <20261128235858.39e8e5f6@jic23-hlaptop>
In-Reply-To: <20261128235858.39e8e5f6@jic23-hlaptop>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Sun, 29 Nov 2026 22:40:00 +0700
X-Gm-Features: Aa3M54pzSeN5nM5KeBLPKa-AMsmJPMHC_gN7W7JI7OUfQLL7k80ZVyN7LKllOYw
Message-ID: <CAO26r3T-2uY8QoxucKTPaFz75-Un1968+QR66zGZCXsOcfYDxg@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Jonathan Cameron <jic23@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Alice Ryhl <aliceryhl@google.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Mark Brown <broonie@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, 
	linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 06:59, Jonathan Cameron <jic23@kernel.org> wrote:
>
> > This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
> > position sensor. It also adds fallible I/O, SMBus access, and the IIO
> > abstractions needed by the driver. The driver exposes raw angle and scale
> > through IIO sysfs.
> >
> > Feedback on the I2C and IIO lifetimes, locking, and device teardown would
> > be appreciated.
> >
> > The Region-based view models byte-addressed registers and is not a
> > general model for command-indexed 16-bit registers. The standalone
> > word-read helpers accept any SMBus command byte.
> >
> > The current interface is intentionally limited while a Rust regmap
> > abstraction is unavailable. Feedback on whether this is an appropriate
> > interim approach, or whether the work should wait for regmap, would be
> > appreciated.
>
> Do we have any like timescale on regmap support?
>
> Long term I think things should go that way simply to avoid duplication.
> Given the rust bindings we have here are very strongly assuming a register
> interface regmap should in most cases probably replaces these.
>
> The irony is that I'd be much happier seeing an i2c only binding if it
> was for the many i2c devices that don't present a simple register interface.
>
> Note though that this stuff is effectively internal to the kernel so
> I wouldn't mind going forward with I2C register interface now and
> then flipping over to regmap and deprecating the I2C register interface
> later.
>

Hi Jonathan,

Thanks for allowing the interim I2C register interface for now. I agree
that regmap is the right direction long term, and I'm happy to migrate
AS5600 once Rust regmap support is available. I'll link this discussion
in the v8 cover letter as well.

Thanks,
Coirul

> Jonathan
