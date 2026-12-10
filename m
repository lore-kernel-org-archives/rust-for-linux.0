Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930638;
	b=hAl/Q9rsbBx9Jzfy7gmgdA0ctdkk0AJb2Tzn04JfjtFB4/j5mN+n6/nBDjEmJWj+/ZEv
	 XgxaKU4+Dkyl7Z+XjzbRoTYWNSjkc4b3KLM/1i9yPDUDjaFiqAbUg8LNynGyvycSVA7Iy
	 I/hYG+uN+10JaeYoBBIoGsVD8kw1FifWcwV8Hz0DdRdOByzm4KH1ZxdFPWdz6muMhF4Oy
	 EWUKTBH6gw/oBKNQtPMxHw73tNY/mbmFn3DGVYEY/+jg1MapLxItuJn60Pe3pUhSjOWDj
	 /LWuSdj7ts8N6FKuJa0XE7xcppb1rB+mTYAZaFmgbMgCkaGv2/dL2GUoFmcG008vtXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
	b=qR/fojI1QD5Xpf/1W1m6liPRXOJm1EkEsUWpf/pXqJN0m2ZuNT4nWY71vw3bmFlEstru
	 yYUbD2YZupXglk2jV7W49vefrz960sw7RnN4oSi3yLj3wZwNqn8kO2DBYiAD1wSxRJMW6
	 5jvAR+V/fy01zocBroDY97Q9Rn1YILJr+hPMCiYlJzkq55QSFuqG+hy3zwLvrAckij07z
	 4ULBZ+dP7aEwcyXdZcuZq1EIdHg92OPTOqiG6xSXHAnWSa2smFBToI4FT07xNE/bpAoiF
	 DcG03bmAV0vcW+TyfZAIOiOu+jviL1YwrAKl8cWcTKRVfYUq6cYFEKxh3csQ0nUFl6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlxDcbfO;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50537606A327
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 19:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50537606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlxDcbfO
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f146d5607aso8095ad.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 11:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796930637; x=1797535437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
        b=HlxDcbfOQIl03ETK8/AR3CulJTuYdNAhSvZqoiI6f7X+BD8lOy19ybfk2jlDg7Hn+p
         ksPpv6jaOVDJjmxVbTrORU14caLLnpxnJ50kxlThBOPtG/ENilEp/hHUgnTV8d9QZNyy
         yRXn/Zvx5pz1N2sr68zokA0hkhGF7raop2JRkd5v8b2+qrsg8AF834kUh0y6vmD2Tfke
         cXU+Lmuzcqw8fFImigs8SQL9sh/Tnc6eHqWC+2Xb9Ym5SFbh+5lOgvuoQ6LpOcC5VGUZ
         UcwUF3al9KpagiJ0y+CZ9eJ8RBlm9cVZwIiA7BJe250TDyMVN1baYs5AUi/qYF1VKT6E
         g/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930637; x=1797535437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
        b=Zl6/23NsObOoAr36tH8F1IU9eUCsstjfgq9LgQHyeVo8daH49b3m2eJlBm/INIfHXl
         vpGvUidBMvElGSl/phxC/gZmcyARAbbO3qPGPhpmZ/s3ykdMuUuebFVf0oXJJAk1ULa+
         vdez+2a+w9y4dnTwUq0KmMao+l0U4aizbLxfkEzEalx5pXA2ibgeOpzTl2/GFV0CnIPZ
         PXwJVHpzZ6BGB0vvsIc/aN/cGrmznthNU2ImW40yz3pM1v5KUhR46erZtaBmv9jIlLvU
         qKInPXT98da8Lv+eK35Aq4gvwUdOmCprKz0zJ22kponOtucRtDAEvk89hjXd7htrPYaz
         hH/A==
X-Forwarded-Encrypted: i=1; AL+hErH+jlDNTBR7gQ6p/kRKflRjlg57C2kYXeFCCeX8Ug1Tlp8yZfMIoYyZdkTrW6yrThTvuwge4xnqY1ugdYIUeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7lymnEc09X4/rkndqI6BvRsBqzZFGnKXMF/b7Ht4Dx1YQM8Cy
	YlFBURq0bBi740STW7ZiuWkYsuX8X2AN1Yd91F3tgRs6GVsdCjFqA429rvaMtMHRBA==
X-Gm-Gg: AZFdTZevaxkGM6fkCTDqbK368JLiRcj8rV2QnsRlm0o2+cYPoR2gkmXVM9pmW2Tj61W
	/YBleyCtAVc5kPbF1OhxQPfJr5S4vbKljeIzPIO/2LpNjlZRIHpshmNEuAbnbQAqQdpd47BHZ7l
	OiJ9S+nX/SoCrbegY9EZT7tbIRGo7Bj8hyra0OTcWDxkdm/e63EVVXf5CGMTwpyrydHM3zF2z7+
	xurTaDzTxtbmKqmNH9WSfe6EEsI6+y2d0ELP6iOMQtRJ0Ad6r4w0gDMeNuJiS3pYQfp8Z5M3mVC
	AFXqM1FRU2hUsJJ5l9PCtnvez/LtdWCw4Jha8Ye8VCuywqxnnnd3LTQ1gDo/AAF5Kkur3b2PS2B
	VTIP5U7DbN1/lQV4HyGCLAEzANwDsxxGvBS+/4YNUXitnQ6fWLnFB0rfoir6y0uyN/MdYoX0ZR8
	5e0rtJol0gl89XwGFrKoubWpn8zTeLRTkKnI8LdhNczwbKja06IuRESnSxYeBKeg2RxyEDebxb5
	iFS4xLZljwcNGNz7fmwrMIbgSkxr9vwG0ktnBZqE255qlbUl79n7Enc3B8k4u2ZJWu+rEuZ8ILQ
	+HZByOWx6CQNH66s6V5tAVH1ihkZkYtfiIdFHsF8dH1tyiQIQSE/l9gtXzm8hnS31SlCQnSLnsi
	zOYhXrgOyKVSp7r1kVb46e/zHSpA/SBlG4ueCxIEyjJ2RJa/TbOlUyZfAQaiSBHLLzt4JpPbP3n
	cOHk86U7lj0BQWwNvl9X7A520yzdcRCTBRV6kxtIdjpYkEG5GCOtKtbMsH9G5r1qjpnWJNybImA
	fv13Y3yDyLGnpCUkQ==
X-Received: by 2002:a17:903:2410:b0:2f1:b8a0:2238 with SMTP id d9443c01a7336-2f45bd0e838mr3426095ad.36.1796930636905;
        Thu, 10 Dec 2026 11:23:56 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9382a6bsm338291a91.2.2026.12.10.11.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:23:56 -0800 (PST)
Date: Thu, 10 Dec 2026 19:23:51 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Nicholas Giunta <grahalt@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org
Subject: Re: [PATCH 0/4] rust_binder: add support for idle thread timeout
Message-ID: <axr8R-G6JCn_eRkg@google.com>
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>

On Fri, Dec 04, 2026 at 12:32:45AM +0000, Nicholas Giunta wrote:
> This series adds opt-in per-process idle thread timeout support to the
> Rust Binder driver using the existing BINDER_SET_IDLE_TIMEOUT ioctl and
> BR_FINISHED return command, along with kselftest coverage in
> binderfs_test.
> 
> Today, extra binder looper threads spawned via BR_SPAWN_LOOPER remain
> blocked waiting for work indefinitely even after bursts of IPC traffic
> subside, preventing userspace from terminating idle threads and
> reclaiming their resources. With Android's libbinder default of 15 max
> threads, this can leave up to 15 extra threads per process parked in the
> binder driver.
> 
> With this series, a process can opt into idle thread spin-down by
> configuring a millisecond timeout via BINDER_SET_IDLE_TIMEOUT (defaulting
> to disabled, Delta::ZERO). Only registered looper threads spawned via
> BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> BC_ENTER_LOOPER and polling threads remain exempt. To keep at least one
> ready thread warm for incoming work, a thread whose timeout expires while
> it is the sole entry in ready_threads defers its timeout until either a
> peer joins ready_threads (waking it via notify_if_deferred_timeout() so
> it exits with BR_FINISHED, unless timeout was disabled at runtime) or
> incoming work arrives (waking it via push_work_inner() to deliver the
> transaction instead). On timeout returns, BR_SPAWN_LOOPER is suppressed,
> and Process::remove_thread() decrements started_thread_count on
> BINDER_THREAD_EXIT so threads can be respawned when demand returns.
> 
> Series overview:
>   1. rust: sync: condvar: add wait_interruptible_freezable_timeout()
>      Adds a freezable interruptible condvar wait with timeout so Rust
>      Binder threads can time out while still allowing process freeze.
>   2. rust_binder: add support for thread timeout
>      Implements BINDER_SET_IDLE_TIMEOUT, BR_FINISHED spin-down,
>      sole-ready-thread timeout deferral, started_thread_count accounting
>      on BC_REGISTER_LOOPER / BINDER_THREAD_EXIT, and UAPI docs in
>      include/uapi/linux/android/binder.h.
>   3. selftests/binderfs: extract shared namespace and mount helpers
>      Factors out duplicated userns, binderfs mount/unmount, and
>      binder-control device allocation helpers across existing tests.
>   4. selftests/binderfs: add idle timeout tests
>      Adds FIXTURE(binderfs_idle) tests covering default-disabled
>      behavior, ioctl validation and runtime reset, spin-down/respawn
>      cycles, BC_ENTER_LOOPER immunity, and sole-ready-thread retention
>      (with automatic SKIP on kernels without idle timeout support).

BTW, I'm not sure if this has been discussed but do we need an
/dev/binderfs/features/idle_timeout entry for userspace to determine if
the feature is present on the kernel? Or simply failing
BINDER_SET_IDLE_TIMEOUT ioctl would be enough?

--
Carlos Llamas
