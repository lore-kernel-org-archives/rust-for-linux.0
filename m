Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039312;
	b=P7E0R9Gb15XGPxG5Vnse+4maKSfmSGtHkPNPKq8tk0aCODTH497O5/QNc2wmahwvU7V6
	 uDndwGUW3TdrlscGSk04tUTGNYvrnnH6mswYnOK5jufT3AabGJ7sFJskD4SE9LUcM2gkH
	 fw8/DuhTozPg4o9U+U3Na+2B0asKKj4D3/Gp8GPuNjlHpYtUl1IUQ7+Qvbj0dOdvzte62
	 j5/99SVkjnFPOXcWz7HmDwp6pMIMqbGXYXrjxmolsNKpk5n3UQ1oBCeqiRCad3zzMMZ4O
	 rfchr7XZGSHXUOWCLjmITpBkjkcPaHa46dVAPN/z2OXSMhbWC/FGpzL5VRE6OsRfQNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
	b=AzFbLVscqUX+Lx0fHqvabwhtjlXQMyPtplE8C0CY91WSS2xVxZIFaKOOeeYofEkWWNe0
	 8LDO9Sw4nxJwP8Ynu7qjH7r/WOUYV6kjuFneV6gmWielTuAkUpIr5q6JbByXpsaOHHRC8
	 jTKLLNgk0aeasyX39qnIkFehQ8i6TrxrgSYooXt4Xi7plp7Kxevx7zM6ImIPzLFQm5/N4
	 uiVPAKL2fs2k2qbRhDU19jw1u5MBH9jI4c/jI75yqYpXWdo8N+EpTR/mGZkAqlYifVPPm
	 46niwmtBz1bDikq3BzoXToSuYvt82US+/OARtUQExCclB5tL547iodU/8HutTilPEMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAK+CJiR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DEC606A320
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 11:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DEC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAK+CJiR
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c1acfdb638so881112e87.1
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 03:48:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796039310; cv=none;
        d=google.com; s=arc-20260327;
        b=VChS4HOx9Ei7tfsVIUXNoVKk1tA/7lFyRhIzz8FI25RalZ4swo4Xm8BW1o5ZIqHsIO
         B/6J9UTYEIAKRWNNR8ofQiPMZi8O27Y8lixDhvydUj+y0XAhE+mLas3x0bvcQOaZRfnI
         K2WU9oCoC8ZZi0Eip3lvxI9R37ymYFpJSe55EavphaiELbPhZbrG3LqnBYyw9z2cCaSU
         Dpc/ENzXZbqv825Cdj+cDD4Cjeqfvq631dwd5/CiDbF8iyKU79a2ttTYOqjThFZlhz2M
         pX0mRv/jqXs9FGjKJDWnU+GhsbCr5aDLzE5iSKJFRzhSEelsZ2FVFm18/2p+1MP8sh5o
         YoQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        fh=qvCYryFIvs/xyN1kuhlZzjs1hnN4PwJxfSaqsBHVWkg=;
        b=LqHaD+bYIyb/51rxSPJH0W4pTrtH3bl9T9+cwXAYSXiVZZZHCiuuZf1HoiiSyzyXij
         zaRwumHPd4ZMTZL8MyowaHKuEbTwea+zWRJZynqUpHvDBrOSsG6IXhnXVW/+/p+RdlVa
         txNVHAEC3uZccV+KuXUNGqNIX7nYfwAV9VPHbqa3uAzZTYuivLPFYBa2NMLou18Ehfpk
         7xq1miuO7rjGYQRlrLVook6fHYr44P9/u5YT1TQA9U+oXiRcMIk8jvBnqy8P/Ts1Up60
         jkXYus+rRkTMg7nMRvy1+OQSg3RqujdaduynZEHStlawX3vsBjMkpKRf/SU6wcZCbj4J
         SItQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039310; x=1796644110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        b=VAK+CJiRv/oowDvG+8UTVhD5aTdNKfgVkGFDkI+iqiO7aH7QRhRNYyGwyFCbayD1kl
         eUQn0nUI4FA4Y870fQx5fUc5qR2OP06yJ8GI/czfc9hWqJWc8srPEEvebFtqX0n979D+
         q5c428miDwKhkST3URU7kU+phfAzr+xcdUrjTl5LCTDoLZx06ExrTnGbmBES3Mym51md
         ey6Yc6HXFoJh9oA4RRZJZ0OaIp/wPZb0u/mzucNMIryfg6sMM2EKEzcBAX0x3Cdrk0+6
         dOdC9D8Wcfjc3zMAYj31Ypa0d7CCQAcX1Ytpd9lOKJyrHP9lx5UriISxiV8asXozyMnU
         ijrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039310; x=1796644110;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        b=LwZZtiv8zkTvbB+r/Geg5uy0Yl0Zc6VRUcgFiUhplyvPFcALn0p70Bn1Q4PANf3kt4
         6i6Vey9oMycwfJDINOtC2Hkc4s9XnxpFblIooEL4ZyMR5WRa3Pet/eHLIhumqrAo2abX
         bB/0U9osYX6PoxCBeTC7ulYhGLbJlQOa8yf+/w60IR5mXTQpyOORjEpkv/mfg/mONUTF
         4/s5dnZbUnuw3JiPjPmWZa4Bm/WbKMK0s6GCWMhXmi7onZ5IZ3RmXnM+r0GTGUT3yaOf
         r+ZGHRZ//cAD+LcDq3NmiqYpkrsOva+6LvLS+H2fvzK7+CyWCcg0CT7hBDT2AyQ+JKKl
         7/Wg==
X-Forwarded-Encrypted: i=1; AL+hErEYTJEqvdcA/9ygOzgk6J41lgCEVrzl0KBH81TfyG9UBijA/ryi0p/UeU8qDvnoDOAdoCg6dKo2H25takwy5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PnIR19GQdjKpPr3avPUS5o4QGIt7Nq+w0++b583hbVGvq/Vb6
	TmE+8tv16xajN5wElg5WSlKd1mxp6ku0FI9B04tpghHi62+blFpr4YeDn/RLpU+dp9i5lkbjXP6
	YNLgf53rf9cmGtPxsSHy0Ggv6Y55pVZQ=
X-Gm-Gg: AZFdTZdnRnSOEhZzGfhYCoAbvyJTx5st6zRrAyEp+0I612kOw5ok0QVNuGNNVZceyFt
	ZcFTgPAbxRbpBgCevCs7WU86v6SYM0mbdGqkwjOhJZjPjzXS2yodDhL88Y10HdTYLywxiLQTMSE
	wLIyaiF764YFVGdSDQ8eYOAIGXx88gUztPr+H4jS4zLODRuU+CQYyJh7W+RIVKs+bmo1lDaVZtW
	Je9w5bN1zJzAJdF6repzTJBwhPwgSZFzARuJXlNdAOdaO6s32QW9v3sj/SwPZMhl/U0wxLE3DyT
	c6eLPAwTqCLZzuR7qNq1jf9Ef72UHa1vPdXmUcgEvZsHkNQULEsIY/NbVk9EgouZn26oiTKuNmY
	x+6KQ9mlq6imNFAqGdIqLMpgOnmKdUAfFjJQ7vqzRrBNA+jGpP/4ZDbuW3AECLG1U/ZBxTV+qzA
	DB5JOH8ozpgqLA/JUlAoW51w1kWW691O6g0lK+NJsJRPA0hmbI67+WADtlNersc82j81liq5vat
	94PUkCA305GG/+9T5MVD7GTZzQBkgan0tMt7hOc713EihR0+SPPd5hfGD/QzH4qgHJycMINJ2pa
	+KVJzI7NnfDpUB4rcA==
X-Received: by 2002:a05:6512:1394:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c1bc8722ffmr11832180e87.5.1796039309393; Mon, 30 Nov 2026
 03:48:29 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com> <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
In-Reply-To: <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 12:48:17 +0100
X-Gm-Features: Aa3M54o_04P1HL7ochbPYVpMsqTmcuFR3q59XmrYMV23jp-Sk3rNt0RznUX1BLk
Message-ID: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com> =
wrote:
>
> While teaching the Rust for Linux course,

Without context, people will not know what course it means. Maybe add
the company name?

> integer, so it's not clear what values about i32::MAX would mean.

"above"

> This means that there are two ways of returning a
> negative value to userspace (either Err(err) or Ok(-x)), and that
> userspace cannot distinguish whether the driver did one or the other.

Yeah, I am not thrilled about having two ways that look different but
do the same.

Cheers,
Miguel
