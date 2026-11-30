Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049817;
	b=WdFOPbjmYsDHDwUiWByefygfAY2aw495TF9UgKO632u7H3uDKwU3MLkZvBR9LA7pyXf9
	 mzSh8ZuZvJXYKBIvOJQC+EfL5yBmjXzRcGuMvA29IvDGv82MLRVx0g4Kf0lD3zqy+8q8W
	 DDXqYlWwR8D7Ln+ijlDg/TXuJVJeXSV2qssm/x3bRu2MhvjsEsDR4j+Z/+4EbES33hkFz
	 uCPPQXjUbDRjhYljZwC8kvZ6vXxPmq4+4LnTYO21xhdB9KcFAS3jjxOdPyhc2rFTK6x/m
	 g1JQSgR5ugZefZAE7DgqH8HZjCdmxW0uKKj3/ouMWhdnnwO7wj9C69wicLEpp8bVC3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vm0I4CX7lJFqFWm9YPiT9lP5VqBw6NJQUuKJBC/ebeo=;
	b=s6RnOHBWQ59mn0/HJlNMx2W1gqQhPAzpuIf8wnidtsYWfBTgyDSTaY9S22aXxZmMJcPp
	 BDwt08hwi2a36IUsTXm0lV7AeiINDOypgDyc7GPaf4bTNvdy9I1Y+5/xTQP3eSMktwNj0
	 /k9lKo5KMcolZov3kqxHo3ZWo3oF90iVQx5/SAVGLJYvCSm9I2PdfYgHbE+2YVNbpLwma
	 Cw6WRHiyXh83juI+4POe+xs6AQ227/YKyl9ACQ41kVX7buU/+2W+LkPn431nlDAYdNEBY
	 mO7ypW4mGrjIKOMu9qW1xinjFGoHxD3lU25rwFH/luu4x2sC5g7rAtknDR4YpeZ23vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDDK9zs1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF47B606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 14:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF47B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDDK9zs1
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c14b6ac47eso1143414e87.0
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 06:43:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796049815; cv=none;
        d=google.com; s=arc-20260327;
        b=m1DXO5sEHE8FAF/WqCqwuyO2C05KPqm5IExpt+4aoe7EJnLm4gMIG3f/J4a92pyd5q
         0xHhM7yTQQZK9j1vfQJP5HRK92wzJFSE/HRlEfWVnJZBl9qAZ/HZI8MDMdAHTlWjiZfm
         oGljaNKt35njzEI1YmeO4xWCxpe6Dd7lNZ9GsS8UqxVJq1ruNmO533YNONA24zR4/hLz
         JugxoUoKWEsGFaa/lUTvHwdbgSW45LCFhcWYIdajVsB87UXXgZBnB9VeVx3pmkB+ly54
         pKavMiBxIPZeatbsadEA25oGifZaVLEuc8HWwGziJyJv6Am08J/4VN/vxMBY2M3+J40c
         yx5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vm0I4CX7lJFqFWm9YPiT9lP5VqBw6NJQUuKJBC/ebeo=;
        fh=xbsNVtePPmMB2xHOKweuT5KJAHCJ+fPx3rZfalo/xIo=;
        b=IKERbvzMwdZCpPfiRsyjY6kMETGQvWRpkr3b0Tt9TXahGJ9QxwV9NAmj2jIxj5HLsA
         A+66G4iaVVJ8nfSllvACGyuuOfgBicvO84buSglMNN4UNI6p5R2KYgJLYiZ/u2KrzrxP
         ZYsefnOA2BEd2OcZNSOWD5IjAKpvjkW1vUlIUSVIXECwk8L1OTN3b2WwWfj1Q7RpPsQU
         vK1fK9yyieUDy/QsawknvolzXWXAMvjBMdz8hqRkjoY1JjREnU4qwSWpM4cLFlJV4/Fq
         a93iBYi8ojhHXhsJMMIgPRzSYFaRYUI0FZI2BeYZqlOcVIvjhbMaUlWalXesecHWzQut
         H3cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049815; x=1796654615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vm0I4CX7lJFqFWm9YPiT9lP5VqBw6NJQUuKJBC/ebeo=;
        b=KDDK9zs1euvSUOBBC2CbjDpQvvdbI443ZySU/bA750/L5AoB4jxv/F0LbehElfmZPD
         omzUqBGAOVmvlTFCbxq7DB+GjcEJTalcVp+syijsbuewPGoxL7F+I1+IanaN7tbGMsOR
         BmFH5tASJggoMHo92IY4IAtQE+ebnnP2bevXl8s0qWiHlUVsBAsQ/NBL3BdXS0SLd8oi
         5mTDj27xj7UfbE33TFrBfciWw0ug+TG9UUW/jPIL/HvUHqjwFvGBYPlwmm/RqKANUqJp
         lMsHNxNoLiqoR/6RbH/svQtThZF3Xj218A4+omkdC6/1Zyse0e/JZZI8sHTteEhII30f
         VTrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049815; x=1796654615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vm0I4CX7lJFqFWm9YPiT9lP5VqBw6NJQUuKJBC/ebeo=;
        b=FzxT+Jdp0nf/OlprgOlJWoIy6X0aW9Q1jmsFD7cmBoMlN8y57NU7+ZjNPos46zKYtd
         bJCk6UzwWIXqzwI7jZRct/BhryKF7217HFa60i9VjIH3rHWsueIR6wVCe+Zw5tQHuLbj
         kZViWVjuTmqeq58QatxKJ3nWFTY19GlA5K5S0yOY8cbLS03EE/rBqa3xrW7pxoBof4Pe
         wLHg1rprAyn1khi9a1tyhAHJxkkFVymQgooeJ4lfJuGE0YQKanw3Hq2WE2OgyqxMiIRd
         pbCYhdKUMzpiiodGh9IpqAbRl9hRoqLI/wXLQ734/zhEAtU5IeFuoWPYXh+TugMK1fMp
         Rarw==
X-Forwarded-Encrypted: i=1; AL+hErHjb57FYcMUL8PEm62OcpKmYx8wJ7nqW/FCcYlaxtyFMcrbXea22k5qs3iOhPn6vZtcEg1tsMqGnKjdZ4MWPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/A7/plLu66BtotbhdqATHFDZeW2uBxSMGRjjpu0i7r59TFtA8
	9w54PTtSJ0p9T1GdAz9cbhqDZyJ8gbF015xus0GqdJlcHxaCp+mMHdoAkOMGtQwAUj4djlkn0Za
	6JvoLM5ohyNr67h1iqP1eGkzhh0aMwWk=
X-Gm-Gg: AZFdTZeZlyvH8TJ0LlPvNf8+KGG/zK5F3WsnFdMjpod71aZzgqp8sFScYIsFTuTCyYJ
	z3uY7y61dolcE/jE0C2SF7KoIZ0HpbCpgJhG/GDUKp8mpZsIt3kRE8fj+YWTWSkaVrLAzsQ3iiP
	k9UFKPDGfw95PaZDWK6Yy1vZadMuILYpPFJ+gnbdiGZ6OqFTw96RZHTuYvNvSb3HMLFA7o2ZwHN
	tmQBSuk1dMCDxv3D0zqktpkZn83t0PcojsQ4vg5b6HZZUFe6pWwokGRk6iWBUEQYVJEMEe8iz6s
	9+JaW9SIDI+0n/NyLSi5AbBAlCToY1ZPsIHnZ8BkJt8J39VEi2Xivn++IKDqlq9coGp75fd8m67
	oaExaDKgublwO7CNhS9ijwgYPqK8hwmge0HNN2YGcgL79IucEFa304EHIBlxrvHVX+OshIfTExk
	1CSXckJ94g8qPHX08cJpOTWDVUv6rrt+biPFdaXboeTNoOOxZAfgqcMm76E39AwwtEnRRP6Phzf
	XcBnLSK5xKIQhngErxDl1/TmW0ECDYPnGADIk5HbiuDHGh9iOlx7xoKVY3WjakYn6Guq6R4
X-Received: by 2002:a05:6512:23a4:b0:5c1:57b9:90b2 with SMTP id
 2adb3069b0e04-5c1bc685e41mr10827599e87.1.1796049814931; Mon, 30 Nov 2026
 06:43:34 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115214025.2122718-1-tomo@flapping.org>
In-Reply-To: <20261115214025.2122718-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 15:43:23 +0100
X-Gm-Features: Aa3M54riYhsi7DN0EF0hNecDMTV2xnyw7pPMqxC9QIlLTVLxUe9-yjY15bTnZ-Y
Message-ID: <CANiq72nGJ6RMkTyVCWA9Uwa7q=9sN4cky0ukHn8w4hDayTJpvA@mail.gmail.com>
Subject: Re: [PATCH v1] docs: rust: add guidelines for Display and Debug
To: FUJITA Tomonori <tomo@flapping.org>
Cc: corbet@lwn.net, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, lossin@kernel.org, rdunlap@infradead.org, 
	skhan@linuxfoundation.org, tamird@kernel.org, tmgross@umich.edu, 
	work@onurozkan.dev, linux-doc@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 10:41=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> Add a section that follows the usual Rust convention, with one kernel
> specific point about types that correspond to C types.

If someone wants to disagree about this policy, please do so soon... :)

> +       https://doc.rust-lang.org/core/fmt/trait.Display.html#internation=
alization

I am not sure if we should link to the section or not (i.e. I think
the link is fine, but the name of the anchor is a bit odd, and it
could possibly change).

> +output is for debugging, so any format that is useful for developers can=
 be
> +used. Usually ``#[derive(Debug)]`` is enough.

It may be kind of implied already, but when we discussed it some days
ago, we discussed that it would be a good idea to remark that
`Debug`'s output is not intended to remain stable (at least in
general), i.e. other code should not rely on it not changing
(exceptions may apply, e.g. perhaps a subsystem will keep it stable
and they internally use that fact, but not in general). In particular,
the standard library doesn't promise it.

And perhaps we could also add at the end that use cases that do need
stability, it is best to provide (and consume) an actual method for
that, e.g. the `as_nanos()` that I think you mentioned, Tomo.

Thanks!

Cheers,
Miguel
