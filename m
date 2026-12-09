Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833216;
	b=IU6F+fx/epoCjWXuqTi2S4HmcMUDzpjzwoPqmZrwnFvrLbLxrkpn3KdVeUvXAcE7ynOa
	 RqWQ1N/AlMzKrsJAtzs445teFZ0Sd8ewhaHMDHdPtZlujtiqn7ZjZDMFdIQjBzB/G+og6
	 ft53JG8hpod2Rdq8P1mKdnmTfgiD72iCUzkWek9PRrVM1S4h5PQCIdOuRhVCblOYneSY3
	 wfr7Gkz0PJysDW8dEASoE5rFtxRqMR/0LYB5gJxPxgxOvCPUJTdO40F6QFiRSx6Tb1SeK
	 KXY/1X2Rxfu+UoQqvvfXjx335cyrfH8MRY07fkThTOISLxYnvYG8X5YttQuHpJNggKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833216;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=S53JP/M/CapWSTVW7jXFbo3pj9tTie4dzkGy9egK3c8=;
	b=peWRHOZnos6iho0eB4YWA2JxvjM/ohOogitJNiVm8pJcb/IFk7iKZo1i2pDYVvyQz0pg
	 B1NTRsaRD2ocugE9s01e4JiRDDUf0MF3hK5/XUO4i0t+7+7U8EEi6pSzCSgM3PZaevAUJ
	 zj9H4J4qob2xYfdMivhJX4lf4Sd0Qh9W8mHkxNz7C6ov5d285ZBSI6ADy2uOYRG6nO9oT
	 LXKWZ8OQieDddKPf7EGi6fMWKHhbbwC4Fsyy7ZBIHUpDa3oT9JECF0WHTBp1+H0IyAdeB
	 oYsm5Rt6CxBQbXQAxEGtLqybwEO5RCusRvnyaK0D6itqifPVifUQpCIMOdF581L9WAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hae3vUX2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21F9606A31D;
	Wed,  9 Dec 2026 16:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hae3vUX2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E64701F00936;
	Wed,  9 Dec 2026 16:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833215;
	bh=S53JP/M/CapWSTVW7jXFbo3pj9tTie4dzkGy9egK3c8=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=hae3vUX25O5l7Cfp6z0lt1O+u0VWmOl1142GnHvVNQvHEmmk2X11i5kvIqK+fBQPg
	 gmo4F4HjpXUuX+IS7A5o1ai+1KKNNlPQuQo4PdINenaVRxelPk5TF/sf/xgNDPYKDQ
	 4rGv5EafuUzCYzMrMATQt7d+fXdRJYAK2DwzxHee7M7umQI9gsz5YtShMG+lc9OgbI
	 ztGkjEC2l4lXiJPXzKKMCaY5Gqn8JdnRoqUTqhSrIwNy+IEuYMx/Hsqa0pPCFrPzOf
	 NI64cKntMhucE6NpI9SXay4WpdVjGZNZ7Ifam4Se7uXRtT4ybn4O+b/WlI1EUkOSYr
	 cf/9JPzyYnZOg==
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
Date: Wed, 09 Dec 2026 17:20:09 +0100
Message-Id: <DNGC7OXN7MJZ.1EDSWRDAC5RU3@kernel.org>
To: "Daniel Almeida" <daniel.almeida@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
Cc: "Alvin Sun" <alvin.sun@linux.dev>, "Deborah Brouwer"
 <deborah.brouwer@collabora.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Lyude Paul"
 <lyude@redhat.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>, "Ke Sun" <sunke@kylinos.cn>,
 <rust-for-linux@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <driver-core@lists.linux.dev>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
 <bdcd1d986e007a67.1796804438@smtp.migadu.com>
 <BFF57EDD-D5E3-4426-B58E-EC97A9CC2546@kernel.org>
In-Reply-To: <BFF57EDD-D5E3-4426-B58E-EC97A9CC2546@kernel.org>

On Wed Dec 9, 2026 at 4:34 PM CET, Daniel Almeida wrote:
> What we discussed in the last meeting was to have Groups and VMs owned by=
 the
> registration data, and store indices in the file data. A user could then =
use
> the index to retrieve a borrow to the vm from the registration. This shap=
e fits
> tyr better, since our per-CSG scheduler will later have to borrow groups =
and
> this gets complicated if groups are owned by the file. Same reasoning for=
 VMs.

Indeed, the limitation hit by Alvin can be resolved, even though it might n=
ot be
relevant to Tyr anymore with that change.

> I expect only patches 4 and 7 to change. Note that Danilo is also working=
 on a
> SrcuTable abstraction that could be useful in the future, for a separate =
patch
> series. You can pick up the tyr conversion later, if you want.
