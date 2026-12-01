Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110767;
	b=TLoCut5pHZFqnhGMpa3M0KPCa/EJ7kgalK8ik2OQ7MuMHMV5ibl8XSSFTOOe4caM54xZ
	 Q8CHI3ECfWXPryE8z8uh7OzZdNYDpfdUx7pYUd3Qbzy/ZKOqX1fx1np+0Ctk/WXripiPl
	 SEOQMMhBGgzBWP+vEXf2pAVi3qyHIYbQCpUC7BcI5OvWquwMHeb8zJYOeGPNUNAH3Jwu8
	 4TL3r6tswdoBndhFdAOA2E1U47qTQm4oMkHyUQG8RKjpla/S1oqMPV3dz8jozV0jpfCDx
	 vQbcvP5WGewoVEOGytydDHJeASUtubczW+aR2+VDMcGLuSEMDPo+hR7PhjL7jRZfsDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R+SFKD6PHECeeFjqmVfRuEwYh6hHR/OpjtEl6swpG7U=;
	b=zZlhMzwec4Ao98vP2B8eTyOajQaarx8/hB1I9RAhlC2/AymxL0iFTWUDNrayeyhfDC75
	 FGiscqaubEKZlOf26EfxAGLZjZofEChet50g5zmEf6reFn/ljCPxJZFX0XgxuxRfbg3KB
	 rmsZfA2WdyWJ0h0w5b5XTVYlhSdSLEMexu+Pl09bU2c7KDAPOfWXwgX6CKB/ksUvM+c/i
	 He6FrDSE3eJ82ScQD8ifnUUygSHF5lxyN4YzmL9BAPWKV2bt4HNVSgvGDwUS4eBrmhLlb
	 ZKEEolGTYGtfxhFaYnJr6kF34y3r8L82kwKp5NUxW9lDR97x4scrkfCn9JIgmKSw84A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=keLOGvdT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B92E606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 07:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B92E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=keLOGvdT
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-943e8d35f74so1115016585a.0
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 23:39:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796110765; cv=none;
        d=google.com; s=arc-20260327;
        b=dB5eJLQPdqtrnKmbYuF87YyuyyoLD916GmME/YIGnw7y6BV3Zacei2U3RhT1/TOIn5
         yGbK8D4ryaVTxgroRBBCq6Ai3hlVQ8f2paNfEfw2U7hUDy0QdN0tzco/90WceBJ84M79
         OdiIbIlBB8qdXNFKDTAQthiDu3DfXNPbIH2G/FkVyU8mZD6v0xxNOoFUmnO2vhXBWNoD
         +FHSI2NnGdxyyw7pzmK85vnKjO3HBeMeqsyp/G1gWqgnINuIxUsIIJz1tc+FgxGknW7X
         IE2uOnkO5MaWKOyyNZUMpv7RONTYHEba6I5xQWnHuDqMTl3VEHhoBn0f2gd28+KbVcPB
         p5Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R+SFKD6PHECeeFjqmVfRuEwYh6hHR/OpjtEl6swpG7U=;
        fh=ouHwSeaSZ64qzMiGF8yE3rJ91YZB4Dgase38bA3/Cow=;
        b=gbTMyHKivBvwEWmE/BnN988VN8fxsjn8dbyk+hl6SoVQUN1bjFodZYbs1GKLaq3wjR
         e2gox4A5c/74eiNUtfV2v9aNns+M1Pp/vHulqdshKR4gF/UO9mduEoJ0ydJ2IOFyInsd
         7satkpt8X4bt0geASXw8YtLQFyRZ175+1WXsigj2/PCcbiiDk9Tm1GG3P1OEGJ2RXHkf
         aHqmEN1y3l/0COmVpYwP/POXbStl4A8yb8nJ7D0dOgYI1XjNx/MlZ6ogECM0Ahuw0Dh+
         SlYElrANIcCDbpZkJrEdM9vPbkxzyg5Wb4/x4qIsulEh8CS27tpXhWC3wNKo8MnEE+Nt
         pbag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110765; x=1796715565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R+SFKD6PHECeeFjqmVfRuEwYh6hHR/OpjtEl6swpG7U=;
        b=keLOGvdTOJdCtR1KtNk3TyKxdoP4Q2fpuZjyRHxNnQb+rYQiqaJUaL5wZE9VWeQJxz
         NVPmPGzF2w4qIgnti3PizQUJ1ACtvqD9+ghUfV6EXddFsqwkp+oF23PsX5iSvNXH2eky
         TephqO2GE8po1Y6lgMcAOsYDS1B782LoEutC8mDPqoY5YR6kSdKZVgdzd/+d1vMCClWs
         MqEHz8JMYx7PSnk+V46788+AR58f9ri/5aDNZdjcWpSSPdNvQndGU3K4ghvGD/6UktP9
         M3EpCE7SqykiF/iNGIjboJ+gR8axnDbNPR0OTWD4ksGSYImE33ECx7V+uhh5rjd1pC8k
         59/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110765; x=1796715565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R+SFKD6PHECeeFjqmVfRuEwYh6hHR/OpjtEl6swpG7U=;
        b=aT5sGsMuqLBH+aCYdqo40OcaTIKDPD7GP6oTfOYTCatyRCNSGfn0Cs9tC5eDLHqUs5
         fZbSwFjRnJw/GLsPughWMLLWD2eHS/C1yhM+xiFBtr6bFX1dvu1fjUL8eRP7uGTg/9SI
         kutiLGgGP5HOa144ipAfwwVHJj21OeAFuq1dlHPhlYnx2yRXGGjRsMG+6wrEG56qk06M
         VnnRm38cBoB3xAx+A5c6T0uoS/rxSpJiSHn2sMdZIAzWlVGJCYNfkLRCxr5hPmO+VNve
         1rl2VKfiLQRnKegUIlzDTk+bZBCrAgYNKJ5cpwxXndaOHfNbLGqPn1sz40rh+SyAKXpw
         nW3w==
X-Forwarded-Encrypted: i=1; AL+hErHS/CidvPF0kzGjXLnlCNEV8XN9Ao5gVRViC9TAAio1dqIi0F+4Xl6UxW05Fl0M09S/HPvA6bcff4UQfnNOSg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Nxghq4Es2WYSzf8ktpi556JmPV3Edyww1iJi5c/G/BZXj9zPh
	DGhIxQD1pp9icpn3fTh4/jETQzMYtQTxE2+HwcP+yIugFqXFY6LzS8Ta2rrYn8SfLATBNsmUzwC
	DTCu80+3rjz6/gtainTjkHtjUdDjol9s=
X-Gm-Gg: AZFdTZecFDTZrLkqwNHnZN2tBCC0PGHmFyNgkNLVsqstnDjjtJoqVJDBAfQCYAs6+vh
	4wwHF2Z7eglUOPWL1tlLy76uBNHhBYxt/Jy898kV36w0lRiaVBmFdapzwYBxKs0ACC7Gt0vQggB
	MoKSPmsAvERAZephwMKmbSaxKWApreiMt+xnQet3+eL3sf1JiGG5KGYWK3PkWUfJ5aE9zXghEQJ
	SZ/oAti3XLu0j11J9WtWgTCdmwcusI0ns4AcBjqUqODPTavVcPVt8EfDKcwRoCg13fP1rLpThs6
	9z/y4F5L2H7eIYO9Z4kGKVftWjri16jQyRCJzUj0bFoY20erh9DUEK5eE7IfuVrFBuV+qQ3ZDk/
	125IzGMFvYxPhKAwkux35CV8FpVy68YXOY45twKYHQtdFadaUYf1I6kg0Ag==
X-Received: by 2002:a05:620a:468b:b0:945:afc1:a73e with SMTP id
 af79cd13be357-949ba823990mr6672496085a.8.1796110765559; Mon, 30 Nov 2026
 23:39:25 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130230914.739923-1-tomo@flapping.org>
In-Reply-To: <20261130230914.739923-1-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 09:39:14 +0200
X-Gm-Features: Aa3M54owjy9Z3Eg-KCLcTwH9_0k34WA5kwoy24WA8wF1XlelKLH4AfA4tI6KzT4
Message-ID: <CA+YDrKDBstF-YBL42NebjCPpxxurjkNKYabiE8LhYwTwcY9QsA@mail.gmail.com>
Subject: Re: [PATCH v1 0/2] rust: bug: support WARN_ON_ONCE()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fujita,

Thanks for pointing me to this series. I'll wait until this patch goes
to linux-next, then get back to my patch.

Thanks,
Ivan

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 01:09, FUJI=
TA Tomonori <tomo@flapping.org>:

>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
> Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
>
> Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
> and a KUnit test.
>
> Ran the KUnit test on x86_64, UML, ARM and LoongArch.
>
> [1] https://lore.kernel.org/r/20261130141543.3699023-1-aliceryhl@google.c=
om
>
> FUJITA Tomonori (2):
>   rust: bug: make warn_flags! take a once flag
>   rust: bug: add warn_on_once!
>
>  rust/kernel/bug.rs | 128 +++++++++++++++++++++++++++++++++------------
>  1 file changed, 95 insertions(+), 33 deletions(-)
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.43.0
>
