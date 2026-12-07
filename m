Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662755;
	b=bIlBTs7OyPWJF3kJzxgy4RgKy/wOnej9lYAT4Qx9Tvk4QxI1ABKgf/B46ZR6kRqgBIqr
	 xGMa3b9DTQ5KleoQCKzYfa2TyWVR9x0LYdiJiP2xINizjTCT1RgbuEHAOTf5SkGoWMlc9
	 IALP0UwDepZZtJk+WsXCu5zIoxEYU/zXsYkofLRsF+jQjkMmo4Pf+yRNIxwxXXcSgYQT7
	 wu37KFvKJ0vonL7ofAfAd0gq3rsnoqD/lwmHvEUHX3DkSJUoCR20syxez+orkE6IKeWbi
	 JZn+cy076tMcouAtuzYr3mnXzD6doVuwio6Z5dGjWSwEdZsrKbFUw0D0JNPqT0pOwSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
	b=RZwD7SRt6znBth9votTd0MCLjA6jVGTsSfvawFT/tLgECwbtggubp/F7VxRmLh2cpEZC
	 /5gyKakvQSw9U05acin92anJJ2jJ2R6usxpRoN8AiPcnJeAWjWX2Y01vFnaN1qSNzDxO6
	 9sd4STu5EbWK8Skh7qjPWbq4ADTkdOjtdbWIgtUQuS7tj+nEaPmTyGtbctYpw/6Lpp+9q
	 AcVXPc2ovR+qBIGRXBmS1B5AqPZka9HGfxDGD3W+7KArNbyI4xbIyvNzW2JC293gb2l8m
	 z2ukZcpU5LVS2ylgoHt3VKG6ukMVcEkDH14lN/MUxvBOZ3zt2wLwmkpk0PCJuB+1DiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZuOtAiL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C08606A33E
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 16:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C08606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZuOtAiL
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so2492611fa.3
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 08:59:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662753; cv=none;
        d=google.com; s=arc-20260327;
        b=QLEkGOj8THFsTdt8Z2U1yHKsU43woViZlXv2Cxmebdze9pWIIrBfLsc6f5hcB9zE/3
         OdgL06vqK1DhLwmls5SO8HplLlxNo8xLskYFUsGtIm7y0ehaWkICZmGzAV2bKMiUCk+s
         7OjUjGmxwmRSKea7AwREVYs5SL3ktf7RrOzhqx8SRik5Z+JseFFYqTCQOXU3zRhY7Aqy
         Lwpfg5KiUv6Kjm+oaALS+zHB3xaHq6Nv34EOg8/gwHYHCYvY8LM3rmg3yLXq8JqEpzqd
         aQvfz/RLndzDtN/M/ppWioy/go5rC7LqsRalzWtpAiDpLQ1YG7M18cNqA7KjIE2MGXCl
         lKSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        fh=L7F65DOPqWWV+n6WG25L+SLugTCocvBO5+P3zD83Op0=;
        b=rX9FRQJTT+ejNS2N9xwSk2xKjZ4sn/Y3DfTvHdjm9Q8kMq4UqROtcig9YWoD6XILEu
         VPc2Eofbhix1qdImvfstG6HmiQ6FaGR1B8Q/cF9hx4zRrcLPXx7peya/d02yNZc+UMyh
         qxVwnHtfoKfmqOOCvYNRjYDKRXpYC9icEcuLtj2uj21O9ve3RXRqcl/ZzT074rbau0D1
         cBXygFZpsmIbCjiGeZAq08GKSWtbq71ucoVQUlc3wgShU3vlKVLe53La/34/8lgNfJ8o
         fNuuYF1I+Us5bGu7tlaOm1OHqwgafMujN9bzkpNGKh06M7Z3Fivc1ZRoCvM69hAo60Hh
         8/bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662753; x=1797267553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        b=AZuOtAiLTD84RvHGSoX1crgs6bMhJCp9lrSW3xNachVgG+3P+GMoW+qzw6xSLRUx3M
         a2Eb8di7vS6OxuTHr7xpdMYs7GhuJh5e/sA8omrN5ZO0xjYbTtE7I+URD6y9AdrhjFBO
         NlDaXPJy2HlwRZP2W1oG2cBEZSNUUwz+z7eq8iuTU5jokTveeHbqs0DBPvGawdCHzgbW
         65trmK5NhKoNYlOIzilnz7zQzsxBtLLb4l4zAbTQk/+b9C0ZWgpuGKagJFtwjHlUu3+W
         /3bkaOirYWyMyunN26pYCee5HQpjwDUe8iSjjH3HJckZ5DSMmyiCHIbfBG3A5J+dUV12
         4yPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662753; x=1797267553;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        b=Wamr6XKZXJl2GANrrapLH0VIs+YRS/nEAMu89Fq5J2eUJGjjUWrBJz3e1Pjw7x+RCw
         tVPQN9kNgC4KUmCNA314xyh+fMgamRh1SSKoeUBIgCzeKYR3iT0UOx5LoghwHHOPUrPq
         CBs+CP6zzZSCkAoqyZA05QaAw+B/RXKy0lZl6M/kCelQETMMJSQ0x4ubfUCU/HiWFveo
         7EaiqhQQUy7deTPhhKkbxD7D5NN5F/v+9TyzKmQb6J9Bt9UyxIq4zZEuKl3eVYwjQtAz
         6iHJD4DwDDKh7s9CvKmLS8zj+7k7GkQSqglZiElbdajwTIUzXpE4yoH66X8KQB9bqWp9
         whiw==
X-Forwarded-Encrypted: i=1; AL+hErEGbSIi0/QF+nPX3mZugUGi5XydWw6NwTJAY/gKadsmJze3DOCh4yQ6lfL96NKGFUeWH+p3w6gViYi4dgasow==@vger.kernel.org
X-Gm-Message-State: AB4q+uGee6cEFni+EoEb8OAoSY0TcxuLDAxBrtI02Tl3W38GU0x1P5MG
	s2GfyqTgxZi4btsqENeHmh2FAzJ1kqT+gbc/yU3nYDXR2hZer/SjMvVotTZJzKrYOzwufKWh4GM
	A/hJQSFfS4EQ3j3kGcTC34TPFGnCslDc=
X-Gm-Gg: AZFdTZcw7DD7DEcutMaBJ24zy/CTczUCjRKkG08qTGZqyF4W4Dlmf3UqAQeooMNNwdA
	VCtnQOw6GM27WDGvwsgplQdWDU11X8XyUBKT2QrCoU3G+ls03WGG40FEtg8OPiKf0aNOSr0uAI3
	CCVXq/teeV5AkTM73kdabgWbHdBgjrJttct82tP8+Zllsg4ZqttyzKHyOn8wLDGyLnOiqOB+te8
	Sh1S3KlVf+CBOgAj7sQVtcecWWWt/6cN8QINF88FVXsHrrZN7gJo0zBvQzn7ekHuStrVnXYwMya
	xAzHErghHIUVvvSbQfSWn186PBaRrZrAs3N4xYhKtvOLPdhlJ2/caFuVWBcF6MNepvsFUrJI5Q6
	CzM8P6wqqEcuAq1JhbW7yVLUnYu9/NuXEJq96eFzJCkZdEcNiuSl94T8pF4maitNzFvA0ctERen
	DbWmgMkIysO/kXj+twcZKug6Amg/d7vg4HT0W/SQ5HWf1A9rqPiArodgFuCZ6Ha7eFNjQ0JkC1O
	apcfaqhMPobZmaJEy0aAAnNvybZOfC+bQKXvzPEJk1Ntg12oKWi9ipIY+CMWJ2xSb38miL/UMWh
	YlIt8t8x+wTdQhFjxQ==
X-Received: by 2002:a05:6512:6203:b0:5c3:99e3:900c with SMTP id
 2adb3069b0e04-5c399e390ecmr1193676e87.3.1796662752652; Mon, 07 Dec 2026
 08:59:12 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org> <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
In-Reply-To: <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 17:59:01 +0100
X-Gm-Features: Aa3M54r-wdpvWN4lGpCsYi9dbxOzzEa4qcovoexXcq-JFCaFofej-_a7W2zYduY
Message-ID: <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Daniel Gomez <da.gomez@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:33=E2=80=AFAM Daniel Gomez <da.gomez@kernel.org> =
wrote:
>
> Would you mind picking this up for the next merge window? It has been in
> next for over a month with just minor conflicts with other trees.

Perhaps Matthew does (which I think would be ideal), since there is
still more than a week until the merge window.

So I will wait and put it on top of everything else I will send if
Matthew hasn't picked it up.

Cheers,
Miguel
