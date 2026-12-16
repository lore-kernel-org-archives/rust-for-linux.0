Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443888;
	b=g2CMQS1A0zxfip/oL6vggBo8fcCgrDbfQuXccR6NtlNXAzoYTmwaj3fgS0I6LgPG140c
	 Opwy/thE4D2W6Salgj8rQEC5UGneA+hh9NDUa2HIUw0aDGL7d3C4Q4hC8F0CdzeGILJ5t
	 29L/vxcrZXutTaFOjOhvaJ38AO0BRoLg785KXllP2uD9cLdaHS+1GDCg1TiWV+mXMyNui
	 Ru51qJs5uKZhD3xWPo7xVn2EtnN0IencEggCnaICAyXCG+5thLianLBpynMK+X6+I6Vcy
	 dL9HnhS/vrGTrNskE/qYj5Dh0HLxYsiK1xZU/YBMFj6E5vsl6WhAvP88dcQSWEABUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
	b=aI1wDe1MfadMRquQ4oyLjSkHRmh7/g0eBbnVcUgedo54XnHvSbqW4IY4eX/Cq9RavZjH
	 Eg/p4oJtM+OFX1HE5o43UZzUFWRKUoL1NpQsvu1pGwdytta0q72cDqYw3DpXXz/nDk8AI
	 v86HgXHKEstc0iKZE6w7Iezb3JnhcQ5czJ3MAfYB47TgKlFlyU1s72sMv6NH33SHVe3B0
	 ssTj11DYhgdN9EdrSVAuJdx2WMKWoVPLu2pRPyXTNp1KafQ19cnSp8+QaMXyzbXDHAynJ
	 EvoVsHOnedwm8qYaFK3AerVQ0j/RFhb8db75rEjeCiEdH0dqtfE1heE1ZguoJzsXmeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXAcC+9S;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEDC606A33C
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 17:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AEDC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXAcC+9S
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f429e7f22eso325ad.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 09:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443888; x=1798048688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
        b=bXAcC+9Sc0BfzWk/Z80Bp+kc2Ufa1LT5czn8LPs92wmjneEoMQO6kRWxZJQd2BUC1x
         aTEa8kAQnuP9q2ch57pVQCSHZ/WcRXTRNT3aAK+p6rtxdBqKCtuToJTEkonY1YeXazzC
         C56xZ6PqoIdqO5Np0Xu8XnS09uMujBac11L4ENvG6jkD6g5AOOu0fPpBJxR4ZyAvG30C
         wRYE1MxjSqfjsRsylSN60PeOcgWxrW1rMBlwVkkFCziq2wQ2rCSTqYM0mUd1wWLa4jEB
         lO2wKRnq3Ags4UgI4n88pS+UQ386KpvoJ3seRDrz0fVRYGYfDu2EshiNja8vWJvW20E5
         mQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443888; x=1798048688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
        b=zRUSJvdmyRUVAj2j7hZnBDoulo78mPM3n6NdNoYzMqqYC5hV1jGvGExxn2IxQ/yZIP
         t9sTZjbhq516wVGigDUaY5doNlFNAJ6dnC4AaUlM9RkJuJo9jmivppFSLGBPiXwMDbJ2
         0uSN8lV8AIdBrAWpPwAuTo20tNT0bLO+rafHod3jIxtaaxtqb7sUt4vpVBGmhQgSOxN3
         cDQ+H9iHgOABcPn1j93x5zqTGc3FbRxBwzZlg0Y0ltWV2WaVzkuSeAJ5aF4ccu8xFjfl
         OoRtVb+UjYmH/kQaPLSG3iAQqKQPeu8WWAQnMwGXgIkx6j8vgD9DJgqzSJ69ywB3Lr3Q
         xNDg==
X-Forwarded-Encrypted: i=1; AL+hErFpZ2bp38QJAC6OUU9JxZ/os7JdvnZkVLNOHXFEpS76CVdBsM7SYrk4nx+/OwApbenEfbv09xQxl8QaukBrJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0YnN3eG1LgX/7IE9uM5isz0o/mNzHCqSclx9nME7UMo8iTYHl
	EFAdINnkcSlKS7NkNXRXKu6f2xL1CIPGaIWOtzmcc9e/FYqpfMLFBJqJ/fDDPectEQ==
X-Gm-Gg: AZFdTZcFJqV/qYYhYqc6bTxVQXIn1Ue8xzYKcJ2UVXYenp75ALpjFlxqiv4q63kiyW+
	EFafrHP0Vk+Rzz4i95n9CvU/xk7XhfexlPJc1Dxd3/qEKOtTrHon9gpftuZRcF744bLxDkFxHVt
	61gFvCqzC1/4d4Dy7W1yfXoTUUqRx8Zff6ZsC+3B+S7ggOPVG74FwbTIa4eUeDL89tvT4zsIBwN
	14X3ggkdF751aqrpPhfKVpbxEl4uFmk+8bGs5KmrQs303qUYYayqUMLM9oWYsNh1d3iLEczai9i
	M6JXIqM+mFr520rKrzx9az0CFcr3b4YYJvVKnc/K8AmwrcqVW9AKsjR0gwOjbV9AcNBos93UOWx
	QZJ69vBdyJz4z1kD+qaOD4Qm6HM80HL7s953nowXkEPkoUs9O6bZbfT4opqWpLdE+RXrJC+aJCI
	kIWcG781OWDpdqWKYNUQaSapwjmuXai1fVL1wy2oO0dy9Y/WYIgD3fAMgdFSztlFJ6dg0WLldx0
	vjlMTUzxFMx/IgqfhDFZpKyZzoFWBogTqqjMpbs+4L71Fh1gaFWLedujzBPvlSit8K9oySEtMGv
	b4xHDB0sPMKbX6M8wuJkl6xdb1TfdUPfFaLfgeRPQ079apQSUVlO6lTkyH0eUchNyM87h5XU32/
	CKZfig3eyXDKhhF5HtKyjABIbSlRnACPZnLPfFnZFfAfzDm4lK755xQ5wigH+8nluFnsEWIrpyn
	G9XufoG9cv6VhiRjNRRILtJByaJqPMH3cK3mVBXGcqVIGhp1rQ7IudQKm+mLf6lnpQbe51WaSp+
	2tcUmIreL49hmU7hRc=
X-Received: by 2002:a17:902:e848:b0:2e9:7ba2:a8bb with SMTP id d9443c01a7336-2f53da1e0c7mr324265ad.3.1797443887232;
        Wed, 16 Dec 2026 09:58:07 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm2068448a12.6.2026.12.16.09.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:58:06 -0800 (PST)
Date: Wed, 16 Dec 2026 17:58:02 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] rust_binder: use KVVec for transaction-bounded
 vectors
Message-ID: <ayLRKkfRWFEnHegG@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-1-ff0fc90293bc@google.com>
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
In-Reply-To: <20261215-binder-kvvec-v1-1-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:24PM +0000, Alice Ryhl wrote:
> These vectors contain values related to things embedded in a single
> transaction. Since each transaction is bounded above by the 4 MiB binder
> buffer limit, these arrays cannot grow unreasonably large.
> 
> But it turns out that they can still grow larger than KMALLOC_MAX_SIZE,
> which can lead to a WARN_ON() in certain cases.
> 
> Thus, use kvmalloc() instead.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
