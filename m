Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797155243;
	b=UpqURj9K20mQZmRYABCVChjT7C6bk8A9exBO/PE8vorgao70DfQEtv+M/TvYHlehPZKt
	 QmTnWrQYOMQ7mlIXy+b/0IdQ7hoPAAUysBdQ5viFsJaFm23MBv9E+ETok562/Eu8+5afl
	 DGG3EF7/Wso5MxyH+Nni8aqbEnEpv9WzdH0cAzkARgqRnhEBlDjTlYa05mfjISRw7QW3U
	 dOE0x6MLXqpkADu8caBoesxktLy9R237VcIyikk/F6pkMdPbVAfsXTCvQToo7HuU59BSg
	 6ajirgJVgMbPXW1HROS+uS/tgf59xOu5UmyxYl75s8kITQT1CW9fJyEH1NQLezRA0aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
	b=jhk9zOH+Gyr9hKIrPGLCLRvYRA2nBtS1fapg9rINayl5aNUW/Y82PZjaLpJd0Ws2dvb3
	 7P0HdUXhC1CISE7Qpq2kFTkxKtNpXTl2ecnEbHb2YQXg//LOJzxaejy2AQ12g7TGebO1Q
	 pKZsYMU51VYMKvSgQ2AsjxgZX/hSg40riCWhgwYyfNurQPBWtUdfS5JdycnUTRkWy44mO
	 YNLq6Y+W2ss5J8FxEJpkZWBj4sOEKnLoeZMmg9gqTJjDMq5tumjK7PvsFgUyuuMkTzkix
	 Z0Z8ZHGkrokl8KEMtpUyr9VS0cbPw2laiWFM169ld9w7kAlNc5bewp2qGfHOA9ChNrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZMmMVz0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97531606A31D
	for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 09:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97531606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZMmMVz0D
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so20800915e9.3
        for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 01:47:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797155241; cv=none;
        d=google.com; s=arc-20260327;
        b=ZfY6/TIJnGGTxZpi0LoUzA+/wNRg4l6xQwAsPX/JM5nutFyd0WSDGui8YR+8P5+VAG
         OtjzAJPWwfv360DhXwhFchH0ZN5LLtQKtdiinSufk0oYi6gC23MndKfB577T/0dkkH7P
         YqBgpB9oNfCkylkFCjxlU/TzUd6fZwpbROyItSbbPitMimC7aRIfIN5IcSvoLpCjrSlt
         U7geukobQcUd43rFVdX/NLTRZcIIYv684oVERFcPqk2vaRRCcJUbAKPSRovaFXE+Pa8C
         59WFQuDcJnyAN4iqQVDSnlSlRwULSBJZrJZGPtmpCW3ep5r3maJEjf7BiI2MYIcu8U2n
         p79w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        fh=73GllRq6alcFTM4Ge3mPJpj4HvObt9Kc6Fu+t2G+FCY=;
        b=PN7+XON6VovrJs1XSYSAhIqZQ5XnfiB2Zeq262quEalxvNUvwpcxShjlxX+Q+ZkdaM
         bJznyKNnQVq3Ghb/GqNFXq4El/on1QuzDIdrPmJQJ5hqiyoF89xhoJWVmJGJs4Zy99x1
         dl9S9fvuGu5agNHxAnKyLaWmq1J39kR0kMfoeI+Wycp7JNou9I0IRL/iJuDiL0ENMoNR
         nZ77bC0EtSCToINNqMpOEzeCQfvWJnyGJRzEvQy0vlG09y9Ik8Fa7KJOroC65+oC0hgr
         ByZbXRzWImF487Y6kBeRb3s/XYujEsbMjYkieHwcIdVuyb00d69pFF3DyI52kRLH+bol
         DwNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797155241; x=1797760041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        b=ZMmMVz0DIDVSICa0ZsOQJfsCcSYg88kJlAGCiFr0olbe3xL5mMx1JA78UWWB0+nJZS
         CfXAG4NdR+PA0LVrRoHWBL5Gi08+vRQcHbNZ1K7xE3b7YwBCqTBsVMoIZSIxOFfGza4v
         HJ293CP8O9qxCwWJAPX2wKCoMXsmJ596G5GK5M+csVIfBBslYtQLrnHpPH3xdRoyi+8t
         8lT5cvoqtBs/hvnnuNvIgIPEx+eMiK4RtTiHzEK3UHKXMkgLgrfuIF8EA+EZ2zbHx9u7
         +dZ2KNhN+T0YYYTzhVNRPzz2gCwYe6voI6CCFCXZk+LES7oUgN+k4ybeqIvXvQArMgia
         Xe5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155241; x=1797760041;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        b=MN7M89QbNBfh9DZ/n5LJv13T/cV1R+MjjcX+sq1kOmge6CQ7TjUfdqLrqZHc79lD/e
         7PRb5z7hxGnfmmolJ7GQzH/rv+FmqN2BCFwyvzD2CiGrtMaoHNOQG0cDmxPizcNjqvIy
         /PC8/NWtlu1HQdKD3KolB4vY6wwzgWh2B0ouWbkBdPUyv9bqYhW35BmR5OBbZ1aw6/vI
         nhEIzhxuLLFxbPWDKvu/ptiu2e6AEZZS3hoPFGNECeKARCRQU52V5wgIQOHONCbWt+3S
         5inYaXqGZCdbBxGZVZYNAWatO3vyCgQPRGmpqYrnrMBuO0PMsPGQrmF8vif4Z2jFDmVd
         YFvQ==
X-Forwarded-Encrypted: i=1; AL+hErGBTJmRuTUkEKg3IzI5ZmsRYJ8hnTcllL7v5pIJ0m8HCpVuSSxXYs8fMviQKxBwvOr/zvwkXUVrsKq6WsS/Mw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHS9I/TUcEFHR7AGc0T78VU8mWlj7ZHjdbJiJ3nhY5IpTI3Z7bR
	chsRW1+UYO1UY3ibmIRYRWZpOhwvkMq/Hv5e88GgXCjIlAUtcb0V4fiWHBf0p0mBK8cDy8/cm6z
	l+ubuM7FXX9J7nOgC/kjK+/o0yB9ukfEtjP2OyAkB
X-Gm-Gg: AZFdTZcU9B7/z+S15MqjNlzZ5iKFUjoL46iFgozRoUQbp+Y910vpJ6eQ4HaXJx6X+8R
	Y26ZCsGcaGpbznp2jQmMBhpUxv7pdO1RTHfBCWeBWhPnpln+Tse/PG3eC5G7BTEBuZeLqNFQL05
	ONsfw/erEn+i1W5Xvb7LZX8nUmrtNKsM7aztCsHN9oEgkBe66VLX+vY+PdDCw1yVdzWPpvuQY9x
	HicAjQczW4BHaLM5tBAoUi1woRC20Dj1V4db5lbXCSyV4RRP5llUdUjRGEpXhEQE+fGom20K+oM
	GO16RN1YCPr7KZCaXHIk1qrPZTvPVHbTWi127ZQwuzZaADBLsQY3BbKkgafZf+Fc3Z4+HtdHk3v
	oNYjbPq+FsqFh/n/DDEs9p8RNnUzwWFN+ksIv9Ju5ydGmnfpnqpxIDPPbwDecPFLb1zOhtAzaBa
	O2mWTBb1Zd5GPLnh7pc2Pd+3JYP3+lqV7HTQ==
X-Received: by 2002:adf:e19a:0:b0:4a6:d298:832e with SMTP id
 ffacd0b85a97d-4e4e5e271demr6609836f8f.45.1797155240490; Sun, 13 Dec 2026
 01:47:20 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-binder-memcg-v1-0-d659b8ae088b@google.com> <2026121206-helmet-uncrushed-fb78@gregkh>
In-Reply-To: <2026121206-helmet-uncrushed-fb78@gregkh>
From: Alice Ryhl <aliceryhl@google.com>
Date: Sun, 13 Dec 2026 10:47:07 +0100
X-Gm-Features: Aa3M54oiUMAIw0RPwbXZVWYqempElWD-1u9ePZDt2iBhJNZph_XDN6icIj37Z1w
Message-ID: <CAH5fLgiMVGJriauvK_M+4eG4MSCcgETx6iAutabhECxt2mvqMw@mail.gmail.com>
Subject: Re: [PATCH 0/2] rust_binder: charge allocated pages to memcg
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "T.J. Mercier" <tjmercier@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-mm@kvack.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 8:06=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Fri, Oct 16, 2026 at 01:30:15PM +0000, Alice Ryhl wrote:
> > Pages allocated by the Rust Binder driver and mapped into a process's
> > VMA are currently not accounted to any memory cgroup. Add
> > `Page::alloc_page_memcg()` (using `put_page()` on drop so folios are
> > uncharged when freed), and use it to charge newly allocated binder page=
s
> > to the target process's `mm_struct`.
> >
> > Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> > ---
> > Alice Ryhl (2):
> >       rust: page: add Page::alloc_page_memcg()
> >       rust_binder: charge allocated pages to memcg
>
> What's the status of this, can I take it through the char-misc tree, or
> does it go through some other way?

Hmm, looks like the dependency is now queued in mm-unstable.

I will send a new version of this patch, so you can drop this one for now.

Alice
