Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797195568;
	b=ZRGYqushw1l+/XpyWUg4RZ/HGlHoAV4/q4xmrEuDJlBcVn8l1uymZGAglpdLn1oeAyC3
	 H7s+griTjnT89sKa2bRNGNd4aCzydxpQUKXeIKxsqtYq1ojiL3mcVQimpT/xB+od4iODD
	 /KyoG4b8O13huEj9uznhM6jJggdTke+w1kZhhic2K/zEIQysHDmLZMwLW0SYhGyXmrRV1
	 kms0bFiwViLHZ7+BogIswBDHKQcih8yUct+u5sxwtahH/T65E5zikBeQQVOfk9Js1KMpM
	 a3ybZh6GQem3bfw5c+kVdbHDP43A1SpyrsKb0Dx9DitdXa9k2yhHFFqcaokvt2+Y4mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pJp7ADZfOnkil8p7ckN4zAYeKQf8PxfOuAZcYAzFE1k=;
	b=D0omPw9aUkkbzx58a3u6oSpwO8qFGUWqkUjZn6tRF1JnUtGsB9b0kKpUnkvygu06S9Ea
	 UiwO9d7ZjluFp6H3cTgcayEe0634L3431bUyWXE/tTHY7sfRJoXvfQ4yNFmneOGePI8CF
	 zcbtSx2VVZzUFReqEp/+OA2dkxxP5GqzOimwNkHP19d4GrU22QCTNtX1R9EHIlVJfvFCY
	 WVCfqdD0tpwJb5TFHzlUg8dp8d0opRAK4o/t/GzJquUsYEgzAZyl0SD5pw89VLgaC6O7A
	 f1oznMFV8hl3rEmu9dVnpsQuDFIlcdsBvj0JOcD1Br+DeQzjq5wYMQztd9yW12r7BWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PG0aL/2T";
	arc=fail smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6985606A31D
	for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 20:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6985606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG0aL/2T
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so2354501fa.0
        for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 12:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797195566; cv=none;
        d=google.com; s=arc-20260327;
        b=CM/iOm/sbEVXvWH3UnI8dFXvvvnjU3WzdtbsCqDm2CvDajQVhP9ttppBGjokamIyWy
         2c2yfJ92N9gupaO4Ne4HW1cLTPuOs/9e07B6KB2EYl10yQOpAaPpuqLkRLj3/TYLudRK
         40EHz/4Zq5+AdoNubSLWnrPCwgRREtIvWkgteUoZ2yU2S6EXsl+Ko7cxfUywkLfTj2PF
         rPlTbHvYftxtZrFGxnQIypjIkK00KP7teFq1Rw5F04o/URcfPNm4F0toGS7Ebb3hVlsf
         rkPbEVgxYNxn/nAbfBwXM7VxsEvP7peKg3zTiZjV0oaoKkNR2echBqQ3xvSEpgC9Ab9x
         JbDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pJp7ADZfOnkil8p7ckN4zAYeKQf8PxfOuAZcYAzFE1k=;
        fh=tV63YQG7UGLwd9ibpkzAJjfFPCxO0E8NWE1y5KoMXqI=;
        b=PTisYWURktaOsdyy2SZhSRgGISoMFPaJ2WV+uQT4p4K1d897piS1V4+61X3d7iCeI3
         3R/txAMEZy6R1ZeBybFSDrUqFMFlSFADOnqg89D8PJ484gQeYnoDK8jb/uoe0m17Vm0A
         Dpt4CL33Y0v5hkksSylZFaC6MxzCnSYQqRRyLAA1DmEFsDW5KscVY748zzqTfnEm5F6B
         OaXb6Rw81Kq5DfPAtT79b9ND55fGq0wZkeRgyrFbc05xzYYj2Sq2qqo0klZz4ZpmVXLw
         xosJAE+k5LOVLtb702ahlNBKBcHjvnqG6U09rn+E5we6oZP0YHMzU8JOcfxsyvchRR5G
         NM3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797195566; x=1797800366; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pJp7ADZfOnkil8p7ckN4zAYeKQf8PxfOuAZcYAzFE1k=;
        b=PG0aL/2TX+vqf3jwljC2xdReztnDbbgZL5qcdWekmAlVlnVAj0vRWSIJdazsNhbA3n
         k1VI2LU2iwtdTfN1c9vUS95p4R2Jfr4zXXMcnhOto8+C7GJduH5KKlmG2+h5jPXinomI
         y2bzgPsSXVpbjwBizMMfaueE/P7UqSiAT+y1iX9peRvuUtk+0jUi5qhpJI9m1h1aBe+u
         R3SiXAzIJopeJyGhDc7pkV1jwJclVfm13BGfTJUudEzLzomE3JPwcl3bJnzXlnOrfNqS
         frnEtcv3YjE51JZpIVildeSNpiaOUREv9bc+Ll8E+LuNrx/MJYrcNi7fOROdqqgsWOzj
         uWIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797195566; x=1797800366;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJp7ADZfOnkil8p7ckN4zAYeKQf8PxfOuAZcYAzFE1k=;
        b=Z+lt2Dv2y/dcx2d8LpzY81RtKnMKuyLevZctvwAo0VT37Wxn6Loe+Gp+1JW/0rWDCe
         dwMjvl36PkNFMg87O0KuBe6HYgKa6ZQsP9aajOyeJm6fevc/QifzNjjzPh6/PJ6el27j
         FlDABlbxWmgr6+6tzvPf9uMfF8gAEmonvGTQAZHTV8AanS7j1t1g1aazVsONP0qUaFVK
         O/hP6hg3NJvF+hFeCcyqZ9X3Ezd5wDF41XyB9WBBx20olXPZzv3fMnkcJmbIgjV3pN6z
         vqa7oqWV0hZmSrGUVFF4TTXCiTQxtma9HOY8AC5/x3rWT1Sg9uQP/l1tAxgzmC+5Eybo
         Oxkg==
X-Forwarded-Encrypted: i=1; AL+hErFNxjREuyzRV+ejXgQWUdI3zrCki+w1lmE2QietcmRTNEX2cdai5oNBdpf01y4XvXFAB03mO57CplaNiHsevw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKKKcZ3zGoMo72+k5WpFZIkgyx/TvLIIEztixq/8AbCd4VoOjh
	i+a2QXlnvT4tt+JbEPG3Cq1kkq+wmZzgY77TGerkiptnLiT2r4lzgN9aRbjnn5G4mFch2IzDPL0
	8A/dfFcVABrVCYVz+gK2+7He6xIrSS2k=
X-Gm-Gg: AZFdTZcOmVpcT6gc1w5HhejYO8BP8KNwbRBh9JXETxiS6+4JkxDi1rbLuk5fDY05C5N
	WH8NQYRJcmOiOQiXrg5eaZ/HbLJjdl5vfOWbOAW25tqKzDqomhK6lREY51X32pEBmjB7PFsZmaE
	4qXzmIfyFN1hwa8pfzSNb5FSPAIsoLCjEc3yFbqLT590WDXFHmkctRQBV5bBxbvIJ1VdTIi/FfT
	wTnh2Zd7Nk15zOiSp1L8FN/C3erwR8c6apJLDkyIQHo+YDD94fRCWbx1gZXsNxCDsWL1MhGIVJu
	UjITz0khwYl0hnxgbhjjYxcjVWWhw7HU768XT1k19aWX5sd68EdcjirLlfzDQdB1X+Hrr6RmOi7
	ER/V48fLV6tsN0GvXs3ExYWgeisPKJsF/qP/nMyGQjdJDckUhisBBslk9ShTNyJoKoJ02EzMXzI
	+15oG83L6ayKXU7zBxih1ThUH+AYiBQJRQyD4jtKfq667IfLyH60pQ4H4bM1e9gruDVjJm/EKE1
	PaIvi/k8VPCIkAmTvyDDsYQEmz2BQf2LA/8IlmdYRTRIjLpBoNaJhydL9oPSowhURS4ZqA3ZEuH
	Tp5KI+L76kX1IYwz
X-Received: by 2002:a05:6512:31cf:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c5120068d0mr1504712e87.0.1797195565679; Sun, 13 Dec 2026
 12:59:25 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213155501.1014-1-kerem300yt@gmail.com>
In-Reply-To: <20261213155501.1014-1-kerem300yt@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 13 Dec 2026 21:59:11 +0100
X-Gm-Features: Aa3M54ot5mgrjSOg8siPf290Y-ZODG9MksHBq1wbW6_knUtDznuSJS_ukjhzW0Y
Message-ID: <CANiq72mFThdPxutM64Ga+=u7nkMKCQbCk732pR4m-yhJwrB83g@mail.gmail.com>
Subject: Re: [PATCH] rust: cpu: use unsafe_precondition_assert!() in CpuId
To: Kerem KIRMACI <kerem300yt@gmail.com>, Ritvik Gupta <ritvikfoss@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Viresh Kumar <vireshk@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 4:55=E2=80=AFPM Kerem KIRMACI <kerem300yt@gmail.com=
> wrote:
>
>          // Ensure the `id` fits in an [`i32`] as it's also representable=
 that way.
> -        debug_assert!(id <=3D i32::MAX as u32);
> +        unsafe_precondition_assert!(id <=3D i32::MAX as u32);

Thanks for the patch! This one I quote above isn't a precondition (it
is a sanity check, really), so I wouldn't convert it.

By the way, Ritvik (Cc'd) sent essentially the same change some months
ago, waiting for feedback:

  https://lore.kernel.org/rust-for-linux/20260518230125.476165-1-ritvikfoss=
@gmail.com/

Ritvik: are you still planning to send a v3?

Cheers,
Miguel
