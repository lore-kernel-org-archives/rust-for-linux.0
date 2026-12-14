Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259772;
	b=nKwVBwKErkH1lmT6JHXUEyCP1ed6DENEAQ4qPvQU4XBt6u5WN3cZVnMT11xZ6L/C8wZ5
	 9ILK0reWV5qGKHNcoyrCwm0LZmbcwoqDHM0XeBU925zQmKLiVLlrBCEku/6Hd69nxlBzy
	 raIakggqRmZtKBy5kwlmKikk9GQGDPHYEONxB/qvslZzUGSK4yeIq5Iqc7f6HHpnGWpZX
	 f8RBq8ce7PBuotE9+kJoS+JdWQYpOPh0tpdQyqfo7DQ+i1+x3DviIyxu+2L51Kz1Mv7DV
	 1qnqxjuSjDkIawYQfEosMld4WgaJA2UB7PlhWPt5GLfjpvfz45nDmRTzU7r2Q1vIrjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
	b=eY1E2X6HEQ2oUHC3l/ZgN0mhd40I7z7w/3HVE9IjfFSZR8AhLCFj0q25xMJpiW5H5hsJ
	 vOzum15G+nch5toX9SV4d/kYVyvgiTD+HcNuML6c6PhBVDsHL5XRVo1fSpBXR6xGYhPh8
	 PRjN/FnHagDVzMVH0bkw9HG+q4BCafQt+QWsYDu2vdBGsM7KQrC2zPKs+n/wZljsDgY5g
	 dyqYfeefzdpA7U74/lZdUESllW6WuJ4r2WQtaoh4sZsBtJV2R8PEgOH//eYP+Q+B9d/EY
	 x2ZGbaSQgz6/AEbp1xteiLzcNqfLFS3t9Scd2wv0q4kdA+40AYkq5+mQA+pILNrDVKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrRhqpZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB7B60712F6
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB7B60712F6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrRhqpZM
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3973d9c4eso102282e87.1
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:49:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259771; cv=none;
        d=google.com; s=arc-20260327;
        b=kZULaTGUh556te/ZysTHEOb9/CmnnE/kXQk1djCa1dU7bJirkWKiYPNvVq/6+b2N2p
         5dil9r+h6DtuTFGOq3lU+OY2WpG+7EGXQEJgIHe3kR24K2BI8u/KdTriogjQP5ZkX5BO
         A7p6jzgSENGCZ0skbvDyLBkebA/JMwGr5cB0iTXd++3/tpx826itF3unFiFMUzRp5ReV
         qUxgpGeE33sPh1HcVBnKBxS4x16Aii7ivvrw6mS7zkvpCsM15PflcblVvXNv8SBN869T
         F6tNjK+SMgk+GvS7cTqYePJYB5KaMeB2ud5vP6oYIXi/5ce7oAVDM/72yDAiNyv7iEoW
         nC3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        fh=r4YTV68zPAdWsj1PqCwT0DwkxrAlK5xIFZUQRwH1Gi0=;
        b=HW02xmhyTVdyj85yWM4RcPzTI93IQBjKtjEWt7AtTo9txNvtc+RvD+wav//8p9o9MX
         8qsK+u87C3ToPpg6D/u0sIA0XESR+BRK29qno2GT6KRsOZip+1IxqYNf2TX6JGRG7wo8
         kLjVXr7rE6JNYpnKObM+VV5KCWQOVmdVmdFTAoO+qZV8oF295j+T8mU0QLtUsiVg6fDK
         ieOnEN/ygO+C6LHsD+OjeUosOFpoBsj+TFocIjyQxOArM0mzHfPQhbxnGK9JLcNe9J9c
         kdxfVZRW12jr6uFKGiIhTRA5aDYYjPVDJfDRicKhLZKC3fKJq/6wAwJp1pCf8C1hu6lZ
         d/Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259771; x=1797864571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        b=qrRhqpZMuYqDxLb07nkatMlUKrBXmBf4YB9MR54CCG+RYdo0JEedg1tVLabYX3/9yO
         wz/rSPolMltqWAdlEx6QSM2iqHwcevMLnuMk5UKgmADUmXfSS4H4JPtwdGHHEJZNN2wv
         ea4Nm71OFxfiFDLO9Y1jGh+Hat4Xu75B51y9NvvQIUorSb8q3hGpH9D52tbhArFxLnar
         6GfDagavo9QiuLIcRVZ0fKwbTEEKQ+IiFMcryNSns5H+1I/A8wbNvWsaQIJXFIiLjfEq
         RtKCttjmVtIcufEnGHWg42qCVTAu1AmkjYxHZVGuQq6XWNvLbBtM+ckF0uMIURnaHh6u
         xhtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259771; x=1797864571;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQfJZB/JzsY6EnNIEUXvbcGsj6DnI8EdNCNHplOx/S0=;
        b=SmAUPFJBkouForWCKOsawgNWOJr52Ad5BIGjg2/j3CY8NHzF3UQ7cK0MqmQ2rgW2po
         EVlLdwP2S46b0C9voGHOezEHN5dqtLLvVyXMIS89FPuk2twZ3RgIJKg0VsDkn4VfD4UE
         cJfST71tae6A0fHrBn7R2PDemtEmG33pmf/sUYTT5OxTx8GnRn+xoRNJU1jYMdLz3How
         ZhRpxd/49qI6HNHSJkSsHYCbY6dIIvRO9S6gx8gO/Hd0oVhBOav3KjETYv5k0VCwG9pe
         unCIaaG/gRD7j3tbn0O/mOcYrYCz2MpoYKe03JPOLFXv8TmpBv0BCiM403fuDvFN1bY6
         wEsQ==
X-Forwarded-Encrypted: i=1; AL+hErH7kv4qBwoHFFDzWZcwEncVF6ECFcZy0JrKT+MxaPUXg13XOiOPO+iQkbxGsYh1i6eu+z2Z27sZVYyiv9ftXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbkBr1gN8XxT9cWukLUqDfUj7OMOCfKMDlq44Y4nB1i0tDjTPj
	88gUOrXPO3bECJLIVwr0Pg91bnvUsx39Ir2dxKhLtQhKN95ooIrPc+vqHAM7afMXl6FXT0CyLEQ
	mfQvaBoPl0Yihfv+ilq9Q+R53AkXp7yY=
X-Gm-Gg: AZFdTZfA4Sw4EWevTgjVMdtZTEd+bxMZYT3YQ0FfzG5lQxRUXusr+SH/r3WTI8dHgt1
	aPvT0lELlJt3iQ/85iHCrqralGUNEPZO44pWS9Yem9hIWhzpOBYQwXe6DrwIYb9lzgt29KfYiWj
	8r2VVHgfqFPJpG7QgkEOg+c7t8y81+70ra4YnZd2MP4Va4UAzS9yWd2tpdOw2NRTPTPjKwGDmQg
	U+SNRIiVAyKDzkGE9xeJFiFtJXM/Lu9gdkS6TF1NkwhqRYUuNTgvGKfJLrQVef/vjFFLu8FFYZN
	nm1Zqo0l/2Ft3ZmYgOIVG/B0f++oE/pBAmdwb1/yv6dz7DsRwKE5wEqq8pRyg7QNJIh4JrF6osP
	e3oTwmWgSVbZqsy4qfTO0RzaIy1yZAjDsL0Ivn2wkxw0ZKZtJguwVbk9eH7kiQXuRfAx5hl8bHl
	mc0oAuqakmlKuPStgm6OUct5KcDJLv9T6r5mHn3YzZv2cAx4yhpPoQCHstrOombOPkm+AQVotQI
	gLpE6QJCkyb9xsHVBT8RGF1JmtyB6M4ZhQ6hUPuopRGf3XqoCPuryQUyLFtbeWKQXr2hLQ=
X-Received: by 2002:a05:6512:224d:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c5122fabdamr2147539e87.1.1797259770450; Mon, 14 Dec 2026
 06:49:30 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com> <20261112121512.1670347-2-gprocida@google.com>
In-Reply-To: <20261112121512.1670347-2-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 15:49:17 +0100
X-Gm-Features: Aa3M54pCJXF8EB1Sd5QgxQKNHA4CD891AKAvT8EHHo0wysS6KGQ3gN140oOSlMk
Message-ID: <CANiq72n7=R6Lto5v7beUr5Np+qOpW1jajebRSKHCrRhyDvPfZA@mail.gmail.com>
Subject: Re: [PATCH v5 1/4] kbuild: respect skip_gendwarfksyms in cmd_gensymtypes_S
To: Giuliano Procida <gprocida@google.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 1:15=E2=80=AFPM Giuliano Procida <gprocida@google.c=
om> wrote:
>
> Commit 9c3681f9b9fd ("kbuild: Add gendwarfksyms as an alternative to
> genksyms") added `skip_gendwarfksyms` handling to `cmd_gensymtypes_c` so
> that `rust/exports.o` could skip symbol version generation, as CRCs are
> computed directly from the defining Rust and helper object files.
>
> `cmd_gensymtypes_S` is meant to mirror `cmd_gensymtypes_c`, as noted in
> the comments above both definitions, but omitted the
> `skip_gendwarfksyms` check. Respect `skip_gendwarfksyms` in
> `cmd_gensymtypes_S` as well so that `rust/exports.c` can be converted to
> assembly without `getasmexports` attempting to compile undeclared Rust
> and helper symbols against `<asm/asm-prototypes.h>` when
> `CONFIG_MODVERSIONS` is enabled.
>
> Signed-off-by: Giuliano Procida <gprocida@google.com>

Cc'ing the Kbuild folks, since this one touches `scripts/Makefile.build`.

The series, which is also interesting, is at:

  https://lore.kernel.org/all/20261112121512.1670347-1-gprocida@google.com/

Cheers,
Miguel
