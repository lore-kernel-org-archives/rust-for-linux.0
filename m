Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426930;
	b=wTcCZYhBMC+wX0tbCkkq6AqV/FuokoNB5PYi2N/rAR70+FfcBh44FOKP26nwahnxu+UA
	 d6nKOzk//OMhem9QwaPNq0x+yDFH6Sl2pAuxou2ubQPrKwuUdv0iWIuHAxzXTDiZUiimP
	 Be32EmF9izka7Dg33+rI9B9NtHYdymC0ijzIemfTaoDn0nilQCvo66LisMrXmabZRbZJ5
	 BLwX3j2unpv/Ael7K/FJoyWDO3kAHMDclHZEQlhaUQYx8yMth5U1bBXzceRuo3X5jn5m+
	 VfFJ/PqhcjKFloP5aoJqsXlMJT2mA5tUa9MNdZkP/Ta9b7/RqT43P2/ra8VB5Z2TVng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426930;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WjAkUPVVHcj/dVHLw0ebDUj1M+sq3R1CNGTdGzA0dCU=;
	b=5V9AJkVmPaSaERutQLy5TXv6MwtSiiwWL4VvovT1E9LGaD5fy8A3OSPaSCnVE0xvhPMB
	 sP4kFErVvpruEfGvZN2jSH9Cx4olXJqtOppRJbRh/KVFVtLrkyLKzEDdaEA3ELOB7Rz3o
	 5iTd9BvfNtZbazQx6Ns57uZ5DYgdWoVG8k/4rXfYcGiz2As/heOgkq6RbkYzUyL4hc1yB
	 bNpafRP2B+5vJpRRXrwPJudl23iBh72x+HWznJvZuLjBqCkkpNrCBDOuOSpYGHypBelVu
	 gb7IhRtSPNeVI76oAAT9BEuI7vxBOEivsTH+9x89xGgQLUyUTz/BUZdKq3DJyNdJ58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrFzlOhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD1D606A329;
	Wed, 16 Dec 2026 13:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrFzlOhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC75A1F0156D;
	Wed, 16 Dec 2026 13:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426929;
	bh=WjAkUPVVHcj/dVHLw0ebDUj1M+sq3R1CNGTdGzA0dCU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CrFzlOhIoVYvfkWPFfG9ZLgXKrxjAzO5Bs95iBk8U/7CO7pWR9Wfa/FR3wvF6xA2B
	 1vZZJtEzpjqFflQck1vOUO7roDhu1tMVxMMmGabuV7JXGNZBHwVu9cwHSJ21oFmNGk
	 +rmrGov7zZFgZNGjj3EmooxFa2EZOsSNnBo+XTBS7rnzpsK6gIHC6PnobG6JGqw1q1
	 spRg1Q+Bxnyc00/ItBn1hxM20JB5JNAsp8LYRikZB6yctriE7ujJMnl/P2Nd4x9j6F
	 7ZCLgNX1wFyA9D549rBboyQpjoQxanr7Dnw+0KkQP20pk04LXr5RDDitmVdb0y3MWL
	 pThjqfED6NdFQ==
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
Subject: Re: [PATCH v6 3/5] rust: workqueue: create workqueue subdirectory
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
 Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 driver-core@lists.linux.dev
In-Reply-To: <20261215-rust-workqueue-v6-3-9143688862d7@google.com>
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
 <20261215-rust-workqueue-v6-3-9143688862d7@google.com>
Date: Wed, 16 Dec 2026 14:12:39 +0100
Message-Id: <179742675993.1459736.15071568733769826685.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=361; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=1IJkRB4gg/x079YwpCHRQiuPnRs7xnjN1+cdSK3P8Lw=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrIo57J6WEt/13Wgx47KqdfZTKv2yh2dZ7vVRl2
 /TCsC01bc+JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayKOewAKCRD6UCkIqsW9
 0H0DD/9UzSWS+ehVOebMvmTXuozLjoAx0eFrzLfXtu0a4KbhtrOUto5JNPRDchAB+oVqImDuTUA
 jVih7s7KwvgE/xOQBbdaBdJuLM7xJnK0pAzqQXv2PDS0rpLoL+ld4OS1WH0++65AaqaE/QuHyV6
 FDsmd6CNsAHuyMeshhHrPPlbO41N7nSzZrkTTpNfH4lsoSLmG8n13w1moocIfPIXURXV7vbUU88
 TDpn8lpc01bm/1Jf8p/o2bsh/rJXJevQ60L9UIDVcFi4v7jAP2HjMtWAtZn1xu2MgZghv4aFt4U
 uVBjjv4t/z4KOVVnvSfC4Hpgv0VJbNUcR5mYq8GFP6QMpSnljLQ0CCHXlfBympFfTkCAI+V0OjV
 95IBggt8P5H+zvq4H9E2P2KHbPtCEcEXs9R3H7BQBxtynrJOL4LByGJs8o+alrn9evxlKlkAJ4/
 eL4WHVnF7RKicLsofvLXB/NVaItbag5LEti/1qtiUGBdTVdh3SNY/tlKDdQbO0POsvMh5DiHiHG
 rC86cguCLMBXJqFmKSEVbr1ej5G7uquTjboFqBwo65nDj24Ec8zVyr06Xgs8NV+0jCVLoIGhcpF
 LUwanZZ36CaEspUWcYw5dPfkkv+cDBprTVssKzxTeft38EtL6pK3M+W2nyU0jFFsmLDRWYZCEdK
 sJrgaka3oJn/Daw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

On Tue, 15 Dec 2026 11:57:25 +0000, Alice Ryhl <aliceryhl@google.com> wrote:
> The following patch will implement a workqueue builder in a separate
> file. To prepare for that, create a rust/kernel/workqueue subdirectory
> and move the existing file.

Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>

-- 
Andreas Hindborg <a.hindborg@kernel.org>

