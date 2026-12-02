Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214186;
	b=GGDEiichdZqY5H6TyaiSXHojmeAsg9SU65NNe0AvVN6ALOe4mduxTDJDm9dN2QGjs/ok
	 S3MTTozHSDt02jG6FXEq6GMeADePw1fLD3dkYPPBuB86XZea3CZglCG6G8BNXTliV1u9L
	 +OP1vAQz4uLOZPdlhnVYsun9ZQsA0ROUEiHQuN7kYFek31drHWC3/SJvPCjBKzdFu+dqG
	 W1ZvVCAJqBPPFUKnSk8U0wxnGekwRAXND3cNbXAD26M8njB2jR9JRddYonSPVwOTo18BO
	 moUUrYx13Qa4opN2cb26l/PxWD8WhIHxek9C3Ka69C15te3T5PwHTfmDJumxeCaEkxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e9GEEOm5X2XizB3J6T5sHbrlDvukP4Px/wfgwzM182o=;
	b=enk5d35sSKJyjEHK7wWwnVx5xSouUyfoeWI8m4Dglv9X+KvOw0Pd+WANTpx7bvHIG6a/
	 SKyKpSn/cXNV1O7z0cGFGdBAIQsAs8hqoCGCTjMDmkrrLIXe5wXRWrBwubMgsv1/hVBnT
	 MMWMxRUr3H370o8GzmfdZaNldF4+CBjAGpt/XIsIgeUoWEHIUXSXqrV+b0XT/FiqdQTSr
	 epW2Wlf49WQmfrQ5JE0inosgE4Kuxho+t16DOTdjsB12L1gG2FmJ6pl/P8U3HnDcHOELE
	 LDq9wSAwRm9Y/oO1KcgtxVWKlreBM+70FNb6sglityX4Zuealefa+tXdi9u2Ine6ZLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ae64caqz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3471C606A325
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 12:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3471C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ae64caqz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1636739f8f.1
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 04:23:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796214184; cv=none;
        d=google.com; s=arc-20260327;
        b=kyX6Ud7zoSmP42y8EzCFLJad/XMil5KUNkJI7bWK80E8i6sOKzdiXUrtkDlclBWcOo
         +P+8REeiVuRE7sQuQIqp9sweWGVfSdC7cRpS1XPzvB76WaM0a2S2g1NQ/6bPClreG6Zm
         BrFbiMFMtKc631txwJ3+2B9P6IHKkB0YKnQqqOApPp23WZrN9x50ak1LOkK8Z2Kgrr7u
         HTMvgu8PF64TjLPJeJ9NT+Gr67p739NOgmsn0A1+nYmw0tzyn2U8LP4CGDDQEiZD5e9n
         /JVvqKnsZorHle6utxhwHARRFlRm6JrYxBshOm+rrA8M4AjQE4FjLzjgM4071aJ7ZkGJ
         f9CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e9GEEOm5X2XizB3J6T5sHbrlDvukP4Px/wfgwzM182o=;
        fh=KYnoFkBdpFqkGucRZjysLO4B2Cra2DUSKxAby8Nn8xM=;
        b=pmbvB9eVSI0aqi3BsmHFcib75ctM5EdBJuC7b5zGoJ1as4fC8s9fueh9xdeAQ2jHew
         WAFnsnP27AwvNvtxL8qB8ZKRsUeplKdA8iej04BxwFJYlVKfTjN+buIHJ/KNghgg+5Gg
         K0Li/tcNeRKZeJVBALOG1Fa8kCEi2KDX46DLl88r3gATiff68+04V9yIchH0IdLbzKgj
         41KPS9U0Bw24WKMaXIxn8eb+9LvgT1xDLnyfdDlam0amNbmsr5zSmLH2idie3lcM9/6p
         zyX8n1/GVM/gxhHZu0DOJ6W12Rh8oddYQAGKLqFC40dcYbeM0OIlT5EZoFW95HCwHqr4
         1qnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796214184; x=1796818984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e9GEEOm5X2XizB3J6T5sHbrlDvukP4Px/wfgwzM182o=;
        b=ae64caqz15/pKsZoh28YRLQO41/mmc/YKjz8ooTR30/KYkf1kTOTxFVZtIczbrFRoR
         kBrWTXsnFyFAKeFWBiHZyaGfLUKhHP/kKfFUqLW9RzgpdbqvsHkhClGp/AkL4ETqc4No
         jDzAiHgnmnbHRsI5e23n7loPxddQPLaq34Ow5Vxm7COub/mD8UjuAlhVP3V0nIDtFL4Y
         qrNyPGJE6BxsO4ZIrzMsxwXkTxCn3kg+KNvNQjy29iO7zOewLoVg0mGQvIHGYn6L7H4T
         S+GhU7eUMMs6yYZ4gOsD9ojykegpV3NX0nigS/neRNCDqY/TVFUvPhahujaO9J2fRYpo
         FXhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214184; x=1796818984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9GEEOm5X2XizB3J6T5sHbrlDvukP4Px/wfgwzM182o=;
        b=QpG4eA2kL83Uw+syHHTLFEPu0Ik2bqIrYmV06nGB2HVaCo/J3JUPfLJrUmntMqVHWO
         ttfaSIjoe2KH4cE6/W6tqdxSqqkgANbb+mCsMb7GjTET7GZjQWlVhpA6UqZ0O7N5pm4x
         VBJEDUZU85bbAQ+ocvKOgAsUET7hGidsSm8xhohFse8mvhR2cFL2wVxXN7E6S18xX3It
         0F94jz4F6GtqRJ+0+7G4fOacpoKktSY0qai6SZpW83vQr/j5X93h27PdAysOspHf8txD
         +JvZiEenRRFgs39F8QAv6lWyThmrhQSnIUvj4GkHPKOXvQQJSm0UNBzGLwC2BQcekZS3
         VvrQ==
X-Forwarded-Encrypted: i=1; AL+hErEmz/yb+82hnxFBJP9HbrpK2EcTtOhhtzLQ+j0gDhJn5Juvp7k7wlgH5GuNiIa/ZTSCf5d7/hM/fnWvAwn84Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8x50zs7/cG5JSIa2vbGaD0rsQlk6Nh6PnUS/bt8A1yyt2dN8nB
	BwmYx2PUPwT3RaX43bJfZ8oXef64TSZ1n7g24KQU7JssWH6mdpCH2rqOJKTr9ExmM69mQRONJEE
	MxGUaJLU6wgR8obnm9Rrd4ovH72s7LsZ8oevdUJbf
X-Gm-Gg: AZFdTZfAGoAI6xXWMFaE1X3rYj+IopAolRHXQA9gSE9B2yDQjha9elcKnfoSV4v1jfV
	9zguYc/PdgIDcChtGNqs6+6kvBqmqhy7b8UKFi79VE+vmJjfokLERPgTMxVCKI4RindOCFOzRi7
	cgPeEDmaUHQfwEqYIW/kP/wrDCnJRanCU+n+n76wwoL7stoWAoqbkQSoRw5ilBHeZ9DBopCyaj8
	hVwNU6+i3PJ9svy96fwsx2jVPHqeQL3DeGosxmkZ2dfkHgfjz4wsrSBCScYb52O19sYH75JLoUM
	QjTBNP2fDGHPif/2+JINlLpL3RRKZhSvfejYWOrCAB/CJC91TXAVmte/EM8AycnSiy3YOVUKX0z
	YVSkH4CL40LSvc5GsnS2rNUzvDqGrFCJfQnVR0/eJmYEDHkV3COSvh+kTaxIKwq32E+RjYGd4ll
	fJayWe4+pecVrlV42IqfAc2BApjWXbUpfi7oJHyueocOBs
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id
 5b1f17b1804b1-4bbc483eda4mr194217755e9.1.1796214183936; Wed, 02 Dec 2026
 04:23:03 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202010150.1202355-1-tomo@flapping.org> <20261202010150.1202355-3-tomo@flapping.org>
 <20261202100617.4181036-1-aliceryhl@google.com> <20261202.200708.657898694098339557.tomo@flapping.org>
In-Reply-To: <20261202.200708.657898694098339557.tomo@flapping.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Wed, 2 Dec 2026 13:22:51 +0100
X-Gm-Features: Aa3M54pYUEZ8ag9mv90AQ_oQfTtRKcA9UJuhikGH4CSDZROUC1T1MamKzdKdlsY
Message-ID: <CAH5fLgj9A+f2p_Z-1_YOPkCFC3HisLafSYM22moVs2-_s0UYCA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] rust: bug: add warn_on_once!
To: FUJITA Tomonori <tomo@flapping.org>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	bjorn3_gh@protonmail.com, boqun@kernel.org, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, lossin@kernel.org, 
	mbkchelofficialdev@gmail.com, tamird@kernel.org, tmgross@umich.edu, 
	work@onurozkan.dev, rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:07=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> On Wed,  2 Dec 2026 10:06:17 +0000
> Alice Ryhl <aliceryhl@google.com> wrote:
>
> > On Wed, Dec 02, 2026 at 10:01:49AM +0900, FUJITA Tomonori wrote:
> >> Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
> >> warning only the first time the condition is true, and it returns the
> >> condition every time.
> >>
> >> Move the body of warn_on! to warn_inner!, which takes the once flag, a=
nd
> >> make warn_on! and warn_on_once! call it.
> >>
> >> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> >> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> >
> > Looks great, thank you for sending this!
> >
> > One small note on `test_warn_on_once()`: it might be worth adding a bri=
ef
> > comment noting that `kunit_is_suppressed_warning()` runs before the
> > `BUGFLAG_ONCE` / `BUGFLAG_DONE` check in `__report_bug()`, which is why=
 the
> > test only invokes `warn_on_once!(true)` once rather than asserting the
> > once-only suppression across repeated calls. Either way:
>
> Yes. With the bug table, a suppressed warning does not set
> BUGFLAG_DONE, so the test cannot check the once behavior there. I
> didn't want a test that works only on some archs. I'll add a comment
> about this if I send v3.

Ok, no worries if v3 isn't needed.
