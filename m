Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059889;
	b=W7GYmv7wDgeYNJhLY8eo240RumxJSD52Hv04odj0qL+mFLSY95o7qbpah101xafPZKkF
	 mhVSvOIfW040lg/qQMYblUxjnuvxN0k9y+guZnYGQKZF/mNWtYMb+NHNKGPMSyekOHIXo
	 S/UTaTU0zx0OPOF5TQdfsbIoRZcMm6zxcr52awqOe3eCwFtbc/vBwSJ+DCFDnt6DSVQkG
	 h/yW5YWWIiIJCc3d35/ZvFwZDWnSjr/xbkzHLcFD0ivrNGxhQY6e9+hkpEGedAoDCQrLL
	 lq9ttRQT8HYVT8A13iz4xlJwU9BebnKneK821k4zdokU88TM7xKjwFsEuR5lFLuJMUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BcRVMOisJAxv3bIhi4sP+Zd7F0lxSv3pGE6fdEUv7FQ=;
	b=iw/QWhkOeGVzVo0dQBWDb4oRV2B98HNOEFqk5pOIKpTi9tuQvpZmS3YSMLg9oC1Za4z7
	 C8n24QXlwulTDTUhAfoXHLzwQSZwC1pvHlDE1W8W5cH8ojFmMub5us0sogsAExdPr3j+f
	 au5vN13O7dKMhFbeO1zF49CJ3ABQ/hAwJHEBcsTHiu7SC1BVBOsFOLcEvbGholAnteE27
	 zavhh1MxP5A1PMOzsFbcmpt9PyyZVKum6CviwXRoABbz8qGtLfow3Avo1daIIgZ+maJia
	 ZE9KqeK9Cn6RWdD83hfqsMpdj1th/DkYVtz+DM02JP/scNnRKuVf9PJDzPNjbuZEeIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzNl36TO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28815606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 17:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28815606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzNl36TO
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so4650892a91.2
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 09:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796059888; cv=none;
        d=google.com; s=arc-20260327;
        b=IaPKUfYVncL/7Z2vq6dw2PABMtzXoylrK+ZkrNGsEMS1LwU19TDWobriScReEsHEvy
         pEv/cINilgcQS0b775BUuRPyPOZaVMeCOyxWetASRsZ65b6YpvKRn/8uxplCgZ4lrqGK
         3Nfi8PoZ5Py7cN4aqA1eZDIhksH08HWg19LiN2H10um65U1/KiuC3XOzyJHQ0biZrhyR
         EWPy68oDWP0vtdJHA6+FaqYt8mxJibyAIKh76aUiO0hQT1vm750Ve/fIkwSw0FZR0qk0
         ah+3qtCH/+BhIYBTt5yESV3jzBXawDR3RvktxlB7KpFq8pvrz/VXscI1c+rabkxaIrZc
         Sh7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BcRVMOisJAxv3bIhi4sP+Zd7F0lxSv3pGE6fdEUv7FQ=;
        fh=XS9xaVDZwH1gArTVLO5B0EUoK+kn4DwQYvcV0uEOm1M=;
        b=bwrK+pPj4ZEkLIbgdZRTTprHLEF/WCZqw8jkntL2onleIagw7Qw0q0EUDarfa8TFkB
         0FEmQtHlLwFlsEYt3a9FJ/SxUEHI996neo9Al+mToc0qleEXyT3WeUJfKmpDvk8gqKs1
         y89SGiKB87bJQfOTcSNCapkxO2G5Cy7VEAz1zpMU7vJXR1Idi29t1/KHmn1E5agO/WA5
         cr6ttrybpk48dn4uTxxBXdLBcZ5htKOMEXEr0KyLETDvN/7Lm5D8aremeuc+jxlQLSWz
         3oHc/mOZjimiLOxpuXSNPe+CeztzIvtkTBpWwQYx0kDxTORD4OPhlOj4fhEMdFDv1GHE
         d5OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059888; x=1796664688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BcRVMOisJAxv3bIhi4sP+Zd7F0lxSv3pGE6fdEUv7FQ=;
        b=fzNl36TOwIfWvhiNnJvtCYHET0kio/T+81InMWWiRvdSL0DmKD5TJn9hnlV2MVE1sP
         r7zTr5hQe6jrcPHmBunnNQCbC0J1AEo7U14fB+GGtRnhnoOMRrYpThrFPPIfFOwzFkcM
         oCk5z9dIuEN7zThsGHySYy+7CA6aMtl/oE0rqYAqVfjHtkiri3ePjIe+aGuCpWA9+4Co
         2IZd09Iytr57obAYcbzOgRB9blaJcAusK4Ee+FOM1g01kcH4sH8EaCJ/slPQtS1EvgQQ
         /X4Nt2JNJu3m7y45KJ4WVGgKfhTY+HePctGVPo8FOQvKjZcA9Waxaw5gVLoNOoWpr2xy
         GQwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059888; x=1796664688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BcRVMOisJAxv3bIhi4sP+Zd7F0lxSv3pGE6fdEUv7FQ=;
        b=u3O2L7IBlnhMjsci5S+nyFTjqHsfojKW9z5iKJ9FdcNGRmi3+jTMWK7K8G5bG78O60
         8gDmwevLTLV2NLnTCnjW5bc0xhZFo3KZCGfIQjw+NTlPUbau87IwIwA/sjsqmYSgpMKQ
         KEgk/Meb39T5e0JeLjXVTurpU7aXmWWN+A+QpjNBVx6FeQ2XtAGDwqIEyWnUVjaHewaR
         WBe3MZ0C66Ng+v9M166xlHI4ashr/xrKUEgKggPVYfV+TRufazimrnPsm0sfVlyQ1kJt
         aCRTuwEB7WaX3tzYfkontYctHm766roJuMFfDnU0yJHU+qkwOB2U/tcCqNtz8omtGawC
         xufA==
X-Gm-Message-State: APuU4Z+y3Lr/yuRaajAkJx3a7hyG7Vmbbd216lK7OzUY/zRWkIzanqd0
	Kgbfa0xcYRWVv94IU2sAPjiZaKLH/nRi2kCjupXj20Y3vJiP3mlM8GBTQallusKxkeRSS91i1xx
	aOUB4eN5Jqxgy9VlDxrF8WVTjOwOj9Dk=
X-Gm-Gg: AZFdTZc39VYNUIsqhiHiKqEubADeIsg37W5Xrh13mD9epFdzUOuyG/3+y8QH4KmCje5
	hxvZoQ5A2eLfMff6p9vJ7sQvUslLkCEHMf26YSBEtz+Tzrgi8L6S/uOtKQiBWPssArGeOPhryfl
	/95kijVB6OpaNVChv09V9oGDdt8OT482HR6Fve/7XVGgoId6Iuc6HrayyspyzqISgN3gUPJAgYf
	tbdMvm2LP0uuBlgY9lZ0D/CVgXQdHtobaRscXw6YZcOraprFePmiiW/yxPqiu21CFyqm2SVLYuC
	yxhrlz1aILhWqMZUo0me9j+/i07vxp/fxDQkJXuHpmhUIPzliBD3Fsujm5VP3Lljn8+sJOBEZY+
	gdBKNA6Bez2gEq72RmrdEIpzj4JMnsZqGakWNPNBa4OHMnoIaXGxXu/aqPUsvhEnEwV8s
X-Received: by 2002:a17:90b:288e:b0:3ac:7556:8eda with SMTP id
 98e67ed59e1d1-3b41c9cf219mr31037397a91.26.1796059888106; Mon, 30 Nov 2026
 09:31:28 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130081359.158313-1-michaelkongboming@gmail.com> <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
In-Reply-To: <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
From: Boming Kong <michaelkongboming@gmail.com>
Date: Mon, 30 Nov 2026 12:31:16 -0500
X-Gm-Features: Aa3M54q84WF9NS9K67t0BMyaxPegv6_6wvYP5C9JX_Sau77m6T7TnbERgKqz-P4
Message-ID: <CAPmuOwD=Rnp763aKKbY+pgt-FVLpGCS3eFt6wLtWy8PqdZKhyQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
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

(Resending as plain text, the list rejected my previous reply as html.
Sorry for the duplicate.)
> Hmm... Why would we keep it disabled by default for `bitfield!`?
>
> Alexandre said it is a feature, but how common is overlapping expected
> to be? That is what should drive the decision, I would say.

Hi Miguel,

Thanks for having a look.

I checked by temporarily enabling the check for all `bitfield!` and
`register!` uses and builds the tree with the Rust drivers and samples
enabled. The only place with intentionally overlapping fields is in
drivers/gpu/nova-core/mm/pagetable/ver2.rs, where:

// Page Directory Entry (PDE) for MMU v2 - 64-bit entry at levels 0-2.
...
53:8    table_frame_sys =3D> Pfn;
/// Table frame number for video memory.
32:8    table_frame_vid =3D> Pfn;

I also found a kunit test in rust/kernel/bitfield.rs called
test_overlapping_fields() which explicitly tests overlapping fields. I
assume it's the intended default behavior, so I kept the check off by
default to stay consistent with it. But I agree the check should be on
by default, since the majority of bitfield definition don't use
overlapping fields. I will do this in v2, and opt out the `Pde`
definition in ver2.rs and the corresponding KUnit test.

> Please use lore.kernel.org for mailing list archive links, and add
> some context of this context to the commit(s) implementing it, ideally
> including Link, e.g.
>
> Link: https://lore.kernel.org/rust-for-linux/DDBW1JYMK8Y7.37R0EJR5VFEO4@n=
vidia.com/

Will do, thanks.

On Mon, Nov 30, 2026 at 5:35=E2=80=AFAM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 9:14=E2=80=AFAM Boming Kong <michaelkongboming@gm=
ail.com> wrote:
> >
> > I propose adding optional overlap checking to bitfield! and enabling
> > it by default in register!, while keeping it disabled by default in
> > bitfield!
>
> Hmm... Why would we keep it disabled by default for `bitfield!`?
>
> The commit says it is because it is the current behavior, but if the
> check makes sense to have by default to avoid mistakes, then it can be
> changed at the same time.
>
> Alexandre said it is a feature, but how common is overlapping expected
> to be? That is what should drive the decision, I would say.
>
> > Overlapping fields were previously discussed and confirmed to be an
> > intentional feature [1]. This proposal preserves that functionality
> > while allowing accidental overlaps to be detected if user request for
> > overlapping check.
> >
> > [1] https://lkml.iu.edu/hypermail/linux/kernel/2510.0/05029.html
>
> Please use lore.kernel.org for mailing list archive links, and add
> some context of this context to the commit(s) implementing it, ideally
> including Link, e.g.
>
> Link: https://lore.kernel.org/rust-for-linux/DDBW1JYMK8Y7.37R0EJR5VFEO4@n=
vidia.com/
>
> Thanks!
>
> Cheers,
> Miguel
