Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144590;
	b=DRF0Ta8MyJe19BWU8WKJFrkjiCUPQv04uSr9cJh+0c5HmGzEiGNUmhY/udi2Qh43QNaP
	 YmZtk3TS5ZRsLB6oTx22RI712966CoqR25EPtWijH/nc+OcdOF+zA1VPTu/uE0pCwOpnX
	 J8maXLVeNpS4AInaRrGvgBy7udorDnKmdzLhtZ+VUIRR1x/3wqlbZDXEo2+STdrU5/KIG
	 4PFOvzaQYC3QWFu0mIjChRi0uW4PCoDik9WS5MnAJij1HRdwgeFl88nIGtBa+JkczC5hH
	 vDoX5FCMvcIoCGxx5I0USTpssZxjBZJWrkNg+baPpJ4tt/a4joGWpn+MIKnMrOK6Ejg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0VlXEBmHZ1NuHCH3uMVduwI49etGL0OZfr4Zfw1zuI8=;
	b=KtYDDORvxJROkWeX0nF5Sx0l9AQTUERPww1ZqdCqPOJFn+/Hy2lDE/YNvixAQW6JbakD
	 RL8pasMPBF0sO/19bfax0SUwaM3NlgvYtX6MDwbRMaQVUYaLvyA5Yk0nwYAVyPdjpeyQv
	 s35g0YH98KGMQ2V7rGltzlUEvZiHsL5EgDVkjpwy9rFplZHPtZWPPcz5outfUoGPIigJa
	 nktYAZP30dwj6mT/bh53eW7y70Q/QF7x9tB+vDz2RGBeO0i+fT+SrWqeZpRc8rS8zty99
	 6jjKLmqXYlbz9OE3zI+S+d2lv7ilknT5G5RzRSSzgNMdkqKXa5WmKZ/dC/k2QWCuxLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtuloFyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77223606A320
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 17:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77223606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtuloFyk
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ab30d04674so12148231fa.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 09:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144588; cv=none;
        d=google.com; s=arc-20260327;
        b=LCT2dqDiYQcOAf+i2uMO2OOlhKiynyJ54iXRS7kEkgJ6CVhiizO1pOmpQDYenFsvcH
         XZz0YsBsbueMS3OGw33fw7mE6LXPp8Wm/5j6G4w/TvzN46g2BFq0W4kavvLwveRqkzGU
         Ybd+4fpY0jK+MAcFyGZTeize88EsToXaYJRfQmHOnYvlZ5mWG+w5jvRYi20Ghu6L8GK+
         etMhwxTiZYHZy4ewGeHW7SjHcVQzucnxvgCBwIV7SO2iYqGI2G1N5JAahb0xoF6J/eXs
         b9Kpc+prHsG4cDr55FfA0Bx1XKPQtx2K72MQLULsRLN/EJXvqymPMTiUilk9az7p0wBe
         ILow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0VlXEBmHZ1NuHCH3uMVduwI49etGL0OZfr4Zfw1zuI8=;
        fh=37ifhZp5EHOnRnh/lKhNeEV4PpEq5vIoWqZNLP8u790=;
        b=XCamVW0r6SwBmrOJJ6nrnPNho0Mgzzn36uS/4qH62y9FsAuP1nKjrmHIRSi9S9Frgf
         tvE/BHH87KVpx+dMWVxvnpv91UemilhVt9KFXtd3SLtZVs0DBGa++Cag3JjhqnVVA5bH
         qec0/BHVIs0iyG/4Wma3bA2sOS1bHCzq7Is/pDqX9U62lbhRHLjeahsVBu0Aq2PuuvSD
         7hfTNqgyIMaCW6MVM/c+kyBf9x1lRSJUTOW5DLzEAWjFDMaMeRtr2eLvQOEJ3pfWRetk
         fxSXzV3KeHl4aUSYsjvCLb8rPf1BB1xHY02cwrpdtv8Vz/H2lC2IzG1dA9BFgoLdPD7A
         bOrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144588; x=1796749388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0VlXEBmHZ1NuHCH3uMVduwI49etGL0OZfr4Zfw1zuI8=;
        b=mtuloFykxwUbNQYjzijZIxMhHb74RUc4kUQkyUSkNteFeqJPanDnPW1O8ixopYfeRD
         sbOhOxh8JCj3/TuF60VcMVItob2ro1M7nCKms+4EYkc4VnQkh1QQr0enSfGs8GNp+i0b
         5B+ZNbcFrCyyNgCBK5fvwRhY35WcTA/ODoSZx0gchqwv2OFPyEvRn7sxslLqp3f2t4Y5
         U4F6MiuipaVLJVXkIrWzwzj+tRMLHYBRWFAM0QUfdQiLymi+YCrcRKTy7QQtZQ/0We9B
         RmDgSNrmBKGISuUPnad2DNkf1TiKFM+pJg6W2rptrB+CZlcUU9KGY3EPZZBW1MHNps6o
         ZY1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144588; x=1796749388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VlXEBmHZ1NuHCH3uMVduwI49etGL0OZfr4Zfw1zuI8=;
        b=2YEfQFKQLx9JZGvWHW6yfCacQAMHRJj2CoPDYUmkLayx1rqUKqFNs1e48Jq+4DbdRW
         O4d6Y33zS9dcpKlvB0ogVL0qOCY3WD11FuygIbpOEHNSm5H19gtIRXGMxe3fTQUaNGT/
         SbjKiSA3UN5oRk2FmP4LmUSMMYS1prKWvIA8ebsjH4VXG24qN/irlyF0mtk+pSfbUnk3
         THRDz/cZxfZRmdiEPc8QGq3kMxAd/gIpXD2Jf3/7lxAyk9gC8arTILB3POwiCYJ8ZYl9
         QYZKRtHkCw6f3xK1gRwRiASZYMAQ5Hf89ZO9u0UCehg2TTCK8iA7niqP1rvkks7CikiE
         Gbkg==
X-Forwarded-Encrypted: i=1; AL+hErE5A06mKkcoTl5WU80/FKHVujuRYBwZOfWypO0bKgJFwoQymWciPY9RNGCChEBjLhp6CWgmnRAejFidwzyg1w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+K8jVg7tI+LDY3tz6I/6EAhOUQXGtnR7x4H3B+pTW2NK8dDM6m
	Rd/5s3vmvibSiryn4mukY4V0zWE5S0AyrdYpsCGDz6vXjvKSU7mJxjUvBu/QGbcY3FNA0UAxe96
	aiOrKwG1cCbDC2Q2Uo8rNGXerkOYDvybI6G/L
X-Gm-Gg: AZFdTZcAu/bhIKeC2VjtOzcIHEJOMQP7nbsPQWRuQKmlKjTBj7Bi+wsMkhAuSoXRtK5
	Mtia2L2KAb+GDkiNMkde4V950kNko4n1vksZ8kq1NMdisYR8tYsYI/+E9X9JxLJA4MocItmbYdG
	MQU9E1LmcZAWX63JcvP6eC68bHyBQujGyFeus05Y4nH9QbhZY60T+Vpe+wZ+46+1BhdCxIpUDIb
	r2QNwMeg/Z1biuDBumRtP7vTSUdjV2zgin+OB0Lx9SLrdZZZ+FKexTjNG1fscMNiOHVBmvwTTV5
	pB7MZruPtC943wiavreadyeNFoOjh11lUvP6uXE5RC9+k9IiSDtFNzHBBZftCzbm0ozaAsZH7eA
	jlpVHw72hM5y1LIQ7ehwZqecQTQQJ8wC61rDetBsrlqejUEI8xbm+2dLiako3iOJ9pc7RYu5VH8
	4EU/RuRr22B3V3E0opxC0sDJolhGXIlFq/P9aA2V8rTz7yZTKE7mL96m2/qpHu1ShvJtBCs7sY/
	mMHKXR03tc9ZZLEyhn/6b2DdnS56FtX4Bm3tBMwh93828a8UyDVtSW75NC+/mQ2Pr7MVWUX
X-Received: by 2002:a05:6512:12c7:b0:5bf:a48b:7827 with SMTP id
 2adb3069b0e04-5c1bc6bf385mr13252526e87.2.1796144586132; Tue, 01 Dec 2026
 09:03:06 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117233901.2212899-1-cmllamas@google.com>
In-Reply-To: <20261117233901.2212899-1-cmllamas@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 18:02:55 +0100
X-Gm-Features: Aa3M54pIDFZTMhGhDJGSORq3GGh2-ROb1KlOT02MNs_A9iUjxCeS5rGZdcS41Dk
Message-ID: <CANiq72muAdzV7tQsm852saQjuCOCR=GfAwjwLXnjg9qoaNMPOg@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add rust-for-linux list to binder
To: Carlos Llamas <cmllamas@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:39=E2=80=AFAM Carlos Llamas <cmllamas@google.com=
> wrote:
>
> Now that the legacy C binder driver has been dropped in commit
> fd2bc059ed46 ("binder: rm -f binder.c"), drivers/android/ consists
> of only the rust binder so add rust-for-linux@vger.kernel.org to the
> ANDROID DRIVERS entry.
>
> Signed-off-by: Carlos Llamas <cmllamas@google.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
