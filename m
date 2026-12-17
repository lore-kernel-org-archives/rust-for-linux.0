Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536055;
	b=YCff5rnLg2hovU7hamP/QTZTtdVNk4ds6c1s52zR35LatoTSCHnEHLwaot2+xXGr7RvV
	 wCLwAp0RnmKEkPYA0cX9/ky7/1AR4zfe8vNaBFAuZjSmemqCw0uTAP9tdekn9fvkU8k7C
	 nljn6/DGCPyBu68hLg1+oGY6p6E384vOzb/7Ch4iaRpwEZd+4nxRGSOJZiYxFMcrhwIdE
	 /CWjN3h0b0M0mb/nvAccvkPAtirdCoZ/ofka9FQZzPx9suxvyQLInyDhYK6YUQ6zeceh0
	 iHSJn6HRl86m/fXJssMl5xNOBPvGC4uSPTIu0canf5s0XGhKBkBeJoF+3Urmky8sPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
	b=aympKe9lVOnKxYaxBwZGAn+9IjHDNztgppi3oc+Mh/OmqXQx9JhmJe33egc9kGGSKn51
	 k59eBoGkFySZv2FoLpUhcBtaeOHtt3Jr92YFwhWBfUC1rjtHtGQaaglFkTOnNJCfnEIjE
	 XXEXIO0SBwfmaeOIAV1sTKJhjvSDDXA7Tx9znHX5dXifGrc85TyOnF6ugHZeT0DaHdsVN
	 TNb80gMo/+BOVoGKrMaBDzgxmqP3UZmCxJ1q1SuybAVik6NXllUAQlZciI5rppaazZlbw
	 zv9EQBeB3N5lcLgW/kcCRk6p+sCd94FVSRvH1xrKN0LP4cS3zN8V24fv8NYH4iWZ8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QzOH2cLY;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F274A606A32E
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 19:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F274A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QzOH2cLY
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f048bc09d7so17835ad.0
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 11:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536054; x=1798140854; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
        b=QzOH2cLYQdW8FhcEEnqphOEsdZT48rL5YZrPTCEpopMucpmdTK3zRrznjX+oZaDx8K
         X+0RKPjAXU1zHq68T9A0tHR/BmRv92FC2wDoxcygtqCjn+YyKiSwHKGwZWE2c+CKalp1
         8P3Xv4Iv7k8AgY+Vp9QYVINerWES0PnKxYAnMxbMSoreVFofqHLOCViems/q1ljZo5NS
         WmbaT9Zr4mybL4xgHgAyaGTUrVLh8BXgFbG054IamQKjbnH/Dnwl7nrEWHBdxDkJs9oq
         0hnBZoZEROpP9hGfGMell/l1VGgLTu/+XozynwnI34lBe63Nl7IqB0d0loQKfBHU6gkq
         mEPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536054; x=1798140854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
        b=O1RVtC6XNKNJ/EUk3/cPY9BzmAFjICiljSLGdfRtc7abXrYCl6nwxAe+T91M6qay3Q
         qgyf5OZxCDc/CjMldg7RUIl+jSm3PfLT4qhN3WB+wUKOu8QAZOcJvSq3IUvNtcfA2ZBj
         /F//DmfqswFupqwGFO7n8cO+Ec1oXKoFO8HEXWiWw88eZFGPnL8cML0XpGl++3sgDxSa
         pvmwep2+FRxPM+xDEkImYGgnJ+YHOrHfa9EAl64ePU3s6WUl1GYpNf+u5u2rw4rD/GDD
         dSRbW92NjdCLcKQDlE9XNgia1MIUmhiTAl2JeDS9DqpMxZlDLjF2IwEFftQ0NLMF5nU8
         SezA==
X-Forwarded-Encrypted: i=1; AL+hErE4dy7+8F85Pnww/0/KWXmNsv7XPiy+KKeMSSptUvuTLBmgRM/ywa2VO3dMUawaP21Ru8d6iLgPavmzlvqxzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAajLLhuPa6jSpop1teXjBaNsQJ8MshkDLOG3H14xxEhG/NJ8L
	+QFQRppatFvWJQEvHjFrkKqHGY9rVrNGO9eQamT9W++Vxhq1p5Q06L7JCjUOzLR8yQ==
X-Gm-Gg: AZFdTZfIyJOJbVj/SpIlXnUr0SYD3Yx0lJ7+V7GdLOOIjVoECSecs4/hRVuSp/dV59G
	ZG2l9TI/Cx0cZSR4ymySCKCTzFViX6dhNVBiOKLalYVIqf4NfzL6/NRiG+xl7UwGcU8DjqU3eNo
	0hyT10ADLo04gpQ6WC4XrlnIG9PZ3WsB2Icp7CvfD/pCZa8O26pEHlTpTNUnhDFsyrIa/F3ZuzZ
	LlvyfW0eyuQ+KC8UpJRruTBaCpbPqbl5zB9yLYHwX8GweWhio9FwWVg1g0CUGEZ7SFJsvrRSCkC
	qX92DllXVYax1BiKUErcvbJE9IXZPfShGrFp3EgHD3jtuDrmdOxlLS+PxC+WT9yJRXIr7vR1Hde
	w8PJpEj05u7nLQfsHJweldEr0cFBEtvV7jR3DZjcuHb4DXPo6NU5sJZ4xcazLtTtGOPI21CHs4O
	85ncQEhj2XBqYWTUHbqgZYjqh5e8/QtMoyfzI803G4Ft+V8BsGwprU6OS5Pdb+wg6C3kIhDpQ/x
	OKoBZiRazLc8oWpqYQ3ETd9RL+2pGVw+EtFmdl0C/NK9M3pf7v8ym6z4jFzWm+jX405yTjEYRvr
	rmr96QotmhJ10ZM+SG4zuHC9oehpz+xXLIjijnX4BCsVYwXnXhjdocBgxAI0Xn9DLXpfhDOau0f
	942I7NO4wG33hpm+QJrPAROCQkH/ddmiAUBWVEswNvEJstptI7jQiNNLWMTXqA/MBI21t3X7NO8
	WL1D6mD6vtU8cpJcqLkXWjqUhlsUQCa+b8VT+Q0Da6vFWTOj+r5o1lXEZPoZMKUJ3tiX9X/KrxG
	sgq/4t7EgI7I/fQIK4=
X-Received: by 2002:a17:902:d2c7:b0:2f5:6142:3651 with SMTP id d9443c01a7336-2f568a5ee23mr270125ad.32.1797536053827;
        Thu, 17 Dec 2026 11:34:13 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm18350345a91.8.2026.12.17.11.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:34:12 -0800 (PST)
Date: Thu, 17 Dec 2026 19:34:07 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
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
Subject: Re: [PATCH v2 4/4] rust_binder: report EPROTO for transaction-stack
 protocol errors
Message-ID: <ayQ5L9hO4w5LxnEY@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:16AM +0800, Shengqiang Zeng wrote:
> Rust Binder reports EINVAL when a reply has no matching transaction or
> when a synchronous transaction encounters an inconsistent transaction
> stack. C Binder reports EPROTO for these protocol violations, which is
> visible through BINDER_GET_EXTENDED_ERROR.
> 
> Use EPROTO for the corresponding stack checks in
> pop_transaction_to_reply(), top_of_transaction_stack(),
> transaction_inner() and reply_inner().
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---

LGTM, thanks!

Acked-by: Carlos Llamas <cmllamas@google.com>
