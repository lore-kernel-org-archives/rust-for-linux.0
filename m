Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796196847;
	b=5IOxhp8pj6/36eLVIp5U/P/bUnhtjxyIlkWS55QbxUXPSIGV85uAljx9Ps2oIhnAThXY
	 MofmDQTjMtU93W3pX+E+c5vRG3n+v6+PFGVTVNUCGKxYZc+WZscRAOm2rDlh3XmivzzCH
	 tFE3kZ+RGrsme3Huz4Z3vpxJeOL3UysJEpfs+InyaqdxKTQ6MjTxePnuekbqPjyA0F/xE
	 j/0tMIPZzZ9M/l57RtICGs630453SJsRwr1ky/GE21V0Utt/cBtMZzY8L0ElK4hotd+xu
	 +WtxFGqC2qXwtI2Ywaur9ZvOd9BsC9shYaXZZPkWQWpOy599ItdY71Cc/kACUF3EevA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kRz4f7PpJuJncNoaj/VrLOuUVR97kwLaPHvj4RbCkLE=;
	b=nln4GWk3mqVFo3crv6aHjCR1or0uf6lV14o5x2CYeLI+x/Z1depzTCuJAO+TE2Sa7A7Y
	 8t+qbLDNj7fdmPJp1IcycLHI5Zb+lKm9IYfWxl/nYKjXMqoDd3h0/xqfkwkGHXCd4pnUo
	 JB3md3V8MzjQcLJbg4tAU6gMM1VMgwQs8fQDlL03fZV6z6m3LazJJRa8FmlGy86zgbKkK
	 vbVcOPkzkdyjuRAaEQlIA0f31+sjSM3hoM/lBlgIQPQc/9m8FMhrE5MQgSTpbZ0qMQbm/
	 aoWVz5RedVCbnwb98rMSy+Ix7CNwcSFbN5yM/WV7h5bEww0Z+nNaDU566Nz92/K6Wow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+5rcFM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4F7606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B4F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+5rcFM
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57e45405af6so3245541b6e.0
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:34:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796196846; cv=none;
        d=google.com; s=arc-20260327;
        b=r25kSdxUleVd5EztY/jWJZpK69nYOffe8DqzNgGfTN4+TFNd4iS1a9Oi+YNt04lZyu
         yrAHd46lUNhF0Dz5xhTouZe1d1HWsBTncMMFWwkoqAtPnmzXEhosaKANAWLyq4JQsD5+
         ifKDcxK8Pl7nPJZho4ZtP54w+n6/G0eCGngcJuRdrXYx97P7y566jMtht/rB70yWfLlY
         5fa72E8sapniTqR1JW09loZIR1wL2bb2+KBWT6sryVNvePv9npd3pR/qyedvRyoETmcj
         mifsj3T336Ed2G46esiDwsHCUl7a30PptfKdtOwSRElpG3B2+LNyLup4ep1ri2j6M6TK
         I/Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kRz4f7PpJuJncNoaj/VrLOuUVR97kwLaPHvj4RbCkLE=;
        fh=3ct3o3XikJoNO3e/FPWvLWYnfZNJegvpEonHemt1U4s=;
        b=kIWp5peqTwK//WKatBrZ09vWDLfvvwENaa+ZBJAR/ZEpqduGoX3Lsq5KEtmcGqgvb+
         6ghL+M3IMj6GWkjIQ3lNXJfV7yuGzagFhBSS29Tnw0B6gV3LlgZC1ssshaQVyHXyD7iw
         K2L4HSTso4lF7jKksREkGgqJezF5A9k1Vebp604+XYzaRQ1oiuhoe8o2dHTOB6andHZl
         jRBq5Ea7Eze1DG/QacfooHS8QPCWJWMH9gcSrjgoYmGyKfiiyc9+3ZHGKYrbKGWxamly
         brGa0c54m6uePKkFD7+GTMNPh3ypcLPgQorytrHwiSuSelR6Bq70oN0fygKt5v7OT7u8
         8Qug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196846; x=1796801646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kRz4f7PpJuJncNoaj/VrLOuUVR97kwLaPHvj4RbCkLE=;
        b=Pa+5rcFMbybkc+PUE8i4CspBkpCg5GCkmNOX69KSSXC7LtMqsXCaB5ZF+AI39SVdVa
         /YY5Nz+iEvCVVFfw9KG3EF0CMycopiyMPjlm5RLLRHYPJf/gMvFJVOG0H+lipw7ZckNV
         lZLCDFqixKF5GMlSeneqXbCzcK05F+RAtwFDU5SuYAJIwv9rvfGPuOJay4AlPJL6Twn9
         weTWzk6HXKmn0gJvlDm9/blFcaC9Mdry8qGV96P5W3KCJbraXfOR9PYy+qV4HLMyx5TO
         t8kxir8Weu5d1MjNm3ofb81YimeOW9KCSr1fZWVWJ6TanpTZL8py4eJo2B7zwzJqFHR9
         eBug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196846; x=1796801646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRz4f7PpJuJncNoaj/VrLOuUVR97kwLaPHvj4RbCkLE=;
        b=asDfxJqWCh5yV1OM6HwT2ubqPTTaZXUFm4LmT/o8cUhxl/Yz9pmmOLiYm5ICXIUH3X
         4JWhUUsPFJXQgTAmpuZJ28nlLP/ghwzmsEG3ccqVvBpT9+L3LmK6bejB49flLRPK/BhR
         r9I+RamkCp+3LMdfsSpaoTG011iGINcVeIGamaVJnPriXM7o08I4gxwrUIjOGnfFWnkZ
         7TTzBiI3QNXr94O7VqhGWtSyCRQ27rYf2gS03ArIwg1k+4hNv9gvegsqgc+DLYBErKw5
         qAvUYVrYuD0sHbJCib2QFlu+/g9Y1Udz5uGZS74hEw0SwAtYBYZVWuUROdubBzmzBfcy
         uBpA==
X-Forwarded-Encrypted: i=1; AL+hErEl5jonj6yWT8DCmBFt0LcR2Rq5armWUyDeAf7N3nZRBPuvFsnLDN4qc/kJ8zGSjuRceDvLdF7F4t3MqO3M/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z83SBYaJMW3SW08EP1JzolRHlMPwztf48jNNxhTwZBT94PUwQiG
	q/OP9VPj0wNV5SuYnLlWnH4WU6jTqQbhG38HygUgWDtA+1HlGS8csFZS2cmI5SJKSMRifYkU9nT
	YuQN3hX+/l2LCi0YvqWjP/KQ1qENkN1w=
X-Gm-Gg: AZFdTZf9xiGwj2GLt9fg6PFFcYIFQktqs+Dhar34P4f6nhkRFm878wdwyRD4XW6fhmK
	zMwEf/yz4qRxF7xNEaAnYlSUpjpiQehosIAV177aBfKlecXgtHTpfphshQ/jTv2+XRa5b8f7lHI
	nFOE1gowBZGBUIzdFs+SS71EAtIbdEFBj+wqGxKGDe8MzVyb7Ty+f9ip6abbv1K5kQdR6ZG31q9
	WeFrcrtFUxEkY8419cs9QQAVuptFTXb+uQR9gcwGwg5scBJ1/oS0ykIkYFutXObXiQuNjqzJnkU
	TlJtQuYjDR8sXINX3x5LG/7aZ3PQcHmNrc+1MZDvWIe2/DeDTQmqwtAASnkUQAA62QHqicl4cLn
	JCFE5U0xVJTE87fR+8dhZs/NpOwX3V5q0DCOFALxhA7EhjWfFAUZeoUhLFIn6wUrduEBp
X-Received: by 2002:a05:6808:6711:b0:4c4:9f7e:92ce with SMTP id
 5614622812f47-57a0af38396mr44209628b6e.38.1796196846500; Tue, 01 Dec 2026
 23:34:06 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
 <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com> <DNA14YJRDLGO.246ZA6IZKS1M7@nvidia.com>
In-Reply-To: <DNA14YJRDLGO.246ZA6IZKS1M7@nvidia.com>
From: Boming Kong <michaelkongboming@gmail.com>
Date: Wed, 2 Dec 2026 02:33:55 -0500
X-Gm-Features: Aa3M54o2QBAu73uLUJ96XlqhwvVoJ56s0sd1ZPmLVP442AHfeWenvq9QnqcQdHs
Message-ID: <CAPmuOwA_6ay+VjV=QeQ3S=zb5bHX+cr+K8nxGCJYb=aapjo89Q@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, rust-for-linux@vger.kernel.org, 
	Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Boming, do you think you could produce a v2 that does this,
> and turn the overlap check on by default after updating the couple of
> bitfields that need an exception?

Hi Alexandre,

Sure, I can do that.

The syntax off top of my head would looks like this:

#[overlapping]
53:8    table_frame_sys =3D> Pfn;
#[overlapping]
32:8    table_frame_vid =3D> Pfn;

where table_frame_sys and table_frame_vid would escape checks.

On Wed, Dec 2, 2026 at 1:23=E2=80=AFAM Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>
> On Mon Nov 30, 2026 at 7:34 PM JST, Miguel Ojeda wrote:
> > On Mon, Nov 30, 2026 at 9:14=E2=80=AFAM Boming Kong <michaelkongboming@=
gmail.com> wrote:
> >>
> >> I propose adding optional overlap checking to bitfield! and enabling
> >> it by default in register!, while keeping it disabled by default in
> >> bitfield!
> >
> > Hmm... Why would we keep it disabled by default for `bitfield!`?
> >
> > The commit says it is because it is the current behavior, but if the
> > check makes sense to have by default to avoid mistakes, then it can be
> > changed at the same time.
> >
> > Alexandre said it is a feature, but how common is overlapping expected
> > to be? That is what should drive the decision, I would say.
>
> Overlapping is clearly the exception (currently 0 overlapping register
> definitions, and only 2 bitfields) so having a safety mechanism enabled
> by default does make sense to me.
>
> Ideally the escape hatch should be per-bitfield rather than for the
> entire structure. Also some syntax like `#[overlapping]` would be more
> idiomatic. Boming, do you think you could produce a v2 that does this,
> and turn the overlap check on by default after updating the couple of
> bitfields that need an exception?
