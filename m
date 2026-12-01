Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144228;
	b=FBSmCEwIGtZ24d8KCmGnUnyOv0+bR65iY61/Jl/ai7q5UMkB+qrEa20wAbVibTeLf8ZE
	 CYFxFhsLXooyKwDnceB8x4J8OcS5BGlAIS+TynDkCf/Emg4uPHkZ0Cb0Q9UYRRz7K+Le6
	 dDVPiCQ5KxWKLU8CNrHGFnHeSyJfpXPBNotXEHPXoQCmf14T5v5yNyiQXydRajsQV48xP
	 U0eRtZFldvpRl4OIljTAvCrvv9nQKlrAkc6D2e8YiFAPZjPNv0gMd7srMhCxLu5MoD35Y
	 ivP8ul5P0JLdHnvUVBskX5hZlPAVv7ZXb6uP9omqg7fdS4IJfGvt8SbZQhsX06TcjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LN1na3CoxH5pRcRoXb9nfOyh6Ikqiofr4qeFqtyLuTA=;
	b=EZcjOcaCsP7Meqr3HbNrI9qg5OxoOp+8+poafKvFJLxtmYPUiq7wfCGYdoNoSOzuOKl0
	 s0YOheaMiTYqh7Zs8Lrr+I7mVn3RViLBHkRwGSgB4OlIYbteVo0ng+EQdmlbf6GtnNhim
	 qeK8BB+mmoICj4nqbYnKdPbW0yEkT+lhEH1q56LS4LLusGvyf8ugllKB7UB4Do8d6uE18
	 ztgc8GUskG53+x9hEhg8lWIVHr3ej3+ZSOwbFwBXHmXy9bbkh80y2ESHgxExxkNZ4/nPS
	 c1MCz9GUAf1ivhCijFPZlYh6E1eIpMHcASQhQB5BBll2R/S1S6ZtR9h4HGjLi/HYE5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8oYbpsa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCF2606A31A;
	Tue,  1 Dec 2026 16:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8oYbpsa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280AE1F000C1;
	Tue,  1 Dec 2026 16:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144228;
	bh=LN1na3CoxH5pRcRoXb9nfOyh6Ikqiofr4qeFqtyLuTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J8oYbpsaUNCHZFZh3CSPI0czJUBqfm0IfVsfFA0mNcgf0G82eTAsoAZFHAwvZf3KO
	 oMX3WJOowmHf4ER19wYS0kcdpXxehSJEbQFxoMz0f+jNboF6QGk9xszsL0zE9p4nGW
	 lt5yBVkwFjyeOzOd74EENbSx4zHiGCR8lOqtMNUEKj9W+ZUjtedqi2JCELT8IPba13
	 E7tsf/vnkPmqEDM6cyYVsdZhFvuvO0GDU4BbIkGBPGM2qlLXyglfNINrA1wOaqVyhD
	 dNAw6klpXTI5n90wU2kr7CEh+ju9P0Z4hRGrQ7PKJeaWZEqY3agb0ofgyJqjUHlZuZ
	 71mUvdXj9wEwA==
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
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH v4] rust: alloc: add per-task memalloc scope abstractions
Date: Tue,  1 Dec 2026 17:56:59 +0100
Message-ID: <20261201165659.1277400-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-gfp-noio-v4-1-0f67ab9895ab@kernel.org>
References: <20261125-gfp-noio-v4-1-0f67ab9895ab@kernel.org>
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

On Wed, 25 Nov 2026 20:10:08 +0100, Andreas Hindborg wrote:
> [PATCH v4] rust: alloc: add per-task memalloc scope abstractions

Applied, thanks!

  Branch: alloc-next
  Tree:   git@github.com:Rust-for-Linux/linux.git

[1/1] rust: alloc: add per-task memalloc scope abstractions
      commit: 3656958cc138

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
