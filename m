Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753405;
	b=2wOo/5tnH8EEIy0YPla5uOeK44g3uLzSJX4yODH4IqhpoFF0LhiqpvOYBSJsVNbjTmtG
	 Zw66B24SBHuOoGShd4u+PxEAC2bZh+pf0/SLakZSOqRcqWEMzndLAqTllJN80o9DLubKZ
	 /w5Ekxf/SwvYACUJfqHQFmfhaCfjRkHELy53sAnEnsiDVejTDHobj415plwi1RDLEA/nC
	 URsm88ZEbqrL3m+I27cP2N6Ghjfqa6FxTbP3XmRG2i0mZpvSGyxDmwUllBctkma3Zzkjz
	 avKyRKTAqXwY+oZMdOHdTfTr0OgXpZK0owh0VLVTuI7edebUo8/8xU5FhH49lrv4oGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753405;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=+ui87lpsAofoaImic5QSFNj4PFNPIiBIKc44o/JPAOE=;
	b=QSOoWD/sctFmCd30NSU6pJUGjAZmDrC/+J2SrHciUKg76bT5pr9WUOV28csysJz2bOh5
	 e0XzQ+ckPmnREj+tnxwLDHN3sxoPBOpYF9ZMVWGdlEqb/aISvs5n2pUkwsxtBGO2okSwE
	 2l/NVddjyCezI4XQ8OMYAZPEn01mM70Ngwdk2ruehmeUVt6YHejl5scbir7iQPBed94sp
	 dL2LLDSrTL6SoX6hwFzWu717xbs2JNAnRw50IcTwho/7WK6zK80WB1E/J4uc12zwf0H8J
	 pk4r676PzZBGYeozH5c6pcJfHzP0udFxinzoq2IzRVPS3epA68jPMbhab0nUx1IwJuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YDb3Kk4/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D742C606A31D;
	Tue,  8 Dec 2026 18:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDb3Kk4/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42A91F0092B;
	Tue,  8 Dec 2026 18:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753405;
	bh=+ui87lpsAofoaImic5QSFNj4PFNPIiBIKc44o/JPAOE=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=YDb3Kk4/UjROCWTRrdsSOgBN+kVxlZygXu3dKPkvn9Wd6Qh1mF38zFhV/5fAMOSCb
	 cWhj7E4elGFP/nsl3VlJo+zkh+jQ/Vp127Whnr5JahCn6yY/eSWxtzuslRjTm1lzz6
	 Cekba9V25dS5qur6rVBHibxu/hm6sLBpIfr7hUlH2THYUrvDrkQmWGL1WVTSdNsdCD
	 i7tPB/e5KS3+NKt1ZorAWkoQAt0KUpdkeR79GHuMXZsTMvJlaJcvIG6GAYV0JT3lJc
	 rSFebruvNEynp4ugp1xzObT56KIAN8xWZ7RJVfEDTO8rvbrTzmhHZEb/4Qp4gKx4GZ
	 hlYyw6F4ihaRg==
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 19:10:01 +0100
Message-Id: <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
Cc: "Miguel Ojeda" <ojeda@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, "Alice Ryhl" <aliceryhl@google.com>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Benno Lossin" <lossin@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Boqun Feng"
 <boqun@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Tamir Duberstein" <tamird@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 <k@chaosmail.tech>, <asahi@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
To: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
In-Reply-To: <cover.1796745115.git.nico.antinori.7@gmail.com>

On Tue Dec 8, 2026 at 5:09 PM CET, Nicol=C3=A1s Antinori wrote:
> This patch series implements a safe abstraction for platform device
> registration (with `platform_device_register_full()`), following the
> `Registration` pattern used elsewhere where dropping the guard
> unregisters the device.
>
> This would be used by the Asahi Linux AOP (at the moment downstream)
> driver [1] to register subdevices. The series consists of two patches:

Is there an RFC of this driver? What does it do? Why does it need to regist=
er
platform devices? Can't this use auxiliary or mfd?

>   - This would allow expanding the implementation to use `Devres`

Please use the Rust lifetime model the kernel has switch to. Please have a =
look
at auxiliary::Registration for example.
