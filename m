Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930462;
	b=akhvNabIGWsCAFrDmn8ETt1DxS83X7wQLG5qvOvu4ZUG9op7v0VyvKcDcJewFMtSfUo2
	 U9wksNy0NXnCfs22kL5OB2uxHqUKReT2dhD81MDVLbxIvNDUgrmvB3Mff2EhZm6K0RSFz
	 7CoKlOuOxCXNbcUgQ1FHC9zCm+T4nJA2K6sewn5RsT9I7QLqxpTxTaoYKb6WrSVRtG/qy
	 9PAiRIylDOi41cp02ZIGUT915MmWlzW/dgx8d/e+4G0wsziz6MtE+zwGdxVSefXkSMFLu
	 5518KT+Q93r5284J6l/BMNCzUkG0cJs8fX4zXACarKdpWVct7Hj8T3jORVzbCRyFg+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
	b=C1WAlrQy1PUUXe4HhKw88oaj6yMtJvNuReP7qw3baq0/PenH1/+BbA+2YdOozEPpjaV0
	 V/yV3vs/DQ6zbxw8jcvx/BpCN99p/vL52wUfAThNTMGvWE0SczlSHx2OhsHaJo9p8S/Qe
	 OmzuVsKR315PFGEqgZjjTU8Yqcu6Lg7d7tbOHGBalKe7O1LWDfNYuOdnsGDDs8fY9ajJ3
	 rCWCrHhlUVgbn4+0K/xlqXlx4FFG2umBIchEbODVOQauEwEjHyJqd1cJ+IqAFBlYkmY0g
	 HsspDZpztXkw6lmQfsAlBgi/v+f/c8UL+0KMd5Mt5xu/cgtV0VcDa1GTPFsg3gaFDvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQkrA3Ep;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3386606A325
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 19:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3386606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQkrA3Ep
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f146d5607aso7875ad.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 11:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796930461; x=1797535261; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
        b=JQkrA3Ep/bctCzeL+o7HxCOF41UMKRqmNym2gc3d0s4o2ZuTFIKVBRNq2JenN07+Qm
         IZieYY+9zICkN6bQNGaG1zm+IgV+mx1P765ZE1QWNpMhC/S3A6BVm3Oop4PvxK3T2l6L
         DF73x0EZuXMXgyu+mUYGF9BXu2DEvTJke96lbTXv+jzN7JL+W00BevwfhBlf6VUHh/zj
         Zn+MdUsMg2DySd9rT0jedVCIbo00awTPgR2Tpef3NivFdoihqUhZUwFl+D81NbIb8ikE
         oMwXw/Y8Wupf8vHIlymAfP3ehY5RM6srNGuR2e+3Te2ZCY8EonFhHD8rMyofXleRFiU5
         7RJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930461; x=1797535261;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
        b=WPxO8SF3BwKYxBtO6P2JSNoSJWSmhENJjfgE00bDH+jzGTICLZevFRDKX1m7a2HrYL
         f7XjsSBinjd4fm08EuhKdjEZ8z6NxXbquL5XfCtv+ajDa07HNosesR5XS5Z4Kgrec3JV
         aPNYWjLHEMUyS5XgsfFBiH6VxEfI4/7Fqzwjx+G/EpgzKP8HRiicSa3RgNRuv+FPOSwt
         9zWLiM4wIOdAF72XZzO/fPb9Lt69oIDBizyBWkiyMIlUHbLBZx45AVGj4ltbjn3Xke6L
         hlO/erTXfxO13QIc3ht9VvXKXZCYny6n+DrYVr5kycL1jg1Nqw2NXJEQMzcf4dMP2u7F
         Ajow==
X-Forwarded-Encrypted: i=1; AL+hErEmGijbWDayV7/AQCR7FM0UKIRaB46MLmCrIpcIEL32PqVhAgI9+X3gOXS4RNZ3p0/1GHnsGz0S8ppzGLzuxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpULS9/1ldMtd8wOY0iq256UryWTYJf86+gkSprinGS9KxfTM0
	V1p5JvNXj+C0SiMP0H85aHbAWOyNdEw4IGbw9XFHKceIppG6NnbxJN2V8qxJOJTBGw==
X-Gm-Gg: AZFdTZfOhtS8NTZnd6hogUErY04ShYfZB4kCTvcbqwrq1YzrP9dt6KJro72WAygAX+5
	To5tiElf6wBuk/I7aHivXLnqJ4GVcfMoY4AdDx+Ez3bE40tG6MRgpVJRhZeosmRHDk1xh3CibQY
	dxz8+E37Xdh6qaTqNIUAfhyMxXzrJ7la/7E6YvkmNQv2rsYhO5W+hIcCJQzxpfgTfEy65Q3kOnO
	Fs66DCSqHc5iKk3ycjWeeVrjH8mpp9+bKSXrdK2pf7pvS55hIhoqTPOMek+OceXwTQKBs0icBQ4
	fzhLJl8SZmg8wHuYeiAgqXZjYTnCyOCD6mx6dUf5FF7xKr8IXTWIyIza/TdHw97G0VwI76Mq1Un
	uizMCMWjBw1LVe7q6enck/9Cwye6VHG78MLGgCJodFQlIjfFABEGqwNnz9u81jMglrgYYeHr9EO
	erX88x/OSqt8gBOLRLnkitttTpWdU/lx/v/T3nAX/mpTjUag4HP9e5aA8nX/ZSB7lXPyTxPp4R3
	H65GMoa3jLixEC7qGU78xCkBYBwA6mr+dAR5LFYWxrBq6Pk8xK1wROPrLe8W7uThmcWVkd1hEHi
	yNKmb362qU4ON9UsMb/6cMvl07xxZT9AnfCxSRe11Z0wBr9kCCEIn8GpJRbTHiyp4VRWBMduMWt
	7QBxZnyMAo2hdSThprtGH7TavE+mKWJM3VykxipeW7s2Z5gLVSIZbzXMtzjin6C0zK+Qe2BH9J0
	FlpKBS7jC3+J33svaNPVEGamXe3KftldE6kCjAIMJUGasPhLMFGNlFcnCqtsklE92AKHZlceKCS
	0pGCLaSFOavLV1yTMAf4znkr0OPcng8dYTikgc=
X-Received: by 2002:a17:903:22cb:b0:2e6:12af:5b04 with SMTP id d9443c01a7336-2f47c4e7f37mr365285ad.0.1796930460487;
        Thu, 10 Dec 2026 11:21:00 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1b8d635sm34959b3a.18.2026.12.10.11.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:20:59 -0800 (PST)
Date: Thu, 10 Dec 2026 19:20:55 +0000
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
Subject: Re: [PATCH 2/4] rust_binder: add support for thread timeout
Message-ID: <axr7l6InUwufr8o6@google.com>
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>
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
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>

On Fri, Dec 04, 2026 at 12:32:47AM +0000, Nicholas Giunta wrote:
> +++ b/include/uapi/linux/android/binder.h
> @@ -259,6 +259,14 @@ struct binder_extended_error {
>  
>  enum {
>  	BINDER_WRITE_READ		= _IOWR('b', 1, struct binder_write_read),
> +	/*
> +	 * Configure the per-process idle timeout in milliseconds for registered
> +	 * looper threads (BC_REGISTER_LOOPER). A value of 0 disables spin-down
> +	 * (default); negative values return -EINVAL. Very large values saturate
> +	 * to the kernel's maximum timeout. Non-zero updates apply to subsequent
> +	 * waits; resetting to 0 also cancels pending spin-down for waiting and
> +	 * deferred threads.
> +	 */

nit: if you want to document this UAPI, could you please make it more
consice and hide the implementation details? e.g. "deferred threads"
concept.

>  	BINDER_SET_IDLE_TIMEOUT		= _IOW('b', 3, __s64),
>  	BINDER_SET_MAX_THREADS		= _IOW('b', 5, __u32),
>  	BINDER_SET_IDLE_PRIORITY	= _IOW('b', 6, __s32),
> @@ -438,8 +446,10 @@ enum binder_driver_return_protocol {
>  
>  	BR_FINISHED = _IO('r', 14),
>  	/*
> -	 * not currently supported
> -	 * stop threadpool thread
> +	 * No parameters.  The driver has determined that a registered looper
> +	 * thread has been idle past the timeout configured via
> +	 * BINDER_SET_IDLE_TIMEOUT and should exit its looper loop via
> +	 * BC_EXIT_LOOPER and BINDER_THREAD_EXIT.
>  	 */

ditto, please keep it consice. Look at the current explanation "stop
threadpool thread".

>  
>  	BR_DEAD_BINDER = _IOR('r', 15, binder_uintptr_t),
> 
> -- 
> 2.56.1.915.g69d5ec7298-goog
> 
