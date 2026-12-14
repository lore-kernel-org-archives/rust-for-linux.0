Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259877;
	b=4vrAlS1Ssd37hghfFGCq4WClHGfZkPXRScNPiDZRM+634xJgEe5yFZhOLfJEp9jWIJA+
	 Df3KQPJQJgtYu8JnT+Gy8dDsUrFovKmwdpsuNzmK2NU6LF194Ut71v1Df+c3QqYWRajiX
	 Qn41ZiZ9MrbKdSZppAx0TqSPM9fbTpLLCLWyvtO6ahc2l0w/1oxJUkRQtJs5BWO2SWFmh
	 Air59eMGX7SoBIlzYfftdsYL2qRqiO+c91zGIw/pHuyPdUpSorAoFl0NpZ8unkQ8xGBAs
	 VXeYVhKWJ0On3B9xLy/9Q0YNVwOjZa0xE/RO0fOJCCg3tP250dfPCKfL3XQCfx9zxbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZnCNeBzqyvQpKUaFh/5TUYCsqYS2mcLFY9A4xKbMD38=;
	b=FIIy7nsbh7LrXSIWSxaZ60Db8NZVJl/vmpq7GfeHXpMma0NfiElIzRt66Dvr0DKdGPdm
	 hEbUzhAbrJm+GwxUxHQbvO8xkNU48VnNM4D89P0M+7nB5L6Wwdkj4bIknlge0FYUTnT3a
	 slYeWTbZYzPqONnafZKUS+VP3ZEL678A/Ny4f9itKyBR5rNRwi0itDN9Yjh7yzsL1pUkD
	 tn9kMYleoEfp0Hy8JWXZLZ9pOTPDJGb3GijzDw7cQGjpV3E1NlCvi/pFzEjkUrc++n2lX
	 iZ+GpCH4KW2Ic6tq0GCSxJgPtsmVlxFAsQZ/Xa1zyB6JOraEpOe/QVPiXz8s5oz0W+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O8OuU/tL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8023F606AB72
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8023F606AB72
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8OuU/tL
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so3898791fa.3
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259876; cv=none;
        d=google.com; s=arc-20260327;
        b=QjNrUxq4L0rNV8HXaP0s2FcvZLJiQL3bi/BpJbaOp69DwKFofApAm6HL5Ig410AEeV
         nT/Vylk/xB9KGocoHDCMV0+ZRtGV+gyZE7AV6JEU4OwOl+kOiKdkjYHJQnQQJnn7k8rl
         7CinuPVU4hLexjA6i64YTOTaimUPqaPLF1JRYs2Nx/9Dhz/dNbmBmFSjJSz0FgQI+ei6
         4ccICMObButkmOd3CQJ39fqH3D5NYN6G7TQY8o/9sHnZqamtx7/OwIsqbdXKfvwfjVXN
         Fo3hlIQUKJ58xHx9VZImppCT1sMQEtZx9iUWEcG8nexAJCer+S7oXsUcSmFQjtvLZivt
         OwZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZnCNeBzqyvQpKUaFh/5TUYCsqYS2mcLFY9A4xKbMD38=;
        fh=Jj1Y6CND/zfvra7zroO2NdJwoaLBPCeshjMaXw/VQz4=;
        b=V99/WbIpHho1I4IwDyf5RFJW1dV9jKezgPxqbhHaZWyJ54/Vo6/LoY/EtoqON7b5kR
         LcRi9blV1EB4RuJOr68AjTC6wKBIiV5+kDir6LSVGtHFlL8Dv3K4PCz1iWvhlalyawbr
         lugH+ZK9YWwFbgaVyuxdUYJWbmV6Z6z5sBVevrEMEkP/l+I8OJ8L+Midr4O2wZ/prCKw
         ZwSQ5I16zSNzmH2rwMjU9L4XnXnAML5fUNyb9bFx0U/mO1Guvkgmq/DuY1ECfamx2dOz
         EP7GGwxR55idOVQa01ErQ1S1Mr2+09ibAILLMH0oiRoPkoYsjEGHcxFkor12/sf+XcE8
         3gSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259876; x=1797864676; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZnCNeBzqyvQpKUaFh/5TUYCsqYS2mcLFY9A4xKbMD38=;
        b=O8OuU/tLgFT8jzMhgrtl2W+oNXuwLnV6/P6qgg55Iu2cxXH8lprNj4wXb8d2WDZUIO
         0dx/5te6qZXddafA954/oZ6eAujmLLBeFdeUFPkRMvIy3NvwWSOo6cLiwz3BiyUJypzo
         Bd+u9CyznY9wHFobtMtCuEn4l3sI1lrCxomo23k61E/SfkIhf6HhaMIP3GJzg/10n8Xc
         aatZl48FsVs9Mn26t2qGKyjIRofWtSBQZUEpYdSBnMoJhcBpulKb3ch0IiHby1GLfgyT
         XiM8yuZrBc3u+f829UeUTzGxre7s0R/NSeAn4znLbH5pDUEwSJxcfMNXqGOfTI6QgIN5
         nj5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259876; x=1797864676;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZnCNeBzqyvQpKUaFh/5TUYCsqYS2mcLFY9A4xKbMD38=;
        b=oXrUEezcO75o4xaeqh0iWOaKDZA1CDP15zizsIyTjzf9GR/joOmjyrJyrdFcBj8zUo
         y12ubqZJe2D99l32MqTuFZCYMUpqhGycuIU5mQQaeGBg9lZ4xVI+yIT7aNbdhqBSLl+b
         n6jylk20FLqEBQj4R9olRoRrWgas60fhOw3fkmeSACocU3U0yP5r2oChJKMwN+ODAzAO
         G6o9yjCmN8OZs1mXmjnBUtPoNVE2Q7+7d4z1gaVRgHmrWgYSx3P1PmW9NsqnfIF9wmyF
         fy2Xql09AcZ8A2Oe+bzz7WDwwqsAp1RUOh0azYT4Dp5wzmZh/xCPUMerkXRUguMRuVW3
         O4+g==
X-Forwarded-Encrypted: i=1; AL+hErEhZc0j8AzwXJWC5Tt3ugEzhy0JwaRGs2soag3KdGF6mJPypzl6RGtJ27l5z0FtpLhKl1jno9KaGqSm4Q4TIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFr2y7yaQdWF4Af6x2Rtea58b3g208S+6gH25h0s6TSeOHdYrRd
	vbIU9ppagdv/L8VvjGrxhszADVLqYPp0xcMjTXiDoypGF55Rc3OrGxqfBjFZCoqvmFjHTWF0oDi
	aME+mDWwOn2pmb2VOQmKHz17lw3oXmbw=
X-Gm-Gg: AZFdTZd9QEl2trF/zZG/flZOdPCvwU41s6A24ujEOHhtSLeszCz0GF6YHJVAe9kwHzx
	/yunX8rUJhY+Po9mYmtuxu1OV1T2gCFSecFyI8DlYFs4Md6oDqPscmgF8NTLJOrrAXmFxrlhITo
	6vQ1G0GdqZGC3a3iblRL3Jthml9UXcEDItJ+lo8K9aShP0JDnO6euvgfs+TfKeuBHWIY61TwGvN
	Lys6BKAahWlktf6/iGHm403Ug28hHrbpblVUJOGFYDGBejQaSGB93Y447i1mJiito7Mqnr3p2HL
	n+ra60mMz+ykGGzE8YchiCbCCdpb1tbxPZG6qin7RbQmZ3nKfKjP/mqvGghiY3AyKY1OCGhkvrX
	YGxPartLji+Dl5ct7pdFTtX4tvJ03mGkWNC/6YmBb6QlNQYhUKFWLdARXqHFY4lNtjL44sOi4n1
	ukWIsTtz3JHq/ux8y1Y9SiMcpx12bBGsngrXQwlvGDsAT+aPCggKyCPRrJASwejbdb//3Ipgx7W
	ewkE+8xphw7udEuwGUsmTmuCtcCyNdkO7fcCYOYDq3BuGuTSzCHJlgTXZr1mHLNS+3SGh8=
X-Received: by 2002:a05:6512:2526:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c5123059bbmr2360779e87.2.1797259875564; Mon, 14 Dec 2026
 06:51:15 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com>
In-Reply-To: <20261112121512.1670347-1-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 15:51:04 +0100
X-Gm-Features: Aa3M54qqawFPK9fXyDfqXiiwIQuCnMSmLeqUX9qvDxSnKneOql5Cb-G4hnMUQRI
Message-ID: <CANiq72k5Ooyoz=yMrXJdiMaS7x3yhenwYQY9L0-Ueu8pO1NwUg@mail.gmail.com>
Subject: Re: [PATCH v5 0/4] clean up EXPORT_SYMBOL_RUST_GPL
To: Giuliano Procida <gprocida@google.com>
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

On Thu, Nov 12, 2026 at 1:15 PM Giuliano Procida <gprocida@google.com> wrote:
>
> This is a complete rework of the previous series to switch to assembly
> as suggested by Gary Guo <gary@garyguo.net> in a review comment.

Luis, Petr, Daniel, Sami: should this one go through modules, or
should I pick it?

Thanks!

Cheers,
Miguel
