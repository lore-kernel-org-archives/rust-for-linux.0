Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396651;
	b=drUVPvwPP+dU2jRj3n4ZgwDOFNvOvajORBj5GJPPRQkLPHyBad4Bstwn6s5Nz0wcDNX5
	 pz+BSfnEP6PuMXbik5eqdpxwDn6F/u+ji5e1Sv7LUxttZV/WTF9yz75mNVs8dJRnN+usW
	 VDZAVwNmvVSatt+ThzT5P9cW9vX7gEc2PwvaE++DHQOHUa6rhv5BFxEYGj+rN35EtWPIf
	 OJ/yiod6C4WkUkpIFoBv1Xlib4rlFuFc98w4IFRaQyVDP59kgrfADTrouwe91veLvXtP3
	 EyjWxqLZ9ymRtaPN3XwZ0es9fW+c3IkCWSSzoofGVZOxGOPwyFUyDWT0YV9eRk97UVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
	b=VirouPUF7BoKDhbnimzVMqdcm6CajhpwnJLBNN/ZyXrwEh0wzEsdN3SZsvTf9u4WpXXd
	 D2Tbl+9QSPdTCB09uM04eIkIRpLWSt/nRkYwsILAv7zWblf2MuzhpEW69saHnbEAmsPzK
	 I0glGTGWiC2iYjCw796Sq9jpy/xmxf9gPomEDVkxfmA62+H2i0/6DnmQ/4TgMWhffdN6g
	 JYho4P8K0uIae6FUEreyMzMipjAuoPCVdtqbb/Brn6zTS9rLHdX55+mulVNO/8UljVigX
	 vsFBFD5zPtp1HE0Ep3aG3tTWx0zc0N6Q93jrwxzl0M/ygI6QB+ImRqc2wIitRujiLhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6oQ+ON2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60DC606A335
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 15:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6oQ+ON2
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso579331fa.0
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 07:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396649; cv=none;
        d=google.com; s=arc-20260327;
        b=jlmqnl1Yc0TlCnppeCwUo4oKCdBCuOZF9ZRyz2B+Fo0q/90D4y3NuEgWqaeaZCfPQX
         M8kFAKm9lO7fCWswk/spDcUq39RoS3wZDz4/dAcA4XSrpBWFepMelM0ftYpz4g2/OlP/
         92zIaS7D+mLWUQXSCjUFNiKtZVNwZCZ9xdz9oiMHo0ALd1hIMVLcqPwX5MyOdpseiTSN
         0jfqJjsyceFP7ouDyDu/GPb3iYDxCVBCsVNFoR7z8LvipH5aGTlOv2+jUCF8QATCQTny
         J9Ib9b3JQxvo73MQMSJ/Ph/rTacQSrVNz/jakkVMPsOqh4rZ5r9hDP3AY89Ie0OcUZ7t
         NjnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        fh=TNa9XqRj7ZGOAexvO5cwttPukwF+EyfZiu51EQFOEJ8=;
        b=O8a9Bc9wWIe8EODmJJi3b4E1sW957Av+YN07YySJtpdUpXDdsGWR8U4S7q+7iADe0Y
         CEmiHRnYo/RnLhhitZboX0eXqehKT8ctM4luOrvb1kt2sdFDOYi27tu/Ndy9gJA5HchD
         Hq+REMQ514rh1kQHD9SCMsAKOjd9SG0NgNmCKHlCSeApFSeiW/agLkLWt1Zj4Lus1fMh
         OUgyHyTGhE193sDOeRFC5xcsgoNF4+YHSGXkPtOUaw3mrIiDUe27FpE9nVrTP0NX3uEM
         6Rok/nJ9817j42GamW4RepAToMLr++Qc+CYeJaZFhwQtHEgsJC365JeUdNQ1Ijkpp9Po
         IfMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796396649; x=1797001449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        b=m6oQ+ON2ZtOo8+tqB64sKVVXfjp/rMdDaqnG7cVhhQ7XTFxo/5Bb/bbZqvs1hFzLpg
         muf5Zz4nrIFyuB2UvZ/vCe7HErdEUuKpLjV0qLvSPTP/QnjgpGmQHtAlKwmU822FOqTz
         MsTuzpMEqdwNcLb758b+x44Eg6sDJawe4CY73iTIU2nrprhuOembLu4IO62uWW0wQzul
         yB9xdfTnFTELL2/5w851+s0INFMq3/PJh2EwSF0CxOb00ktYVlX2MiMgIvSzj76q1P4z
         xWT4hRpSzdswImaf92QsFKaH7DlBBG82BNndu8UepCE/6OHlUx1+ufXtxU+IzCnIQXkk
         IuPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396649; x=1797001449;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        b=CdPQ0DSECp9Vve1pX1rNo6rfjY8/UsRdbYjMEtYuqVLNK1DhmiyxyWUdCVEqiAKCZR
         9ybRLf0ql6MtFr103t1uDhedI/viA+oW8vGupK1NlrmuNjFQv16/gZQ5TzewDKELNQSg
         bGrLcc6m1FyFWkvVkIgKMv9kWG2yle9/4A538JBX6SB+8qMIul+5rfH7bI68n2z6Uguk
         t8cK5+v1MUtwxYFZzN/lOxol6Hc57CGhwMjT9pxim3iwN5u3QLaprAsHyq4jinw6hJQg
         amBByPAyb1AmPQU87A/hvf2RxULioyIHjjXhiIBTXqqIxtjS5gZKsS/i24rtYkOrwsea
         isNQ==
X-Forwarded-Encrypted: i=1; AL+hErEv+g+rSlMdv9zDE63j6eHQlNBH1/q8F7YBlALHxja/b8yfbTvR+ioSDP+3wfU3RBf1LS9yD0WJ7uzZR2sAqg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9xO/bJ3p1KTjRGpYjXvGG2woNnFR1ROy2HJ2lmnNY/ERONt9GW
	DX41vBIkbi00WUR25+H9KGAr18f7x4z5hnK5FPl9dc4a8oTjEWVAa0nehJfHUHkFq8X8ZE3C5oU
	QUlRZAlrtyNYkMHfVrALwh49Dbs6b07Q=
X-Gm-Gg: AZFdTZcDa+p5FjGIpdkQeCehZD3Zt1fBPqWFGmLNCH8y8FsuXZ4GZGQwbhloIXDxM56
	AJ1/Hhv/lTYQhcL1sx+ZsLW8mqLXZK3iaGDtxPp+0aBKxqOWD3Z50GZEas5IgqOjgKeGjrYJDY8
	G8PHYdgImmp2zgmpgCWbKZQJY3QCiaNL/5QMJRWuMWJhz2qZRuOsXrzQeOhKdgHIBv7t79+CbME
	UztVQP3e6Kyv6Usl6/Ity5Fx2zpvRCIcBTNvF0E3nXUbKBlup+pU0f/gkX/YMbKh2rxjOS8Vai4
	0vJhMUwYCfUxuW+cuYDu/yZD5G9Cxuoqn92D4ZvpJdCsju6dpqgwkxyCQHcD2hW3KUgymTyr1+Q
	DSolPRLcva97c8vHGHu1ayTtVUTBHvvcbXWp5qt0ZcJ6kgfbP1abn8nb+U01MtYDpvjZfGwic8b
	oSabtCiu1nYT7PjHZ9f3wfCRtrOYukyAhGan38d/hOH8SLJVlMHpmr3jR4McNUjYrlbtd4slFTZ
	/LWwOyrVpF4jhjtFCAo9DGQMqdoPlbgv7ZwEtbadWzDZmQCRHDLCo+OiavrRR7xj11rZ+8Z
X-Received: by 2002:a05:6512:260a:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3861f41famr579115e87.6.1796396648784; Fri, 04 Dec 2026
 07:04:08 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204104434.234417-1-vitaly.wool@konsulko.se>
In-Reply-To: <20261204104434.234417-1-vitaly.wool@konsulko.se>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 4 Dec 2026 16:03:56 +0100
X-Gm-Features: Aa3M54qOVgQClqBsQGsyJLOX9Qvx7Zu03A9RPYUnzrA9tAyOxmxw_mMNqN-PDKg
Message-ID: <CANiq72m84NqLhM_d0q+ZtZycCVN-3cq7++pT1V25_nMVayCyVQ@mail.gmail.com>
Subject: Re: [PATCH] rnull: do not zero past the backing page
To: Vitaly Wool <vitaly.wool@konsulko.se>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Jens Axboe <axboe@kernel.dk>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>, 
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Ozkan <work@onurozkan.dev>, 
	linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:45=E2=80=AFAM Vitaly Wool <vitaly.wool@konsulko.s=
e> wrote:
>
> Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>

This tag is not expected anymore. Instead, please explain the tools
used in the cover letter.

Cheers,
Miguel
