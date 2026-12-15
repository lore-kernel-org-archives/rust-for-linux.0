Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337825;
	b=nc6VeWuVqGpOscKJXrM6btfirEnjOkTjO2oY/PLHX8kqMmi1hsBMt2qMardEZ34MrL76
	 OvQuzT96xIOODzULP21yl5cYkKq9N/AjopkxY2MI4SInAKs0mOvi9ygV2LAAzaMGRGN+N
	 KcRbMbBX6ICsFoHRY89FMIGEf9JpLpm50Osrs/6MmtoI824yQqCwgdPHEvjcFTw2JVbXV
	 7H4vh+gcG+v0xv25/Qmy7IxVvrsYnATSycFwfbO8XBLEGKa9xF2Lxab1KBMEB6fizJqEX
	 lE4ZsDPHwsIbxjZ49lIARrXqAKzvYmBEw/O7GxOPT376b5LkndA8OlVPQmjtyUlN5gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337825;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=2GiAlSqQFAGiNzFDHsOg9SPw9xmxefFMCC7O6UtywAM=;
	b=NUBv/J6nTgvZmCb6crLu6VxzMUhMzTTwq/V04umZXVeFZ7tiXUVaf1muiHaEbNOH29FR
	 LUCLifCf4+WbkxTMWyMRRGMv7lakF35gwHxt3wIaly8ZcfUVbVKwdOVZ8TjN/XFPhnvWl
	 DKslQAUMYoFPNZ5i2skkO2+g3MYAqVkfpBWo+WmBxdoD+3ixLJ326WhRujHwOm+baA7Mn
	 jB8sKHAcww3hCBUGp40mBSjrDCRORTpuNfmQcbv+i2al4v3YuAAWtJEmCINLzwkX3vANy
	 nvRP7Y/ZqTNWl+hqD6fUJHhlWfqisHvtmsvJPPnwiWklujJakohvQnsGU4OeFcHx0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b="K/CLZJJd";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fHq7uCy1;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53263606A339
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 12:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53263606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=K/CLZJJd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fHq7uCy1
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6D69C140027C
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 07:30:23 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 07:30:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797337823;
	 x=1797424223; bh=2GiAlSqQFAGiNzFDHsOg9SPw9xmxefFMCC7O6UtywAM=; b=
	K/CLZJJdP+eNfDagM3rDCjXL6fg3vHjLdr/1h4QQi3saIndwlcvdkfO17FFsPs7M
	ECAweeqtUsFAb6MG04jtl1BywJWefLWgMu0fVtGAT0JHXgnZgiTLC/IvebK2oDrs
	RvybhaKKk6qlnWkWBVOQvQCwaYxFRkyLFMD3T2osUAwvd1NZDvYhCdC7HQTT/9W1
	y2gqFuxvVpccbuRrFsK5Xho+M/NhcgpCPZ3XzcS8q47UKCSdSOs7B9qy9IM0gKyW
	yh1hoX3Yd1I+vKBEjKuz4gQFGaWIeajasGHdWc/gtBzjSbOY1BeQtMuUHRTKo5yp
	NVvVcOZcumW4bwxAj3FwCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797337823; x=
	1797424223; bh=2GiAlSqQFAGiNzFDHsOg9SPw9xmxefFMCC7O6UtywAM=; b=f
	Hq7uCy1A8q5Wqwwky9sbwG2ueQMQI9NSANR9z5z/eSy4sKiDdsczpbl6DdAN/XDv
	ne1/9fj26W9KpaIJGuJuCpDaAOS+vAwYai8aAh81uqryyA3sd1tzJk7Lmvxs0Op6
	6eU8lZhIgnyDCFKzEWSAmqSAO/06g5R2p/iiyr+rCx1WofyRIRwMV67sqjsXfm5p
	bzkxWzqAmOSbSR95uNjyQFFpD/BBP3cw8UoCF6NCpfLhpaSulz4MFZsfqibwpR1G
	WzZFynnFeBpWcftXzP8nS/6NhJRZ+n8Mxq+xiByEfrG8bP7x7Md+/LxrzdbuTkKz
	kB+yInwndGLud99Ps85JQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797337823; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:qYgp4Ati1D9UYuihQ8a5veKKhrLCQZBBu6WPU3QGe07a29u
	f/xsZBmwwDsMSsTsbwybOIxDyL6lNTcuWfk6n+KD+rrGdGOo5eOBdIbMFD1f9PD7
	6AzRJa3kVde6AR1ZBjhzFqc8ZZdSFlqpxcb5++8gt4QT/xVw2TT9E3gswvJ5gNnp
	lxke8BGAFWpRNSkwTMUXN0+BTjqPxjUPEnK2SlMRaeFIRYQE8tRLfC/TCei1AKRD
	vrDAWSXKSlJhhUfL/7b06Zs/PvkodsbJfwoGItTITErLBgopX9UJeNnziD/z1ZR2
	kqFz3D21F4ziQI7HwbETVojCpWO2EvClmOA1wxA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6u0jpB2c6+OR5pWmvcL9xcJvy/SKcxeX5xf9JeshhRs=:QTQXhhphOUgZ7AfFG7WjqZuXuhAlgCVath6SeCGFdNc=;
X-ME-Sender: <xms:3jIha0cWU4YbsV_wQuWpgqrdpQRIw9sFU7htL5czE8xOLflMNDS_ww>
    <xme:3jIhazadEAnaQQyUysvGJAWM81qabV0gu6ojGsPstDsBK0-0UuYlgzWgtyshLFEG-
    5VKUGnF9W-h9Jsk5CMTpBmeQxRzV630wOvL1wPPjeenR3TSWfMrtk90>
X-ME-Received: <xmr:3jIha6Ds0IIRw2Usya-5B9DWKMj0kEMtGBG2yM4xbEUvJcFzWF2x52xKk1_9mF210S0pxMucELSbIYZdd3JfPrGA>
X-ME-Proxy-Cause: dmFkZTEuXaohnXZ3EQ0/utzWV4aRsfVoeUx4bR1ODk/rtkrE5bzLKcvpW5dHfzXS5oMCSW
    GR4t/yMm+1ZMhEjVmiC4MBoz+jh2QvuV+qZJ6P+1gMTVxAtTNi4gXeYR/Fdvg69tPRAB4a
    35eyl8RPi3G1Iu84xHFkxok2kePk6KMo6DQ3BvDTJypQdswqK6ko7I3yqNo5kMcJpccSRA
    dA8NInEeFpKZNggo5sFg0vuEQ7Ds84QwhrlvgdQkCLohSph2FiBvF9L4MiFF3Lb4y917Rc
    2c5ZO1v/d4PSeu0Q6iToMQ1BVzZ2AEJ5g/X3nhvxQIcbJlsOdWHeE55PbOl9Dw8LfFSrjT
    L/pxkqRLYd9iUSvStvwtO1kuBQWUkyGYFHaXxte1wqmdPeG0oRhP+qQm8elnXk2z4MR6Qn
    IJgdlosNkDHMJOC9XkE+Ms099mha2mCox4sA0oHv6lJnw8TqKq3/92/6usfFFCC6B03rx/
    0ojbVGB/B40n5dzt5TKnf1loiA3vyix0rr5IZFMDdoGww+Fw9bDkI0USlhXfhmDPWNl33j
    BH7A6a6TtjBIPNAlSlLpI3ljJgL7qLzeFzdqEBCQpI9G3mI+Q3NQ02cwi7eBMc6/FtYJHM
    yOPfkXy1njAzgXaYxdCCo+iZm8hZg/2T7pJS7snsP0lci0V0T57vNtsJFPcg
X-ME-Proxy: <xmx:3jIha2KH1WBVYnlaboRCbKYDT3auWJ607XHgYTa5iooWKVg0DBNmXA>
    <xmx:3jIhaxqWpkN3m-fPoICSHeCReGKpiXn2psbl6eNAE1i4SJMQVPqLtA>
    <xmx:3jIha_Pr0iqNMqiZngdghRMNkA4B6BROYTGZ6mD5XvjAhCTI3qslgg>
    <xmx:3jIha-NkycePnyFQ10fi2R5bpKiGQMq2mw1fzbtCJwJg0HyzBwWwIw>
    <xmx:3zIha0wGDCdz-1d3NxALKfO8t_uDhVPbEmneVHFCMzEaqV_UArXbI5Sy>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:30:16 -0500 (EST)
Date: Tue, 15 Dec 2026 21:30:13 +0900 (JST)
Message-Id: <20261215.213013.1302992759950245706.tomo@flapping.org>
To: kerem300yt@gmail.com
Cc: a.hindborg@kernel.org, ojeda@kernel.org, boqun@kernel.org,
 fujita.tomonori@gmail.com, frederic@kernel.org, lyude@redhat.com,
 tglx@kernel.org, anna-maria@linutronix.de, jstultz@google.com,
 sboyd@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
 lossin@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 acourbot@nvidia.com, work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rust: time: mark ClockId C wrappers as inline
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261214141939.1716-1-kerem300yt@gmail.com>
References: <20261214141939.1716-1-kerem300yt@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 17:19:39 +0300
Kerem KIRMACI <kerem300yt@gmail.com> wrote:

> When building the kernel with CONFIG_RUST=y using the kernel.org
> llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
> ClockId symbols are emitted in rust/kernel.o:
> 
>   T <kernel::time::Monotonic as kernel::time::ClockId>::ktime_get_seconds
>   T <kernel::time::Monotonic as kernel::time::ClockId>::ktime_get
>   T <kernel::time::BootTime as kernel::time::ClockId>::ktime_get_seconds
>   T <kernel::time::BootTime as kernel::time::ClockId>::ktime_get
>   T <kernel::time::Tai as kernel::time::ClockId>::ktime_get_seconds
>   T <kernel::time::Tai as kernel::time::ClockId>::ktime_get
>   T <kernel::time::RealTime as kernel::time::ClockId>::ktime_get_seconds
>   T <kernel::time::RealTime as kernel::time::ClockId>::ktime_get
> 
> Each of these methods is a single-line wrapper around a C ktime_get*()
> function (compiling to an endbr64 + jmp trampoline), while callers such
> as Instant::now() and InstantUnit::now() are already marked #[inline].
> 
> Mark the ClockId implementations for Monotonic, RealTime, BootTime, and
> Tai as #[inline] so callers invoke the underlying C timekeeping
> functions directly.
> 
> After applying this patch, none of these symbols are emitted when
> running `nm --defined-only --demangle=rust rust/kernel.o | grep ClockId`.
> 
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

Reviewed-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
