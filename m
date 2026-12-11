Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797012202;
	b=mxXfFKnJ1bn5ERv6IBBxJFuk+QlgU3xAqDcY5QmGev/+E9NaP7ktFo6F6WPdx8sRgbND
	 Jh7GWZUk9Wgk9pp37Z8xkSrR26jZ+AAzoiXumElWLRDsIUIcwTfU9PI7PneKNIn0dbywC
	 R7vrIrVOvL96QmMnT9n770haaEnC6Vap8rZmCmpGWWYwMbqjh1i8PxRC/4uJhRhS3geij
	 usYnkPzow+AD4tnNQXzJTd1XbLikB7HPQFCPEtso4hg9rDJd0MmbBOaovjDGkByLoiPxK
	 UEjg1r8kL3YxWtTi5WwAMCBWPe+KmCRQ1SBYvA24rWwlGGiRiokKMhO1zgz6pTcI1oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
	b=VzfVDw7RvR3lnI5JYIkPpNjc346obfQ51w9AG2GwDonv0rUISOTucvWhF8Sw7A1FSVHI
	 QaSzKy2oM/fnFbnUDPmNwW51f0w1KQ9WpzylXm3whtd6Y4j3LlHlY8fzeRBfHuztxY2o+
	 TD7kpwonmgj1KBmVDIKLvZJUxk1OXUuDsS7WFkTRcWKQYA7m+91BBBjTdUt+ZAR3yqeuT
	 5WBdJW1Rv72OkXb65K0AJNYl1kYpwqXKHTAXt8SEbcOLGrqYdh0L2rify4ihkksTtlyI+
	 SMOiegYsPkH6Njl7YARwqBiFBm2wNkv2UYHgKyyDhUoHRKMqTIq88c2ATbJimQIKJHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2CNZSRX;
	arc=fail smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189A6606A31A
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 18:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2CNZSRX
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6135745e9.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 10:03:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012200; cv=none;
        d=google.com; s=arc-20260327;
        b=Im+Af32TYld7ALSughdX/wYq/9jOI0GfloeT8BpmNhRfalkKhunu7aT4Hfje2rQEw/
         o0754kI6yktM4uR0NWmojjhOx5U3Pl+NbvFc/bikVCXJKO9yRhZdSvGqw17P9fzEd0SG
         jWX6tIymWBLIOV8AGGHZdcVcIUO1JegVUQMh0tKMW2GRy+O2/fsLZygwPerDflPb7rcs
         mkTLvxHo+rj/ojHVzkrcg0cYsSA0DAD2yj134dNNLIyHc59LVOSJA/fgCV6kJxWcoucE
         FfHZyfKcYQMxpoHxKrovTOtv+z+uACpjMUIugEIcJ1/VXwlem5xTwOSKTbpnaFqaBIis
         e8sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        fh=NL+ch+jEUjCfFKNKJR7LmguCzqwFKJc3rQ/vS3wqsmA=;
        b=RklmmLBMi9Ci9ZJwYEL2kStrqC8Xgkm3ylREwW5pXqzl4CYkbApYxy+I7weVKJril5
         yKEzLbkmpdMJzzrn4cmV+md+DPTF5cVqjEok/VvWPTbzsRkl/9x39z0CuoC2kCZ83UgQ
         ZTn+tX2TZvcYKeMOy8hBkl6JLxsr7oj41LwB8+fhVQTiG2D2xHAV2qrmBgT2gVv8i6Wh
         9mg2ZHxE9+dONxW1ZDSs7NsvBc5X5zGdsCe2m+8kIFzAgIFpemG+X22xkoG3cEOaIIce
         3E0xgaLklmcJAtU8Tg+E0qBeVKY885g5mZ2KSWzWVJhh94fcr3D76s2/zLwD3+1uAeFC
         99vQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012200; x=1797617000; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        b=g2CNZSRX1Ca/0i4qxYG/+EoapfFTt/gchSY/lT3l3rmY0uzgPl+9ruo8mk9Q8takKS
         E5RM7ziJtrebBxSIq69bPo45hqOBZGI1tRc469nzo5Qrc9zqwNO3ARXJZqu3Wjp3desx
         WDxTxooFP3ARJ+5BjN8GeVtdkZ8Bo5TAy9dd4UT3pocTNzmi4Gl1ZANdyIe9u5dcPzna
         XK8Cm8RMIsU2rkuRgt4T2nAD1JIEebyDOTl2AQQ6GDQK4Qn6IFLSTfYhsgZfB4pmI5D3
         wyB5QrFbq+wjfqK6tqs/QnOgFxnqMOqWhXwxy6q+e7AGzpmUmbzY/4t1ptjvSkQ/EziL
         mawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012200; x=1797617000;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        b=F+4zkkk/B7Bb3kNlLrHvR7hfpcfD84A3a/81CFnoDljbT6pSKlMNolVr3nnJV/C6xI
         c8uK/TCYFy6tppgvaqf5nOCQCYPPkzR/KovECcY1W7K0BdYN84aAR0tT8fVxcyLX97v7
         56ArjwXM839er/pGwyPPqs/q+0sic/AXh+n5lerh967heGHwOstokTZ9HKXfSazoQPNP
         j4u9FhZDaBQ77HoodW9QHjoXZIjRDTmMfo+W0/tIYweKw/1UdFsnPR+J8g3njgam/Q22
         QdOVxXRPklZVuYv+TQd/ppREL/sCsmMQhNUZ098UozGlvZ52MZyyDt6L2FUdwzmIeDUH
         evWg==
X-Forwarded-Encrypted: i=1; AL+hErFGnJK3fAJlOExkygSw7diEnyxjuFgf3Hku0B9+qSvhcAZGCuaEX+TBGjL3bSxChdq2ANkHFy4xbcXNYdwLzA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3ifLTOPjlxv3Ky3UuIvLkENRh9yuJnnt7jD3fIhDK/+byPFBu
	BHQcP2d9T0v8IdHVMQuDRKa6T8Tn3uegaEbkQeAUx7kG7oNDTFQZZHbPcHELVjOqYxL1PzWG38o
	Ys2xW8XEK/EuI6ODnuOqdatyyFWaAnrw=
X-Gm-Gg: AZFdTZe33k2nSpLf+xdbaVGofaRrPOLuTHjJSN5TCnpH2kvCjOIUwzKdAzqo3mqhINh
	49UwWIOSxHIuZGHzlX7HCeRwVeqDzScrrWOi4nyUMJ01yODEYtYiYxUI79O0Kd6TA0OA+ILKM+T
	vRRTef/JsOO1G47M3cUWajQdct/Zd2n4yVooAimZ5VT9GcTRS5TfQVryIFq8eb+wyXgM5gOsna0
	qI7TwUcEckKRRIxer2IOLoXuh9tH/o2AOiptXvD9JeKPMBR3qTvMSyRI4EFMa3iJF21rtVj9lNc
	dGvn2nRy0S/RbdTd1mJaJcuEyuQSC+z3SSlKbLLiZbM9FIaAs2wIE8NDKUAbrwsMtIn8/tcpwiC
	crZuEux57oS9wdMEz+Nr9+O4AxVRQeEMhgYqKZq2XpuGSzjjMKjRaXnDuKXaNTddNjjUo0+E=
X-Received: by 2002:a05:600c:614:b0:4bb:60b3:7ea9 with SMTP id
 5b1f17b1804b1-4bc31841591mr3984765e9.0.1797012200194; Fri, 11 Dec 2026
 10:03:20 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
 <2026121152-glamour-hunger-82ae@gregkh> <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
 <2026121102-deserve-employer-210f@gregkh>
In-Reply-To: <2026121102-deserve-employer-210f@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Sat, 12 Dec 2026 02:03:08 +0800
X-Gm-Features: Aa3M54oabI74gExVFkwI6KsVVAXFiyv_k-d1uoNH0-FkccIiNDyL2nBVHSLSNiA
Message-ID: <CAGdLfDc72F3YbxM+MNtncfw6zO8JNaHKX42Q7z=b_r3hpUcijw@mail.gmail.com>
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Matt Gilbride <mattgilbride@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Please take the time to read our documentation and get some experience
> submitting "simple" patches before attempting to do real stuff with lots
> of different commits.

Understood. I'll first organize and submit the smaller changes from
this batch and get more familiar with the submission process before
working on the more complex parts.

thanks,
ShengQiang "StupidQ" Zeng
