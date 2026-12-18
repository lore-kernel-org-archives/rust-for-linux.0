Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591322;
	b=b6AERetKHKcVb4yY8OIZzL/rukZZu1DtIgrze0YEWEcrzTYNtXIORnc42kGdxeajl7oK
	 sCUMq5cTdOihNjXvFGQ3BkiFvR9eSTXKUDzkyPplnmNhIoWqRCr1aibmL1/EgWzoWUEk8
	 TGMTxFAdff+MsfEoMQA06ZdLA6YWuOQqhDffI8FUhznSpTpne8Wmwf91n4EzXanisBwkt
	 y2bWaZGrLEPSI11u/UzagxEQqNGo8BcVc2f1is5QeccVaJyUj+3Lty1MAlVEwmlwPF/g5
	 g5qOZATrVssgFakhfS495JgVw42iBI4cdatf0y62ievobQ+HKbMkGyVWwQrwW+JEVXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
	b=xMKJwjsgwWzbhu+M+7QKFrK974kkWOz/udVUlWqq3X5GMD3G70BOHBNXdNJfBBdTk3/v
	 mGqLdU9QKO0xoKhOYR9mGlUv24KltGOFHLOB+/EeKXN5NWJAqhes1cEM9XnBj+2Xh47z4
	 9TnWVK74MBrtm4LTHDUsVtsV1ooGXXOj1VquHAsXncpGnUWxc+ke6VNVLHmHuVF0hjvIS
	 Q2lxKfitmCESL54yX7KQdkUftQa0f2q4ZKJAYDoZICjBH1EDShdrH7gtUpkbYNB4i/Ql8
	 aro5dhJt/StTie5I4rt4kVa9kGxgjeTiibJE0myRqXCLFcOLRUhdk8DJ3/3dQ8HG+6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlSH5yo9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0101B606A32F
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 10:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0101B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlSH5yo9
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so12994205e9.2
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 02:55:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591320; cv=none;
        d=google.com; s=arc-20260327;
        b=V1nfIuAksg2GNViQwOzQwkb2rywvE9PHNDr9ntV8rs3AHLyIMLteQLfaAsQhe63rkM
         qh8i+jmmk3iaw6pdEP1PcJpa3tkIiuYhSjMrUt1kXLV63kL5kk7F/x6HDNLf58N2l3wB
         7kkdmZeN5iITVmZi4krGPwcns0XTnvcNLV1uF5zGHh28GTzeQY49fUl7Kw5h+hF2H5Gj
         Ut/k5fkv+WbuieAdiRsJwnJ4wCACjG3k5PaW0YTEb+R8FIrZX4eEhG4QyLOXTNo8mGop
         XgGf7DgqiMrgM7TJKazhJ2XVlBM6NnpxHpaCrP9dvv7O8tBm8cRNsnNZq5sylD8IYEBh
         6g6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        fh=G8LCyibaomI8czTXVQ897N/Pkq0qNRY6j+bvy/juS4c=;
        b=EhoQK6h+GO6LDE1u28lo6jlvM3kA1aOe4uwNabKSG/QDX+2s5dvcUbB+p0PeAuCs9f
         HCxRR19pTGtujsn7UPBwvIlqK2Nv1ZA2uFY+oFIFZbauiGWbatJZVnPpDed4XA6mGcki
         zs8jFcAZkTGeMOGO2ZrykTKJg3jYzJ7qZobMUQU04s7Kf9NqGlAC9G/oxjXIfaIAtvUL
         OnRx4LSH89U14ZtF4oeXX9YYygjprg9Uhqw523Z3sNKHJK7de6CqzngIxwh9fk5Dw5Ah
         LnzcPqDfLmle6bdamCeJrRshqA+6IBcMtpAHSsDlsnOl+T9F2hIEgburZm5Vjm7cSqVK
         RN5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591320; x=1798196120; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        b=JlSH5yo9YlHrunXtove0xx+btylV4OZZlg/cBkRoOaRXBHCxtlWrNP5x7+l7ngSuRb
         efUgrE7k4YsRhcF+ACU0VEF2c1/9Sy29PYiaKQYr4W/lvVSNVcEWwHc5dvvOYunY2S4U
         H4DEM8j8r58qINA6AxcskCNf5miyuxsIL3ZsNKN1+eIii53uW2qnebZQ9ri16fv2GP4Z
         o1c+7nnr+M+PmFC9dVmySk3zOKSWK9S59Srv93sB/KpY4rA+bRKXr3DAybpkaGmdDcOu
         kIcsPmNgaOAZL0icdCDMppfOrBYQyBwmGxeIAgG8em45PVCjeBRUAOUfQNrdbiNJ3ou6
         3RGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591320; x=1798196120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        b=HRAsoXzSPLz6Q0Ol5spbpKXdMflD5as50fywQqISJvVdbJfWhEQjMo2hg86q1vFIgC
         YZ4bBt9PWFWoX+ZZzbCRx5e5RRqgEamUCRl/mSHJrPtUfmnLbMQk3ZDF/dnEAQqjtEAU
         tehLoW0879gyC4blZC5Xr5cQVv6uLb1krWZAghbW0GjKQ2yMBXao+JctCjSnkhaEcB5k
         4WKCSnno7KoWGnkpP3hyK7oHeLcRe0ScKp0NmFRpKBBCtIZCww0UHwgBZ/kQAdJ+gRzK
         tGTXbBo9UaNBcHcGOEPEwqUCU6s39Gb7/qJ8TkYoouWELqeD4c7SVpPmEomFLIJUDbxK
         af+g==
X-Forwarded-Encrypted: i=1; AL+hErFEvo3gcMS1YF/Al4mJ8vnldgeuHTr8/qPHtp5REx9fDcfECkzKT0+vDSy9/OX5i1xA93hRfWIciN0zWIovdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFR9bmYbehKAQF6jwS0bHWk4zwSA7pC5HKdGdg1tKgH7rELP/C4
	YLcQV1eZ9ptMWCDVI3VgvYkK6cieJ+tIaHkBv7HICB1kIdE3idnvYm0+mgN5S4wxpDcK36ptO/B
	BZ8UDWyDMAq4SYlsNGAtszYyii8OlI6Y=
X-Gm-Gg: AZFdTZeAufS5eo13cWXl2BNnetynGVM6Yqg/tlW8J/slRSUM17fyrVkboN8ZcJ7wx76
	WjCZwIIyiNi75tUxam0nYbBVfmTwDCHJ7987ynm39lRLygkHAj17ghxpJ+JTh74xDkM0wKBU+xR
	kg9INmMpfBTMD8dKHIlckc3L5KHhLQ0lq1tWgTLFjTdZ1MvXBBNuwr+rDxxV1Tv0AzSQSwqgkup
	Oervqg8cAocPP10vhEhXI7PgiJ6T6L0P48ryHxKQaAhAqiNCPfKx4Zkihm4qzdHcLnNtBWaFUWZ
	eAoAMphVo5VpZEu86r8GMwF9ije/V0I333oWrPzoC+7lWm1Ol8tXP5Q4T+bF/Bwt1ponip+GLna
	XzEfnCTUxPh2WZH1u7JrC4vkfSNs4m9/LCK7wLIzbblT1Qa6Lfe25hUbUbzWg3EGOMBMyNaPjFf
	9zesXpsXTkwM9Zg8fijjE=
X-Received: by 2002:a05:600c:8b27:b0:4bd:a3dd:189c with SMTP id
 5b1f17b1804b1-4bda3dd1b21mr38459165e9.7.1797591320026; Fri, 18 Dec 2026
 02:55:20 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204145156.2564382-1-poilandgginchi@gmail.com> <179758821666.3884985.13618926476705991402.b4-review@b4>
In-Reply-To: <179758821666.3884985.13618926476705991402.b4-review@b4>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 18:55:06 +0800
X-Gm-Features: Aa3M54rmq_7X_lsDSP4fdtkJGe6tPbPIV3W2ZzCYfFCtm_V-zEtgddO85u6xboI
Message-ID: <CAGdLfDcfM-qOm_GpRxUWQJ_UxNqoiJAEvQ6k71QiSeLFATeYMA@mail.gmail.com>
Subject: Re: [PATCH v3] rnull: reject device size overflow
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Asahi Lina <lina+kernel@asahilina.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Zhi Wang <zhiw@nvidia.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Carlos Llamas <cmllamas@google.com>, 
	Yingjie Wang <x-professor@outlook.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 11:03:36AM +0100, Andreas Hindborg wrote:
> You may even want to split it out to a separate patch: "block: move
> BLK_DEV_MAX_SECTORS to blkdev.h", with a short commit message on why
> the macro has to be public (the Rust abstraction needs it).

Thanks for the review, Andreas! I'll split out the macro move and
address your other comments. I may need a little time to prepare
and test v4.

Shengqiang Zeng
