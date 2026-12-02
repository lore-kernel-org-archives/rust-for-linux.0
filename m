Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242700;
	b=5JVUcCyF21JnNTgP2RvNZiCCDQVNDmfFqc/NB/Ac10T2Ab8NNMGa/EDe+1EgARXQEqEq
	 OZRioe2DYdI/N8YZiuT4Jr+5aEEovPHQ+e0Lh7LEE1Ya3omp445bUuai7s4RHowrkGfMy
	 ADYrASX7SktVYOgk1JmX3hoyPOqqYt6obgXNHpphP32eZ3Fb7L8KWmW8IA2JlPmDOSjWA
	 ytbtSv6NQMVylfCUo9HwcUg0r4WJm+Clk8BTJE1XROWrYjhEGR3iO6+3KgTRCbozAbPGj
	 giHSbzgn4AmfD3RkoBtqKj4j93qO94iAhXQUPthrz3q33KlEB37KtxYX5MzZZBD2Lew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gHc3TSYz4EdngvdkPhYbKQIuliwftP+KL6GIxZxXIs4=;
	b=t3yutd3c2BJw5zCk6RRckImWPidv896P/sVjSmPEPlp6CODpvMOE3gGHdV73286IaBZn
	 8yahPHv8RyrsLM81DZuzVPS1yAYSeh44Q9DlQ8keTW0A7rnDKPw2dw7GAOygC9soAoEjw
	 22k4Eyd92wCKGsXbP5zsUE6xVpCUw9pmFW/AppS43fYJ9ROwNMP0x/cuLE+6Q6xY0cvn+
	 VZEs+1eJl5H+rbwHKEdQbIWxKGRUQHzecRQmqC1d3IdgSCIK0KSE3cLhWihMc4O5/h1GU
	 JbcNthPXO2IXQf7oino/3fzfFBVUhj5irPuzSHhQhGp9Ra8gztaayEMW5WSBOhZvLKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiJKPica;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B973606A322;
	Wed,  2 Dec 2026 20:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiJKPica
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259F51F00893;
	Wed,  2 Dec 2026 20:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242700;
	bh=gHc3TSYz4EdngvdkPhYbKQIuliwftP+KL6GIxZxXIs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KiJKPicaqdxegFiEk0lRu7JZ1HJlWNwNjnpr93F4Rd3sLg0Qofaa6LR27XSfyaRkg
	 eSp9JbTsBcJ23h6IUv6+9tZGFg7s9YFD5sHqiukMW5CEbYXVUdMflXD8rnXZuQxDl2
	 /Z5aEnWcj3olP4nTObz0jNsFZxx3U0mnq5zY9ws+PhWmYmcvLwXywzBZxa0UgnQFgX
	 3RVtHDunAMW3/1hCtkyXEbWk+f3/v4wcmufI9/lm6K9bg+FatLVlSuyq8hr8I4xhCk
	 jdM0i7YJpR3txsMxdM/HlLOWBDgxzv9r53nYLu6pgTIrBkNPaYuRDYqbhKsmNRpkFA
	 FvkHe/kjnKbew==
From: Danilo Krummrich <dakr@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v5] rust: alloc: add a ring buffer implementation
Date: Wed,  2 Dec 2026 21:18:13 +0100
Message-ID: <20261202201813.2167868-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-ringbuffer-v5-1-ef9e43d8c76e@kernel.org>
References: <20261202-ringbuffer-v5-1-ef9e43d8c76e@kernel.org>
X-Patch-Reply: applied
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

On Wed, 02 Dec 2026 19:59:40 +0100, Andreas Hindborg wrote:
> [PATCH v5] rust: alloc: add a ring buffer implementation

Applied, thanks!

  Branch: alloc-next
  Tree:   git@github.com:Rust-for-Linux/linux.git

[1/1] rust: alloc: add a ring buffer implementation
      commit: 0af3f653e155

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
