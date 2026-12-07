Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650131;
	b=xAz9UYXqukjC7b29U1SlM9DPzds1pyRxN26zPnV+6M7xkJG8WMZOTF6qioWePPLB0xgU
	 22JxryP+OpCFsptfNhB3panmQ3/5v7qJCweZORo14I/vkLM4O4Bd3016sa8QXBBDFqj1c
	 RDVSCxWLdyXUPwtz/7HbsKekIjFfL9oVtMW5wZmimftT971kWsJ/oczED8vxfya88oBRH
	 +CmWOjC0YBdlqUIyZaCrz6LxF3wQKPwWK//yvyngHWbeQSL6v0UOwkmpC3Lirr3rOHbHx
	 ZsyW/aHiCC5Q4D9F4E8sTAYq8FhoVDqOmppdWEe4olE+M5Pg82ns4eH/upcYhQqp6HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
	b=S+IpHL82EButUHwN3fx+6zEgcyo/rkAfQRQEMzABZy5zgE2qnoTMLwPlGnho1ups474g
	 ioxOhy/AR/neRhIHKlwK1ney8SGsrxcssMZzRN4rCLUJPAURpSEOaZnAMHAS7Hp0UJ3fo
	 /aGqShmO78+0/YfYNBgLBrb+Q+oQ6G6T8M7kpjXMLeqXqjCwdLIZN6Z+ttVpzqfHavdjS
	 rcXz38saGbK1eJ74e669lRsoTWF5GxQAEA9cU+jmi+RLFz0MtrC6B+2N8CdgNixaT2XNu
	 zugMWtftKZ4cmyYg3qtMxwN3bbkD70G+w3mk/3zuU6vaKt9xsBNQ1Ke0wGxHS9Ovnfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6RhwC1b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B2F606A32F
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 13:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6RhwC1b
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso3000741fa.0
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 05:28:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650128; cv=none;
        d=google.com; s=arc-20260327;
        b=TKdqCp2eaqaOoXCMHXAYZZBa5v0kyuO7JEpeNA/7S8A+OYtqinLDXCWMqwMmLz1su3
         8wHSrgHSuf/8uAglWwRI8/PVaU0m2/ROKpu6Z/k86rZ37ohD6kPeowe7uxB4m/Nf70hO
         RvQIlFAHo5Jy5rLAwVIMzpjFhBS4IZST3TeHmUMDwIqG4cFaaZsjh7sqiuzESYHeHgo8
         Zn5H71C2uCVUxmfWgldlrrEfG0F+NkRN2Eqa66doibUuZtQx1rfqMK/LV0VJxpe+EUrk
         pNUO09LD14+xoi8cKgj0Y2cbDoGqR9AWfyTRdQCyYRwHR2IVvO2isnSXsVZfvfwNwJZn
         bNQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        fh=G8X4Lf7wCOIw6I4c6wnHJSzwwr4jek7tZRIuLwwuyjw=;
        b=ZmeiWXIv605T5k92NZG8rDaLz0K4Zk+NSmjx4vTz/SOaNSKVXSYVzySh2pnlouT5LO
         BUlIrCC50RAVOwNqKccSLHr9533GP6dufrc9sIJuOn2a+zVzQbWFo1t6Olt89P2AzXCl
         d0uPDaKQnGfrtU0PQq1jIVrKdk8sIZJbA5F0hOEuas4HVcGFmJKvtISbsewgcNa5iCLb
         I5nnkI8/ld4rnmjEfFjRcjH/x14y0MYr+Vu9a5aAbWr0eG0/dakWsy4+SrwgcqJGkKnC
         2bITbvCk6W6Ruh1nbNFtiJ18PeINHnsQ/VYKOxkdeSOePjc2Q8w5caew86NQblABkIWl
         9C+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650128; x=1797254928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        b=J6RhwC1bE17lE9zhl5nnogFxq0NTL3ymNpZHRgQNR1QVyosGFCJIz9UGl0leJHjxp4
         0nNZlkmeU4on02rgBHGt2w9bAULO3T8c7YiQYICdPu0RixcDbmAZKaT6ASJ5wr3Bzw/a
         FDSkEFKzUmaCyNtD/B3oUN2wunf9nLuZPTXMLT+RNY7BYUX2nko96ZTlGBOBbvlVVxlm
         VslbpA9zYIu3kXVnIG/wW/t6cNnb+Y4YRbyhTXWab/1jddbPZaw8lHzJ0U5iGFYWuuVN
         YprjjSp2znCP9700xG37kiXKULeE9jjeF4D6flBPfuEXh46vNtBREk38evvd/EIg1tBE
         OsPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650128; x=1797254928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        b=R4rrL4JAayeXg2DtctmtWAAPeeJtUIFVh9fqYLX3f4bWwk2Cyx16cmxpLTBk7AvPjo
         /48iW19tpv7TSoT3W+mYnOtCJvzwRwh52mTALbTd1vaJEQz/nt1Ylic6//irbstmvbwQ
         T5knlYytuuaWR4M7vtQp+lMC93TTHqf+m0awjAA0UjiBikEVzK3S7csFrX9gzJtLcfzX
         nJJK0oX1MDKRqw2GZs8s+5VGWMNCcpMibivpOsTDyuTMF43o77Jr1SLqzBSGXyletM1t
         zk1YoFAR2FtMADMiT1/WYkU8yCCUrb9ztJ+TIxgfTi4gFixn9sOBp05y7NIK6PPabUh4
         6VrA==
X-Forwarded-Encrypted: i=1; AL+hErES43NgcPyD/lyRCw0b52SbWuiAbweJpAh8nj2D/NioLy2tNwqJwHeftrr2ZvPI+uHHSzNMtvCu6zv26mPkRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwmFr7XS8UqiFfVbR+hn6eEHaHFzWIkYgV1fOKhzFDNdSt2hy7
	OQdGkXg/pTk4kX9xNB9L+gan8+QBfl9pxFKzn8XS/a+RRVa7U7sc1YCX8IiEHd4oHZ2rw7PJd+I
	6y3OM91Y2YKKCQyTKbD8FHHGiubv1C3o=
X-Gm-Gg: AZFdTZeSOCKnrXRUYYmQIhJ61hacAn/ELdKbE2AU7z0Zc0LcI30Lhgf4sboDjYR2HIq
	PWe3zaQMu+vlI+DL4+ZWhsG+E1r9Cg5DJ4rvPV0s7xbjh745NTAbfameSCYqg9DHYQ5jr/nNlxJ
	FepQcFFUSf9mWBh6/DvR6lDD7cwMHcJ6KU+wczel6gn6Y6aFIxeElpZPkQgClN7ow/nk90OPCS5
	SIiy5Fen5lSu/byrcQQ6h9mHWHmgR0pCLGjj/6l49LWyvvFnCgrvF67cEwzjBvkGgwaCdzmbeOF
	nAdbcIK6dk7bIfD0jxcAVcYL4rLLEdX0OkSiC/f++jxX+raqTE361XuImjIAIyu8Nv9SQllBcoQ
	AnFkMzM06dmJHe+n0D7IPQ2IFHgbG3FLmPjOpwqpxZYaADF6nBeI2sSOWXdoUKIfjYeFX+Q97j8
	H00g08b8/TBw58Z58+0LQFn/MgIXYw7iSrxcMgntzD5ne2Kw535iUOasYHY+k5/ill6jW3wL9mi
	gLcSseuttzj8GsKF37BfDTzNHxSSZcz4+xCKDKuzjtSlhxFrtTw2isbumOK9WGikRxO+4zC
X-Received: by 2002:a05:6512:114a:b0:5bf:a66f:e5e with SMTP id
 2adb3069b0e04-5c38b9330b6mr2412859e87.0.1796650128241; Mon, 07 Dec 2026
 05:28:48 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104241.101453-1-yusq77@gmail.com>
In-Reply-To: <20261203104241.101453-1-yusq77@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 14:28:36 +0100
X-Gm-Features: Aa3M54rnr3kTzN1o_kGSoMYa7JhFbmZqvRXZonbizn1GN-m_yJDr05C8or4JDzI
Message-ID: <CANiq72=2wOWxjnvhMFR=e-cg4POq38R50S9atH9fuSBWw6j3MA@mail.gmail.com>
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
To: Franklin-Qi <yusq77@gmail.com>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:43=E2=80=AFAM Franklin-Qi <yusq77@gmail.com> wrot=
e:
>
> Signed-off-by: Franklin-Qi <yusq77@gmail.com>

By the way, since we will also apply other more complex patches with
your Signed-off-by: just to confirm, this is your "real name" and the
hyphen is part of it, right? (sorry, we are required to ask and/or to
know the identity...)

  https://docs.kernel.org/process/submitting-patches.html#sign-your-work-th=
e-developer-s-certificate-of-origin

Thanks!

Cheers,
Miguel
