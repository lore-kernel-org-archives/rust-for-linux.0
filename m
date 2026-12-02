Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208240;
	b=3V0YqXjriqLBD7xwaRIlL5cY/7yk/PwUkUF4SGhMMk6G7AecYujWRxorkza/ziVyttNL
	 JcgkwncCVO/y6ld1089Q+OGLPNUp2UP9tso+Mucfn+yAWPY+4t8SyOoa9OBvgvsk+3hmu
	 pZ8b/GUFiX2T0PcPtPx1KaMk0G8epRQI9E2myE7HQ/TKmOzpDLsRKc9FUgzE3oEMpnIxY
	 O53M7ZBBmzRlm3qDKi29YRkoQX11UvcFoj/a/qluuRTSHxv2x1gcckihux4V1DAZ7lnwF
	 U3LOmKCiyeFHf22iSHqdn9qSbpBRPFA9qf8P+vJ2muQdRc7pXmSfq7bGj7c4JDnLYYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rUrnjt8LH7ld4f25mJptw0cn+eUb2Xnlznce4qcsFUY=;
	b=SRAuoapHFb/UBVPJLsjTxkJObYODWv0zFZmap4ikw9m3a4pocqwYTmbyGxC7e+q4FHVp
	 YLo+sbVSypfdReTH01Q1C6UQbd5f1JlYzg8abIUeDidoOmEpWqsuZD6A6AnVZ1DCZObAy
	 GVPDGyl639zphEB8FDeZanWfeUC7Yh4eBYyXXRE0OAIFLHgkiQUU+dQCVIJswPoACrsC0
	 UbXJ53xo+YrpRRi9u3X0iCf0fGvO7OfrmzTlgJVez/1oBlYqnpDaWsDpqJwT12W2Hl5Db
	 AIoimLw2s7AExOWePw8Ju3dcT4sxLr7+Lcm8IsL6TW4b1WS6smwIWtd3RsIrI1R72ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcCNAHFc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1AE606A69E
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 10:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1AE606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcCNAHFc
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c00c727a21so1120110e87.1
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 02:43:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208237; cv=none;
        d=google.com; s=arc-20260327;
        b=IOOb2o4WnzL+BtxUwWlE0xYXhpBPRop7r4TI/Cr9Oyh5+SFUJw4AGaQEXodbDkJepC
         gbE6+QiTvAlahYxYQ/7kxqzK+vEN2pOGL8Wie4rGNWiNou6aFJwWmB2n5lIDeme59Lma
         C74Vjg/1yk/LjPXY/Kj9/3gsFjadzCBwKBBdLAcfJSL6kfSLfA0so7yVPCE2HQ9m2ONP
         +wuO8E2n1UyT8ImaYRS4iKxv+yGhzBnXqFKBZD48kcYTFjlT5JjSxMFpijV3zg4wmXgb
         EP3EYhFWzLV3U6ducKEaNN1QgoEPZSas+g4igL42vux5G3uriAEPr77H1XUHBlNso4P6
         ytmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUrnjt8LH7ld4f25mJptw0cn+eUb2Xnlznce4qcsFUY=;
        fh=ycZQZgo8iA1uvHo3WU+pWQ6UMQQ8aMa9zXnX1QjOS8A=;
        b=VDN5llkOOBNZCX/kqCDn8SCfkj/VF4tOBXsb4JC+0+M/IU+U1ZJ+raP8lCi6KAdTXV
         M3hrb6VjFN3pQF0XkKfRhauCT4TU+wGSdYtRgZXJAXz/D6w5A3TO4giItkXja+pRBjU6
         B0h4lS/YgB34+i7dyEKq/N8+whLM6YjzdeuhFjEf3wnxaN2NYahX+pwE+Q7k1PLd3rv4
         2brxBs+hXjQSSQvknlDBuB1NpPs1G/lVqPxeYJfPtXADM0aklJxvZ2dYITkCW5/qxsAT
         P5/xpiI2mBcdSf/xB/P/nx3RRjZ06l10sG06SSNvN2bfW2GNdFQXjR8pubAWI0wXC74y
         CjWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208237; x=1796813037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUrnjt8LH7ld4f25mJptw0cn+eUb2Xnlznce4qcsFUY=;
        b=LcCNAHFc1o6LPvocbY6NiFZayIJcgTGLHQBI8hml7LgaI/UPFSO/Vzdxpgp8k9fiDM
         68YigbC6K9LlF8Z9wlBUzH+2qBSIdoTt8Ryx4fr/bD+A8eSpO0CZyhBBhabH3G9vIVvH
         s4z1kYOnJ20hsGU8DYES0dGDJVcQWE0x/Ho4aK9NvLLcDwlKAEAM8V4RgS3R7bwsJhrn
         bdalT+lxwec8rEv7BXH0NO4MWMN58LvWspIb5ZH+ixOqUdBTp7FtPZv9RWb68t39lkUF
         qbnllbyGJPEbKL8JQqXFBiKIfsVWRDeLFXwEk9G+eP/X2g3aeSveeg5Mo4fYAyLhoU5n
         cvdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208237; x=1796813037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUrnjt8LH7ld4f25mJptw0cn+eUb2Xnlznce4qcsFUY=;
        b=PtZQK2sFKbLHZJ2egtIkp2AfF7fkPXfT5fvQHN6s2w76o/iT3jXjG5zff7o1lQWKrr
         ekoyYiHeqqCufvBBBU/gV2JbHFBzVeeUJ9Pr2byld5Bc5FqVYtrfQ0KDd1vB47FquJWM
         abMPVnb8YiE3p26IV2EqGA795YkMHVEasIg4dL5Tci5qsG6jc5DjDUiU0h0kqCExoRjS
         OchoVQ8w9onZwInn2zn2Wj5rYvGMMUaOHyIQlur6u42Ej1/aRchpRus4nE7Lm5V2/UKM
         O4ah2Lm2t1UjV38utSDcQmxSzGjAIZquo1dsjOqkMITozva4TcMeyoe67NQqiatGhbAd
         Kn0A==
X-Forwarded-Encrypted: i=1; AL+hErE7X7r54HJvVZVW3BNAZhP/opMp9/nCLpNOzzRxfz2+B6X4kURIyTa2hIvQCCEX+NtHfcvBn1keebUqtNunqw==@vger.kernel.org
X-Gm-Message-State: APuU4Z877cLo8afuIBMbtys7UYZw99VtoDEEM60qy7d6uFiACu5B6IeZ
	qmtgSfeNUPYXfh3oKXcQCvEiyXQ5dx4usz9gqHBNHFniIhddN58LclGqTBkBXgylWTg0dyIGZl7
	9UljrwtadLjxvx06KFrGaXuHTusxFsmY=
X-Gm-Gg: AZFdTZdXMvzBUpotMYHuac/sJVcTGLPEhu0iQiqU/PbMfS/n+CYmnaPEBsicjay3lT+
	V+hvllWgw9Hjq5TTWQ11RvfxSHkDVdYukiEWAMBqzEkm4MULxUjUi6J78qBXJIu7xv9EIkEPuLH
	SxIvoU7tRMvy1mzop9QTv40AYiE5CjlxvZ4HAVwlk/o1eQJIVwMU/lff8djnJdg7a9tPAiULyTL
	e/2o4yz7jtZK5Fnm8JM0ojmrmxX0us2MdH163REnLFQ46GuwlccMXd8MmvtDxVN4Jc5Jj6n0dgC
	tr30/a7iX99ddNmCjv6VAowl2+ES+C1drBt2RLUod0h7GvFqQ0Oldudh7Q8fR+MmMmHrawrEXxL
	gQyP/R40hV88vZOSOgeUtJFFaScK6d3kkocuJbTqYE/cEA3Ht0BgXi7K24ukPqB+hvmGe40RrAq
	BCT/kMsWhbzT/2eklTqAcPGZlL4cREA1EjT2yzEsADnIDxGmxRR67Esx8shkJkW/V8K1pTIcwNf
	B7/0vm4VEJ32oCgDgKqqFFqwPwYI2ELLyxKfaiOiqNW62tQ5/KVgFjXs6yHMQi/zl93buRl
X-Received: by 2002:a05:6512:12c7:b0:5bf:a48b:7827 with SMTP id
 2adb3069b0e04-5c1bc6bf385mr14076794e87.2.1796208236806; Wed, 02 Dec 2026
 02:43:56 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179610727734.137620.3884652165779521586@gmail.com>
 <87mrqps4a2.fsf@t14s.mail-host-address-is-not-set> <20261202080306.898547-1-yusq77@gmail.com>
In-Reply-To: <20261202080306.898547-1-yusq77@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 11:43:44 +0100
X-Gm-Features: Aa3M54q2PW1UYsbFefnwGg3Wf6YZ__EcsBRaOg_1dCArrYDrPmyYQEj_rJnXY3k
Message-ID: <CANiq72=0rcnaxkyzpvQfMbjdcEvhOK+a1jntQ16_gBwVm8DSbw@mail.gmail.com>
Subject: Re: [PATCH] rust: time: keep Instant invariant when
 adding/subtracting Delta
To: Franklin-Qi <yusq77@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Lyude Paul <lyude@redhat.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, Boqun Feng <boqun@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:03=E2=80=AFAM Franklin-Qi <yusq77@gmail.com> wrote=
:
>
> I also checked it in QEMU with a small test module: with overflow
> checks disabled the out-of-range cases are clamped/saturated and
> in-range arithmetic is unchanged (without the patch the same cases
> yield an out-of-range Instant); with overflow checks enabled they panic
> as before.

Whichever way the maintainers pick, I think it is a good opportunity
to add some tests to check for that. Ideally as examples (doctests),
and if we want to cover a lot of extra cases for some reason, then
those can go as unittests (the file already has a `mod tests`, so it
is a matter of adding them there).

If you do that, it can be in a second patch in the series.

Thanks!

Cheers,
Miguel
