Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.81.229.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831991;
	b=H3YpKteGzrzU5wwpVANelHf/378P6I15uPK/CoNFyBWelMW8PpopXSLHSvSs10tpT5t/
	 el9criyVGrMEGtK+CM8WS8nfrR1DMyZXhTI9LuuWrax65QGcvGCo5uA7bf03KM+cJDBfJ
	 t5wdvyphENoNyEDlwusnK2IRFtauYqPreWk80ilba0haM9J2hoCTcJYmtaxHsDDv6QE6w
	 GY+BmTucLfdly8NDBhUoYSt1Lr36GzUV5Xai15MRa/qLa86J1W60ZFXl7J7uTh67/giXD
	 C8pFCe4DYfdCw9//P35YxFMk14eG5L8eoOqwlEWjIj8F21bCAlNLVi0WZNR14zVk8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831991;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To;
	bh=OyRtTWkeXv8NCvDV++tLZGF8BQ3N4h2lDuZ6JG7X8UM=;
	b=LoJhB7y0LHrOrW0XYALBA2ESGXx0+oyAOwCcZtG397zz+jzLZ/a2QcwrQ8dXO4D+IRgN
	 OkD+1AhSTwq3q8g1iFq9LBHaAXuD3Hd6jD75VDZhLtyRV35zG5HZCjr/K+5ogt2Pw75ov
	 bLWHaO48IJRCKIVr7vcKKf3BaP7aFD9/F2rJ2s9B5/IMpsH+4O9oELs9EPiwt6mZEqtQG
	 /DXb1sWoLBSkS54Y7bYGkg3+H8Q3lDgtlXByJzSO4RD6l95qhpAWen2fGKAsBlUK3yOde
	 YVWq1d1qATVvDwg7HBAeYMbEw9Uc7QqLbaiLWa8QnBbuP9EINBRWqJ8p0e53OWXQNuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chaosmail.tech;
	spf=pass smtp.mailfrom=chaosmail.tech;
	dkim=pass header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b=dpNjQRzj;
	arc=none smtp.remote-ip=77.81.229.115
Received: from chaosmail.tech (chaosmail.tech [77.81.229.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E387E606A31D;
	Wed,  9 Dec 2026 15:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E387E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chaosmail.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chaosmail.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b=dpNjQRzj
Received: by chaosmail.tech (Postfix) id E6E501C4CA3;
	Wed, 09 Dec 2026 15:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chaosmail.tech;
	s=mail; t=1796831980;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OyRtTWkeXv8NCvDV++tLZGF8BQ3N4h2lDuZ6JG7X8UM=;
	b=dpNjQRzjLRMxu82wSQmK+UPWDHrXF2TGMtQCdVOCCdmTLonbr9p8hgi+TD8E6XZnlmvqKi
	7q1v2kR+TZfs4Usy/jzYyR6vqYPj5HLHZfz5W91/N6lKbzLZm8pgE1PFz/zoDfFJuGhOBn
	Tew7N5duYqU+c71biJTZWU3ER3Yvh4E=
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
From: Sasha Finkelstein <k@chaosmail.tech>
In-Reply-To: <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>
Date: Wed, 9 Dec 2026 16:59:29 +0100
Cc: =?utf-8?Q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>,
 Miguel Ojeda <ojeda@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Alice Ryhl <aliceryhl@google.com>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Benno Lossin <lossin@kernel.org>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Boqun Feng <boqun@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Tamir Duberstein <tamird@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 asahi@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <4FB8EE79-0D4E-4760-9F8C-FEB6C7C869D7@chaosmail.tech>
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
 <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>

On Dec 8, 2026, at 19:10, Danilo Krummrich <dakr@kernel.org> wrote:
>=20
> On Tue Dec 8, 2026 at 5:09 PM CET, Nicol=C3=A1s Antinori wrote:
>> This patch series implements a safe abstraction for platform device
>> registration (with `platform_device_register_full()`), following the
>> `Registration` pattern used elsewhere where dropping the guard
>> unregisters the device.
>>=20
>> This would be used by the Asahi Linux AOP (at the moment downstream)
>> driver [1] to register subdevices. The series consists of two =
patches:
>=20
> Is there an RFC of this driver? What does it do? Why does it need to =
register
> platform devices? Can't this use auxiliary or mfd?

In addition to what Janne said in a sibling message, the firmware on the
device advertises or withdraws subdevice endpoints once it is running,
making it a kind of one-off bus. The exact set of endpoints also differs
between different machines with this ip block.

As for the RFC, there are currently not enough abstractions, the drivers
call raw bindings all over the place, and so I did not see a reason to
send it. This series is a step on the path to getting it into an
upstreamable shape.

