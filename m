Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548451;
	b=xrfUHan2a6SZWro4ViwfjCCTEg2Ok/L61ujdlvwiq3kW/9XCk+vKvavUAYokseopjW19
	 PjLjGUD7/xgPGjI6x9ZLYsLN4SPHN3kkv9C3zaOVEXCfafrO/JbUZ8PwZn2uPgJb2Ol4d
	 ZsfuhXR8iihQOqrqEY9Kh+oKbcawPs0t5eHSEVN5ZZJbmhsO6Pjtkqv+5QenNL+r8uHd8
	 OJIB5+xg5tOTjkYXV2yvoAVMTcWLbiYyZZYq5K/k61q87kpVU8cCDUUN0lg0tgt7BAd7J
	 wVfZ0JnzI4SFKdPbW7Jkolzcm4twh5IYGKnIur7VdLKJwfg8CATAmtsV9nYi4BOkIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
	b=471LdOds6mhKQUiDUtQ6m2+p4ePPSpMzf+ePJmRJwPt9apjFeInzNYRIGvmKym/3382T
	 N0k1ZJoxFFl0qF7Onk0d2FDrtrCNhRjvgXOA9Zg5Ma+xd1hks2SnAfQmikeho1SY9TI9D
	 JVOJ+GJQvbkxF0brlUjaf4YSw/bxYKj9jCiVYOv4+HL+BWHNX0i+zjNa6cV20dfscgt/C
	 T0xvX1kGx4RghO/aX1IaQ1/FWQ/R5i+5bjbonHnsrQV+GOxRFG9nXMINnj/sZKhYQDVIe
	 6lf0QfOAnqC87dOS5k3OXzPiohr2rjaWUlxIb9+I0sy5X5MluJqxX6uFfzSyuSOLzxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TRNeUr4b;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E2F606A323
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 23:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E2F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TRNeUr4b
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f146d5607aso32715ad.0
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 15:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548450; x=1798153250; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
        b=TRNeUr4b4WsY0howk2xtwwNGuI5GtvehQ8b22875l/YDMdPjfQ70WjVLXeNYn7y/JW
         3PRbqnMd+2o4P/DHhvnHVo0++lH3tiiyPhYQiN+/+7T+0sRQYvrWiph9eD/k7Z567s/f
         BK9qRzG4WHmzvBWnGLdn1CUjB7KOGNmhihr0Jplam5P/QK/wuTZ8rMEdbiqtKrHcesqt
         dNArnE3MEf2RlbYpjm3kbMqpau0M7AwwvKzG2eJfmXpbf+KNiu4O9YIONmpwzXzWwMXg
         gjlhnW57CeplixL4ruXMJM4KqoiJnNgtZ03Fum8AEV/n4Er9bZSuBqxnvKkdAu8qNpvf
         dh+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548450; x=1798153250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
        b=JKgBdyu+TaEF9BNq6Fpk/WpyTTxWnZQiNm9svjcV+sv9CpRsN54tLod4D0AWCRGDSw
         3Rz4veNflg03pI7eogJDJewCxPdVbEuvKydXrBws/jrigE0sUPRm2ZiLfqvg/BORli+W
         +ImkBQNzkxQnAXuStxMQKKud977qYJ5ukathV4kZXN9bF+UGB3NTOslu3OdchhdQBsd1
         gdr9Eyy6OfZTLNTnEmwPN9cE1CdGxdXojIdevUxloEhO+trtkooBcgro2nXa3rf8uK11
         LLwZdOa9KOEyyaaGQH432Oa2jw7RBgDBlkyYw9WSj0ZsZ6FV7DSbiqK3CgQ2PwnJCFtC
         Sc1A==
X-Forwarded-Encrypted: i=1; AL+hErEVAbKGmC1adxJb6rvBMdC6z/sY1lphxXB25dhWtAm5xpFtKwQ1rqnZsV0XEMeQHuWN255SYsX2hHr4PM7iUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFiw64R+A63CWZWrBO8/f3UwRQbc+ln+PC08AlOW5aurTQHazzL
	IBiiFsNUiiIj7uvu9+xIbJwdYm/vTIySUlYTohD1J2IRxNbGoHsZG+fWc9y+Ufx/VQ==
X-Gm-Gg: AZFdTZeJaKp0RrFXsrm2vdaJBvo0Qbs5MOAYa2w4nwejqYYsxIOkD08vK2iyiJXkNyA
	qO2a9M29QM+ivNFu8Vm+Flci9f7YZkHYUT89PG0JRYR0wrjDD+D1qFwmJ9cD3ClodGGOMOpBLg1
	qWFpHeeyREC5sxbXMMJfS9yO4qeuyWKz7+bYtl6Hy2F/KbjSNL/aLXSF8dkf4dRdjxAWG2zoxzb
	kNjYDMJve0Jfw0rD/K780LHzzMQ0h/gcyN+Eq56/qqvtAViLi2AZh5ND/KSWFqz5TlXpkyCBEk4
	i2GEbFX6OZi8braOUzaEdvuvDMMWRed0V+P3XDweE97tNSNnNYEldXqDqAn3bPCsorvExf6cLym
	d5qfXiTfGWpWFqN2KKEpasJlCkz4sPZ3SHEtid1YASEU1hQBoW5oMs5DYIW57m/iEG0z8m6j7ol
	XLzRQ9zL4TwZ0ji0f7I9SMCjbhRqThMJ9F7cTzBTRrpdZwoYCxFyUxoSKLvCWguTQ2+ihprdPVQ
	fPFJhel07XViaDdOmd7KIr4y6TEj0/0+W5YWv8wysnQpEeWyPRO4asHILcV+bgfS7pcgcl1CfVt
	0JStqSXKhnSoIOq/gN6KZEO29s/KbkVb0iKlYsBg1LYVdKDwad9PRo03eePgkNg3uy6ktHk2VhK
	ZUkQJSrXyGnW6q6/lfrJuiRuLUU5/7icN6KJOdNk+2U5J1YFVAm4OuMMAPVrVRTftQ9VaQ+/Q7B
	NZwtQRivxXp0dd0DQQv/osHEtgZlsgeKVmVyckq4Y5p2y/gKML4YUlp2dW2F5Xxytu2KCMgt3cU
	AX2fjSc2HtymSfBY7Y8
X-Received: by 2002:a17:903:184d:b0:2f5:4c3d:de6d with SMTP id d9443c01a7336-2f56cffacf9mr72915ad.18.1797548449302;
        Thu, 17 Dec 2026 15:00:49 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66ee7sm7645557a12.5.2026.12.17.15.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:00:48 -0800 (PST)
Date: Thu, 17 Dec 2026 23:00:43 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>, gregkh@linuxfoundation.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
Message-ID: <ayRpm13gXXt7GPmk@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:12AM +0800, Shengqiang Zeng wrote:
> These four commits align userspace-visible identifiers and error codes
> with the existing Binder interfaces and corresponding C implementation.
> 
> Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
> Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
> validation errors from set_as_manager().

Greg, could you drop Patch 2 and apply the rest? Or is a clean v3 respin
without the patch prefered?

> Patch 3 reports an invalid transaction-size sum as EINVAL before any
> allocation is attempted.
> Patch 4 reports transaction-stack protocol violations as EPROTO,
> which is visible through BINDER_GET_EXTENDED_ERROR.
> 
> This series applies directly to v7.4-rc5.
> 
> The exported patch emails pass git am --whitespace=error on a clean
> base. The same code changes were previously build-tested on x86_64
> with LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory.
> 
> Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/
> 
> Changes in v2:
> - Remove empty lines between commit tags (Greg).
> 
> v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/
> 
> ---
> Shengqiang Zeng (4):
>       rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
>       rust_binder: return EINVAL for failed ioctl argument copies
>       rust_binder: return EINVAL for overflowing transaction sizes
>       rust_binder: report EPROTO for transaction-stack protocol errors
> 
>  drivers/android/binder/process.rs             | 10 +++++++---
>  drivers/android/binder/rust_binder_internal.h |  2 --
>  drivers/android/binder/rust_binderfs.c        |  2 +-
>  drivers/android/binder/thread.rs              | 12 ++++++------
>  4 files changed, 14 insertions(+), 12 deletions(-)
> ---

Thanks,
Carlos Llamas
