Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903915;
	b=fwazVaM79cRtSHoLfRgITaXfNfLcgcWQceNbWbL4eG5z0PtjgOGBTavCDr6XGrsVhgkh
	 h/6w2fM5PI75dpsD3l0Am3S3XFEwgkxWuMAzzkv3YkidSn9yUIq4N1yWopdD+puvSqziw
	 9dqQWQX4x8eG1vuA6vCW2QjVbkGjHIyxYKtvAIkuEMFi997YyZWyL2U16GbdDAmVZOuDt
	 jBenUJQDv/7SzgXDieC303OfTszC1WE5MlVnRfydA9/XaarlVkB7sNIzm9CXQMDZtNJIv
	 LuslA4WmS56/w3dkYVmqbHOv6Dtss8tASWufXxHD82QNd2ShE3Kx7yjaVnNV6owXWXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Pf2VgwSk5pOq02eugRYsoEYbnHsbhG0rbGCk0uL/4KU=;
	b=qNAvDxleM/s6hjDkHm3XG3O60PMp0DpWzeGex6FEg1cFSbNITt+1ouz+RSxToab+dDtl
	 ZNCQ1txe+ypN7DmEOynt3jL5xRxBd55w7YlQI9EixHQpF/GeBkNur0HkuvgvA26hzOL6V
	 Y/AF2HHz+1cnTRz9VHcmvQ3PacA85sju2BD8uMMZbrft2ROYeWPc2BGZAyCjTa2D0MR3O
	 D3ieTc6pFjFDZ0NaqXcEcmBvHwno+vDmJ+iJbN3GDVhepuQYLguMnJFNNxfsmtTan3fK3
	 kE6dtukGCbMA5F7Zu4GDV6FIy/7JRYOIwJNSG14M/li9NPQqW0/Y3zjQhCARzcOmsyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nf7D/iWX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9B3606A330
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 11:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nf7D/iWX
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b03d37ab97so3083811fa.1
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 03:58:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903913; cv=none;
        d=google.com; s=arc-20260327;
        b=sSUKWh30C9tdNSJHP3Vc5/DppRDdRr+Nr6UHN1GqPNytRGrt9WC6fOrdkVXbOMeHl1
         FUFyhIOt8vFDKLhJDDN3bfeacLAyeXuFKqjg60foSN5euM0gFt1kGEDAyal2tU9961P6
         LuawpaERO5qtuGdlcGhk785jeelrOOR8eE6UX80bPfepq4o8KsY1Gh4bJGCxtXArwA/z
         1DgNxpt/qiN1Y7PkiapPM92vH79fr8wW7pcbfo8E/XpTWmL03a5hROoLD0gONE9HPQod
         EVMQTdkktGc9+iArzVB7C7GE8P5zvlh5iRZy7mYp3VeRV4rg4f2zhI9e3hw/6POFuAF9
         vrnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Pf2VgwSk5pOq02eugRYsoEYbnHsbhG0rbGCk0uL/4KU=;
        fh=HZaHd+2DnS0t4pbzr/E9jwAadcGxYV6Gp0T+Txufv80=;
        b=dHkTv4wXNezUf++3FhY/yDfiwqxE0Jp5vQkZtz+q8QkyA+s3yxSk3GOpltw4gqT3lv
         O3Qjw93+RH2NhF5hUsh/W4ggWpa5IyGte1UVEi1O4TU+f5kTaJJcuzbHlQg7qdiSXF2j
         NmxSQZUuTLGaifhlsDszsOhek+z+icKavo0CCONt7N+u1jnNmwLM/4RWRh6eN0rtigyF
         gZk1SK8vfO3NyD5Lwl8rMyUrlOJ8Jn+yDaFaK9ODxrgOhpZxd1VLI64sDlA0VWfVbfs7
         cQlAZefMRwC9Vz7pM1tHXBEZbt2fr6LUkggAePhjWBn7mPFF7tlmFFutvRGXDmJBkip+
         04dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903913; x=1797508713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pf2VgwSk5pOq02eugRYsoEYbnHsbhG0rbGCk0uL/4KU=;
        b=Nf7D/iWXPPTUFm+Ey9GSb73VVHBuX26QMRtRyG6VHRiwMCOUbHq8GLX2bCMXHDh2C5
         +HJ6oirdj9MjI+rxSvzUnMkL2tXNHS/7G3rWowOo1ZT/GmnCTc60dqqT1rQR29GAb4oe
         46yIucTJXw2JIqnvjkmKsQretfTb0Tw1EoQZaEQwyUQxkip+c8PDnfpVcla9YZKgmAGx
         bU2duce0D4/KRq2XGtt6cQdeeB1x5KomcFJ3H26COZxzGskwZIEbUOZJ4AjGgb1xcAfp
         25G1lbJxKy3OPhlSEZB2atJXckvBewC2+gRcxtqK7pPwIyFMsXCtT9i0deSgNrLhPxaz
         xtwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903913; x=1797508713;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pf2VgwSk5pOq02eugRYsoEYbnHsbhG0rbGCk0uL/4KU=;
        b=fg3VQVbM35t9R7IHDo2jIc2DfmjW8CUSB0Ji0EeWg9sPVIMSiFxguJmRWMY/vEq6yB
         qBNueVSNwulvM7hDeo6AWdyOzXW9T7GGch+FNUySF1eksQqT9ZuZcamOu0H3EYQMxfLV
         5IlU/igglHHfHYSwZAXrYu15G/ImKwE71/Ufl+Ccc1gEVkcy000EXbGWB8PHSDYqNjmk
         20IVWJQiiCdQcsK8aHQH3XKFwBTgxmRPz2tKbHJdSQnYwF51cZpQUwKKNXFr5RnpTHNr
         gMauYNv4vO7BemrvHQXGcj+OuW5j9m8sX2uZtCMtWWqy8R8y6St92NpE5JbMombY8UFS
         ldMA==
X-Forwarded-Encrypted: i=1; AL+hErGz+2Pf2d8zuDLb8HopvFEFS6wYXaVam3WYu5EXGDPm/hslyI18Qh0dgLMcRqn1D0z+pc5DwfXNdoSuydynQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKbGp2Hk9IVdmgofcEFCSDoCx8wFEW+fddSKpFzxiVzwsvgOXM
	/nHf6wK2cgD9PAf8hmBeC5HWHm5ZiTbIRRxg26o/rysoGuuSZckYwZ8u2ssPglQV/UEkAqlNxKm
	tuK/3KTQL85913+KN2EoCYD+36hWBOdc=
X-Gm-Gg: AZFdTZfmTbs++NDGFxUVNx/O4jpiIIhHu1I1gyOpwJyIOBK0oSeB4S6fSMfiW4QCI5M
	nRLVBFhsbu+LQJQVo0g42+NYSi46GWYwNM3IyElVf8WftC5DcMnuKB2HOT8Y55EJ0I9GCFkWMTe
	gzP6ji84FBkDD3r4V0ssRbND6cIOirNewqWUpCmxVXOycutByniGa1dZiC6n1Cj9SJB9inPuA78
	JPhT9NYc7V8IEdUXuPPEeu/jSM/KqFLaoe5Aqduk3zC6txmHpTIZfK3+RwckTaWBdgxMohR0S/B
	0VbAeIvKnyr7jSQ/T4VA78V5ALrtoIVu0h8MGvtCmjsfEq1Q4jnHEf0QUHJbhIJZsEEIr47yYOz
	4M2Ol8Qg4VQj+EcBiu7K8+Jgadvg3DFd+7DEfyv/4tmT2cIDyXxqNFu47H1OoD/SEApcwpyE0ky
	tK/j76UnWVHKng5zrsq52F4d3CHWXejzLDEAA8gjjI4t/MIcdaw5AXeIgchaYYXpuQx9CvHdZRx
	gcF3GvdAjbejQ27M2+ZQEC9MeiVzgAGlgGtutxbPTEar4KPGYdyFQwrDNaLD1dA0M/Jvcgl4Q==
X-Received: by 2002:a05:6512:4285:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c3b84aea13mr1114047e87.1.1796903912878; Thu, 10 Dec 2026
 03:58:32 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208204414.81a0c506c8904ad4@kernel.org>
In-Reply-To: <20261208204414.81a0c506c8904ad4@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 12:58:20 +0100
X-Gm-Features: Aa3M54pk51F1TjQaV9O07i0PY-8FWEBc7t_vsSQs8Ailxw4kL9kxve98xtd8P8A
Message-ID: <CANiq72nRoqC3PcVXN24OWYY7nWHC0_rpLFMnrV2t79vTX2CsoQ@mail.gmail.com>
Subject: Re: [GIT PULL] Rust xarray for v7.5-rc1
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Tamir Duberstein <tamird@kernel.org>, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:48=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel.=
org> wrote:
>
> Hi Miguel,
>
> Please pull these changes for Rust xarray for v7.5-rc1.
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/rust-for-linux/linux.git tags/rust-xarray-for-v7.5-r=
c1
>
> for you to fetch changes up to fe0612239662b50da2fb7b95409be1f3aa7a2f1f:
>
>   rust: xarray: add debug format for `StoreError` (2026-11-23 16:30:55 +0=
100)

Merged into `rust-next` -- thanks!

Cheers,
Miguel
