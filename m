Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797973024;
	b=dTtcSqoOPK10MFGrgxP13r3bu7LgTFyVIv9nzMhQYaEspw68e0otWxJKFAlfSS2niH5l
	 sIurNqMRwjUUzWwNrQhBqsVFudZehDnUx3m13TH2QJK1ZRTbhHxK8XJFos7OiSw7p77x6
	 kp/wAqiPp2y6bDumMG5DjapDvpvKx0VZMc/35gjQdxKLDxIW7vh9cvauRLm6RxLaeVqo+
	 A3Mei8pLOSh1FVNyNvnphKqtZWNHtP4jT6ofQgCut4p8x3tnc35X4omWUlliY9vzz+oJP
	 bOb/9uzj5OljROyAFTEewdps3eBabFYNDkllQGwymGuw5jcQOpnaglKgi2yNmlbBxJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+LcVClbqvv5pGJyEdDuv9noVPXtPcI98Y+r08YR9dsU=;
	b=AvW7yfkBpTFbcZSvHPsAnnmCTnwpuldlliULHT30pqAbox/ECUVqU3Hel69/AI7+ZwgB
	 l4K6AgZZARyOmRwTpPhS+hLT6pJRlTZzobCfM9PXKRNBcwH6YtX5i3km9d/pymkyFlCf9
	 BVqFrg7qzi8CFFbaDhhB6Au7mNGY04VEaVOCIV1nNPjd486VodRw/h0QT2gNlWqmvFK3V
	 bQ3Z8jppDmK6iHREV4uNPu8K80RltwntZltQlpsd5TvND/iY6QNughJ8wF7oaGUJTMLry
	 uRbksXgaGGac3tRDiheohsmBnpSwR/yYbkO8M3oMFgaP4l3g3+3v08P/j3pj5v1/v6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpKuZir8;
	arc=fail smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8479B606A31A
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 20:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8479B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpKuZir8
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b033c5a4bbso952121fa.0
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 12:57:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797973023; cv=none;
        d=google.com; s=arc-20260327;
        b=NM5w4JuZbQZrK2wOoITIyQkNDzvi6okzNx5wCQT5BkgZBbbTejbbjmx0+etPnXQYNn
         uFHeF/nWlwCR5b8hHT6kfWN5+XE9N5X81bidn8kCfRkuinFs3SfX56i6/5084XG9/NSW
         gnMBuKcpoHtOkNNo5aCF5m41fgbHlcBmvgmefMSvcBWdGt47zSecJtE+Lbb7+MFLKfAZ
         MdPyXNYnOvoFQy0SzUKEAYPz4S/c6a0d3pkyA80Ze75qgsfZNdhPQ9mAmBiDptUNwa//
         /7jmhU766ZUxHAdhx5mgVJ5UG4f+ob+JPcXTdY330IjQiBLmF3J+oXwtVf+5AnYplg1K
         V73A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+LcVClbqvv5pGJyEdDuv9noVPXtPcI98Y+r08YR9dsU=;
        fh=VJUb+YnuHFbDPk71InAMJ1RwRQnveMdmC8tVVki0LFY=;
        b=lLpGUCagrSiW9xS/06L55mZxef+DAuwHgaX9qOcaNDHPv3NzrSpIm/58BTmt1UrDko
         9AB9OKSXA1vKTyDHB7gB9s4UrNMVBBEBM2hVzGTDRCWoPnGgSyaL/ut+kgb7mBNTeNN7
         0rpZfr/p6S/aFZC1JpdvBl12cvOTm1SYwvbhEZXAsS00CXEX3dH2R89/QH+QE3k2vpYQ
         qU8OlnGfZyl7piTcjVDTqM98VFPFRvHEGewmGSPlnIaiRvOAAurvCloN3efyEcqW78+0
         sh6gicuwlomTMT5BcKyQ8lZU7gynhAvBoWyRmPukJEsEP/haYuytpXYkuJadhlIAjkRY
         rBDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973023; x=1798577823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+LcVClbqvv5pGJyEdDuv9noVPXtPcI98Y+r08YR9dsU=;
        b=PpKuZir8uuwitOaCUmAgwZixKYxH5u8VQ9Auc+On4lFTcHsDmm+Q461AyslueywtPL
         S2C1LhIoVME5EaCx8WbT0DrDuDyeoiKB+DiMG7PBLRdArq3CmmtSRKAO8A8LigJW+2rd
         gJo9Uy/5/q38A7d7S0RoJxyEOFFCIKb+z3y41vpNOUSn5IZ8977Uo5f861wkrN2i9N2z
         yaQFMGhStfuvxpLE+F7ULuKukMDEPVhQQPqKWmBXaI3fNX8gFxYw7bmpBjZjtpc45VjI
         iaD3ey4hsORqwMME7kU6/FW4zOjnTGih5TaWC5ZS4c8kixXWy58JE2aUM6O4+ReBJqBA
         dQqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973023; x=1798577823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+LcVClbqvv5pGJyEdDuv9noVPXtPcI98Y+r08YR9dsU=;
        b=ukPzIWUTTO3ubFbqAlSeEzxpmCxCfIkOK5rE0DOUz7JCe/RS3zY6lteEJ/+huPmqwk
         5GZ/U6ejZlWzMo9eLAof08NTJ5GD63k1bOEJyU5BiQGbRyz1Yl4W4TrsHOnGey3viUbn
         yj6sr1BLQfthkN8GCgJ1Q/a1v9WKV3vxRUt8sXN353H/148e78RR2PJ3kA6DRRKbTn1K
         aqgaTz9fcALzVt3T+mXSevyjTBqvlw7ErDWUvEHGHIowfD/4g9TLh/nEVS3L/7Dl1wKI
         7LBDartIAC6Vt3k6lF58bqQxgBWm31FUE5IsEucTcqfXl7P+blE7/ONBi4R0c0WJvONY
         Xx2Q==
X-Forwarded-Encrypted: i=1; AL+hErEHXzcwqB6vIQcNHI262QGwuQqgTwR/hWsA+EgqefLU9iiS01KrzQptgpgjV0FPDrM46Gs+2O2iHkLCRevurg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEI60etPk5SJouQ2mUq3tyA5GemFwTixERrs34aoqRUBINTb3xF
	wdcnnh7N98dGYy3Ck8ua+Dw6uefCTsHiz9qVzULzwNYfhz5BxDSloLGz03goA3K93sKvALR19Dg
	/KT7dqtU5pOFC3X3J8Fgg/PBW4SFVcdg=
X-Gm-Gg: AZFdTZfyFjO4ZSOQZ4p7TkIm3G2mIH/nWZ75DuoX2Nzz4SPMwBEm4dEeRsXm2v3XpUl
	FCv8LuLBRMm8M4KuZoUAQbNxoHH3JcEg2UKr2u+A6/H+HVVvxJC+riQv0cea5H7hTbHC7SqRg+F
	MuGAWJ6uyDZ3k105yJnd79hAtMJBfQJqY9V5fYSkpNKV8PDw5tfYgd28sdWd4ecgcS2wT9vKxN3
	S0dSu9NmQ1FjB1bxWAzhyeQZtFKOsUDxryVV25mRCjmS+NktTLw5tkCOlQlnhS+wHoO83crzyw3
	GamiCbr6+ql84pnzioO4sV7rxIzgXQcv2wcyu7wrecs3czO73WEyNHydAv5rxLTdNmO1/lC+ogH
	OAUuPZ3k2sM2j8uO8BP8HhemyfIVkdV0+FL2N+7e2i8udhimW3jzcT2lcB9JLyMcmux8R+pZL2f
	UkYG+8g0i8gWKiA9gt3BWk5hqPOR4S+YH88BhIVA7kahZxc2ruXUg4K4znBvBBe3M/bFq0ALt5h
	dLh9ChuAc28RAXo1N5tbjzjNfwfOVIeWhAICGLeyebr2Tu7KTPqEuCpt0m1qmESUwd30ha9Rphr
	q87whd6gDTA+MRi6
X-Received: by 2002:a2e:bb09:0:b0:3c3:343:8fd5 with SMTP id
 38308e7fff4ca-3c30343904emr4970151fa.2.1797973022420; Tue, 22 Dec 2026
 12:57:02 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222165126.68030-1-lorenz.b.barta@gmail.com>
In-Reply-To: <20261222165126.68030-1-lorenz.b.barta@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 22 Dec 2026 21:56:51 +0100
X-Gm-Features: Aa3M54r3ehPinqzYnEyD2MGQHDcExifSmRsq_NS3Al74zC0Z78oQXDYDK4sfbgM
Message-ID: <CANiq72nR0LdK_7GOOWV7THH1eLy+mbd4RpXAEhsAXOWtn1_HWw@mail.gmail.com>
Subject: Re: [PATCH] rust: fix spelling mistakes in comments
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 5:51=E2=80=AFPM Lorenz Barta <lorenz.b.barta@gmail.=
com> wrote:
>
> Fix several spelling typos ('guarentees', 'architecure', 'accesed', and
>
> 'provding') in comments under rust/.

Thanks for the patch!

That newline between lines seems spurious, but that can be fixed on apply.

Other than that, the rest looks fine -- I can take this when the merge
window closes.

Cheers,
Miguel
