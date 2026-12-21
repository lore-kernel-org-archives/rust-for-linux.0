Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797829159;
	b=jm8Dy1SYSednAkJ4nv0YoRlhJwueaawjSKKi7yCgoZirWACie0HT2UgNhLyE+IOa3niN
	 xINJyK5SQijV5k/LsMidd+J2znfxJq/A5aCMhKT+90iPBQkzDk4AJIWf9+vMyW7S4e/eI
	 FAbCi5uDz/j0S0GpoHwzvBVKqg5i6qm7NToOQ33s907BrOfuBYqLXctrdD2OxYFQbZLlX
	 YNxr1v6z2TSQpr0gwPbdr4Nytt5PXmOXOdkdgGfPUgS2bUMYrArvhc7pFEOwtoC6NcE6t
	 QHyvICPkzp03CTkbO97Ji4St6Lg40CnVyf+9k+yBN2j1150izycReJceQrHxwtR4EmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
	b=EqD1YafhYdxYBeUaovEXzARXOAMuTFZChE/PyssEjXJte2zRKVsbshCFTlrDNBNDpZ4c
	 gJaj1H0VFzQ2OncDtM8zM0g2XimXB60c9QjkE3kN2Z8ZmmeuPngD+DHhhf7XEv9MLvYXq
	 IuRxH+/Ap8ThoPCkuyT+e4EjqRgZRAuiC8hxbLLLKMEB7ZvfWujb9j7PA1xaAqaMnNmug
	 kyPUiQeuMxhUDa5FIhjwPjQSoS/VX1m/yMLyfkIGzM7wlQekq9d67Rmbu8uWWQQiLD6K1
	 ov38DYXUuCPveJK/SBJ5E8scmCoY3758F8KoC4M4GP7QMsqORq0Wtcb58qX38y8vSfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0pLr9lW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B3E606A333
	for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 04:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B3E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0pLr9lW
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8ed09eaa3so9122177b3.0
        for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 20:59:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829158; cv=none;
        d=google.com; s=arc-20260327;
        b=bApbP89S8QyKjpM54eAtjywd5V2CRpHUHa9tIX9HpjRCf3nfW8XKOu4sGb3Bil5B23
         +3le63VC9+/0nLHdg1vl5sBSJhG1j/UhqlUKU4S6BIwO2KDmFrOLPrYuDDZuCKdcvu2N
         6JFjrwsMTlF31+j5qYRlWEmBsg56FZq4gBRYEJP7IyrejTy7W9YNkZhNRlwcM/oj/SpC
         Dnn2DJhY58LXcnDuSvqaKYyqX252RPpZiUlMz5uS7LxSW/yn2S0bPdnZG72lvzTMi5v+
         g6I+6gTF/gzuBtddIPbeGmWQz3w8SC5zbjaGkWRxay6u0cZA3YLHpCATryjySoAm35yI
         /r0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        fh=XlEPzJF1H14e17WvA2SmocGuna62kFZ13qz13oQjpmY=;
        b=qSfcXmyqmxn7qKLWSwyjGqPu8Km8EGGkOAsb1D3hajqD5v+2HxG+jbItmPLPRQcxFq
         /5v4VCboAPuWeD+THwyqsAVKUlo0uPO/Chmt2u9ZUCoGPiXCn1V6itmIWAEyu9/BR7Zi
         na9Wgm5wvEcodD73WN4q+3s5bnY5VBW2PKH3AFmq63MLmN43orMHseBeNTxxM8V3ctz7
         CPzTk3JYsD5A5mGhTakwrEuLxE8aeHgLu3Xc44TPstHhtq+NbSSJIT7LTwZetyWrK3VV
         509goUcWCKMmW1otOcY98GvfXcUjRDfPjCv2NNlfuhmatEco2mCsKS9Ngd7wV1/qiYzf
         wN6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829158; x=1798433958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=F0pLr9lWJWOzqcHCpBySpa2xezoaQ85Pwts+I+PJ8C2teZ0r58VlWRXEzX6lqf64r4
         e1u1ZtXYUpZBaxRadCePLKSrp127dTYDK8kO9UnTdyzetggySXWuHyjkhHf2j1MwgLBv
         XXlXAQTzyMymvnV2nk2iOGqxOebP6ctwxKndvkzYSsxrFNFNDQoNebjplS1KE2xa9BID
         9QqcJC+trrHvXzLgf4BWUWyw/5Trr3gXfMDRdehoS8KfWsuz6Vzgu8XAMu9svWIwGmbb
         3ndvuLdSyyweZ/5Dl90N+wxXxWUFr4wuGktcdPVH1aNnI/OuzJDpOOXLth71g/mYVZGl
         SYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829158; x=1798433958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=EstNPX0YFDpThK3q49TenHTsLf6xHjtf2CakK3G7ZvDtV3PDM/VV5KPJ2IduUVqy8L
         jmwjnhnwHb9p357pUoxkR+ZPRDAtB8/RTizjXA8zuFHxkGY6ITxqez1JJj4zCRenQ3h5
         Xq/CgXa0edPZGUQyhfj5V7j0S8pc/VbblzYkZllDcGxopBMcdjS//glEJCnGNTKKFTNq
         Z97c2BZxZuHX/YoswcbM9tMTikKZu7cnjRBl1jNGubDNN8qodqHrfeWDWyrc6cBG/DI4
         saCmiEkh8KseEPsgXiTkOqSi9OBC+wxGt2AA6bzB/gwUJu8u568bbcjEncwjwgShPkTQ
         ofUg==
X-Forwarded-Encrypted: i=1; AL+hErExyo1+zWyzUdl/BKqCdkm2fACvA38tKW28GTgZcKoBWaGGWsUbR6aF2htin0EL9/B6bLDC/LfJC/c03K6gfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGo30JGnxaBMvRMnozogdFyeE9Hpn5trTmrPUhiqBgvLpRL8yps
	4l9nS0yVLX+PmPmcggDqVo1IwqApiJJf7HeRnBy2PVDo73WIJmpEEK1M8nnXE7aCPiBLFYYn6fH
	mf6yYfvGnes0HM+0EcW0m4YpIfcDKeDw=
X-Gm-Gg: AZFdTZdm7/UGZISEHjmZ2dsy8FEzN+3q2IlHQCF0DjiTRJENcoYEh2rGZ70YofzBnbM
	EZ2UBsdWBDVbRbOgbq/RJ6Yyf1BZzGtA8t+qMIOTUaPR1NLuulWlBR9KXBPR3LAnGXRF9AVgrEn
	8C9AA9Vqo95o/DSNil59A0yTFUEJclL8FDx5/rLRd4bHFdHLDdBs5p2Ij2CF7UyC+eISWQEUL3w
	HB+tpiMmGkEUMttzG6bmPUyAWgWifztSWN2hYuOw9K5+d1DBdix8HEuxJ5wRZNoJBlFhBVhn8T8
	r4u69ngzudwh4yju4F7URNJsVq6BzzfDIGxlaj0zmRUQQtLo+srBWjTTUiw5FS5wlU60L4ouTeS
	GidIyU262HD49Ie05Sht8kTYNW1RwmVicquNCRTccGp5ETuT7fZQUCyWpp/8o
X-Received: by 2002:a05:690c:60c6:b0:8b3:5969:f27a with SMTP id
 00721157ae682-8b8e4aef41emr17064707b3.6.1797829158140; Sun, 20 Dec 2026
 20:59:18 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com> <20261220004301.57285-1-brucer42@gmail.com>
In-Reply-To: <20261220004301.57285-1-brucer42@gmail.com>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 21 Dec 2026 11:59:07 +0700
X-Gm-Features: Aa3M54pat1V8ozx91cfTAUxA-qNnprmhBXU9oBrfAJnvV4yA-ElFQw0MOnKaZtc
Message-ID: <CAO26r3S=P9BD2B_-EaiYmWT5gio+7RNw30zV9s2EngAgUNhHkQ@mail.gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
To: Bruce Robertson <brucer42@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 07:43, Bruce Robertson <brucer42@gmail.com> wrote:
> So the write side works for a second driver.
>
> The driver also needs the new Sync impl for I2cClient<Bound>: it
> keeps a &I2cClient<Bound> in its driver data for the property
> callbacks, and with that impl removed the build fails with E0277,
> since Data must be Send.

...

> For patches 1/4 and 2/4:
>
> Tested-by: Bruce Robertson <brucer42@gmail.com>

Thanks Bruce for testing this with the SMB347 driver, confirming
the write path and the `Sync` impl for `I2cClient<Bound>`. I'll
include your Tested-by tag on Patches 1 and 2 in v9.

Thanks,
Coirul
