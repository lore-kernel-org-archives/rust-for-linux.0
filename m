Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058305;
	b=5DBZy2DjCim5tFIjb9yD966QkZ0OeuTPGZrcRTM7Yp0nVvmAAVdQISRXa/2FZFLR2RDg
	 5t23ZjPoQVYKA3iMOrA0AAciwfs5Wc707HFYra4a1w9YaXsdJtm9t/lyoZ7/qJtR9Z9Fd
	 UEEmdjPOnYSRDkS5se370TnbJOmiRH9FtGILmNZb+c0cZZlpBuFy0H8QHpTx+m0CrY0xD
	 MKAAOaB4Hkyi2TRq1wwnNTJzbfz/+o6mRGxGZre1GW2odb46ix5f01tKOls8jqcY89ii4
	 tSsq8Djfc/JSboQejbokaQsVx8Hm0AaO9KMXseTeA/xN9IK2fGjKOayyFfmAoZBSYxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oYVM8Yy1e47McKB4PgDffoL03AzxFOTT+5zxNBwjJxw=;
	b=BGGY2fXF+whOzNrtp3K4Tog2T62dZBRStUed8sHBdgfC7OeoZBWgx00j2HZ4DBRnZ5Fi
	 tltPPAiQPvpOeKqe1X3JS7GZGyVxRMgYFLWvNEhv78FunSmB2Mfkb8p8TgE2uURroE0qJ
	 rSMiUn7JWSsA2ZHLn0ioULxxYdffAv1Ix8nf6wFDTBBO5Yp3+I9fcmVW6qW58t0M4p0B8
	 5kWHhOZzpoMdUzVyZP3b2kCi8vJS76sLIX2Thv39YkSQCtO4SoT1dgDktwDEnXIJKY7VU
	 1+Qq+6uvvjaD242rul0qqLziv830gF9dh33Yv6EeUVPqVDgFxjjIMFgepszoUIFIuNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wc1Zqs+n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4681606A338
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 17:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4681606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wc1Zqs+n
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so87957155e9.3
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 09:05:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058303; cv=none;
        d=google.com; s=arc-20260327;
        b=X5z4vAc/YHmjGZ1ittag1ZE1yRAhvDBG/WyuYLChA9XsCJOQSDcFDmSTIo1R5bE1kS
         RFW1Qo8jVojDSVm4eNw7Jw0esf//VqfDgSjcjSqL8J59RUQRPp5p+hmZtt1LOtwoG2U9
         eU1PThBRbcAdMNycLX6FdHdMFwTcjLn3/DXe5vFA0RVkbFJUldv0bdc/RHwbuzkPxE0O
         G/0OlUQjhPk45MEnxYBMGOwH+78hhPLZj28FRPnknUvvcFQhKFSqbF6wSVCHTepQmsac
         BWXQLBYcYyIrUGU1Kxw3MOTIoMGlwADdky4qPXSOImIIA7WDcBogN91nr55sLy7im75k
         yZkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oYVM8Yy1e47McKB4PgDffoL03AzxFOTT+5zxNBwjJxw=;
        fh=wbK/5Lz8PoybERaQN2XywKlvfxUxCimALoIBzMRzNdw=;
        b=I1jVuEXu4zEs913HWmo/+avLxMPY1kWmU9w15NveDkdljemTXRPJj6n4kYNBkyOwqc
         aJ/NeWUG65XoKy5KrJ+q0zM4cIQP24I8WnMEdfL/4sdfEOWmtIkqOktKOCFy1WIBRxSt
         4u+c9BJQ3QU42sf5Q+0de2ltkwKWSmuz3wJo+t0y+lZnfqPo4CiUsJyQrjPWWDe4w6c2
         GDXidqO+5Bvf55HsZCwa9mxJQHl2vUz4pHI5U0dvU1fAYxVMnnbR0G+nsNfXsT99njRG
         TiTtRzSRox9J3gZAha51HS8gHtY4cgb3cuedE6qKFCdlSdLXUAc2K9LolI1n8uh9Y7rU
         uNDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796058303; x=1796663103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oYVM8Yy1e47McKB4PgDffoL03AzxFOTT+5zxNBwjJxw=;
        b=Wc1Zqs+nVOxk6e3uw4UPBBljUUwZlUXAY1of+oBgWnb58tnp/JI8VXaKFvT1x1ZwhC
         iqmn97rFs6wN6q3WGcUWomDKyzhbP5zSTwgBhA3yBTRB5kn7ie6jSGQE9RyBZfi6IGIH
         XAQKUYS+K943ueFE1GZfeUOxiQP2t3ODuit+KM6t0hVnL7hUgv6Z7dFAQJ7fO9fpQvC4
         h2FJ+R9qxWUnFjO8qA4fP7AooQhkn4PCyH7SIl5OcOv+szQjnhIPrf8Lx2hztFC25Xrd
         2pUTczX4JORpfNHZOvV1htvveddA2o4FmlQha1MECMxKQfEimpAvukjvE4G2h9hN9eGi
         +a3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058303; x=1796663103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oYVM8Yy1e47McKB4PgDffoL03AzxFOTT+5zxNBwjJxw=;
        b=EWKaNLUbnNfSbrWxjCDNM4CxE0ZOlJDZZ+WoMQXzZQt11uPc7vG7ukCf2dxDRpeywY
         0L0fGjhrdAF6dZe6oYR9iT3m/IcqnsnprIg/yYv4MXgSWRam+ItONzs0J+HCsItoRqjw
         m31T82HwRjstqjpX0RGCXgYuNz+OzYygraRjjcMwjmT6KQRZNBE4qtX6U9SeX59PbegU
         RcuQVr+dpnwkm02pw6NHSbJqEV/1x+nIqs4koTNVoX1ESePo1sCujGmnRiawvccXUYnN
         kfSGw6W1l2A1yY7cvr+vfqBYnMbp47wHkmiBxUpqQIh994XEQxQ+YLI7fckpBkkzSX0D
         vrOw==
X-Forwarded-Encrypted: i=1; AL+hErFv7LVXXDHP+1hSA8fxKE9O8zxJDBB3VPmrfVNINr6qRdOs8+SyFJcGoKBmr/WPxLTBtXUwCvhlD3/KBTysMw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+QeZH9C5XwiMHjpzgbU4KUS/Bu8MEk5AyLg3dUMlbhR38W00Ms
	m20xWzPse+ohQzs8J5Mcr/KE3GW7Y8iZRKPGm7zJ7vtbs4GfDpwrayoZVmSGHgEbRvksHTLOn/9
	EEPe4RNzb5EHCw9tAgWC44vFnMA5yo+D9t9U3ZP8A
X-Gm-Gg: AZFdTZfFKJBPooABCQCNsGTc1Ecv6SAM9qPHsYxYUO2W/QFzqyuXLfThTfJN0UzXSau
	a37TwWw6ioO5B8Fw3Vtx3dTI6zfNg9izVkRR0ZsIUK/jD/qX42QvE5dUz4H8mlWjgeRWCLqvMKV
	9FUG3cYow7Uj2O54wOKq376uIyjDkZQXSl+nP7IGpwo/GmeKxqGRDkSoQb9qitsCZap/XcJgVBQ
	5uAvwmwIBBMvmke0SUbeNH9doJYHH5KFe3gAM4Gmo6D5rNcfEwUzafEmFVJ+EkctxDSJCgtnnEk
	Vn9+KAK/s0+GGHhOHMnJ7lDpgUSAD+5mwo49EMAh46BAvA5+staEexd3FWk8OlWlUIozbve3eha
	V/498IFCzN3StVYRSQdX6XKfKZrVvPD3Q23YFcRuIy74mlM8CD/dbmf1FpEmuIG02K+7g+nFcWA
	==
X-Received: by 2002:a05:600c:6708:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bb88940848mr611335765e9.33.1796058302382; Mon, 30 Nov 2026
 09:05:02 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-rust-workqueue-v4-0-707c68994940@google.com>
 <20261119-rust-workqueue-v4-5-707c68994940@google.com> <5eec17370f67438e43bb1c82b1d6a16b@kernel.org>
 <20261125181752.2027207-1-aliceryhl@google.com> <f9d8ff6a6c4a4d098e0d461da4e40474@kernel.org>
 <CAH5fLgjvFXX6oZRkH9OFCun4eNGWKkmoeCfVK3_16Yc75dfRkw@mail.gmail.com> <2ac377700fd9cd17c32aae2a9d3dbea7@kernel.org>
In-Reply-To: <2ac377700fd9cd17c32aae2a9d3dbea7@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 18:04:50 +0100
X-Gm-Features: Aa3M54qUEsfFkpWdNjjBVrk-wSFwz2p7NQzGyv5ncBHPGPKLktqQxQ7qxZcXVGQ
Message-ID: <CAH5fLgiHrwhyMRwTewySJM4yHyVer_bw2fjzu2RTG5o3jeuiMA@mail.gmail.com>
Subject: Re: [PATCH v4 5/5] rust: workqueue: add ScopedWork for non-'static
 work items
To: Tejun Heo <tj@kernel.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, Danilo Krummrich <dakr@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 5:12=E2=80=AFPM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Alice.
>
> On Thu, Nov 26, 2026 at 12:43:07PM +0000, Alice Ryhl wrote:
> > Of course, there may be other ways to enforce the non-reentrance
> > conditions hold, which could let me get rid of the lifetime. But the
> > lifetime is there to handle the cleanup before destroy_workqueue() is
> > called case, so a percpu refcount does not come into play.
>
> I didn't explain myself well. I'm not saying that the current scheme
> doesn't work. My concern is how easy the interface is to use, and I wonde=
r
> whether taking workqueue lifetime out of the compiler-managed lifetime
> rules could make it simpler. Something like the following:
>
> - Every Rust work item and delayed work item is bound to one workqueue.
>
> - A Rust workqueue has a percpu refcnt and each work item bound to it
>   holds a reference.
>
> - Destroying the workqueue waits for the refcnt to reach zero. A leaked
>   work item then stalls workqueue destruction, which seems like an okay
>   failure mode.
>
> Work items bound this way never move between workqueues, and neither
> delayed work items nor ScopedWork would need the workqueue to be 'static
> or carry its lifetime. This doesn't solve data or device lifetimes but it
> decouples them from the workqueue's, and device accesses can use workqueu=
e
> destruction as the draining point.
>
> We can add whatever is needed on the workqueue side to make draining work
> well, e.g. an operation which expires a workqueue so that work items
> queued on it afterwards are dropped without running, self-freeing ones
> included.
>
> Workqueue looks the way it does because it's C and leaves all lifetime
> management to its users. Carrying the same model over to Rust and then
> wrapping it for each use case seems like a missed opportunity. I don't
> know Rust well, so I could just be blowing hot air.

I guess we could always just store the address of the workqueue it's
tied to, and require a reference to it on enqueue(), with an equality
check. That way, it's not a problem if the workqueue gets freed before
the work item, but we still enforce no workqueue migration.

Alice
