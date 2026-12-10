Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892070;
	b=TE2amma2iJOCma50Wal/itFFILejJUm6INa053J0duZ5bfj+35d6v6hmkGoBr9iG7/FC
	 XG5lHGvFwMCli3trtaCj+0llQTW1gbj3mE8rIUogTJWqmurzQwzrzmtHPW+pamgl7Q5N2
	 FYbqGDRjoB4zXrMvIL1E9rXOw6aMa9xLl9CEWwZ8234wPNFNjOw/XoYckogq2pb5dpprT
	 Niq11DAXJqax/9rWeBiOMpncYHs5mwpKsUu/QkwdWWuccmIT+TdRrqwsLuFGnvxJ+BhL4
	 azkGBW/AwF/Yb1qO4a54/eHiDVd58l4GEM+jkV6srHPYb9QXte7naBIYRabGZZq/yvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TQnE3RUveY07hehOAdLD56HsUT8gkXSKkOyF2NTqtyI=;
	b=48dUGBzXJgVb5CXCEjjeB8ufl1nkPHjlS7Khpsqy+DPOiuR5HqbPMcYtL3fAbtdStNys
	 7j8SXHb6oBpSQy6AxFubm3N3UuzLfOA3dPqllmU03YQwYHbOHIKYWSeAs/rRvxR/mcqwY
	 eWCHtXV4HMeUwXEWwYUVWZk/DCOg7ina/NbcRx9+ctL7aY6Rufb3kHrHY7tgSMA+HWsLh
	 VYiDVdJ2t2rdjDSLHYaRXlB6vHZt5dlfqTDGNG6Nh6PHKelC/XrzZO+ZYDZrsSyOy5qz8
	 TdLAAJ7Oix+/KnEkj8PyLy/l4oImoRQ36Ae6JusAm/Hhmw+xT7N/bUtNC/Z5RoexEww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMZT9VrJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03602606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 08:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03602606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMZT9VrJ
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b02cd1853cso2782641fa.2
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 00:41:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892068; cv=none;
        d=google.com; s=arc-20260327;
        b=lLT6jFyWak9/eCgQwNzhhvG/Xcf/Ow7AyZcu5YEAMlP79qzmTAFmkfrndJzt0gf5RE
         zfHDqJgS66mSkhy+ApP0+zKXsxdzBLlOOfth6Gxo0RthctSKXNqGnEsuQrQz1m5qWEyB
         nshTmBjzJ5iirG2HDiv482GSqxjJVU8wMTnoyi0RhDa1gz116q/yaug0AUQxrfOnvuBs
         eVGcl2BWdGznwf/U+42sbveaD97rjyhniLAuxaqkglLQLSl6suyeNLys6aggTMEwjyLH
         jiNBHHtyxXePirSB/JOKz92msA1Wh8XkvEq6OmbVWsndwAiCCPW4Cwy8dlFzv0cE4ToI
         w5BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TQnE3RUveY07hehOAdLD56HsUT8gkXSKkOyF2NTqtyI=;
        fh=Z9kwuSzggr81iNocL9bIMew0iM3QZmYcytI02KkPgII=;
        b=qVz5BvgDDZU3x9Vm08tywPdi4vqVgDTnX0E1CTmp8i1HykfIolE+S15DVEaDpE/+5O
         kdkJwanXMgQCX+5W3tRgJ+awzLzbAGCK7OoG9F6U9xZmgj+aK8Md2bc9fuF0BsjaJuuP
         fBw6zLrAyZjtjajV/U0TCyP0APilRoCAe+RULKJzcBPKa19NSnjf8AnDY0aGKPYY8XMe
         GVi4koJu/fHyADU5UOHIasHy5coNkB6yOzXfnwH1Qie3Oxs8RkEgocXFvAytpe3ViS76
         qhlRkVs3lFFsbropBZW/aZkyOkkxK5FyrHc8QaAG0STU9UZA3o7kjs82kIwvDMkdv1YW
         mdBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892068; x=1797496868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TQnE3RUveY07hehOAdLD56HsUT8gkXSKkOyF2NTqtyI=;
        b=gMZT9VrJrMRfi5wOIzBIWmkxL9HPBsPe9D7ge07n8jPTe2ghUsVIEw5sFG2dA82OzD
         Q49nh0zlBGPirIMqLPnpsHacgVcX+PS6Vqx5SW7RvZQBWrwGnziRw6a5IBT+X08v+4T7
         rlIrqhpIVNJeoZR9VywbZW55Jh4K+xQtaDVG867/3cRiBsGczu9TDR9Zy/sPd4DzobDg
         pHFGIgpBH3kLBwoJJIMczezcJjTra7lzw9a3E9/RY6LtUZk30fAiVpeb3W98oh7wsYtN
         7INRFgqf21mnIP9t3Jz/mUVu2v+967DxxWVsPLJmb6y4uAEdihusld8/Ho+Hi0Mg92TF
         U4RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892068; x=1797496868;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQnE3RUveY07hehOAdLD56HsUT8gkXSKkOyF2NTqtyI=;
        b=gF3IgCFb1TFm3KYcvi6q7k+ygYh2O+iu0O3qMf/7T3KXZlp0Q/ZvrUbAlzoroTRGPv
         nI9lLI7SZxqNPzkVBCpT2CAf3b/ebiBghjA35fD2NDdL61npFunfrwHEbU96ddK8oRSE
         L8v0mNq8o9bXQzEMv2kSY6nOeKw/bW7ZL+pcMwbsbfliw5nWYToFp+PSPCGGuSkEXiH8
         BnE0mWeT41Wi+ePFp/wdMJzyU3WHdqwl6cjRkxxEeV3fOPiZ3fqtsmo2wEA5wRPZqj6X
         6wbGy8joyFsyvtlEunvJov+z3ZpIp/BDeNnYQDZT2vUxOub9ave8amOoTEmshrjMI0jG
         zUeA==
X-Forwarded-Encrypted: i=1; AL+hErFD7yIJpvM4Bz21dD0lStxgbhrtNDmjNGm3XmUFENF6lKwUS+1Ib8QJEzC0lTWzrZIZSi9EfxpDu643ltKhZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpr5njOY2IeUr5wPCIxktAXESawfkPta8+iGGRhWjEFIKgyF6Y
	lI1ksVNJaDjkhVOWGRv8PfeKkQLQ5+HHpecPzIwHhGkOLdQgsIB54k7J0Vxqhc+UV7Jjawzadp7
	J7iUVi/Vp0QNQVcINkTCf1Bf1xtHmfrQ=
X-Gm-Gg: AZFdTZd+uO5kS38i10QXlKVXBULrqPnTjES7LWms1trQ0zvaZWp969FMYpQf/hublYs
	mAmM+lzr93BVjPY3r5pRhnsoiqsTf5BLZChv3ZLKNuu+EWORmtqG1qRdw701Mgj2Bx53i1ECIj2
	RRGIp5lv6Z7Yo2BJJ5vBK4uktGKcKbs3bssewZr+XQH69IMtGQ9mTOZ+BuVobNoHjyYCATeIvNg
	oXJj+viRqydHXPczuwMBkUAg9pk5+BlPMxnGvIbTIEeufW1JkwJ7Rt55smdYv5rsPXF5KOv70Ah
	uouggKIq9IU4URaLqWPis9l72OTdGtsPZ/corqjeoOrmIHeayebqVxSatbt6tHJFRFZCAZIZP5W
	H1OWGbDdRINgP4iQNZeyc93GwjPX5QlX7McFkf8ngSHp9LUEMaJzeUFCHqyxE9ufBfT6vYDxT79
	1ilQKcBM4u7M2u7npo2z4rJkTjpWlwqqfB1pcTltzPlkBoyFSYH8QtxJqsKt67zCOohFvCtPpdW
	zphe8X4xUoxV38cRkXPoH4/YqmOWw69OMh8b/zSQmSdt8sii4ftAdJ5FPYm92Zb6OADAlhG9w==
X-Received: by 2002:a05:6512:3a86:b0:5c3:8f67:419d with SMTP id
 2adb3069b0e04-5c3b4fee7b1mr1390736e87.3.1796892067916; Thu, 10 Dec 2026
 00:41:07 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125120959.244175-1-w1355457260@gmail.com>
 <20261125130930.288234-1-w1355457260@gmail.com> <DNB3JOOGBDFT.VP3RFUY3QJEQ@garyguo.net>
 <20261204030330.426888-1-w1355457260@gmail.com>
In-Reply-To: <20261204030330.426888-1-w1355457260@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 09:40:55 +0100
X-Gm-Features: Aa3M54oon91kCQhxE4BJjyjMaWXTAZ2Tf--RHa6T4GGgIP3zhhNPagwgeTXVk-o
Message-ID: <CANiq72mrfAhkde=Sw_1jZLyZFcCpKXecDCoLN_4TGLNRK7-8Kw@mail.gmail.com>
Subject: Re: [PATCH v3] rust: error: add KUnit tests for errno conversions
To: Zixin Wang <w1355457260@gmail.com>
Cc: Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:03=E2=80=AFAM Zixin Wang <w1355457260@gmail.com> w=
rote:
>
> Would you prefer that I merge these two tests into one, or are there
> other cases you would like removed or changed?  I am happy to send a v4
> with a smaller suite.

We discussed the reduction of these tests yesterday in a team call --
could we focus on the ones that could reasonably be made doctests
instead?

For instance, take a look at `from_errno()` and do something similar
for `try_from_errno()` etc. In particular, we usually want to show a
normal/successful case as well as an error one, including all boundary
cases (whether in the successful or error paths).

It is essentially what you have done for some of the cases, but
refactored as examples. So it would be a patch about filling the
missing examples, which is "doubly good" because we get better docs :)

That also gives you the chance to add docs for
`from_errno_unchecked()` which I didn't see any tests for that in your
patch.

Someone also mentioned during the meeting that it would be nice to see
a more concise commit message -- please consider writing it manually.

Thanks!

Cheers,
Miguel
