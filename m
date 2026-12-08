Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743234;
	b=jyQEVpoJxy1Kfv66pvzpECfaQH8SGsEc03Xycpd5GLCxQWDVXjwxOAGrehHYsABWwZHv
	 2VqrUTB4vecgSyPltkys9e756Ck4BqpOnOSBcntBKLO/48N5TJuv9+9/Sp+o7R6lr7AkY
	 4NuAW4DrOR8flXZ1AM2RmihGennructpHN8HlHbirHkfe7/oHkldewsJ9QW11LKnavYBP
	 1xBSZR31Uahx6y+u8UQYTyB90PKUyWuX8oT1cH5Txc/wq5SO27kXhgKF6pN6ft8Vi4NVf
	 EI4DX7wHxfn5znZLvfh4Rj9PprbQl5CH59nzepYeJt1G4pVe1dtvNLkLBJiLrtjxmnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
	b=u+1AI0uS1S0ululmBcG3BZtK1bmHtgzd6euivYkz81Kq+0H8W1m07opzfvh4bR4bXITs
	 jDXTpoaPPrnC5bhs7D3lNIOglTaUAbupJrAQlFj9ucIxqv7yX85KVDkKacOyCP+DDuTAI
	 mcUlSMw7Q46ooY1io9RKTaiDYJbULkw6Rf65rLDNbYiukGk5e64zQayWisvn0YEuVtr6p
	 YshUnHfjHfzZgcNbwipB0TgWnBexs6YGt1mxdMdTscgr9xp7IrwSuO3rrBDNwHCy7Du3X
	 U25YDvzTkHDsp0DCkXY4TPukA4aKXzCBdGI6X1IyDQybHculdTtB88gAK6VBOqtQrAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sruN3KOj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEFF606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 15:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sruN3KOj
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c00c727a26so316367e87.2
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 07:20:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743232; cv=none;
        d=google.com; s=arc-20260327;
        b=ociDs/LyFBraVkFg84ApHZwSblHzkAHzowYKnZv+1nl/tM+hX/yUqN65UNFeM9uMEh
         6OCYYxsA+jIYyFXQ88dO82aNr0v02Z54mkRDV8yPMo2dmMvDupKOb/C3EutXxJMMQrsG
         1K8kDmey4MOtye0zbiUGPTwvS87+3lRDMaELZWtdAtw/UkYr2RGRsTEJOMisu0/z4OXz
         ahfmT59HEK93BxlAvCIkRqzGBZTDa9e4u+8FhDDu2TDLKKaGo0zTyQYkiLinqyzwDh2r
         Fs8rRE4MGgIrTFlObx1QcApJ6GLaL5IHdtGGsfg7c0JVI3dH0yjMEezKb2nr639KX66D
         dghg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
        fh=V6kzqx64x0HEoZK4YhJUHFC6iA5ytwEgSeEaEN7iSFY=;
        b=FmFFC8yx68OldAe7PYfkaxPOkx686uPJH5hQpREts55s+quK/+RyzVTgxDu2m39uAz
         4Kpe7k9zUNMstTl93uQVCVgOGecT2HiAk/a3uooq4LqjnLMs27JcOM2voQR4u0MB45uz
         ZRUXDTlijMBNHcXQbwPNV17Tkee80BnNODCsMRjmuqX8jGZGO2kwim1eZlxs4tftR/QK
         H+L43rPkUK2TygTJGQj+ucwD4bVnXvDxyzJHhOqIa4s8ObckeZ0fUTL4FNzDDc3NQqAd
         SJNWCxmzfm6HGp2DC7JR5OLcT1jXK1aPR4n0UNOcnTULTegMNaWL1FrTrpY9i4XRQpTl
         7xjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743232; x=1797348032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
        b=sruN3KOjgrUYRPkr5qHi/r9b1OLVRCQW42DNx6urTZyMl8iSGtBusZfMYJkAnu4IJu
         E9fQlmU9rnpIxlDHupuqdsCTwVdWtM9bZs16ltjlA+1+4tY2KjGFs5IA4RlmXhVSI0+y
         CaH3m4VuOeSoU7qbBI2M0UW8HEmXcdlEbFvsEKWmtZXifWWSTAiYXSZUYPNHGokQHPlU
         +0OBbuml4RP5ulNj1tfWUdrIoxF9AHh7EAGy/A1xZ41sXBbsWfZ2R/X2DBSx+gjQOJn3
         EPIkkpfs1dYQMBqVD1tJZqL5B+Wx+HRl4ekwcHImQLCvpHOUgtX2VxeUiDlehpF8iq8s
         /dqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743232; x=1797348032;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
        b=JPIBB8E/X3ZsrrQz2WN+dSoCpq7l1T0IFoyAiVBB2c9YO2tPgYK380pnh25q5zoRZa
         kHdqJ0Dzi7Jt5ZFUTTYQjKaEGu66+WwMi44yRKQIXVvgAJxv2uAzdTa18LxaL6KNxARS
         po08SmB+bL3EM3QV9eiVKH9RWymaIzF0vygC3BOwezTV/DNvtkpXhH3Fv/CeX5r5ph4C
         8UEeX7cANp7B9dDxUCDU6MIX2VRfDDGpyEAM0zY6Ef9Gb+DoJt6IUorJR7EDbKTU+zgm
         Xj3wEzslfl0xWyzcs+t9N9p7pfpJs+gP0YyFt4DReIi+tIb1FGIKX5yt1PCWYby/0yCD
         Jr3A==
X-Forwarded-Encrypted: i=1; AL+hErGvpGnZ/D6375lNrQDpLzxpKfAiMgGtYgstl3HHZ6qsyMy0X9ndMLdzfv7lbJqJf8ExzOnxAFxKtnps+mKVwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFW62vvxdDO3zeI/w1Ki84JZCs35+V36gEwBWr6c9JDl88K8jup
	T/p3Na76zs0+mOMnrvqdPCH+4j/suBibRYrlmTTzzrJlQLEcx1EtytDrDNLrQWmultL2i6w6qos
	L/JPzZYqul62x0fIsHFUi6KgqIml85wo=
X-Gm-Gg: AZFdTZcbi8LE6gp7080ejLA1oWw1nAucavnR6p49e0rszgmTu0yugsAUYfeZ0d438WG
	d5NCGGbbvcWDjsaHydtagEZ+X5SP0e5o1rKU2y2Op4WR23A7rPdIB5OHvexmop4BnXTawpSa5+5
	9EBrU7vpsKSyFcSJWm/L7tX4jyc3nhx+PasQR1Cv4qBDCR2nRome3TShxU5R90/mPJBc8x5hhEL
	DuTgbE1Iv2/25haA4tWtSOBUiG7KR1uuEynw1MPDLbEzmaGkI0U4Zs1DtqRdTLNqYdVr7WpbNPe
	H+fC4W1k4Dr5AIQSay3SD/1vcyp9j5XmUKcbZ8Bk94Gc5Hf0/kXWrdwjAJfDkZSiPboWdksxrbS
	+0FRKtF0Go7IhlePYaWM8kC82GKlcAE8cSImTV9ed7DsMsBZbbpHcrpgK2AMZkjfyl/SfbK9odo
	G6ainle2/NoVT7j7ixPvAMknvcgOCujDi5n61ofuByCg1kUIRA/Eush5JTFZKRotjHkJCQn3Iy+
	KFQEyzduRwqEx/ovZ2GH0oX3Fck4/GeoFRVUKsedE3r7Psxe0ZbAigjpwNdRDxgpizXnnA=
X-Received: by 2002:a05:6512:2312:b0:5c3:a067:567e with SMTP id
 2adb3069b0e04-5c3a0675909mr2000439e87.5.1796743231849; Tue, 08 Dec 2026
 07:20:31 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury> <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
In-Reply-To: <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 8 Dec 2026 16:20:20 +0100
X-Gm-Features: Aa3M54rhknnmj3nsrO_gsVir_hWBzzOXy7JJPmr5CySkt1GC-pprutsLHdGYy_M
Message-ID: <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Boming Kong <michaelkongboming@gmail.com>, Yury Norov <ynorov@nvidia.com>, 
	rust-for-linux@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net, 
	Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jakub Kicinski <kuba@kernel.org>, 
	Alex Deucher <alexander.deucher@amd.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:19=E2=80=AFPM Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>
> In practice, we currently have 2 structs with embeddings out of 234
> bitfields/registers in the code, and zero pure overlaps.

Agreed, if those are the numbers, then both should be tagged.

...unless we know they will not scale like that in the future. Perhaps
Yury is thinking of other use cases where embedding is very common?
Still, even then, we could introduce later on a way to allow embedding
by default within a particular type for those use cases, rather than
allow it globally for all bitfields.

Cheers,
Miguel
