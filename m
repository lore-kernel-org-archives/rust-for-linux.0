Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299290;
	b=IPxrMkDTbEL2cM/DYTVUXaE2J4PihhSdj53TQmIQLXOD1N+gyZoxtizsUG9n2+3V5/1F
	 7SJTfRapFy66Qv3MriBn6gtm+gJ+qSXBfg/5XUR8TEmcwMMx7dvFZ2MKcjAOI9iBqJmf6
	 GY0oG2S5WeHgsQHEjAnAn2o8EJ6JwOJ5CnUUJ08/zXe8gMZ6cvkdNsJv5cRHjLSvgEWB6
	 Cbk+YCGZiy0VyWoZHsmQtcoRBXcF/wB9viDsxiEF7+C1OruYpUQ2ANx8exNVOAP3dEDks
	 Ebvz8CHg0qSkeYupgdP4NFdktvQ4y/o1zl0zZmXgYnYwX287rRYydFWockuh7sZlu3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
	b=yNe+myTL2VdJZvt8sr1XKYakuUjTZrV3XXSQTDFYQHUBOogZSi/lf8Pw+UN9VnsR2A4l
	 Ij3sUiqKmLNErXKseCXUNDDWT9CncaEMeucQmkZYNry5/BBAsLmsrUr6VXE5qHAxw6m8Q
	 P4AHZpIMo7blEFThogGqFmm8/csntZXZuAa8n5LjMGxLjR7Nn1Tfrg9Bl0aRxx5miF2AC
	 14uzX+CfNLSMADknJaLhPX2a1VSQT8ifZQK4/LWu24+MxnU0w+eROO3Yogz6YD7PWcVia
	 Mgq7S/pPWZ1XA9FbwTkDxqZ1OPBYpG2Q3CTkAPJY8P2edNK7vGgJRzdQ/K51gk2Xc8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXKEAeXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40A2606A32D
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 12:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXKEAeXy
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3afef63434bso957261fa.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 04:01:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299288; cv=none;
        d=google.com; s=arc-20260327;
        b=pQ80wRrC1QDkx7+Qm7fNlf8/at+ugB/D3XeNhaGTKbk6cQpMbbbaUbh6UVoFI/Rbig
         HGNYDHPn1+bNCdeY8ojhFO7tk8Fiyr5OO9XA8oxlmyTbvhbYydh1b1BKgYdaj7vuvZ2k
         Br3vkxngpMUdbsjB1VJuGvE9ZH4D8ABpnXhmVURiFMak7SlU8C2ssFK8brpYZFniyigr
         pF9K27sxnKbXLsaWttdBtduQNeR2P9VzpeIaIFzhkYH6YPmX8VWQP9eYzf9D/Ir8Hp42
         BkwU1Qlvh8YzUIanB1FAzEWTb49iWyrk0LgzMeZvtlynf4cq2a1C+9Sx45as4qfMg1Q+
         yCDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        fh=Z5augeZTJn9fC7HyE/kHDz/M40geWVPywRWj5HmCncI=;
        b=Pz4TeokVAt4rB8q7vk7uSKvp21VxaMqd8HFxLPY0dsHTlZ+ER3RCkmvaI/bgQj8RnH
         ff4V0L9ayAEzOHJDDXew5BG2McWlVaiCCB+8XS0OamAVSolJHMZ59rsY5Aiq3nY9JBNI
         uw/xQmwLmZImv+c4fnomZEI6EdUi5sVRoUgk7eDouQuBWKuNn2Yt2KTQBZU4i9ykYtkC
         AkYwupb8crbDwvXgRXuntNcgj4Lklc/9rErS1tcrkEdzGNTgmKTyUSUYKcM1cze/TzhR
         R3+kZ7a0A3J8Los5qPha8WflArrDaJah9jRcOz0/4N3Ew9OXNfR0o5DZRJ/L3zwBx2zq
         3sgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299288; x=1796904088; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=dXKEAeXy9hb3BAN+zCHC1L5s02KaVRiNhfJq5phN9IDQoGrg8BvQMlJ4ShoFcOrJzz
         J6M0X2cSx9QPdHwEusSGbMZATmrdFs4hos9qb3gmelIRAtJKrP1DkRmInELYI49EaTu2
         7T1DD3miYwOakVNzAGNU9i2DhoHr3ja5Efs0F2pEvhw53y60Y6N+tzHnmBzh+sDmeX3C
         EDH5qs1ivNLlbAdSA9lKZoHWKzQIffvJQFdBhYwR34yWEOZ+RiZERFsHbAPWNNPD2iWi
         UKCGewhIzTu/tVZ+1dDjGvPfoZEEl0l1dLMXrGq4tbaBh5nbZEqHPogfOGaA5kGUD/l9
         HMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299288; x=1796904088;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=XlL7RXfEgMMd1TGNS/5iFglKeZn/BQiSjz0pohuwBWC/Pzt1LImGFY849Zx431/RSN
         dL7mHLDysPNglPY8GZ6r3642o++2dDpCu0Hxz1VjiFt85UO2mnMucNe4V+bMco0DNSCg
         QOOvszcGWALWHIJMM3GutgkIVdoqqvSlVk9weB+MvIVKRp15L3hxXtn7VEWLvc7nWEX/
         A19KiDSZPcBiwXIb+6Ym6PxiK1yG0fiqLrODBAL0BQ/0VOXoFQv+Z/W4Y4AwpHwcrzHG
         HRP6zzdGqsL5OcAN2btyL69RzYXNlgyZymH3QzTQzfHNrvfPpJTtc6eHr5ZvUKAuZSzq
         j27w==
X-Forwarded-Encrypted: i=1; AL+hErF5Se/SZ5IH1twQVkE+3pIGLrUFIOGAkKpeLbGwetOQ8+6vpAdp0i0h0SPLxAarly27IiWNHTJZRUQGszBacA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8LbwZ0gP7GO0cWAU1wCMZzulWbjqO1YhY8Er1oq07rcqIN8EiB
	+KxU1/yzBnw6fo80wIs8jaYNWFFcHKe37vHELKGoNkB7wy2VdJj43kFi0CNuuOu+SXQbrKOMg06
	KQnsLA/h+4NsLd3G03ykIpj6nwEBanIw=
X-Gm-Gg: AZFdTZdvugeHEOGS7UAGqfzD3pVj1RVmvfEX+1UT73sL8HOnaIr7ZMLf6vkUT+KKcbw
	xDBciZdWiUnkoYX/Bt8uM1BkwkX/+v1YU3F0bH0QA+RJehkTzXW1NV2/VoVCqSgMX41iKiALHRJ
	NK+xMrjtIiSr8cQlhgIMSiyY7HrquTotKgk6bkH92PChZI7vAGW8PpydtfYVJ3ds13gHl+JVlnO
	3KU/eJ7KmWUYJDfhd+nbQg95bqKVsk6kQqBd1s+SxD/T7MNnNaimjEpvBH8FFGpfqJAyZcR1HeT
	/2pHe9b46klIvcjTpB+UmXlv7kHJE7o6HfpnWl8IyvPSk26y2mfrvZJUVQbb4CFs06NJPIY+gdb
	O8GeSUKKWPTKiaVZuY8IntgqgyX13jpXqo9+eoQjoxjLVhwLv99QbXPlQlG6YFaNd1/doUMV/UN
	mEvzBooGQAgqI/xx15GbqqbFWahrB6kKEYzLOtaInbFSqP72SDsSJzRIRf5UValmpVTK+O4N/Xw
	Dv8PFiuHx1AJ01nl6Mdg83lxrhPbwMEwrRqbSxt/4HrXhYRCDNUy75uRShAcehHqu6LkrMfPuDE
	TENJHs58MOsPX41Dxq4=
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c37afa9cd9mr631991e87.2.1796299287666; Thu, 03 Dec 2026
 04:01:27 -0800 (PST)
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
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com> <axFUz_LkQH-VHc8N@ashevche-desk.local>
In-Reply-To: <axFUz_LkQH-VHc8N@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 13:01:13 +0100
X-Gm-Features: Aa3M54p1o2XI7CtpM4yrIGw5XrbZ9R1HK51Oaht-zslwxQ2Q7ZsZAwMRpqD8E3M
Message-ID: <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:39=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> IIRC Linus T. is grumpy about unreferred links (links that are need to be
> clicked and time potentially wasted to understand why the commit message
> contains them).

I didn't understand Linus' emails back then to say we shouldn't have
unreferred links at all anymore and thus to have to put extra
sentences in the commit. From what I recall, it was about having Links
that do not add information (in particular about the msgid ones
because they could be located in other ways), and the one here in the
patch does add context.

In any case, it is not really unreferred here -- if I see Link after
Suggested-by, then I usually understand it is the Link to the
suggestion, just like a Link after Reported-by is about the report.
But, yeah, the order should be swapped.

And, of course, links should be referred when possible, i.e. I am not
saying we shouldn't add references like [1] -- I try to do that all
the time, but I don't see why we would want to add sentences to many
commits just to re-state what the tags already say...

> Yes, it can, but there is an assumption that any Suggested-by has to be
> accompanied with Acked-by (or Reviewed-by) the person who suggested somet=
hing.

Not that I am aware of, i.e. someone can suggest something, and then
someone else implement it, and then a maintainer applies it.

Cheers,
Miguel
