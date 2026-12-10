Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904326;
	b=dF6G1gExmoMQZAUvqvrnHs8oWTHAc+EqJzQ4lK2Fey0mWTKhLWB9xUlvR5Feskj3VAv7
	 e3YUOEsAZCdhTF2yeM82CWDo/SwE0jUlwjuhkhU32Nb8UFxQRu86jkMN3fhxJPKL7aVmj
	 UZIw2Eqjr6GnUjhkAj+sbS4ummdJhZ9vST4716CNAtWmqhf4dzHK2N5oTuSiZM+SCshWo
	 2gF1Snz7nJgrVeUV0feYEW/0VrpA/WabcgJ+UK5c44QTNTPQGahNN++iAcQMo4MFmtqpG
	 5VFPa5UssQExIyp0FyShdK/CNyL5Lw3GJTRsOPAsm08zNv5rNkSgq3X3sJBAmxYbafg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nc5iLJeguF4xcuGNqxdxOCqLPLpJGLe4NVKo13Liaww=;
	b=bYMW6XmSm9cAFrdX6FD99vfe+Az8N0EOPIGlbN7NG20EC+xXNw1k5WpahIvW5m/V/HdI
	 57roYhsBMzXpyzX/kHYcxmLVP9I5NZVmXexZfl05RhW4jo1/rKsaIVbeRvOGvlrXp6hcb
	 WVDDug7eulFB9xwowuRdVyeZPwEfwDbgiGbhrZJ1EqSkXboYTmspb+Io4MP9sOJ80aUDY
	 V2k/7aOj+DKwnteFcbhh19hPnt8f2JRFzElucljHF3KiR03NdXksH198X492OgIglLuo6
	 98At3tg48DRcunskBCNRcXxZJmQyCd/K8aM7sSqgYQP2onS8a2Hw0RK9GTkpIdJybGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jntCKmLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C3C606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 12:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jntCKmLi
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4a7d3b51156so42296fac.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 04:05:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904325; cv=none;
        d=google.com; s=arc-20260327;
        b=pHnNOP3e5DjgpKhgc+/11FvqyFI0W+b8CzDVVmwr8oCExGHwxcDJZyu+gOCFsHSpbd
         hGsZ6lh3S/NxnlYoqLEaob2Yb1ng+BJp59J6q1B25bYs4hTjOjaDeGUF9h/djMnHearL
         dcEM4uxBXktVgtJZYaDnYV/ETUnJHKcoq3JLSW+XQsIKGfHikZLILwQ29LJ+mKxYMeOY
         i28M6svhB9SHhffInE8T0NG8t2kbsfwEM1doXdxQp4UfoEkqZ8OSsUsp6679brFj1tsa
         hRj8Niqrdwoerlu4vQwos1F3FS+DDg7QPd7sUVSwYao11ZOwZ04fMPn8nQT6qfp0+sXb
         5TKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nc5iLJeguF4xcuGNqxdxOCqLPLpJGLe4NVKo13Liaww=;
        fh=i7gEfZT7JYF1wFavs2VCew/3K8xhoG2/dv93M+6OAwc=;
        b=RvM1onmMS2uXZp4MiA/UlRd0Bn4OYyLJjZBXCVhGl39wzMRGtEEuo32JFzVVygTMeD
         mlTABvVBcCV4caSTKC/2bHGHLjdw1yInAvQ5wFhfqsss+ggUXm8V3Z0IY2gGjGilT8oz
         zo3mIxRHQ8BUxKtzHP4QOFkaViConOoTjA+dVweYuWwYb8VC5xI3ZFEBqKY03Ev81u7R
         zBKZkKcv7hu39KKptX6Oxc+u0hNw9NrZHuvISulS9HAo9bAidDoTgImYOjUdUbK/gijz
         vlOrvJBtF2gY7phBFTBp+KhD6sOic2qs92yBidZW/Eq74Iab0IyuiOxA8V5ICDJ1Zvze
         OOZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904325; x=1797509125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nc5iLJeguF4xcuGNqxdxOCqLPLpJGLe4NVKo13Liaww=;
        b=jntCKmLiDrKVdWd3rwFKD5lOCd8HS0A4bZOOjuIbmsyf2SUQoVcY9RMWZzh0Fe2fWE
         y9oE7EZuomlCn6K9Jq526sBhFgHaZ59Oj/IKEcAV2cuFz3qQi4P8DqXYy1TpHkSk5JFd
         +UTdAM6WtOmZh9CD3Fgyv3ioZBwzFOl0hZG6zJ24+ekJkx/VfxecbqofgnRYgL8mFDTa
         CwMF/EMj+ZtlRf4Hj+MI9ERJsp3BWQ6CxAkI3VRd9AE50Rrka4cwceETAl550G7w1LZE
         x3xDJ6YAkM5mULWa/7dGsBaYpbqyj2ATDH0pVnyzx5qA0pI6uoHYe/nnUXMBF5WVpvIE
         SUcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904325; x=1797509125;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nc5iLJeguF4xcuGNqxdxOCqLPLpJGLe4NVKo13Liaww=;
        b=P0aSEERpYRH89McBRABta9j9sB5lmUqn80OC7skXcVQ6JlbhQzyf34ga5fgZjy3Lql
         YXWCc3IUNCC3MDqqAxw3CZl3YJ7qPxRbzUn8coMJGdjaEtzSnxGg0wuiL8KEdYBxp+Zl
         M57+eghE5KoZVSSFHHw+e3HKwJMUeE4lVXXWZzV/nOaQgsDLYNFUYyT/InUlBeXcdnjg
         sl/Ezcx42GhwfXKZfKtoyzaEEFUnhIthK0GVSV5t0qu8Hm6nSPZZq35XDW5YHBsFgKLA
         zKCQUSMQVISD1eVgw7RX1T2GF7RAQF/tROxvDtYBp+HK25Q7UsERXXsVPHHY6AhMgJJM
         ThrA==
X-Forwarded-Encrypted: i=1; AL+hErFzphipx4gMY234Hbtv9Jgx213o5yr72pNq1bVby+RoveM7qXn3Z3xk4UKd1KVj7Kvl5awc3rMh1yjHdMQpvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWj4QeRpNdy9Ukj6clFRnp61F823UCWrIJ/bl238gJSs0TCRhj
	2abzW792lsts5ZF2+1IzH7L1XsR3iAB+DSEZVMNgRCJfcCvNdz3NF0Hd0lo/l+nYbmI0oPph9np
	uU23/M0SZu/rOu+3Vnz+Yv7QLYYz9X2o=
X-Gm-Gg: AZFdTZe2sRLHv99bswiSRNWZjOwrGv/aUI9DSWePbIM7zrZPJMPdo1oZ8RdU9/nU7FJ
	T5AP/7ILgAPngVrMFT3fFlGLaNPXfZRL9de9gKV52xEGStt0xpg9fGoUbJvw5i7XtjsWfHT9iQM
	bIn/ci/8th5KV5md/Yx+lJOmHmMsJ6WXiXILZgr6XDW+ITlPlhd2O8CtzCsyqBWCc3jxVPN+V81
	k4AsiwLTDmb6t/ags4VwTJ5fUg61tT7ROnVVziMl86PgJcP2UotbrPSOTsAQ3uk0XyohpmFrG87
	mZSsfdlEH6/GbnSurr12ZWSiBS0ENgK71HW+qGNNgWBdkwseqO69sGxpGA6jKyhtw/OiPaLhXkz
	d4uK0Pkml7L119z9NfNiUlVM6NCQZpVa8NQXMYAP3ijmwS5DbZnzkqJETNdTcG1FvbaSBhb6lgm
	Jx9Ax9F80uykoGaaK4SCJP4+fMSC9sMCTQFMFzXUQOez747WhqPp3GDUB3El2FCERuuyPXZLRTh
	SaMTEisqHgIAXEP04CmoWX5V1kMUZWE0J/3H1XmFJedbr+USDK1iPGhOnH5jAdcBQnHpK0D5A==
X-Received: by 2002:a05:6870:c48:b0:4b6:e0e2:858f with SMTP id
 586e51a60fabf-4f50cb86498mr7724030fac.1.1796904324814; Thu, 10 Dec 2026
 04:05:24 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
In-Reply-To: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 13:05:09 +0100
X-Gm-Features: Aa3M54pwe67DMb695BGNl5vUM9qsE0bbZlRku_SUdS84p71hzLnIfO7pqGGSgGw
Message-ID: <CANiq72nc4zF5CLwvP=R5qqjBq2qE58n1qed0swo7=MxnDXcYqQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] rust: const_eval: add `#[const_only]` attribute
To: Gary Guo <gary@garyguo.net>
Cc: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:25=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> We have a lot of helper const functions which are intended to be used
> during const evaluation only and runtime calls should not be generated. A=
dd
> a macro to denote this explicitly.
>
> This is similar to C++'s consteval keyword; however, I did not use
> `consteval` as the name of the attribute as it fails to capture that
> annotated functions *must only* be used in const evaluation. My preferred
> name for this attribute is actually `#[const_eval_only]` but after sampli=
ng
> people's opinion on the attribute, it was settled that `#[const_only]` is
> the name that most people are okay with.
>
> I refactored build_error.rs to const_eval_select.rs to make it generic
> enough for any functions that we prefer different behaviour between const
> eval and runtime. The rust/Makefile changes are generated by Gemini 4 Neo=
n
> and I have validated it.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- thanks everyone!

    [ Kept `libconst_eval_select.rmeta` on `make clean` so that external
      modules can still be built. - Miguel ]

(In the end, I didn't do the `--emit=3Dobj=3D-` change I mentioned
yesterday in the call, because it turns out that there are (unstable)
flags that print to stdout instead of stderr like
`-Zprint-type-sizes`, which means we would discard that output --
which should probably be changed upstream to match other flags.)

Cheers,
Miguel
