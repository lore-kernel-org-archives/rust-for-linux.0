Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660205;
	b=v55N37SVmKLCwkhfuafWJAbtU2ARDzxG0mXp0Vcnkh4eGRKjtq4K8fXQNZiSNEoiDz7d
	 sSBg9j2gpGspDFu+WxQSVCrzRqyOo/lsWCIAdY3SQMuNqfpKxIvMYBvZjEB2qXkU/97+m
	 2xBTlVUpMm7V5jw8+JqWqjoRQ+qMpGnS9TK2I/X8xGOVWLfOYY5oQ4ZQqcS76jEVmD8d/
	 7pQBAPdah1aQULdkFEpvEwoOCCDx+ADZZPmP/YDYJXZ3q30lnuYrZvTkGSu4f/sTKms/Z
	 aNEAX9MSuEMPEagnIyJoWcY15O/RKCgo4eKMLl6awfwwSs4JXaotUH4vb9dkmz0fAiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
	b=wAyFZjKcoJ9puXMrRwXFh0jPtx5I36TDeLniSyno+sIC8JjWCzLnBl+x2S1BuHMtTzDD
	 W7C/kevnA4oA8Q32yh/tFiTk85HDdcCB8gQCje3FL0zK9WdRuXGwFQp4aCM0walhpqQvF
	 mybb+R5DMbIvA+9sYVe1VlXXaarlvkvgQgNWfmSdZoSIy/KUr0gDRS44bWNi39ygTE6dp
	 d/Ywii7NglBdovS7+hxn8jdhVr8YfJnmwfovqKHQziBJDa8ILTcg1n9WP8V9zzqODzWvA
	 xcbb5z9LWupUTfgEhfLmcjGt4NRwSjvB4CfjjIB7aoJpQUChRzb77Dcc+cbGPgajTqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtha7gQD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48A9606A33E
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 16:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B48A9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtha7gQD
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a20a4fe5so780903e87.2
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 08:16:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660203; cv=none;
        d=google.com; s=arc-20260327;
        b=nd44t8GZqg+ehBrwYUyTbyJRwlSVqnsBk8KnYSpDKwkwFwmFO6tvAsKFNW5Oe6pnOd
         fiCIzNrZN4WajcTdG/eQzRXXHVhohsOYL6ifxJmaomXVYo3v9vG/N8yqLQX4KKZ2D3YI
         6MOfQhlPp1sQEAx/g4ffq15xLuNb8fc7yuc59abM7WVFNbHJMGR/su8SE4Pxbq+KeX02
         RC/AwdP7ZjJ0lf3a1vXEgH2YLC/7Fadf83qjuN7a1ZbzHIlSnz1y93Plt5B87UPQMfvK
         zRh5/M9CSSfK/iPyJeo616TLy7pBLhIO8lAoGMYghiK93uwYQpL5BJJu5CLb+Tr2joh5
         PuXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        fh=nZ3E5NX+DVsfRPkQP96TqDjMakQDYsA/cqZtJfkScXg=;
        b=ezuFi/cLF4lE8/wgABI2/yoReJys/OHh7DrvDo/lk+BPVk8joo5DnT99jd6bfVe9Az
         I3PlKIL1PtnKOV2OkFt4Dp6rayGGNSS8VyVNXRyAGNeSl/GeNWtcKjDy322OUU5S+wpR
         twABVQTTZ5NEttMrqb/Nv6s4tdn/3JkMNZzNUxaqLLtRPAe04rIPTThhgj/8uO39q6GR
         4uZR4HOSb1hHEGJkrYhyLaj3UMHcGXihu73DHjjiW2ON+yKeqjCzC+KrEykjWqGhzyee
         Wti5GbMjKCOboUiTBdXF5aBOred0ceB4Ybp8JDEealJMzVHtf0pm8exzkapHEQX9uqFA
         HP8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660203; x=1797265003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=rtha7gQDajOzjML7750GFHPiDTAKAn31rkVZW7LLEWE+lX1DRQ9lAqbaDaDWKyWj8O
         tc9ZpKxze7hTPQI/+OjqaGnxQJ6L2xZdK5RhHS7LDPDLf5P2Ul+6bbg3C3OSXoOzb4gY
         vVKHR9fHOe4c5lRtGfR6WiZ4NVQRhYo1VWoxZgUfod96Cz8MEDvEOEdYtmgpmRkWr4IU
         m69a5Fp9TfIZS4zx2EahLzul3qEi/jXeEDykaLV7dzm+Z6aT0dBZuc8Y3itLE3m4eRzo
         4ocG1Enp0D6wNF9Gcp4EGQ6aqzNYuxixVutr8ATkIZihgEYg9AWQUfz7eWekPNmaZIGS
         qJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660203; x=1797265003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=Kd60uA7H60QrDmFJfMewXtav5uVQsX6tulsO2UVQUS2tO1SAcPabHv3OB0JS+R4Esz
         YVUU9CjCNphtO4dcyQINdK8ik4iZgN5JGW97OQJsKHwrUV1XWwNnR1JagFgGZedfXQRx
         eshPrWtxO0zeDN8+kRwUCgXXslSpCagWz/POAgKSU0iEWZOYdH0GGvLkbI7BeursM4eV
         +WmqIkwoK4gCnySoILV8EMaXTmJ44ODvUdOh5Kh2C93miekUe2/dYglui3QVXQm3ockt
         ePKACO6qUPScyIjW0Mwy07fVgbXQhdGGK94Sg0i1/m7a55xPuxGHjzcYXYUG7nFulvHS
         JE2g==
X-Forwarded-Encrypted: i=1; AL+hErFZeX4eAV9c9FeSGLQjoe0MBgbM6iYHOoo7PN9j8CiSvaQCxbT1/qMfKNiumDwJJkIqbvYD4IMwjNPOJKeL7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuYJ9nq0ImNtMe/s1M/vtKfsrWbRr1yFH6MNyij/hZFe6fl7io
	/nnU+IsQvmWzCiBYccil/77HE+eoQdaheSHaHLSuGfW2FTpT+Cvd/qAgvgqgM16uXmRfPUcL5P+
	elMLLSdEJNpf7uCpYzJ+swhZqbOtsaS0=
X-Gm-Gg: AZFdTZfZWTSbC4m7ldKXK6lfSUnFxOeBdqmgZl7SKr1WsrSmzXNzOtoGja6nU7H8PSZ
	iY8vQPMfShQn6o5C6V13A8qs8yFpdG3s94YjGn9vQCcMtltad6pjWjc47EK/DaRamBhHog0CY8g
	Bb899yNcBTOdMm3ThiASAe1nyIzR1cGoF/v2msm5Tcz2e+4thW7rxJb/otghyvSs+aIqREDMpvv
	ke+ozABixTM5p4hOqqOfQfoQo8eKbaFxrzLho8Gf3o9pMjkyE753cDCsfI0hnO2AU3/2TB8nREu
	CwqBUoALu7uMGvCTGw2EjR2OEDUSpHeQDENFbbAaTgv/QAcic/fKnE99nyD5c+J9SE2o/gVQ/EA
	C5U38zZnLheKviEUCodZ3ZSFcFAoyAOld4+4=
X-Received: by 2002:a05:6512:3a8d:b0:5c1:4bbc:45cf with SMTP id
 2adb3069b0e04-5c3861bb0bfmr3301803e87.48.1796660202657; Mon, 07 Dec 2026
 08:16:42 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-5-muchamadcoirulanwar@gmail.com> <axFMTvsIz1CbQJuF@ashevche-desk.local>
In-Reply-To: <axFMTvsIz1CbQJuF@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:16:30 +0700
X-Gm-Features: Aa3M54r-G3qvALLhVH8hVYVpV8fCcimwwR3Jyfv97iKtlSFRB9RFhw6ok8Ezv34
Message-ID: <CAO26r3S2PP1kHS53no18A3vOfBbQ4oVgMUwTqzgDzvi1fUA9uA@mail.gmail.com>
Subject: Re: [RFC PATCH v8 4/4] iio: position: add Rust driver for ams AS5600
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy, thanks for the review.

On Thu, 3 Dec 2026 at 18:02, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > Suggested-by: Shuai Liu <847807867@qq.com>
> > Link: https://lore.kernel.org/all/tencent_173B7731E90B9624F9F82613DC3031B70907@qq.com/
> > Link: https://lore.kernel.org/all/179286358623.55649.5397316745104390556@linux.dev/
>
> Again, do not put unreferred Link tags.

Sure, I'll fix how I write Link tags in v9.


> > +     tristate "ams AS5600 magnetic rotary position sensor"
>
> Make this line to be the same or very similar to the top comment in the file.
> (or other way around)
>
> > +//! Driver for ams AS5600 12-bit magnetic rotary position sensor.
>
> > +    description: "I2C Driver for ams OSRAM AS5600 Magnetic Rotary Position Sensor",
>
> Same for these.

I'll clean up and align the Kconfig and driver descriptions in
v9.


> > +     depends on IIO=y && I2C=y && RUST
>
> Huh?!

I followed the `i2c.rs` pattern of gating on `=y`, even though `iio.rs`
currently has no non-generic methods that trigger `vmlinux` linkage and
could still work with `=m`.

In v9, I won't force `IIO=y` and will allow modular `IIO` again like in
v6 (while keeping `I2C=y`, since `i2c.rs` still requires it).


> > +     help
> > +       Support for the ams OSRAM AS5600 12-bit magnetic rotary
> > +       position sensor. Provides in_angl_raw (0-4095) and
> > +       in_angl_scale (radians per LSB) via sysfs.
>
> Unneeded details, what we need is something like top level parameters (12-bit,
> for example, that's already mentioned). Sysfs and related Linux kernel pieces
> are usually not being interested to the users here.

Ack, I'll drop the sysfs details and keep the help text focused on the
top-level sensor parameters in v9.


> > +       To compile this driver as a module, choose M here: the
> > +       module will be called as5600.
>
> ...
>
> > +            // Scale factor: radians per LSB = 2*pi / 4096 ~= 0.001533981
> > +            IioChanInfo::Scale => Ok(IioVal::IntPlusNano(0, 1533981)),
>
> Please try to provide calculations based on the proper constants,
> use PI constant (for now open coded) with desired precision and
> shift it right by log2(2048). I believe you want 9-sign (yes,
> 9 in the fraction part) PI == 3141592654 (or ...53 if mentioned
> in the datasheet).

Ack, I'll try using that 9-fractional-digit PI constant (`u32` should be
sufficient for nano precision) in v9.

Thanks,
Coirul
