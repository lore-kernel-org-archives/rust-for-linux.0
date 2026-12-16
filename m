Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435822;
	b=y6c6iEqvBy6p0D5vn0ep8mWj/NEYby0VE3JvfY784fpwgwPtULLxzeFPKU/I1KN3MlR9
	 ZRoQjjpil7qzU8ldCUhj+ZJTYvkDByDXI0YeRSoFw7IVCAjnmkeYVJEaj4D26q2s2bJMW
	 aXQFGHuovbQ/TUt11/76bvseCCe7NchPQdIapQqY8gJklHRpjJGvxecj1EdrxVdSr65Ff
	 URyoUJYMpR9w7cGh3ehqVPRbPCXekdEC6+apZjxPT3gwP2RW981qIUwjtgVlXT0fxLecJ
	 uRmEIq4tXSgnnIGeSz8XRxa5BrQaqY/JKOBSRGXUOV7xhHlWdxeV1Jyl6yda38l6Rvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
	b=nPZoylpVu/aDH2v+jHPnDe4D29+jL2FlIqeaTUAeDpZn73HnVnVXmE5vXryerSKX9S1C
	 j1dh9At6ZFKSwDOhJPQmRBLYTfcqvXpuKMKf0HJ+ykKi4rzCfkBIsCyyq9cmbRMtd0QFM
	 NjSlYWfMRnM6QDCtlDj/qAqbSbZYzq1UceZvNCvT+/+ouaa63W9zAea/cgVd1BslCGCFX
	 fY5P6U5AdgpdH08HOWX/yHwwDPPfe+F1MvsOmusDBAg3N5cccbWGkEKg5kRwlpt8NYJGB
	 pbT5/8TA8U237a0YMX3Ts23Q1L31g57J9KQxD2kd2yOgiV9Js31KRcZfWR8Tz6a/0PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUa69mFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3624A606A326
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 15:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3624A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUa69mFZ
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c53f7f5334so206078e87.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 07:43:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435819; cv=none;
        d=google.com; s=arc-20260327;
        b=mBAz8sZM+LHrTRhVmYp/7txWUZJXd+JXl+haarHzc8IDg1tSET5xzCkYL4qcboPJs/
         c/tY+8L5ITpiSEqmK1rIrHpOungSLzILt4jKpRlgjjB+2/q5/5OUQQlvpoJXyxITEpdm
         YqJkaxkaFPJheSrYt9GhhFucC+Vqed/vFfClY3swFWDSiqk47tFqbhn9FYf7E7kkUOek
         Tbmv+mfWQwRgIaUK2ib7Uai97k6lz8SZHm46RmW3PmW3lNmCuhzpL6S+kRzjuBZREyIb
         VZEoELbZ9/wm2AKeEDicKa+q1FKYLGBeBrpXjHWOt/eEpSiS6aB9Jbk+xPuL2qLwa/Fe
         reGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        fh=omQ+6UIf1UFOa6slVb90sDFe2EVUb+XPM8iVn0DamXg=;
        b=KxqtpvA3vUQwDPOxDP5y21GvoqaWLtSXYdnaC6qjKFVAZ3ihVfgIEqP9fhEQq/2gOQ
         HwVG13HMNn/lDkP/AzOUpVhOW8Kn7JFN97+opivaeiXGKT+gAlSxLfiA0Mq2DGj5iKO5
         bxtE2Nc64c+xoGT/FYGE00jgGv8Cv2NdaCtRaPj/pt6mTSJr2s45BBM2IhYietVXxKVP
         i6OyTRc5Vu0hQJE3/zBsQJhPP3O2fiHyElLSHo5imbsDg2+t6o1jaEYUmR+sYZgx77Ve
         I4d8dkd3pYcAkVM486T3RP5+OqSgQwUJtJjmDMSpwCvhyDDTMCqXKnQTUauF95IJUqtt
         cKnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435819; x=1798040619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        b=tUa69mFZzev9qxHLjLWyBrF099WhGHOcibzm+4J8mLSVFYLxDcXBMn7pFtdwK4UKSc
         /U5Y+y2vrdLt6JmQKp/bzPBQUyl84A3l9aS62ZyO6/HqAJO69GZuc0vuWVLh/VIBluVZ
         eXcGRvcuuRHJGVTwu6GAJfXPhGqE8tN5MKLN5eGw2/Sjl24UfUJUVQF0mMXi9ioMRTST
         mYlMSAS4D1xVPH0/Yqe3UdCi95NucgvXOn876O7D8WX6Y6uPqI3n/AqP7D/roy44q1Kk
         ang107t9MSIVzYCl9nyl/BypKsXcVOCE6ae3urFaIUAX1rKWojNsZYUioJNgWqc6U+nB
         WqgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435819; x=1798040619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        b=BBqFdhad+LEwDvqhTjXt3LdVlf9PWzGKPE0cUeu9zVUfnhPr9f1k6n86RuJvVTyUot
         0u/JpEl2/F1Hlc9Ggz5Htk0eFs5LbFXQqs0oK1w+LLRXAuDcjdjfMsIG3nxgroPGhnCE
         FvJVAb2hSVqtWDpkpCOmbSfMNR5BuH3nCiB/gwyewW+hvdzAtxMvND/fN2U9shn45JOH
         ex7tUxX03hZvRLNAm1IwqNewknd0w77etsdVmidAqxcKDIBNuA8/UEOTiyOdFsn4shwZ
         ZXFwqCs/odfr92i3QbrZO9/UiL51zllzS9SHrvJ6OudCu7eLfCb1R6R+vid/R6w9ON+m
         FF7w==
X-Forwarded-Encrypted: i=1; AL+hErHSCuZ2ybLlhYF8E4qFRU8Nf0TyH/SSV1bl+YncWQAsLeMPwQpJLpj1uY6S13jlMd1bfiH170Vb7TWLx3XLKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2dhmovQGhQf2LkQz0bVQmuMqhVa4zfRZINAkBOiDqjAy9pIcB
	C+NTY3Zy9AzCRhi/xTguLWLLA5NydaQ0vL+lGBPzamXL2nBGOu8a4glcBetxQorvUoFJ0+lYCVe
	YtyFpVItaaNupieCtliOoOV3u2FtDH2M=
X-Gm-Gg: AZFdTZfPn8yvXAwTj9UTxu9dDSMCx7luhZJxxcaam3Az837b1QgG/NmU3Sdi6seMu6Z
	wX1c4fci5KOHjKpNp2F/yr4SR4UuztXcvTxzAOPQgiy8Tl+P3ycYzXw4DQUiChQEzRFboCKBUh+
	3GG7NP87sng5l2+UnZSH9Ed0wHvUiGW0JKU9mMdwwNmwxX03jlSPu0HXqaxeE7BvUoyKLcclNDN
	yir9D7FeSiYPeGsUJoLiZ3wvYD9XVOIBn4UHCO6MCYiLI5AOO6CLeFptOu3HKMC/GYah2dOCNwg
	hYElZrfoglzwVnDVDvHLlTJ2/uyZaOJddXhe9gIDMyz5+TwFpWbfGQv41oKwaIOBtEN9xUo/D18
	UF56II1gMI0P+P+CDGgk6fS4Hx+/vF4H+e1j8oo8pQoouKr5CKHgm7WLuJpkSFhCKJQ8Fycu6P4
	AR3K0EcYgoSfgqKxyxXE7TILc8O5Yj+EtEtqBndJwtQqAn22fsTnXnDAVKAzCHNFBVWDe/NaULK
	P1ZFkCyPg/bH3WfORnwwAbOEf3AhFubJV6MPUMv9YrEnmTBCw871w1j8xMTEHWJeuZk/zPXf829
	/r+vchwjO8nVX2Vplw==
X-Received: by 2002:a05:6512:10cf:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c54bee148amr1121892e87.3.1797435819122; Wed, 16 Dec 2026
 07:43:39 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-2-6d6239c260c0@redhat.com> <ayJVeOpTX4WHNHdR@houat>
In-Reply-To: <ayJVeOpTX4WHNHdR@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 16:43:25 +0100
X-Gm-Features: Aa3M54rFxdyWy5RrlbM3HSHqwoBC8Fg8fEVSjXz61lKPjqlFLrBYGymz9Gq9Buk
Message-ID: <CANiq72nAY5z=SJTVr3YQo_kxkV+Okrj7JVNE0hidBrjn9hENaA@mail.gmail.com>
Subject: Re: [PATCH 2/7] rust: drm: add connector abstraction
To: Maxime Ripard <mripard@kernel.org>
Cc: Albert Esteve <aesteve@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:17=E2=80=AFAM Maxime Ripard <mripard@kernel.org>=
 wrote:
>
> I'm a bit uneasy with duplicating these two enums. It's not a big deal
> because both are uapis and won't change, but they might be extended in
> the C code, and we forget to update them in Rust.
>
> Is it something bindgen can deal with?

The duplication is bad, yeah. We have been thinking about this for a
while (and better Rust <-> C `enum`s in general, including
auto-generating the fallible/panicking/unchecked conversions):

  https://rust-for-linux.zulipchat.com/#narrow/channel/288089-General/topic=
/Enum.20handling/near/392620696
  https://github.com/rust-lang/rust-bindgen/issues/2646

It will still take time, since it even it if lands, we need to wait
for the minimum version to get into Debian Stable.

Meanwhile, I had a workaround on the kernel side that catches new
variants at build time which we could revive, but it requires a second
`bindgen` pass which isn't great:

  https://lore.kernel.org/rust-for-linux/CANiq72mgeVrcGcHXo1xjaRL1ix3vUsGbt=
k179kpyJ6GAe9MMVg@mail.gmail.com/

We would need an actual C `enum` for that, though, i.e. not `#define`s.

In any case, I would use the constants from `bindings` here instead of
the literals.

Cheers,
Miguel
