Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253618;
	b=lFS9A70boQITIcbuxhqhpLK3y4xV98Z2N02tcytE4y57Q/IZfmGrp/uvdQ9YJDkYRP59
	 G3l7KR2DhBD/8hLLwtnJUJ6AeM9nsQiH0mloQBOWsN4BF6CM1+H2lhEPtm5r8gzycSThq
	 gFJsHkZjplbfsNG5qViNkAfnIdFTdBPxHKI0aC9tYYEQbvWjb4nIG9PnDqw0L4BavecWE
	 oORpJFfK+qqMUCQb2kJJFNbJfLhbaWUO8x9Ri4SBaFpy64lFV764xfcBvFJNXkWpBSv4Q
	 CHnu9WcQN8377KXboLi/RKUp9Ek0jWQqD22vtLqXnu5n0/qc4yFvjhiFsCgY0VokxCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R/kGWkXt8JEvO+G0PQrb96KQyYVPbAqTDWTZO/Q11PY=;
	b=clYvR6l8KdaysSDYXKVGJycei1C1Z3b0qD4S0IAoTBl030eEiM0kQ8PJTp73sxI5zE4G
	 /1OxZ5NoaGBdQRqhDH8a8w3C+Ps9njdKM7F8a6NEmOUAdN91o+/eD/OA8Sq03M/+EDKo7
	 9Q+5xyg9ruJmQc8y5zYr8sgMpSHqXdt+wGEZbpXST/4UuXLvLZDqDNhQn+i7w9ic/j91+
	 lOZ7k1JCQRoL+hYQTTMRDKEL8tsyleXiy4L/MDwQsB6uXUnXFgli8NRVeblDCwjfgdJiX
	 kPHKaUivnmwCNzMyF0PfF4kII/FnpKXDT3T+gGCL6emJTGA1LHbzSKyL4bLMNVEIbHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Txbcx/bL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F8E606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 13:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F8E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Txbcx/bL
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so241059e87.3
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 05:06:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797253616; cv=none;
        d=google.com; s=arc-20260327;
        b=LivXkW739Gzuiv3jtN48OI1rz/3IajA2h8PMJhIYid6paKoAdc+1ZTG4Obc9l73UVC
         /loG/Fo2B9dgI42E8BV1FEGTSPbWqMwyoLME5vD472nRT2IS0kOJeJOO5zHlT1YZycZL
         Wl30GKAHhyrLCkNSpiSqkM8N+oXvKz9O2doezwyswMx6rootjwu88TZudtJN9Ul2Buoe
         vK3gFoIuh/UGNSPdeMFyeaVysd+JEBtcn92XXGzetHaJBWSd091FMFHvCbsY9r4NxC+2
         u/MoB9aJ2r8XZ+u21eheKnCpmTSd8gEknCMVnPrsJUpCuu46FwsgC85AOOOwj3C1Rnbt
         G+pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R/kGWkXt8JEvO+G0PQrb96KQyYVPbAqTDWTZO/Q11PY=;
        fh=s/4Ux92IYvCWIeU5bXBZhI0i5PkbPgn6R83ppPtyOj8=;
        b=oVi1IWLAfXLM1EaLDX4CsxzVZaMdsen4tglOqYGslkRaw1IfdJH9rL6yp1Z/VmLUT+
         xsMmRILS+Hk2RBj8/j+lGKuR7zwyy1MGpKOPkeNEH10yfSwMlK8VE5e/KcV4Qj6AVbCN
         oOtXkm1f5fnUUNkXIN3AYuyjDWfZPsUX7ubds6csdS7cxcEjnuhzXZuDOGcm/hPVi3Oo
         I92FXmH1prDNLfhuyjVYIBlcv03fiWgkP2pup8jQF3ZGjO6zGbW0razGd/qFSkXb0AW6
         y9o7iZxOcYoq2sQFEp4EmdPhRRhszvzn5btDjcoS2TucUCdixtMYzaaICZqSchKa24UU
         M6WQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253616; x=1797858416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R/kGWkXt8JEvO+G0PQrb96KQyYVPbAqTDWTZO/Q11PY=;
        b=Txbcx/bLPZ6TkADTieYmaxvfUoM6UDc3k4pSSV/Z8of5cpyZ49gf7Qzkgu7d/wlksK
         xNfd88aLFeqId44O5bWSGoABf/4M557B2c1h7w7+TXDqVvE3wiW9zMPy1IUXt3Vlk5nG
         lONyMsIaHR6PEtitRiC7PUborMavj9ark90m2X4oPy0fPINcMMGC1SlxdtfXhealaEjv
         PX4z3yOk6megwfoNtOJy1wcfakRu77q/0cb3L7w24fZp9kIFpn6G6LVVdP9VFq9G12Jm
         1yTRdfUhQw3H99ac24gHM2tksKh74JcyLlAPGbijogztyBh9KZ9UnkS/dmDtf8KV9qhO
         pz9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253616; x=1797858416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R/kGWkXt8JEvO+G0PQrb96KQyYVPbAqTDWTZO/Q11PY=;
        b=v+w8KHqCyxsIDYC8iwElFuoLpyecnUU4u8IBY5JKNt/I5chdsgBY2tRRn4NZNL4P5W
         ZvPZHjiLuLMXGXjkcfi7A37iuvCEVPzF/JHGRNt68cxcOM4f79fmHGiAPjH4Upnmzsih
         NZ1+dY0nT5OMCZPAf0KAD7cVQAOxMd57vXJ5Xw1hip6kjauCYTLlTk7BLzaRXP7iGHCf
         IzrZg5pVwfLjVZvVEOYaUG6bz1QvzDf6Lq9rUitrcOW7IrEYUv+/QFr3ZFSDeBpMRyfq
         gCnuadKdIUlZSH9CN3REmgMze9FIt25BbctCqGKnV3NwQbNOG/vRMChuNqKVJduz1I47
         8mWg==
X-Forwarded-Encrypted: i=1; AL+hErE7SdHt8GPvqjHW1tQhpGQuiXj+3unnPN1VHxmMhNtResbNyBvsvKP7sEymIX3DNggVOp8yL6nyiG3FWMEZQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGoIpSUivFUZ8yoIpXXcCXr3ePsneaChZEucj6Z7wAfklNFzAwN
	7rGysjOXmqJlZB0T6wQ3JSFk8OKApqG4HLawyEE1URalrNiyFNtnW0DaVeF/EBazcCGEQ/f8kJS
	/L/jwakRBmFfHgtD9V2IEF/ZQtdxoRjw=
X-Gm-Gg: AZFdTZelD7eQj9207SN9W0qRrssT3jY+UaLhZnFG548RJCniF5HYiII55zt5JUtlrRW
	6UiTWUU74sXGhHvag0+E022p/frQe5yvsSjUs8Fntg1DAxFuY+GA2Ix6tMUrhxJ4Iw2yPrWwms3
	HUDF9Kt70WZBz7jFDKxOPlNi9YbdSm2xirTYcClohCqGAYt0zwGx/pfsK8LqPSg2SONF6nvM6jT
	sJnAtfipUAD2OGaO5KDZsuXbnTn9uIccspMs401r8MMQPi2AlwRHSprtiar8CwBsgiGoZeHPIT0
	qbn/3AYfYWU5X2NZmjKKlm7g8W6/8XQNSrMU/6nZRpmDqtUiXHCKLSNY84w5XdSxlkjiD94ot1G
	LmfkQw4TCZ1LbSUzd0wFh5wCzIK6zEh6iX+cGOZLGJxe1jTatdudqAxE+DDw4qdLBcHl5og74Vd
	3cqs/qR6UJBLnGV1WxC2jY8YBiNSPc4B3bcR29PH/hZKoSZwnAiowjkqgYntHUkDo7utLfm24Ki
	bTvnn/7GJ5FZwFiETrvQTcZhTLtaP673ljBmu9N68gJ+QS6VTbZ9vZNz6wWMQ9y8pnEpjo=
X-Received: by 2002:ac2:5683:0:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c512658ee2mr1866319e87.3.1797253615764; Mon, 14 Dec 2026
 05:06:55 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260916-docs-rust-num-integer-sealing-safety-v3-1-00f950426c85@younes.io>
In-Reply-To: <20260916-docs-rust-num-integer-sealing-safety-v3-1-00f950426c85@younes.io>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:06:44 +0100
X-Gm-Features: Aa3M54oXl1JH3CR0YUmJ6B20J2nUPEJloAje_Ld8YqW3v4E-nbDh7EN_Q9x6WGU
Message-ID: <CANiq72=h8_eehKzvbH84DgMjWxiHPTPudWZZOLEzB5Jt3Div8w@mail.gmail.com>
Subject: Re: [PATCH v3] rust: num: document why Integer is sealed
To: git@younes.io
Cc: Alexandre Courbot <acourbot@nvidia.com>, Yury Norov <yury.norov@gmail.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Sep 16, 2026 at 5:10=E2=80=AFPM Younes Akhouayri via B4 Relay
<devnull+git.younes.io@kernel.org> wrote:
>
> From: Younes Akhouayri <git@younes.io>
>
> Bounded relies on Integer implementations to provide primitive integer
> semantics when justifying unchecked operations.
>
> Explain why Integer is sealed next to its private supertrait. Document
> the dependency inside fits_within, so callers can rely on its result
> without repeating that explanation. Mention sealing in safety comments
> that directly rely on integer metadata, shifts or conversions.
>
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Suggested-by: Gary Guo <gary@garyguo.net>
> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> Link: https://lore.kernel.org/all/CANiq72m8kycbfQ1teyne-OtB5d5TsUcX_WW0FC=
kWB3Ayyg-qWw@mail.gmail.com/
> Link: https://lore.kernel.org/all/DL88SQWYU15W.2CVZB5NVSSJGK@garyguo.net/
> Link: https://lore.kernel.org/all/CANiq72kx-YPPEruOFdu-Dp7GX+8=3DEt6svG+s=
QtqEmmF7kpnVyQ@mail.gmail.com/
> Link: https://lore.kernel.org/all/DLDSZ09SM8HI.3PHPYGLV2YZBX@nvidia.com/
> Signed-off-by: Younes Akhouayri <git@younes.io>

Applied to `rust-next` -- thanks everyone!

    [ Dropped the mentions of the seal in the `SAFETY` comments as suggeste=
d
      by Alexandre. Moved the comment above the trait so that `rustfmt`
      keeps formatting it. Reworded accordingly. - Miguel ]

I also took Alexandre's Acked-by -- I asked him privately to confirm
just in case (thanks for the quick reply!).

Cheers,
Miguel
