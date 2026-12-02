Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232279;
	b=TJ5o0sxSao1pBfwXSiudM2PS5QqyxKFWAUO2eMXAKQ43itI49EQzSUxT0EV7fTswF7qn
	 KH3hn5KDg56BHzTBkKbVx0iiI3IQkIjULALbw2NWeaXKWdpPYnNVvIJeXRKdOP13VveeE
	 gq7oQJ+E8UrsLirLBGjxSAEx5qP0GVD2JQDhAvSq8ksPcW80W9t9mHkFvx3Gi0JUc0Fw1
	 SF2uKcFBhqXA5223T/dHQueVvGgGkdSZQ+QPgbdRc3suZEULgeoy0Zx/+5aTVRAESC4ku
	 m+50Q9msUp2oNBFzoXcNGdQYnvPtbUMLlG5mwkh8uXqolVTC1ceh0o0D1PlkVTK7CWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232279;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=raU2f7Qxu9wnN/w9iLmHiHWoQMo+Xxvkfkzx+1pYcao=;
	b=5feBRJvBoeRQkQY+hiLK8js9/khKSu7VxqtQR2Aot/r3Zt1LwCxRtEV3dWG4iKlyERrQ
	 hzP+C+Cx+pbJoL0+vDoUXVqcNffzQOo9kii0QjT1OJcfs3DnS/XQCf8kRfJu6wdl3TM2L
	 imX+Z/mRrNNHP62BAc1NneP93RuThBALI8geIrqPgDr/cbdo9pTAmhc23n5sAmmgmnT0/
	 T2C8SHfNc6yKLONn8U+4Vm6a8i1G7a+HBzItiVbCQ+8RYcggma0wM5dSlBYnKLhrNEpo2
	 rkZ0hQMsRh0Hm8/yLp2Zqdk7KS2AFstaz3hiefl8L9iDc9ktQKoxqs/T1YCACl6kq3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=yWzskG8i;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=1Vt8YY8K;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9580606A332
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 17:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9580606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=yWzskG8i;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=1Vt8YY8K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796232270; x=1796837070;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:content-type:mime-version:references:in-reply-to:
	 message-id:date:subject:cc:to:from:from;
	bh=raU2f7Qxu9wnN/w9iLmHiHWoQMo+Xxvkfkzx+1pYcao=;
	b=yWzskG8iul6ZmwyGYlzJbfgo9ztShhJHenF3ijRvRV+P96/CZ/foGQ3tXjNe4t51s3Qp0iYlIVxX0
	 uBDQPvhsOhVOS4SqCH+u5R7e4fxvE+yCUSF0Sa2PS9B14WzmBw0e0LxHwnrmW99psKsyF+uizsohin
	 B94uc0NQ5eJHhg02XSD9wvd9/ROPZPcRn9AR7cHtWgWbkPWUXuhJdOp5X1QfT0MiS/X2ZgBEBtBzIL
	 p6iqTKCN4NImA5Qkk8CBLZzNlTt5FDd8Chn6Zfb725LxQ/GWV1YS2hHINgRx0YI1qlz4EeKTELMnJI
	 dMcef5Xzq0R7r8nMOdCmx8+j2yvX4sw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796232270; x=1796837070;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:content-type:mime-version:references:in-reply-to:
	 message-id:date:subject:cc:to:from:from;
	bh=raU2f7Qxu9wnN/w9iLmHiHWoQMo+Xxvkfkzx+1pYcao=;
	b=1Vt8YY8KcjE0aYqKFn2jT2RuMH7iX2x9BbUt/RQMxUqL+mJVNQtuSagzmTAZLgDWQBzCwGSUh4vQT
	 bYuNNvmDg==
X-HalOne-ID: 362da506-ee75-11f1-abf0-2383db88516b
Received: from localhost.localdomain (unknown [2a02:1406:24d:bb7c:2e57:60c3:5c08:1e37])
	by mailrelay1.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id 362da506-ee75-11f1-abf0-2383db88516b;
	Wed, 02 Dec 2026 17:24:28 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Yury Norov <yury.norov@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Burak Emir <burak.emir@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH 0/2] rnull: support 64K pages
Date: Wed,  2 Dec 2026 18:24:16 +0100
Message-Id: <20261202172416.528430-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <axAnotdYZ0ZevLEc@yury>
References: <axAnotdYZ0ZevLEc@yury>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > rnull does not build with 64K pages: NullBlockPage keeps the status of
> > a page's sectors in a single u64, and a static assertion limits pages
> > to 64 sectors, while a 64K page has 128. This also affects other
> > architectures with pages larger than 32K.
> > 
> > Patch 1 adds BitmapArray, a kernel::bitmap type that stores up to a
> > compile-time number of words of bits inline, never allocates and
> > dereferences to Bitmap like BitmapVec. Patch 2 uses it for the status,
> > sized for the sectors of a page, so that a backing page still needs no
> > extra allocation. This also resolves the TODO to use the Rust bitmap.
>
> I'm #3 in the To list, but I didn't receive the 2nd patch. How that?..

Beats me. Both patches and the cover were sent with one command. ;)

Med vänliga hälsningar/Best regards,
Vitaly
