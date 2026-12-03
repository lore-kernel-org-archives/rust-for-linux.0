Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301295;
	b=Zxs2vdCSZgo6On9idqjVLgP0C59YFLhN2CqPE5oli4dtdF8Sbel96KN0X82tiopSXPkk
	 /donXySsOOeHXd6BgEHwYhihdJTrLHDX5nGHfs/o2WXdUXBVJMnshflYO7DJP2i0MBenP
	 rkbTPCUcZfeMlup4MaqFWublJqU/ItnSfk/EtIGHdjP0OeORYaH32OKscUJ3gyWFzlStn
	 x9az2BK8O8gab2A5by0K6kDEoQQs6XvkJUu4jE9mAXBGOFUZTaJSIHQeFev8X1gT0Tl34
	 tOZOY5QRS/y4KPCdSbxsw8gGq0/bnm/wyzLlhPkRVpi90bJ5X9MZn2sydiIGDQAPlJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jT7PZznG9MYUNkVvHeiNsQ6jLdKyvjbFfI+rQxDU9oQ=;
	b=4T852HzIsLtXjsCouHw8HlQsx9zbmLAbXyNNii7FyotLeoWvupo/J6Iv8xj+7KUoNFGZ
	 YVfDnI+O/xqQUCtLY9sIW6Sg3pOfG+1RC8yBpmoF0Wb5n2tss8kZfHcDk78YS5KFdgpFF
	 jxS3ST2RSaGCMTVwwwXplI/Ptbsa7Bjkz1dsXXWshsdJ16A/Z4AQdIWCH286amsDcpwmU
	 6wEstkpVqs73TG2ZuL5X6lbbFO3sNwYfVmm7y3JYAORjuKix9rgKRuLclyWqbs9EBCZXG
	 cD/Js18YBXt0Llw8MiGPHn7FoMv6hY/IBpS06D/pFlL0i/PEm39BDc34824J8ze8hPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpvgizdk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D2C606A334
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 12:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D2C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpvgizdk
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3adfb0c9e3cso12982701fa.3
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 04:34:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301293; cv=none;
        d=google.com; s=arc-20260327;
        b=Mwigvf6kiMviaQn8+qxU2fp6tYyQb8fZcp/HQ5dnaLBjtFdc/NK0oKo4wuKeuN9pOE
         BOfgaUkIAZ4So3AJOWG4hzTsRfAn0EkrJg3u8CzO5swOfJggHX7ZHlablG0vYPdq1393
         1X29ej9xUyRoMmXta7f/8mckYmIX3+I0e7xC455U8jZCoWCRLDyTUPW5wQ3NTdLlgSlb
         FWXnhf3fpk9FeXa0ZWnu9ALZjng9qTlx0KHpARb9M3zhrv4Wy7gvDv6wYaJbsr97UmRe
         YcBUxyi81eaN0/HnqAGGI1owozaKlvfLLlMdDtgsWvQCd4wnO5EntGGmNfSfN/KP+qag
         Xtgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jT7PZznG9MYUNkVvHeiNsQ6jLdKyvjbFfI+rQxDU9oQ=;
        fh=EDRcWALoc/YIgfqobzoprRKCPfgeJVfX3SP3gHTfAMQ=;
        b=EArT66Yu7jvNLCNFrAgoIk4bgJpqhjq0Df8GZ3aMGxqG7763yuc3AcKjIJGLQTmmtF
         g7vARxIHgiHrxOcEMaCqR+nY3jei9hahwJ7XOT1/PpwJ8AsOv0u4RFKgbT+4HKR9NMqC
         ztPrMqv2MzFmeGdGx/T6Rua+dupx4I1Xr7wn6Wc7lY2iRKuNWY9bVEx3gZJYkxe/NP+L
         E4r4yQNaZ2xxaAlW8lvjyT1EK1GPkxxyGggtT4vx5BpbnJd6Vmzt/ZA91J/EYIEDmCum
         vWQQvS8wx5khOg3q7362zJHAOpukAVFwn+qAQxyf+/72xPnBVgpsi5bEgcW1Xt5/QMBH
         v8rQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301293; x=1796906093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jT7PZznG9MYUNkVvHeiNsQ6jLdKyvjbFfI+rQxDU9oQ=;
        b=fpvgizdkArW1IaadTZZ34k6zs1/njLu7vpAPHooTGrGqHZ6gaIQvTnN3cp1kOLI3m0
         qhG/ib6QkqLrxmHEyojEPejf82Lk/av5jdEN5wj/Uk16bS6cVHacRTGrXN96Adu6cZoa
         A5btrZuNk5KVq82htKz5n6CDNNscZF8JMFO55tX5xBoVc9Oe0HerZ5mM4ArD2jhKLCU+
         9fEkH8pIx5GdXXSR/Yg5wmgI9DPOKt5BUz0YBO3jj/qcHMgnWzKSXdLB08KFZoXNDgW9
         45NIwu9ttTT/PVbW5waIF9Nc27PRtQxwtl/jd6qx52/jkz4nqhQ/YJE8P4zW/TOK0y/f
         xSfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301293; x=1796906093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT7PZznG9MYUNkVvHeiNsQ6jLdKyvjbFfI+rQxDU9oQ=;
        b=xij7ui+RZBc15Pc/z5oE7z14QW3OUFWf+hM6lNlSL8Xi3uQE+cw3WUTFeojzuvaf6O
         CP911UCd2rLD4koOPS18viNzl+9/CGS+WAPvv1EEXxVOGU6iPjRURrq4y7imkne7voxv
         N9Sz0nD5DL6XP2M+qB7tnbYAuPRagEq1WYXL7rL3iqID+ipGB2t7QlFzZC9R4mVwEUL4
         Npm0+9HmPH2zT4A8je0DkzDNoBgQnnE2BliJCeT9EERc3Rpp9Xbev5OcB0QewX2FsE+1
         EgUso/8wj/5KrQuIceRD8eJON851r5fLMbFtPJrGYcQEnG5DqTGyUFuGYMmMaAMqMTh5
         3GKw==
X-Forwarded-Encrypted: i=1; AL+hErEMEDa2xoHUoJGEzsdLH08zXlBMemH4hwY9hnGQ0afNg0ZQauJbSInViIVZoSM9Wo267fVKMRtScHPS/qxPoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9+fhbdrLgSi6+O9viwQLSDeKBLKucfyBBj38luPLHgxQ+FfpRO
	KsfmIVN362ZDSvZT+am2CABNi0/vmLED8BpHfOrNeKG9KvGngXAJIZevyyOeH38VcAdV/752arO
	5/2jdr1a63N0iqaTtWnfx3CpbcmmMhsI=
X-Gm-Gg: AZFdTZdZiw8LA6ICJkGIj3/AHRqmG3s263Es56csyaJGb/aMFpJYyE1Z69Y7Y2c6jf8
	1mCXUfvON13PcRDwQtmwa7jnFTvJ446Y3Y4nAd3FZHkbtqUtAzhX1oxcnDhpvQT9evnMCendMw5
	x5PugxoJmzUe4HYWX6/cU+yep/Bblsp/yWveVBPzXtH4vSpXkjEdq5eW76f4mA10Rif3z6TtmEP
	RQuz7PS7msGQvO6k3RKR96mfpWzgYpdSEjuu8gLPLr2rAR4soZ5w4mE9+kAYPwxq/FvKeiU7xGf
	d6eo4vfm1FqvlCD56GJ+ETtfk+uvjFn34RErvIu7IxOyrx6I8UnmA46IEY2IutJZUPTI1knwJ1l
	dr2FbO7qwP/hzin8YFwzoZj5PixcEkfIBWfmFIK5lmQ857EkO130VZWLkVQqeIKc1kzm2gm4x/w
	hHzjiGbRMcwIry2k30SP67eYFQVkISOka/O+ZGZDHD0aU5Nd99gP1Jird+jW1MA2eag+6dqrXOY
	VNrOKaqeVO7FOhoCWis9RS9Jz87wRzA/EjP1W/3cHqtB7AnQOdSJAEIOxZ3fCl/yyEjpAo0
X-Received: by 2002:a05:6512:118d:b0:5c0:ca1:46d3 with SMTP id
 2adb3069b0e04-5c37b6899b7mr522629e87.5.1796301292564; Thu, 03 Dec 2026
 04:34:52 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202080227.898512-1-yusq77@gmail.com> <20261203092101.63850-1-yusq77@gmail.com>
 <20261203092101.63850-3-yusq77@gmail.com>
In-Reply-To: <20261203092101.63850-3-yusq77@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 13:34:40 +0100
X-Gm-Features: Aa3M54qBTbYEVWTmzctWGok2P1BvBkMomBBALSPa2Z_zn-c_p0isnDLcStFHTxU
Message-ID: <CANiq72kVm6BS0XHfmExVWgqsKxRaXvQzTAhGraVCWQ=TEEG=hA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rust: time: add KUnit tests for Instant Delta clamping
To: Franklin-Qi <yusq77@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Lyude Paul <lyude@redhat.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, FUJITA Tomonori <tomo@flapping.org>, 
	Boqun Feng <boqun@kernel.org>, Danilo Krummrich <dakr@kernel.org>, rust-for-linux@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Georgios Androutsopoulos <georgeandrout13@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:21=E2=80=AFAM Franklin-Qi <yusq77@gmail.com> wrot=
e:
>
> +    /// Build an [`Instant`] with a chosen nanosecond value for boundary=
 tests.
> +    ///
> +    /// `ns` must be in `0..=3DKTIME_MAX` (`i64::MAX`).
> +    fn instant_at(ns: i64) -> Instant<Monotonic> {
> +        Instant {
> +            inner: ns,
> +            _c: PhantomData,
> +        }
> +    }

Can we use the public constructors instead? That would solve what
Sashiko points out and would give you a `debug_assert!`.

By the way, unrelated to this patch, the `from_ktime` constructor
doesn't check the upper bound because it would always be true, but we
could add a `static_assert!` to guarantee it:

    static_assert!(bindings::KTIME_MAX =3D=3D bindings::ktime_t::MAX);

Cheers,
Miguel
