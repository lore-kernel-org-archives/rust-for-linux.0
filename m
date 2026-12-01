Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144493;
	b=ioLBaJqLFUPVJq1tBlHrRwLLngcfYvTta8EHspVPCMrKvCPF3XlxzVb5YA659AxGPDt7
	 2hLf1XFoJOGii6S6+eKgnF5UbMQEXXuVE/V/J7OTlOz4Y3Pe3OdR+nJ7aS9YFliGsGaqj
	 yG3+/1h8WSIVPEJl90B1A5gyWAo2uct4kXa67KT9Y1QAIjIIYhszbO6e5UuW0LNrY1A9k
	 aPb0UZBmqQ1ZxfVnRpvheEqNm7TRGz1CE58qvrfoY/fBsh4QXIcYRvbaxq5vU/+fPHL4C
	 NgZBr0ZbdRZabwfHx2jibA2DZluZMu8/29787rAENSDSCqQxeuydncI4fKk99TUa6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U4diKzkI9MNMNngCh9ALR8QP7IagfTijCTI/Natpfyg=;
	b=3h7gDeqa89nRt55igXAWoNMVOxafdZPmWQyQ21jsu3C4EUKWNDO+eAs9zhHBsyCjcZqT
	 n2/Zp9KZBF/mn1vEagprQyph94z0fWz41ms3zEKxDpF1kvqENDlHBgFl/Bm/eJY6FC4mj
	 DANEJyACf7iG1q2zEjZIEjpARLOXbfUGWIe14qqYJy/45CyvJuepC5pdOoWLHULUZ2HoO
	 xeoUT8uG+xBe+v2RjL95IPEXMzqCQtqK+Jc1+KyfTXplaoQj0ijmJ8uf9z/MVaIyWWCpd
	 gSeDL4/G+mefgrHJJR5+yGKTx+np86o4WZNU8/PUmAnP0Bb3DcXJv/4CZWXzk6/omSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUpszDb8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C123606A31A;
	Tue,  1 Dec 2026 17:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUpszDb8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4413A1F00926;
	Tue,  1 Dec 2026 17:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144492;
	bh=U4diKzkI9MNMNngCh9ALR8QP7IagfTijCTI/Natpfyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oUpszDb8jlhM+GMoHk1Xyge50rPzn8+Aa3g8oErWpOXpzb7KXMS0oI3rUd/o3U19p
	 Z8c+SAs0HlMRPXXIsSfdb/J07guk6XkGa4k4BZL8kUIH3NVTNjdRisKKxFEHae/9EP
	 aq3JVG3cHLsi4pOpth4Ww1K6gG7U/ffvs0BMf8sd2VjxXvDZwEGh/VsU5If0jX7flw
	 +TYQuqnr4MvkMbrKWt6/p/kbKWCzE9PlzE00BQDZ1SkhzXtuuQPGtTMMJLXUo37sCY
	 FhEbBSXtA3cukIxA3/9mMoctUnnGOgAtFqoh5gWEsqbRUeOMaoR1WAH0FDkVFfUQGl
	 PsFonCXHHpHRg==
From: Danilo Krummrich <dakr@kernel.org>
To: Peder Bergan <peder.bergan@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rust: alloc: check the length precondition in Vec::from_raw_parts
Date: Tue,  1 Dec 2026 18:01:26 +0100
Message-ID: <20261201170126.1291507-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116-vec-raw-parts-precondition-v1-1-8f633f66b4c1@gmail.com>
References: <20261116-vec-raw-parts-precondition-v1-1-8f633f66b4c1@gmail.com>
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

On Mon, 16 Nov 2026 13:53:32 +0100, Peder Bergan wrote:
> [PATCH] rust: alloc: check the length precondition in Vec::from_raw_parts

Applied, thanks!

  Branch: alloc-next
  Tree:   git@github.com:Rust-for-Linux/linux.git

[1/1] rust: alloc: check the length precondition in Vec::from_raw_parts
      commit: dff36b77ad00

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
