Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301428;
	b=FMaE9tXVjQHkkp1LjJigz+35A7Zp734iQL87lBj0Gb+/aMI/IxtcnX2Gkv4znZRXVluW
	 0vVT911Eqm+HyjirAJ/Hj/GDY56DcBnmUk49/eUN7joddFKxlGmTpSG1nVP5g+jwt/Hu+
	 i11/FRHbXDHmfuXGTQOBmfq3BN9heOd6iLVQfMqBmIRcbROBKO067x/bnd8PywtUp87Zt
	 wrxt/czGEHHIYVR/Kw34+g9xpKTaUmgyiIx1VUugOzf1J+48sID9y7jrUKbTmG7DTw2a2
	 GOtfPKJX9JLMDM/TMVpP8TynkWHEkBYBKaPrsIBiDgQNVVCI+k46hlxmsx5jSxZaxLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
	b=ANbylSo0RfdQHMySsJvxzEd9G0aF0EJnySxePsItJI6GuwCfUT41hG6ckV2xomt+C21I
	 trtt3ruaV+NYeqGpCvizYfxV1qz6GeMATxiEFnBOITIc/7k942O5Iiu9hiEWCjfhXDArS
	 beCJygl7Z3dJ9wr5JkYXA5yO/HM5KdQKMBqSLyiLc5NCa2yz72ZKai/2yCKv2xHT6unQZ
	 PG55ACQPM4LYLHN0ilDlAey3ZVolhIBlIz3mmMMtsGJdS0Vuj7mL+84TRP4Qx1rtjBwct
	 HHqBaMzKLn1bt+wMtytU6r9Pl1BaMBT7DVBPSOzNo/FTcFDcEcXoimFsDuOeSC5NLKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5OAUf5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA1B606A31D
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 02:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5OAUf5e
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso407201fa.2
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 18:23:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797301426; cv=none;
        d=google.com; s=arc-20260327;
        b=dvda/RVENircn5+2QAwO2gIwxYAo7qovZvUH/CkNZDQKGq6mff2wsbA2SV4sYZS6hM
         z19s0Tb6312rlkeHweMy5+m1vavM/zsk3dKuSxR4yXZmOBz1++cVhGQzQ1ipf4VcwDfH
         6kydCj+DBXORSOqmIYeytrg+4rI3EEqzq9//HvH/glwCfLk+D6xCtA4tjCDaTp2zVGTN
         BpJ3rSUYyEXxfPeK2+BS++f00oH0rds7haxwLArvZUkqhpL5SEf9unWU54omlYElmMTd
         9yvZAbnkU5VgEuOeqqTf6HVtELxWhk+BD0KckpTXlcnlSGPPHrhB6JazZXkMkJ79MCcX
         RMMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        fh=+ueLKZG9AbP3NOBDVaFRPjFmxJh6Cl3wdZ8+IvpHLLo=;
        b=WOuFB8C3GyM0rBWCKvEjyHd743U3ruSnendMSFR2SCoQGYdyWwA7R148SWIiXK062G
         Xo6t4RsfUi2Bc1/c6iulqyURu8VRT3ZleZLt7aE9TwH7MFxeCU+9egIswNDVScuqN6k9
         jEI7IcQLRO1jkLMuQq1vLvwjD4FRJ0guN2iq1CS1+mRUcvX8FJ8VUw944/4KwDQ3iuUn
         XiKagugqksYuNX1SCBZZk0+N/TOF5HBYjpneb5a9AB7XcUUQhUfMwsw1j6s3klr78ZRl
         PiCjjFXAOOIfC4XuUS5vmSuyTQv0O8B7OQBPzm70Z9NQvIL0Xg/MXultqcqV4vHhQo5a
         vtBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301426; x=1797906226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        b=L5OAUf5eVLDnmLr0CO2fEMQEDtG3YYTsQUuQUg+ft8gVBeWqk/PeqC87WgKPXrL1UP
         wE018eUNJ1gv+Da5XlDWPB5X8orDroXBvaI7nlVuAU3Aby/aeuReZbrnpe+uATGgcerO
         pGziBZIEPE+o4xMaOzEScCnyg2LT0VGx4ejnf3aBDdhpjA21hXYHg9mCpk9dpC0TNjtw
         wZ86kWodN+FJ/9AH6yARqgPSbd1/XYMRMKnywmDRego8Hf+E8iiBMTcN+ThIdybvuMKi
         NDVhhHDwFj20phbRhK9G+WzPMdUSL+j2TMi3SWG8eDfsHaCK6pxHve+063TDoumProGZ
         HH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301426; x=1797906226;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        b=upAJdwRE1NeSqGBz9CU4RVoc05l1cdItfEcFt88xWH0AfYkSJtiV0kC2tvJVHEg3nH
         Iq0Hx2g/x9KnLysn0+tfhVLP5PrLha7ZOF3wgV1ULWnkznkLLBa5eu/OEC3U39/7ZfTG
         b9+VQqQzqDtCUmuSSgMsJBZDsLG/KTcptZFw7fP94ggfoFIMAHFKdtg1R4CSAZHpoD6P
         OOsfr/qelBMDfP1lyzDeM9kwotRRuAksvPtRDnMd/KU69HeVum0l1Vi6VQPHmKFKd9Jj
         q6aZE9qiUEuZEWi30S7Bp04QSrIDZsaucGN3coUXIIbqx97fEzvm14Lr1plF+rwMSVkb
         bnJQ==
X-Forwarded-Encrypted: i=1; AL+hErHj/kkHJD1PuJE2Y32g0ecyjwJcseZmrG9REVLNWUp7GqJBhpbVa472uF9Mmiqq6EBcaoUUKuEo1hwGPdVNyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDb4e6lojc/KSg/oreymHcQURi6FBJNd7/XYARNUSJAptOf/co
	vHYURAvG2XKjesNMcmai2NaQmss7sAskotkJMgSoso6Gq25HIwvTyhork5UhVqZUIGH/xPXi51B
	592DKYBxWNzzfRTfDDNw+Rf+wGhmDH00=
X-Gm-Gg: AZFdTZcJDFEXhrYL+vreJpOQ1706xmzRKV7CmcOwq2N0SbCxvL784dhOXylrH6jk5Wy
	WjC+bsRzEESMuodQfEaUPbrINgWgWCFlM161DlFqtREPspsKMcxZDUOQ8hQs/KbXlEGuV3W1i5k
	lax9ssUa01Jz+KbLlNI88mGKCpB9vBSHz7406Ry/LW14oJcbqFPsDSxTVYfygXIpvUSuLCTIi0H
	USc0EXHUC675wP97mXf1TTGZFaobATWKDHZOCF3WWLZFRedkpJrQDwnm3iULtdvGyBHZPqbCrAM
	q5SdrumSPSehB+5XN/qwuemOwc4wEgNFpTA1THisBMyLGH/HzgEqMcQEl12D9fYByevio9mikQH
	cUY+ntqkVg18amPV3LaXUjz0wMWRcdJNbwPSJK1AwY55OyHWIAegaqG8+y8WyBK4A6EPX2QPwe5
	Wm3v2hPM4Tv/W+uxz1Rx2lcNlrpzXPfQhLgWbpheoVn5HiSHjT8mfXTFcbLh/0QxBKgI/6+rcGx
	3DKelgAppI5QXGiBUYtbaMWNu/lNxHzvTOSud65ro26SYCwwD7GFG/Js0R7dqiMJbPAdjs7
X-Received: by 2002:a05:6512:ba1:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c53ef9ea6cmr284354e87.3.1797301425896; Mon, 14 Dec 2026
 18:23:45 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org> <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
 <FyyLORpcMX9rWTuMA7yLQobeqAQKngY6JJ7kajb2Oz8lo60mvFtdOn86Jn9e0GxT-Eg4ulA0UkLs81L_VyhOEA==@protonmail.internalid>
 <20261210155852.GD1855835@ziepe.ca> <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
In-Reply-To: <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 03:23:34 +0100
X-Gm-Features: Aa3M54ozmGFXyGNNvzMBkBYdbxp2OF-n9oUNeH-CY_EI64TmBoqra8Of9XNAwd8
Message-ID: <CANiq72n4ja2UunPrM7z8W7PGozNGHe5=MNWyxNJOoKNu=yoqaw@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Daniel Gomez <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:25=E2=80=AFPM Andreas Hindborg <a.hindborg@kerne=
l.org> wrote:
>
> I agree with the naming. We probably should rename the types in this PR
> from XArray to RXArray to avoid confusion.

Alright, so I am understanding this as happening in a future cycle,
and that overall we are all OK with having this added to experiment
with it.

I will pick it up.

Cheers,
Miguel
