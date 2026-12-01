Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143677;
	b=j9G/Pxsh2mislJAOmyLWdg32famvyK922L53mLdAjHkknS3zBb3DscWNVVbplr1Mak2d
	 4rFNKWb90vNogiHgiCi/Z8TB0J0sYTlt29n9z3dKJluuC+KZAjnL9H/xsDFIJwEUu42RB
	 5LXWEwmiPa3rtsBhnfMnoU7G+u4l3X154zwRG6Pr5BpdxJ+7MR0zLEz/KiwfCi9FrqLrD
	 qIuLqU2SazJUlOXqarpzVDVi93oNhyNtcKKf6vJa2EJxYgFPRi5dSG/OxLf1WnslOUnW0
	 BsJR2yxFjJj5dicqjEBidrFsR9AQjK9OtpT7WQJ4UFAj9Gh3BmHr/ed3kZaxBGVM60A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
	b=dZsKN+9YDz39NafhYDCYzXFB+GfgcgM8TYR886f866TEYt4VjA87+VwT1pT8OgtNd1gW
	 1qQW0yOrcShhMmeZCsWBUDKyQ4axc0zKJNyuBd1jTdxiWgIwRb6jl1xxyPDFfrlruwReP
	 maAtBwiZHtlyIrnmaRNskMbFZo+10rRCimNNe/Q+ZmrHE3IMIumtiAhnrqqK3/q5RxDrP
	 +WGfbOQtzAWXZSeRgtmPxNXdIx+x44CIN1pMuV8ZpYrxM4FoFdleYAXvuuP5lR9xCEOEC
	 RuyRrLRL4Hf5G0+oReImtEqfEZaIVTaTnTjNaPXmVA6kYNeJUX1IzWP6D22+rV0Y/pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQWulslf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51434606A320
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 16:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51434606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQWulslf
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so1383022e87.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 08:47:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143675; cv=none;
        d=google.com; s=arc-20260327;
        b=FtxijdHKPk0xWvbrqQvJNo/afTGuEuY8aHagmq0Ppct/tVISzBxdX06tyfF+YADIrC
         Zaqg1XhOXv1ay+9InmQh0VIdhnRZRHbLITha6qaK7+DxjRN9T4qUskod48jtqiTR3feL
         pkwXxv3vCyEwVZqj12iTdeCZxI1QnqIG7F0FZBggt9+0jmTQSrZT+u6nduGM7l9laFfb
         CWqavQ5726H5raQoVivkmGhYZZibWgAOK9mje36gQVStIuMsHOqnmGfLYzEdzcZkM2hM
         6BYyruBn+G/lRAyAHBE5vELdraSCArB7iaYySW+qOR+McfAY6Wr7rRWcMDv8WVuykfNw
         P5JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        fh=KvVeZvo39uVcVtu/PlopERbkNFiUOuwiq+s7Ro82Ik8=;
        b=nR+FIkA4z9kP++nkQgQDTJ6EmBAFxZ15nZfjZ1NhsxMW8mOTSmpKOyqhwlt5jbzbNu
         QNy0GlkVo9cnxKQcT7NXUAT6A9jGzbSa/SpSYb4iE1NliHB6Gc4aKiDaDp3AABEM0lx1
         qc/GeK3Qe7HlXwcKAPwT3ClsLWzzZt2AeUH86+lP6FBBBgwkN5JUgDAVKArXxOP0sOg+
         6Xo9kiao33m0MVvHkxm4NENm90MXJraY49D+9c2XgybSzdZl1ynKLMpjnWbnEZMzapRd
         fQdwvYVA7wHZ02neI5ubfv/oyglebrbsYhhgR9gEVA76YmWyWTC6ep0Em1z91x+M1TE/
         mtDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143675; x=1796748475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        b=mQWulslfgi8OuInhJK31X35/RIu1jT4xuH40YrsAe7Yvx6OfqQu7ojkybXmcLPjozM
         TMJhnhO8yISu1mj2UYGGoJbYa0NKCpkT/MhrKSA+nV+ljAYQtA2Fcx2Qjw2DvDPEN0rC
         fZDcv7ODxmY6hbmZ5T/GxuX/iXIBEZ+tBa+iXjnYKkt0P7sAqWrsnCCViNbJ58vLWccv
         2Zu3Aw51nzvl6jfC/EMpr6PuAGW4U1n/mutxXQdB2ABVsnBVzUktBiGYRLFEtOXzyLOG
         YSFsEVVBvFeaMVhEcp0h9VUiGNYeRPF1IiCvg0nRh+B+E01OLlBdfNix++5fjwaDIgSn
         vSxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143675; x=1796748475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        b=nKNZRY7FViPFngkuR1JRfHf09rGBjy4Ml8jhuZEEQncShv98LjSZYp3tXTOPXL5ou8
         Veqx2uhWwN+OIyCi5/7j+Oj18UmkgdxXochXIgCyxenaf7903ko8/6viLl4EsU77Kyux
         ZYP/e/5/vefjbdnB4J6qir85EqyBlrA6IFlejMXiDb99rQfnxek7k4hELI/eP86Z5DKm
         1rWXG1mF5QYGV6o6XooDnnemIiXAx5S6QOLsxyhaH07iCJt9GqZdK/CPznMt3mgNGQE+
         eCw9OaKz34nhMQaTTUTyl+g6Sgw/fxJCATTj8ftsnn2wFm+aD4kfWEUvFpQ9TWfQD9Kh
         QecQ==
X-Forwarded-Encrypted: i=1; AL+hErEUnT68NNWZUWevxqa+ZS61wISQF7WXCibZJbFE/R/5suPQS4/BQCYAWqGaW989viQZJ0heguDB3SSVA4iV0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z//Jm3DT57OSEOOR/aEWt6+MiEQ0MTSgHykKROA660sCuzHjOAH
	EeILbYHt2jmmPpl6byjEMZyjonG7sJE0GYGskQ0P73kYR1eK5TS+7sBvM4ndCYyMzIGoqRfw00J
	SgJ9h+yP3K6bEyAwAsLxZR00snBC243A=
X-Gm-Gg: AZFdTZdz7FBp5K5XQKbnJM+fHT9CL5ikxlta3SqCM/iunlDKdvlGV82WCTt6lUEArZ5
	1Qmuw2K/ojkXlD22a9Y0lQrNxX0s0xIMo/FgJ41GPIJzFlJFHJDywdJ291/h/GON0qwegOtbfgf
	ll+aoBA7nqPIIdOxfCm3oWqyjys4+MZQzH3PE+dGEc40SNi6MawjPDidikkzQwmOhjEV5Xb/WNq
	0rfJTFbUxp0gOcwf57zfpiHZSfX0h/TPpXzYBG44RsKa5RuW9p1i/DJJo9ct/SqORZh4zTfyRvD
	T9QJIOtqXxXaRej29SYn/srrIFSQmQKpur/7aC/ulnWO6ugcFbNF+Ixlsn5EKEo7oilz1yTiV+H
	0A8RH+qsyLMCS/xOtHvAQddPLPXnDxlba3a9pBkGpdAwqIF6iISBVTlsXFdA3kBmjl8WuPVR93U
	MKyjXAS6y70A0gEFbvl8uxmiLgAdwxxbyB2O8O/jXWG2m+AY0nhQtTrWCpkRAaBtSwWT8N2Qe/y
	K/9LO69Z8aJsB7Xc2IGqcZidbrUlbYUTj/pLEkcZUW0CrGPFc+sRQWaPdirIpcr8bp4Pl2k
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr14521695e87.2.1796143675505; Tue, 01 Dec 2026
 08:47:55 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118224826.2491684-1-tomo@flapping.org> <20261118224826.2491684-2-tomo@flapping.org>
 <CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com> <20261201.082537.1734709958249065100.tomo@flapping.org>
In-Reply-To: <20261201.082537.1734709958249065100.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:47:44 +0100
X-Gm-Features: Aa3M54qoTjOmt-UAvF7YkM0aRGp4e20ZKRAmI50X1ziQ6X8mIlRX-YwyZkjKmYQ
Message-ID: <CANiq72no0asnodyCpN=xTFACiT1DDZzO4VvuYZJYfU0+45h3dA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] rust: math: add div64_u64() and div64_u64_round_up()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fustini@kernel.org, guoren@kernel.org, ojeda@kernel.org, 
	ukleinek@kernel.org, wefu@redhat.com, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chenhan0017.work@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-riscv@lists.infradead.org, lossin@kernel.org, m.wilczynski@samsung.com, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	fujita.tomonori@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:25=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> Right, it is intended. Feel free to reword the commit message when
> applying.

Thanks for the quick confirmation, Tomo -- I kept it as-is.

Cheers,
Miguel
