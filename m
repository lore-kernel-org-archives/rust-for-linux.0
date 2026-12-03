Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293857;
	b=yybG+lAAwOdXxuDEQ8kXorffcvVckLv3Nrkk/s6DNRqZYPm+aSMsIw5P+ATLZGpCMc8Q
	 eSn5yyv1XiaS5Egy6P9+dijJ8HpzOrAhP7guJcSIhY2r34lhLKjrI/m4inRX4TnWnxVNG
	 5GUKCDKQ5teLN7zz5iy5RQfAC3TOOWp1dELpvtPRfIRELxsf5DN/oa6lrkuM6eNBKvGuy
	 I/kafTonHEwYN4tvuOtkK4SuW6DsUjlPMa96PXuIoddM+UjIfqmsPSrquLrM/ESUFs9gP
	 ztLjdTbxHDEaNqIxBYH7Htb102a3GFGhu9idDgcnuiuFn7lRSzqwJIMh9Fi1EgKIt8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
	b=uYaS5iyaAF1W15HAoBb9SoFTEZ3tZ9NsRDRU0WeQz9TnCqEPD2eTFl6YdPpxvwGDMUFB
	 PiAEPPSTJSddV8+Woxdp9MHSlZsA09JCSuE7jpQTBOOTigzyuAT2NbzZtNZtpd8nbV05C
	 7KiubNoi5AlNxR77NOE/6tAgRi8bVZVYAhIxjVe5vAGJzqEwyWJuKhIN3hUOVfm3EozO8
	 ibRQ/InuXTvn97/jJ+C17MxgFf8fa7SF1DkFsqiiTSbTU225THFEUTBKza2m4VfqRUaK8
	 1871hEcz47NN1PbOt5OX2Yfhm/Qwt2u8gVJzeZ3TNtdOI8Jz9HqA+4SYUBHTEb8ZT1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFlkRQR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A146606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A146606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFlkRQR3
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso143193155e9.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293855; cv=none;
        d=google.com; s=arc-20260327;
        b=X3CJJwDW4zvwMFGfaXGJw6IQrA9CI4Lt0fjZw4FRVRY9GTmpHFVF+GtoTViR6i5uPF
         lv6Q2ha545EghRLZpIN2x4AKEQ39b4ahR9gB6BgWGXedpJD/B5p8GQlhpL/xmTFJrUB1
         dqqr6Lg8CinQnjoNC11jn7EpShKyLUwVWQogYj9O3D3Jpi5ejyE9V0Xdfl7tKUnZR4bq
         2YbVka8wx9+nwRNrQNZIQJrQK+FS07b4ZknECqICAdh9fRMR0Cul7Yc0nuzFup7MpIUb
         1kcqqPFJq3SL8vnYKgUF4nE7TT6LP+qCHHuA+vVX/0yZG9+Ey6Vdp7L9Ggx9FkrP69JV
         phjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
        fh=rfvKeEuChBUrLfErjbPrfHFjUTkEg/cUzJWEj/7RjAQ=;
        b=sXBgqvSg9fMBUxVPVyppH+60YNj6cEgj2SzsgQXIJnnTo84vvChxqPNEzDn0HiDJ9h
         BZpdpa+vBSAeha+WuwmhL3Nr/ZHB6beNBl9Z7HJ5Ty9vzfvriZ5p5VVHG2x61jR9+0TQ
         93QegoLiPsKj/38pI9HrNq2a/AelNDbEP/d6x6EVxZFHmzWo7UJGh0k0qglORM/0FS0S
         i7WLX3PjdwDRIqz5R2p+gf0hEvwfok+qzsho5g3jPojJB3HEOn0AHU78S1M5WwbbepeH
         YgHQAcw/N96XzeJc107uGbzNwrO9tVAM5TR5gypfO6st/dUqOB7FZNUa4s9eMIGfohbV
         9p8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796293855; x=1796898655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
        b=oFlkRQR3otsaOSgti3iAv5eR/+x5Tsf3gvNDtAE6wwJiVHDEY4Xda1BBzxJNFMF44/
         CjpQTKCMF5RcncEvGkjCb9CXCdiyZupL7Xiij5njbM8KoiHQTFpSqDKb5eRXAwtubYZC
         2DNmkkcNM03uMvE+Jf2lyfN877Vsey3T2Gl7lIDLBXE2eLEKohTByN3OP7dTQ1e+s3R3
         5tc6vmXNRaFOZYXk4o2AyJ5zXFE/oz47tgzJf4ZPam+vVFP8HnhuR3N5M9zBnxbHAyVt
         lAvoWKW7Lz+Ldg9ZOUFNwS4oOt3sLzZMW5yAIODYW8m3e7exOpUGjAfg1ygyhcsL5j+W
         IRog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293855; x=1796898655;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
        b=jDtlE0uyDqjB4Yu8Z6kpUpxNKWMrWgwl27AxepxQcTy7CUiacTyMXuQTotOseI7PHl
         FKSi3O78zSWkeU4QNEVYgPRFcZ7rHaxgx9xRZ56D+Qyi/k4EoioX1F6TamthELfLv8RG
         cx9oiXFTUbvIEEC/zZgi6D5dFxh4kP0v5w3P0Pt9ED2q37ruhov8k8DJLhvF6iK9Q060
         N1IQL58tD4y553Ty4vzhBr1ljftwDNYIJ1uC8KVKfKQANzcmGKqecCd8el/q5IyGbJQK
         aO+ux/e7q8GBZEnbUmnu7cSlt0B/8R83H7y/b8qgrTjOMB4+T052OlEogJgT9BSNzFdG
         KDAA==
X-Forwarded-Encrypted: i=1; AL+hErEUXDfUB0L6E+YJbReK6/8HC5rqV4B5x8GoSHzaZOq99ebrntp2bO3fBfpj6lx1a9hl5ZKbCBBOwbcIeNCnqA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+z43mBMeZm7r8QW0mqNmZND1saJvoEqXm2eBQD6lOA6/BEivoZ
	75hFhKZZVAl0MXECAXDExIHdNbkyogXAO5bC7Emx/oaWPNmQg2Zkm7pqFVyZe87AEBnXaYCzvwJ
	tzgS3ovNLepocdboeO3zhz158GuTfa9sZWl97t/LQ
X-Gm-Gg: AZFdTZcmBU/DkSlm1vPwz4k3h1JsWkJ3kseinn7BrSf3vwB4raBiEh8Zvg4DlFncwKu
	hZX2lyVUIYuwluUYWzLcbWraAEc3pymi4ThrlHOM0xlf/DqEe3VfAgIxv97n62WdMSiVR4xTNCW
	nPmzR/fhNI4B1hRKmSbMtxEzELH9kBQ3TZTSGK2uzGFmpRwi1L3AjryOaHHOw107OK3DA7UPsvL
	xTpWrkn70A7l9WDN/xkcdUk7RSiCIF+LPBgVen5CfwuoLaePHt6XLH7K2bPul9GWkO+rDLv8Otf
	ohzWXT0tfBHGwnGV2fxRT9D1NeFjpQeAmvkTrRsUHGC9ZPJZdoifBY27qAiy0pdG9fmzYQXThPg
	iwY16j5brxsXE1sj0hfb7msNmRGvmjcAmh1YtMPsdivwlNGhB+8Fh6wout4JNISKQ4x13YrJhJ0
	Kr+cidYbPIFF4c
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bb8881b52dmr775854345e9.23.1796293853445; Thu, 03 Dec 2026
 02:30:53 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org> <20261130231950.955224-2-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-2-dakr@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:30:40 +0100
X-Gm-Features: Aa3M54rBVNag4yV1L-YK9i44hQVENyV9O5HU-rysgUZFMUZSYS6BCQfr7JBtJ7M
Message-ID: <CAH5fLgiAVebt080kacFofoLuTWDei6crXef-3yGvYKF2GsjAiQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/tyr: clarify resource lifetime names
To: Danilo Krummrich <dakr@kernel.org>
Cc: daniel.almeida@collabora.com, airlied@gmail.com, simona@ffwll.ch, 
	lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, boqun@kernel.org, 
	bjorn3_gh@protonmail.com, a.hindborg@kernel.org, tmgross@umich.edu, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:20=E2=80=AFAM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> Use generic names for covariant lifetime parameters and 'res for
> invariant device resource lifetimes throughout Tyr's firmware, buffer,
> VM and MMU code.
>
> Apply this convention consistently in preparation for introducing
> additional borrow lifetimes with self-referential pin-init.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
