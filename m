Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950583;
	b=JAFPVz4E8V6QLsSCl47pFX11AIq39Kiyh4nAJzXuqg1Hc/VsJTbf76P50GcwmIvBPIxK
	 Uk0h42M7oXY9iFFuNg8lXYJExCrylI8Mn5hBdFqc7d3PhvsqusfeLlJeuekT60PiOXYOK
	 3GYas+PpvHFCEcpTld/KpWqUOZDdO1zbwU/mtydI03KxjI78+CP+e9ykxIqybSydybB05
	 A0D9JIf3RhUUr7ur1Mo/a1KpbGZGBv9KYYGSmtBTTnr40AtGiTSBIBeFo9PC/mIGqTbrd
	 ICj4QqQFbw33gIN/KYpyDZL29q385Go7ydn0lO1kAJP8XtWeBAC2EtcNtVuMRmRoqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HxfGxSjOfUFji3MUjC8JAMD8KfIk6sd3zjETBwWpH3U=;
	b=HRDB//wHpRaUSDbESYAyIdgZqjPiNPFN5DL61cW5ya5B5kwuNPj/TFSiDrVt7OLxzDya
	 FeIH012B4X0WVe0CKr9mejXSiIo+QnNr140vPEh3f9gaMD+H+WB/B5eO7JCV26/p7VfPk
	 LjEuu5oZmkFQOOvTpCNIFTtBpiJ8vLktbG8xRjhf7AsToZ+XzvAi4hR8Q8JRshKOLzUju
	 eanSTJV9aeHxTncvSKG6cA5JrFE8RG913dzCvytKQuWEFOAZ7+LM9KFAYooShvHzkQpcZ
	 GuWgmu/Jh8r82ry09NraTviHOLQFIW+qQVyfr8eRo0z1C/4hn5KuyUiSrYY/li7HjwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvw43Tb5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ECF606A31A;
	Fri, 11 Dec 2026 00:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvw43Tb5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99B71F0093B;
	Fri, 11 Dec 2026 00:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950583;
	bh=HxfGxSjOfUFji3MUjC8JAMD8KfIk6sd3zjETBwWpH3U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dvw43Tb5mYDo2fdo4YrEgnSef0VXOFN9YUFhjdZAPlSwedV6fxx9VJRHu8vC0TOhO
	 faz0Dzgpk+2SBW+GnNLv6EZ3KzEhIUNjrwN/YABdUmi00ly+X6l7jjagDaxAgCkVFM
	 m4m5CIaOGsHtVC1qbAUa0C2cZP/VW/tZBt/Mlq7qyLL0bP+uNN0YrkTgkDepNUys9n
	 kY2upYEMOT4VXvwZaFThn05WNbQxbj+Q91LDaN+SLno6meNRTpqwmoTKckEZp+vqcD
	 oNDFrJ5eqmk/K/Tc7XV4Xl3ogU4R5w1DH+7u79CJyu6zq/HZQ4Ah1PjBfnLE0K/01A
	 qUlpKWBK9O80g==
From: Danilo Krummrich <dakr@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	llvm@lists.linux.dev
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound in offset()
Date: Fri, 11 Dec 2026 01:56:16 +0100
Message-ID: <20261211005616.2850932-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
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

On Thu, 10 Dec 2026 14:30:36 +0000, Alice Ryhl wrote:
> [PATCH] rust: io: register: assert RegisterArrayLoc index bound in offset()

Applied, thanks!

  Branch: driver-core-next
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] rust: io: register: assert RegisterArrayLoc index bound in offset()
      commit: 5d06c4fafb59

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
