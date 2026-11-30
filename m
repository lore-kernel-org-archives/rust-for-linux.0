Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034911;
	b=A9JrA4FOO9LIhgOWEgWInIEcYBhFbBE8wy2w42quKKzSCEpObFXAokXL0bulMfHj/xLz
	 l7e6i0N1Jn3V0POLZPU+wLkFF/kNNhPG2WBf2bQlkbbqAbea+IuxMm8VT2zbON3274g4b
	 69DfgdhV6KS4FoP43OjSN/sfWQo+NrW8Z1aF1fYyqCMbsL5xqcfnjKB4Th4KrHiWaAWbV
	 I5M/jQCd0SySXMzvszjweXRBo8Xuf2QuO4MS/AkF0upxBGPULGgyhLoBKQGnDVxu7ETXS
	 i1d4lBzOkqTtqtZEJdwx3ts2h7rE1B9x/sdsl9jix0r9A8lynsaTXqzM3RAXOqCAapA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f7HpeDHMkoJdb2g00flPWE26Q07DzObdfm4OY5G7nbc=;
	b=DbQPvuX2v5nioNu0Ee+Ns76ZCthYF8muJfH47Uyf5a+tzzaox/b+4UUgXDcHmKePCgpT
	 jseJUOe2v0ivrzEFE4kPms0+56mu+oVBhYEnaZldAVM0gXEmbk5zDdDZCPJbt5vsYsmod
	 DV4rnDGq1GRWITAg6R+GMsYUfcbzTP6b9yOxhC4Xa6JIvZ/9UxQ+KePTQst0vyoxVOrLT
	 F2fjlFPCbdIDsSToROSG29Y1u+6XwdufwcGjKKWKvsvL7eEdbIx5yn3ayOrW8U6K0fcX5
	 VJo4E3KXLzG75aLfwL/p93TsfOA2xkuOQpkC6INsQ8l1xNo4PpkTKkT6EX33SneePKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=un+69Tbv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EA1606A32A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 10:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EA1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=un+69Tbv
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adf04a55f5so7773581fa.0
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 02:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796034909; cv=none;
        d=google.com; s=arc-20260327;
        b=Prs4A0mt+6RXU0zsh/grlasUUgpnaXhEWr32MeaItpw7ExFKsOBhprRAzW/9OJqs3h
         6IydLANvvT4eLTO7SByHa71cAXTLPflUsrNK4qTSDTBqcJOWpAEAAW1JABN6GUE8QhMs
         b+zUeNimmXaNwpgD/W/yaAo88mcIURyjAtmGez4/P38UCyU23Gen/BkqfpZ1tBW1DyG5
         K5yCkeId/4FDv9A1wljX4+raD8ZJcNjjvpmD6ecVOzGsHwWp9y2o/lcwLMEvW2MEoHCm
         2lQvB+GuCQanq0REoL5+9uCq02wDe7H3jU8kcIfCwjoOsUD5rAvsMeiK4Zbm4rc18oeZ
         JmiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f7HpeDHMkoJdb2g00flPWE26Q07DzObdfm4OY5G7nbc=;
        fh=ikv+wn8udGKaPvhImcahSud+IX8vo+TUbAWKyDj4AKQ=;
        b=pIVfEiaVMxs54HpFAOCUy/QpUFHVQ+T1J3D6VBnovrbJT8HtLloFWT5POzjLn5EyRj
         UwvJ3/sBduHbFv3svaDAFC2hAt02/PqfjYcjUfltvh9og/S3AExdRefT8Er5dq5d5nAj
         iXI95Bct1HDJ/SLsZ2wSXbpNeDSAmdbXy6pHFNU4nezZPY6xbwHv3990R9kLU3fYaeui
         1J8kHBXf1j+R+Jcmk5VSDP+X/LzpNIYAGpZLzqxEdNO+fp+6IDAPH177vKs4rw3sOubs
         G472RCDjvy4qLCCYFa0SQMbH2VpgkrcY3IEJFjOqWgZnye2iDwKDIAk1DZfLDHmVqCJl
         NS0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034909; x=1796639709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f7HpeDHMkoJdb2g00flPWE26Q07DzObdfm4OY5G7nbc=;
        b=un+69TbvRNLYigF7oT0PvuZ16HBFCGgQB81ynz6vXit+oRG7+/zGQ9BPIcmLHh/qvk
         JIzz0In1b8SnsMfNE/oSESuyTtNu/bLS6zVskV8rpy5NIf5OaUg8oqBAEsHUvvZAw85y
         9k7cRZPJKZ7rI9g8KG/c5yS02HtzewLhPbe0baYZ+aAxqoY1WgIK1Gura0QlQ9nTF9Iq
         nBpA2afPJmVPF9OgnM6dyGpj1IRA/p1mlnTZ5DsX27Wahr6PgO20PMi0U96T5zpYATQ9
         BQDYS5cbAQyZCleEpX8N1anY49s1rTcfQn9vjqAJllSU4KZd2zDSotr75zWF3rIJzqSq
         96ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034909; x=1796639709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7HpeDHMkoJdb2g00flPWE26Q07DzObdfm4OY5G7nbc=;
        b=scKUC9DmRGuyNuBh1u1Wyh6gwFJGqFxjOJ0MzaBpXUtdEVj/0q1L7iThzLKzdOaFyg
         d2mJYx+y4BD/b0/QY5o0XIJpefTELXaUiHDcfSSQY2LJuh9DS2rOK+JKh6nWeU2reDSY
         c9L5nGP6+mjlxlcWpJecIlR48gjAc0ujLYP5NN9wz3DrbzW5+L29BKTWtpGLtVGZl6yk
         WibR2taXAzC9QoIZ1rRuFIOyC4tti43gPJX0BH/S4R7dc54DzL36XOiNwieNdeHnYews
         uPsa7LAOJMBOYrZxBjbRC/D8jHrzyBSSRXnUBnZwotkebPCrZ8nmMfXpMSbQnx7qv5CO
         BMwg==
X-Gm-Message-State: APuU4Z8L3gy1sN3oBy+NuKfxH6rJ7UXicF5ouPz/i8vv9zkMXI7KEQ3v
	SP1EFmuJgfBGC9li4AiEZBSHsBQKsOP0jiH3EAmSCYvxwqDtRsk2w1zbceMZUYKNAqhbcs+AL6b
	uq4bNxdCsDsEUGgcST7vKS7IeHvBHOjo=
X-Gm-Gg: AZFdTZeX9XaAJDIYo7D6HTAq+Wylck2Z7KLEnyR+p6bwQuJDxv8yla5CscE3lJpr/UK
	iLns31I4wH1DRePWFLw3bplqOSn8KL4nhggG6J57LQMf1rn7hY5L5RVhFA0n5lINhbzu1FVVNxY
	+NGV9YUyuaYxOBPXd5IzcAlhjFZjzXsh59fztMSsJvPvnWvEf4MvaADiVnaplie4YsOic7uExsp
	8U7+qon7M4++3OCd+nTNpPvNf/HHpiUnjvh5DoYVRXZPBFWDCr2JIl/xNUWAWa+mhJ2kRQev6k0
	ZoQqQNp/NLqeMexJ3rYDh2pfqAyALUSj4D2C6juhVLe49ypSumiVeMNB/CpBpjsnptkv+cYbgDS
	UcDrDtoxldgfxsnuVX3nkZ+4N4dHOjY/zHDDG/20KqgJrJmf7tT4pnBGH5tf1BIv6A2voLSQafK
	9qCYyjLl/zlGbzUa2BFwvk1J4Zl+rMxsjnXwbi5/YrUhclxvlB3ypOTYn1jqFMsNyBJf2vy+ckz
	XXklGwSebzzx84USK4wjcJh8IcDV2JbFEX4sqlpMklpXbXUmSK7lW9bPfw/3ZCXL8bqBbcO
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id
 2adb3069b0e04-5c1bc7c5ee5mr9572518e87.5.1796034908601; Mon, 30 Nov 2026
 02:35:08 -0800 (PST)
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
In-Reply-To: <20261130081359.158313-1-michaelkongboming@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 11:34:56 +0100
X-Gm-Features: Aa3M54oo_-VzlRCoNL6Rq_OVjYmAy-TJZsDckXOMUQn7dNVCkTpt3vsQLXz_lI8
Message-ID: <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
To: Boming Kong <michaelkongboming@gmail.com>
Cc: rust-for-linux@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>, 
	Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:14=E2=80=AFAM Boming Kong <michaelkongboming@gmai=
l.com> wrote:
>
> I propose adding optional overlap checking to bitfield! and enabling
> it by default in register!, while keeping it disabled by default in
> bitfield!

Hmm... Why would we keep it disabled by default for `bitfield!`?

The commit says it is because it is the current behavior, but if the
check makes sense to have by default to avoid mistakes, then it can be
changed at the same time.

Alexandre said it is a feature, but how common is overlapping expected
to be? That is what should drive the decision, I would say.

> Overlapping fields were previously discussed and confirmed to be an
> intentional feature [1]. This proposal preserves that functionality
> while allowing accidental overlaps to be detected if user request for
> overlapping check.
>
> [1] https://lkml.iu.edu/hypermail/linux/kernel/2510.0/05029.html

Please use lore.kernel.org for mailing list archive links, and add
some context of this context to the commit(s) implementing it, ideally
including Link, e.g.

Link: https://lore.kernel.org/rust-for-linux/DDBW1JYMK8Y7.37R0EJR5VFEO4@nvi=
dia.com/

Thanks!

Cheers,
Miguel
