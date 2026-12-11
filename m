Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015505;
	b=o5XzuFRZViWdhd+gRKc2H03PTibEdQtAUn7+9ub7IttiT3CHn6DER5y0ToLyE0RC2iDd
	 snvZYIJrqbRvlbgtpVU7Rc5DtgYHxB1IpWZZfJsubyunH6NR5MVACxhw01J4rdvt9zpoN
	 Iyb9SnOfEBT+2xSJ3grWaoV8X63fHLmIQksv4hScs960xHCvVMWgFs9BsbEauqY0P17Gb
	 qsDeppIexuuqgQ3alERBIAlaiJjocLmdVobi+tKliSQncfer1SKu8/R8n6CKzS/I9Cxv2
	 Byeqkm5K009d2gwH2dOdCavnYKBR+Bswn6wB7PEKG/n/Ytqkl5du1jIJmCsEtLUkOrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015505;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ajySj247bFbuAtNOY3UbqBh2LeKutlMA3jlArMra4XY=;
	b=BA3m5kjpDomI6Xx3lAPI+2ODFsnyDDIk6hyYmyqarfaPiT+U6Mszf3qz7j3fUHzk5GHu
	 VxDCkqj3kv3En9VkeT8w++VbDGespsd/1g393LIokcwGNBf9KG9k4WzUIaKQOdCu8eIiO
	 2tZHmBLrkifX00jlz/6PP+2LEKbYYlMnR3LKaxjrX570LkHPWQr9a8cbFInpnMQ21jFXn
	 2OgC+YfhD0wZLUnYQsaLJB1g58rRx6NbYkxFOYHM/GfZrM7hEuWrjBJyaHI8TbQy/GlTd
	 zx5A+Kd1/R6zOQGCWSfHgUpMG51fXfakKR/8tYlmuMi0BxXegurLRYBFXozmnxVjYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqxY2j+O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC25606A32D;
	Fri, 11 Dec 2026 18:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqxY2j+O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A9C1F01562;
	Fri, 11 Dec 2026 18:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015504;
	bh=ajySj247bFbuAtNOY3UbqBh2LeKutlMA3jlArMra4XY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=WqxY2j+OLe3wyxYQ+dBqQB7bTp/p+xy1cMXGA0/PH4btmylx8zs3NNfeNE8G57Mvm
	 1Njagv+qZhQASRfqPg8Xp/hlDI+OzU29eSW/TMZ9c4he2J62OH9Fu0l2JGlEq/Dc2t
	 /b1ZLxxMm4KfK0oCrDJZrqExNjKEtpY8d5tXnVlcDJoZTmhV2ULZSD9UFYCqily0hV
	 lXt5JYv/XuFOpuMGVFM+vgIBK2sn2yS/ABwNWG6nXDZQanoXa3wEV+BjUjzgbNvapj
	 2+BTgzRicqHQbqefNiL5n2LMjKi+DxewYL/rmyWedoPvkDU7cxX2lLrJ1SMl/jSuLE
	 JREaoHpp+E1iA==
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
Subject: Re: [PATCH v8 3/3] drm/tyr: add Job IRQ handling
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Laura Nao <laura.nao@collabora.com>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, kernel@collabora.com, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
In-Reply-To: <20261211-tyr-irq-v2-v8-3-ceb70490314b@collabora.com>
References: <20261211-tyr-irq-v2-v8-0-ceb70490314b@collabora.com>
 <20261211-tyr-irq-v2-v8-3-ceb70490314b@collabora.com>
Date: Fri, 11 Dec 2026 15:58:04 -0300
Message-Id: <179701548427.529733.12135194642601591221.b4-review@b4>
X-Mailer: b4 0.15.2

On Fri, 11 Dec 2026 15:18:14 +0100, Laura Nao <laura.nao@collabora.com> wrote:
> [...]
> Co-developed-by: Daniel Almeida <daniel.almeida@collabora.com>
> Signed-off-by: Daniel Almeida <daniel.almeida@collabora.com>
> Co-developed-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Laura Nao <laura.nao@collabora.com>

With the change to 2/3,

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

