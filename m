Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985393;
	b=BE9fcS2ATwf7K3YR+w5WNr2UsT5zvGEYrAUOgIA6Qmvc9mYa0CYnhXbCBzKmVIeq95SZ
	 QeoW5hiF9+rRCKDkL3dzm0hZwfA7vZrwsTsHjiZ2iZZuppmV+q+t3GDkS/sEL2F33XQuD
	 EjMJIndTDK/G3llqk4/I17rlIpHi22+FFNhoOuIfFXrgXCarvMugpZkrHIaoLqfIjsEV1
	 5XwLI4zmm0G0aEvnAgGxtXDtCwompg9XCDNcuUNET+fImx3nvnky0cjXADpWTS2c5gBCx
	 luEdEszKml49yuO8CGz5AkYlEYyLHb2pUiaEBbawaA8+8TnkuOlC0UwYuXSjMhP1bPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
	b=oG4c3YbaIx/wqKAgS1gYZV1leKJ1ewb4t8CH6saHUeUyjNd8lCszl49JNEjOhc3XRkDm
	 YUt661lAoX4P4+RAix/0X9b9fBIgGIf6dQAgBdB6IMm68idFGCjCE1imsRDwK8fy0uWFL
	 fyQciW1Z8Do5IOK1jlAZphCfCN5oW/g0JIyq6MkIvLTRUHZd18WZu1lb7gbB/Udu35TTr
	 7Ob3Bv/fCqqMHxx1mkkJvVRg226hmcys475A0XeCogjJCRjNsb+GXo0tq7QCQ11SQqLxf
	 XsFkXAUZD1e8/vJyGFIboHJfAM3cNattxKXszz5y9EaHj4c5We3uuUNccOJHy7MTMtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=an89HEV7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A864E606A31D
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 10:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A864E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=an89HEV7
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so480961f8f.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 02:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985391; cv=none;
        d=google.com; s=arc-20260327;
        b=ADRp2R4ZANFBQnyz0gTOXuTJZsQPhnEhBmOstmLE9mV9umqlMElwp0PYaTyXQN0bgx
         wA8NdE2jzi2D8cmTOiIkC/ownaXH+Q0E9fpj2Vk/MFnePN1hi3lZgB71uiqNYtBFQpq9
         ixb3a1ldlaJTKNyJIWT3HgYqvrhQlWUhJvS46QTIIUvSc1RPrC60E45XLasUEbt4quOT
         4WT3kaWc/O7UWnpKq1i6Vl+oN2it08+wE1JYU3XagseCWR9/GObjsXrXa05hYDAAbbNG
         vqlTRLzhFgXhTiRnshodTqHyQKLHuRRPRDyDDkMJpxyd9ADF74jCO9+fag7jbnqO9udy
         N+Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        fh=2CGeYcTmtVMZp6sLA9u0NkTWOVXofOCz7TmjfOyKnoM=;
        b=OEj+LU4gR8XACvuXyMOjEbiFBQrA6MjIEz7LSw8dicypMfQt75SpZ0q0aXXBFsrCZZ
         ExQM+JEHc6sA0XbEpSUPWytLSyLeGiw53Vn0gLeLBRaQQMXUMizOB1L9CH94aa48RH5Q
         VdjoOUBeulg7XQGg2m3lE0jFw/qWtMWVyk/WnvJREbs6qHqOB+Nnp3XSh8k5nmF9hcwi
         KjnCp9dCv2QbIb538vAL5PMKe/3Jc/OLnaap46ugXhmWmzAPYkYxMozWR8+eLemJnR8D
         W+sMi4jHu0myCGkMYac+85T/ISApToQymyCkDYcW7qNZiRdFTqTe06sF03QVXvTldGhT
         pzjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796985391; x=1797590191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        b=an89HEV7bO1WpUANLLGQ+my1vPVHiO5MvJJrhZfnN/U8w/9lsLJ/85pBRQxtgXpqWJ
         D+rejOiolt85i/nleLGWkl+UetUApR0SiXgR1fNRKclncUtQgzUymWwgraeu3UvV/ZKz
         0NnnuuwjUNSJTSsKUKFbJ24KbVQzhaFuXEdlGmuqvSLyJzF3768WYh6UJ4e2C9zgCRu2
         9HvpetC+2uBBl013UHpmCeY+/YShH55K4R7BWb9ayGQp84mUIhDLaeiOVGxGyw8BKlUh
         7JW+LM9QzQ0QrUkmRmSGCfhLdxR2tm2INGf8rLIc2ebZn+m2A/ceHEK3g6a3zq7zKjDd
         FT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985391; x=1797590191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        b=i4xUW0FMWeo637whWT6YEKV+a9LazeDpf6Vaw+ZomRkXAH1Jc2f5AKBgAjNXthhf0h
         qBPLUzE+yG0Y5NO/my2xMFPfv8Aa1/v0gvOiPTDugsqm6xbQCx5rx4mRCBndNc7cSH4n
         HGujkYFNNU2NGr+pDCHzfZafVw2mTln39kzNWMtBWHxvWYnfj/aODYyLrccxcCxjYMj9
         iqBgr8PwO0L78eUFFb+zh4Z/V8Hm1WkckssYNqL/1UdYhhpLrpPYvW2Z8Lsqe38DH4be
         Vz7zo3ukWunjd9PFDbw9HZtd9RHbCFS5W05KOxMRS74CY8vFLue3lc1bieySG7O8JJtn
         xu0g==
X-Forwarded-Encrypted: i=1; AL+hErFnEmtMXXy2jBXUMhspIAXxH85GISAiK8cPjxHzSJcE56Fmc5G8k/uayDLGH9USdvYgUwuxq6+sDxu+gFG+6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGI2J/TUma2JF7u/vlQorDp4kTTpoo+0PGzKfrHcM0zcY3kMF1P
	dXssAkE3l450HnpEVn9ojwvx0MZxrKWXPgjR962Jhmc+z5ugKcnI1Qn4S63XwkpevVshWcErZBA
	ocWRMFnzanTKDMKMTZEzY58yTJXCTwvlhySbCmzhQ
X-Gm-Gg: AZFdTZeSo3F2mobBtr4N7WMI4GroHzLJ9h3YSOeSOO8Epd9Mh1E3u2+g6cNeJkrfmF5
	QGGb91EwktthXjTlfbf28XUGzaHH6RZsWi8cHjn62CkdFUZbiaXInah9MwmL+Ap3qSQv92LHC0B
	Eb6qNQm6iu8rXGJ8uN2LDI8Vb6otXrz9tdbJDQn/wVKDpBc3ndiMsif5q6iquzP0K2mvhwF87Rw
	xRW+PR0ekRkNQye9lO4/sAKWVk8EAlNBJAMM3VqnnAM0TZ55wfut5cQoqGEmT0gTD3fcNWbcY+K
	jKwJ4Qsc4p5WAc/uV6qNaIKtPoYMQE3BB0Oxo2RfTvzisGjEgsOKLTnZndgOa+cffShUHTwT0jG
	wW+2FwsJjdP4H4YrDbenLBUkuG29F3r1GrlwuLqkKqXUU+Be93iligSK4QFROQV1j+BH4H8DqCr
	7ryU0XjDnkbM3gET6CFHBaaRN6ysyXxQo2cubCh1YToB/GpFZJ8BYMZxFcKz+ynj4u8g==
X-Received: by 2002:a05:6000:2287:b0:4d3:3bd9:9b4c with SMTP id
 ffacd0b85a97d-4e33fcb958emr3647911f8f.30.1796985390318; Fri, 11 Dec 2026
 02:36:30 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <axr8R-G6JCn_eRkg@google.com>
In-Reply-To: <axr8R-G6JCn_eRkg@google.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 11 Dec 2026 11:36:18 +0100
X-Gm-Features: Aa3M54o6H_BGQlvMkXpugs2iAQ-0rS-F935GwFUtZK4EdCUsCcdvgFOeSGW5fJs
Message-ID: <CAH5fLgjkO5s5-zXG-3M5RYg+C8+3ixtsOXno9TFwsZBhx=p4gQ@mail.gmail.com>
Subject: Re: [PATCH 0/4] rust_binder: add support for idle thread timeout
To: Carlos Llamas <cmllamas@google.com>
Cc: Nicholas Giunta <grahalt@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Lyude Paul <lyude@redhat.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-api@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Carlos Llamas <cmllamas@google.com>=
 wrote:
>
> On Fri, Dec 04, 2026 at 12:32:45AM +0000, Nicholas Giunta wrote:
> > This series adds opt-in per-process idle thread timeout support to the
> > Rust Binder driver using the existing BINDER_SET_IDLE_TIMEOUT ioctl and
> > BR_FINISHED return command, along with kselftest coverage in
> > binderfs_test.
> >
> > Today, extra binder looper threads spawned via BR_SPAWN_LOOPER remain
> > blocked waiting for work indefinitely even after bursts of IPC traffic
> > subside, preventing userspace from terminating idle threads and
> > reclaiming their resources. With Android's libbinder default of 15 max
> > threads, this can leave up to 15 extra threads per process parked in th=
e
> > binder driver.
> >
> > With this series, a process can opt into idle thread spin-down by
> > configuring a millisecond timeout via BINDER_SET_IDLE_TIMEOUT (defaulti=
ng
> > to disabled, Delta::ZERO). Only registered looper threads spawned via
> > BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> > BC_ENTER_LOOPER and polling threads remain exempt. To keep at least one
> > ready thread warm for incoming work, a thread whose timeout expires whi=
le
> > it is the sole entry in ready_threads defers its timeout until either a
> > peer joins ready_threads (waking it via notify_if_deferred_timeout() so
> > it exits with BR_FINISHED, unless timeout was disabled at runtime) or
> > incoming work arrives (waking it via push_work_inner() to deliver the
> > transaction instead). On timeout returns, BR_SPAWN_LOOPER is suppressed=
,
> > and Process::remove_thread() decrements started_thread_count on
> > BINDER_THREAD_EXIT so threads can be respawned when demand returns.
> >
> > Series overview:
> >   1. rust: sync: condvar: add wait_interruptible_freezable_timeout()
> >      Adds a freezable interruptible condvar wait with timeout so Rust
> >      Binder threads can time out while still allowing process freeze.
> >   2. rust_binder: add support for thread timeout
> >      Implements BINDER_SET_IDLE_TIMEOUT, BR_FINISHED spin-down,
> >      sole-ready-thread timeout deferral, started_thread_count accountin=
g
> >      on BC_REGISTER_LOOPER / BINDER_THREAD_EXIT, and UAPI docs in
> >      include/uapi/linux/android/binder.h.
> >   3. selftests/binderfs: extract shared namespace and mount helpers
> >      Factors out duplicated userns, binderfs mount/unmount, and
> >      binder-control device allocation helpers across existing tests.
> >   4. selftests/binderfs: add idle timeout tests
> >      Adds FIXTURE(binderfs_idle) tests covering default-disabled
> >      behavior, ioctl validation and runtime reset, spin-down/respawn
> >      cycles, BC_ENTER_LOOPER immunity, and sole-ready-thread retention
> >      (with automatic SKIP on kernels without idle timeout support).
>
> BTW, I'm not sure if this has been discussed but do we need an
> /dev/binderfs/features/idle_timeout entry for userspace to determine if
> the feature is present on the kernel? Or simply failing
> BINDER_SET_IDLE_TIMEOUT ioctl would be enough?

I think we should add the file.

Alice
