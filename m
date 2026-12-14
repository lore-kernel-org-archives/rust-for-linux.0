Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259739;
	b=sSZUvuby5Diy3wXfC6vKeGKu2OWQ0ZcypBLD7htFma3fXXR8ZdHlxayWPFPTlwkKwxrV
	 YffcDiwMT02dHBwrlZrLWhI9P9ULb1ckxjruE9ELoIW0rH7dAzats7h3X2FBZ0ggiWWN4
	 4lT7G42E2f0EObMY7X9OOHvOhmGaJR+0Qm05rI4sxoL8lv494OUFvLjjvrH8Kl842m+Mg
	 1IGBSwj+bvl6O1Z7mXHFeQse4+Nib7FTJRj2DcQiSg1Yw/+qUINxfmr7ro4/AE4p0W6FD
	 tFI2xkKp/iqgxbMEoBSw8jtJtqusxZS6rz5injHgfoc6TdAV0PkdL1nkBhjwZxZOB8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hBSvrmQ7Ovyk2ej5aeES2agVtD3Vuyqr7LeqUPPx1T4=;
	b=oIHiJWgkJ/+NBbVnw/6DfKdjEHjbwfWiktm58KzmakS1DiuTLYLQ42T0oNTMx6fDaO7N
	 0cLDDASeHFsn2vKMN/zBJFWmeUlOk6+PA6VqEYof8UGR2N6pgfXedCOniZ07uw1RXCgLn
	 AJkeZXzrfgv1mrWjH8WAlB46XmvFkydxgrzovcjWu3vjFaBrrAP+LgIo52knTyXPcn4Ti
	 B6BMl3Sjxp1y2a9Q3Hnu8YPIdVQ6Lvoyefcv46W3kEAJ+VOeQm6IdmgUhFF01iBjwQs67
	 y/UvyzFhpSPGUYZ6yarzCOqguyLQLjr8GCLOFlgN0JCdN9MTkWj8HNVkPupbDphmSZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcP36PVS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4ED606A6AA
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4ED606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcP36PVS
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so308481e87.3
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:48:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259738; cv=none;
        d=google.com; s=arc-20260327;
        b=pUyBrTsQ0/R2nxE2l8XqpY5aowBsHZVI8ZYamy0KpSjJWN5tOnvCCJ8+CMPU7t3YKX
         +tJcbiNBloizdpJa8wc7iYBILfy+7cKTrFWgbpUIsHODIUM8lbgs+k/xUyM9FY94lzAZ
         DUnKEsUg6zOfFRl5NukGoI8/XXjdhDgycpIpKaGzrPvauMddBOZrQlV3ZRW9JQZOZ/Zl
         zF2tf/ly/GJRj0TFJ0KniLglT1LDtBcXTYNA24S8VhCS6lXXYIGAEb2jVA5XVBAZmdII
         g2hEKmsrK6WGVaF0vZKJ9D6XZodhTvorcqK7OhNLOljLLlj1lAeW16rZVPo34loFDt1k
         2isA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hBSvrmQ7Ovyk2ej5aeES2agVtD3Vuyqr7LeqUPPx1T4=;
        fh=rRCZhzkiRbE74x+SBSP7tCloCjnHunCbmC9tj70vNfc=;
        b=cCV0+FU+I5dwSn47BafGnm6NdWa3AGHK3nUeiGM7O6G3uqBOcKY7T+cjvOIEqB+j6w
         apeYWzThwNTkH/UND99QMcys6GRylugmmJOkghVVGS8Lr/ribPoLNSXzFXRwil7IVWP4
         uAcbF98scD9G5nzVjs3hH60Q4dlwaYqmF1Y5O1GT0PLTsxuH7kfa0sxrrwXuHXgCdkRh
         6TOWPsvHzNAL0TrNmKA+EeDJQOUYwlCoVdZLZkkunecFugXed8K8fLPYZoU75KuLG8Uc
         mHSBE0/bPfuaDQ4tj0r5co46cCQxIqVYQBLxdTPk2WnJPEHDKr6YehJsi2VVhxhwcjTO
         jY3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259738; x=1797864538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hBSvrmQ7Ovyk2ej5aeES2agVtD3Vuyqr7LeqUPPx1T4=;
        b=IcP36PVS4SCnh5LbISicCA0W3wNvxvtY2boaMpfr6Pw+C6RZ2IL7dnoO5oRQo+IaU1
         7p8MEvFX4CB7rRE+HawxCjnfw7G+oHWjb4SQWTtIcvU7dT55FLJ479awOoAhgTp1I0Al
         ZuqoCGEoAhSnkIj2m/lVInuL7y//zIZ/1HF2ud5hhVx0r9PgKNHMpfiFEU6XE/N5nRbA
         cOqDzww1587r08HQvRQkvzQW87iW8RVhz5T3Bbq8Ge9oVub6L5N+laBYK+z+A/156Q2H
         lXXQ3/0XVR4aqfvidA5dZYebijR5xvPOr7voGxNNT14BDk57/dVoL+nDi+5Reagpz68r
         Emfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259738; x=1797864538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hBSvrmQ7Ovyk2ej5aeES2agVtD3Vuyqr7LeqUPPx1T4=;
        b=DC6PANTyGtf2ENYwgc83DcRQLQSX4RUlUBzi5hqotvVHc2H7TFbCGGe0zo2NLWp+fD
         DPdgRoMAGPdxpXkt7sjD86OdFDyce5y6AdqN94BFjR6Ach7tYmD8maqZVN8sAUVWh4dd
         qHbHpCkekxRchSMyYnjyg343HN2BAfgESDA/E2cmTktzsHlqjmDefDGMP7V342INwUU7
         CmUnTqFSZTTJTXDaTFVabdTseiMXhBreqCLl1MzEgIXSfGWkmdrQ2XRJWFktn4pbema5
         zVxFDVALVer5RFWjXyF+IDFwIBO7KopyC98RgOsYdpzWZEPpGnD8UZRB6D9O4P2b1up6
         Gh+Q==
X-Forwarded-Encrypted: i=1; AL+hErFqpnRrRGhlK+tpJDSPqX4m9ASUPUlAYaF3UBcvC95Wx2RPdxyKU4CLor9aSPET3/gF7O4WWHPBQFnn1+UgGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTQXp9luzYYBHJkMf4JUtChjiZfG7HSYjfupVL/zGyZ0l8hZwm
	OCF3CABW9iFlaPC0TJkpxtXdXuyAf3uifJvQA00fI1xcUr6paN39PEwaKFtcxNbmd0JP8ttyMl5
	bNiNNa2iPETXnP6RbRyLFS5HrsKH+bF8=
X-Gm-Gg: AZFdTZcGy76uJU5Kig7SLyr0OWc9N3hQ0ks/jLD191oKe5MC2xLIISWmdJyTRLRUMDA
	+Vd6opM7iqGrpKvdqTnrd86up8EhAYc6CImzJUGdOye7TSkE6ldF9c27aJ+ztgVJRe9uVB1XRsG
	Xzsmfh/BCh57C3pflWxClkFd8ITPlzgSlHmMWEYwZp4ORIuzhDtf+a+AHOEuwYC16RBfk+a80Cm
	dqnuJBD0r4v8oUhXX5OkrM1xIUHFD+aaQEubsVoI3n2jFqBQdtmwdk/7UNovk15Q3nn8wwmGNBq
	NRnSOpZaAcyHid6OXvND/1IeQZsNhCGppHjj5A4HWbbomNfazuyveMlgzi+4aX+hUyTAEP4cnM7
	PJfKUM6mrpd/pYUwozao9I3gYWLaLRST2/tYguuqzr/F7L2mtz7ZZsPZKV0ZXTJfqPAPP4Kp7+3
	r8YKxs94raLzrXwaKQsNw0LhWu+TEsGrk+d8HWfVBEvKR3fX1juAO0sOB3ckDjk2Co3gvUCoDf7
	ynnk7mqx+hzv5ZxUbL0aJPowx6F4XhMOAxqG0v3QTao3d7Tz8hfkfZIxKiXbMgHlbGEh9CU
X-Received: by 2002:a05:6512:224d:b0:5bf:a48b:7827 with SMTP id
 2adb3069b0e04-5c5125039d8mr2243109e87.2.1797259737427; Mon, 14 Dec 2026
 06:48:57 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com> <20261112121512.1670347-5-gprocida@google.com>
In-Reply-To: <20261112121512.1670347-5-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 15:48:45 +0100
X-Gm-Features: Aa3M54qmm4E3hQDJ29Epca2K031ghhBu_sclc4_p2_Kd6eOpobLM7G8Dci7CXf8
Message-ID: <CANiq72kcLWzS6N2wQ0ahe6guBDTdR9tw-9zvefieLfvy+N1QPA@mail.gmail.com>
Subject: Re: [PATCH v5 4/4] scripts/sbom: update rust export macro in nm
 parser test
To: Giuliano Procida <gprocida@google.com>, Luis Augenstein <luis.augenstein@tngtech.com>, 
	Maximilian Huber <maximilian.huber@tngtech.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 1:15=E2=80=AFPM Giuliano Procida <gprocida@google.c=
om> wrote:
>
> Update the sample `rust/Makefile` export generation command in `test_nm`
> to match the conversion from `EXPORT_SYMBOL_RUST_GPL(%s);` to
> `EXPORT_SYMBOL_GPL(%s)`.
>
> Signed-off-by: Giuliano Procida <gprocida@google.com>

This seems obvious, but nevertheless it should Cc the SBOM team, so
doing so here.

Cheers,
Miguel
