Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019136;
	b=Bw4hlVBEhAW/GxYeO9lQ9RYDdlgy1G0jXu2PBAcRIV0yh+DxKWDQyh7oitYaMRpSbdIb
	 ANawM7FqofLiLmEqGQxuaBPv61T0SfASWQA51jnl3gFuJVH+qaJGDGCym09GR3K4o6ugL
	 aKHOEtEPKHEePClU+vZeAJvcIsSnWZzIwS3OkR/rjT5kHkjf8sy7jI7wm1AobFYrW3NMR
	 Jf5xV8lovp0sAe9W/+I6f2dAORegtbeHoDsXYK1pm3uXgfFx5Iv1HKst9ib0uC9DNqoDA
	 FCamEJlv+dY/elsFv8RHpvhslZNZ4cOsw/H65/bOzcUkGi95bqjldX9ZIrP3nPasmVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019136;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=lnuyGPKwmo1JZA+TlVJjziwvRJR3dTeYY4LfMhM6Iac=;
	b=hMNAbBpj5x0jdOIfWlE0YPpfEt/HcvVD4uutrJoN1m41sQ0aJhnrg4dIcrqahKhUdNB0
	 BN6AZh6pBzBX9IMmlbK2jubNzgmJsRlMQwtUWxsTUGl9whIQqC7/p3SFeb/RsII2mKuY4
	 Ew11fPqiY7l6AmVq3ZUHJhDS79A6ZVQDa0j6bk8g1ujnsCbp5OB0Al2AnfplElDWN+yvx
	 Hoah5sMVVzPEGhuihyN4kqsgh1M0Ctxs9LEBA8iy1TkLDcw3CNO7kP48o729I40Mu5/7O
	 GDW58RlAywKMNAhWyjlVBou4qloQokDFgzDwhrXQO3LTjVlXQyDZzx8defXgXp7xmdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJnNl3Wj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A18606A31A;
	Fri, 11 Dec 2026 19:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJnNl3Wj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1421F01562;
	Fri, 11 Dec 2026 19:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019135;
	bh=lnuyGPKwmo1JZA+TlVJjziwvRJR3dTeYY4LfMhM6Iac=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CJnNl3WjXC+epAArW+xuU9w6EDJNUHVXKIHvOjpCwzqmufv4aKXdGoeUokzQ0PK+w
	 4ihqQz4ypG8hBKRtX3oJK9slY1OoMQ8ClMO+84x4A+Qh9n6d1BAz4wNz0eMoPkjY4n
	 NVUDejpb1vJNxg0K+WSMv+rDa1J6knO8+RFCbMOq0oELGStYQ9fwNxrYfsovxkZP96
	 8WaVJilxI3TABMNAsgtPMw5F2GJx4VK0c/V/fBxyG2VcYSZ2ZrHVEdMAT+ycOwX2hp
	 dJQ0QBtfHP/7kiHmNK2jKOcEkyE+ogIWxeRkEjOLLBvc1H3De1EEMc39kYrJC1gLX2
	 X906A5szP+PQw==
From: Daniel Almeida <daniel.almeida@kernel.org>
To: dakr@kernel.org, simona@ffwll.ch, airlied@gmail.com, 
 aliceryhl@google.com, Daniel Almeida <daniel.almeida@collabora.com>
Cc: Sami Tolvanen <samitolvanen@google.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org
In-Reply-To: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com>
References: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com>
Subject: Re: [PATCH RESEND 0/3] drm/tyr: KUnit tests and fixes for the
 firmware parser
Message-Id: <179701911548.740899.14688264073177926888.b4-ty@b4>
Date: Fri, 11 Dec 2026 16:58:35 -0300
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Fri, 27 Nov 2026 15:01:36 -0300, Daniel Almeida wrote:
> drm/tyr: KUnit tests and fixes for the firmware parser
> 
> Tyr's firmware parser has no tests at all. Assuming well-formed files in
> linux-firmware, it means that the error paths in the parser are not
> tested. This is a bad combination for code that directly consumes
> userspace data.
> 
> [...]

Applied to drm-rust-next, thanks!

I added Sami's Co-developed-by and Signed-off-by to patches 2 and 3, as
agreed on the list.

[1/3] drm/tyr: add KUnit tests for the firmware parser
      commit: 17864eacc8706a4566b2daec23304cc97f7fb48c
[2/3] drm/tyr: reject firmware sections that overlap
      commit: 36a64ae1bcc756bda6045722057814bc97eebf9a
[3/3] drm/tyr: reject firmware sections with oversized data
      commit: dafa9218c3bfdef1d86111e4d2c298cb37a1aea3

