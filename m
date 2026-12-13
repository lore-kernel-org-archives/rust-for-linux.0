Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168022;
	b=0YFORUOZLI95TxKe0UaL7uksd9pE3GzHucGH8BjT5s1bfPfgscMhF721inh2bHFe07zX
	 S2P/o3DTGpuNrpkWfFEqrcuQb35VWBChoW4KFdJJQ2V7f0FvMdkDneyJxLxndxkFSoQJF
	 KZ+Ck4p5dK7IfO9F9/ikYOQDFTNGiUSxvYKZ7RMN3j3J1uOKj5A5mapSgccyRxa7uCX/G
	 Z29rwlYnERuJDqNk4QWN2CsVan4c9/rgBXebABMciqadQ7d14O+UodistkZSEIJmG8f94
	 nHf8/FURfTuHhUEg1QhXecC0mkvhqgPnQf6trQbvSI24dv7jTFhjn2AUI7S0zTwasqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U3yjnk59WXGj2p07VzV09Tq9aL12Rw4QCG34TjiTcY4=;
	b=fsxhnRYkG0yAPP9ZeYZXJp3S2uMERdUZFHEdfZMM9EvSby7aQFFgWi2rtAV+LWnyGTYf
	 nVDQw9nhzdJi1x3g6OolKa1HyrxVLg88VHFKWi5HC4yHnWSYCFg7SwyoW29SIr2vN1JHS
	 UQ/YMsgtAawmYwvXepe+YwUtho3lxP/dpDVJXOu+gh5VHY3DQ9jx5JgWbmH9xBrQsR6fs
	 0oa4SmnY9gqLD1ZhAWcSCCWd/uUD83L2hUMIlFFsem5/Rw2BPTKpM+RkUvKpCQwxD/eqd
	 VV9g+gXCEZiQOFIhbJgKCI7s8eQO0tZi8+IYTcqWFzOZFFCjVfoO+YRrW9Gpamyh2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmzmrZ3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C935A606A31D;
	Sun, 13 Dec 2026 13:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmzmrZ3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30FC21F01562;
	Sun, 13 Dec 2026 13:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168022;
	bh=U3yjnk59WXGj2p07VzV09Tq9aL12Rw4QCG34TjiTcY4=;
	h=From:To:Cc:Subject:Date;
	b=TmzmrZ3Ix5VqbHHPyPRWYliYuDcPDwzoIKzgXzDsXgrdxB0xRpbJ2yJ/mP2Dtd738
	 BG5azK7076x5hxscKvy4sJGkpd6G3XzvPQijINJ903fLS4HhIfk0BGRTcawLaXTVnx
	 ySEjvnFJu1lV7dun7rtrPikOkGBqc+tVjhZanisoVSkMWEp3d9qiXQfdFxcgh22opa
	 6+Z8j7hVz1Zn6GLl+5VnXsdslhahDuFJJHTsN18loZNfGREmRWnlmK9cuva41GqcLG
	 bV++d2HNSQJbFdamTFNUyjg+2r4gAeyFRvc5miGDDkZSjJiqiGlxRqAnHOMyu30Mq4
	 9amLKJqSnh1Kg==
From: Miguel Ojeda <ojeda@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Rust fixes for 7.4 (5th)
Date: Sun, 13 Dec 2026 14:20:11 +0100
Message-ID: <20261213132011.11721-1-ojeda@kernel.org>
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

Hi Linus,

Please pull these fixes for Rust.

They have been in linux-next for four rounds or more.

No conflicts expected.

Thanks!

Cheers,
Miguel

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ojeda/linux.git tags/rust-fixes-7.4-5

for you to fetch changes up to b37698770845296feb5be65ddf26fa002d4df0cf:

  rust: Update my email in MAINTAINERS (2026-12-08 11:47:12 +0100)

----------------------------------------------------------------
Rust fixes for v7.4 (5th)

Toolchain and infrastructure:

 - Fix wrong field offsets in 'struct task_struct' with 'bindgen' 0.73.2
   and 'CONFIG_SCHEDSTATS=n' by making 'struct sched_statistics' opaque.

 - x86: fix build error in recursive Kbuild invocations (e.g. 'make
   pacman-pkg') for RETPOLINE builds with Rust < 1.91.0 and the
   experimental 'CONFIG_RUST_INLINE_HELPERS'. This also avoids
   unnecessary rebuilds.

'MAINTAINERS':

 - Update Lyude's email address.

----------------------------------------------------------------
Lyude Paul (1):
      rust: Update my email in MAINTAINERS

Peder Bergan (1):
      rust: bindgen: Preserve sched_statistics alignment

Thomas Weißschuh (1):
      x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild

 MAINTAINERS             | 4 ++--
 arch/x86/Makefile       | 2 +-
 rust/bindgen_parameters | 6 ++++++
 3 files changed, 9 insertions(+), 3 deletions(-)
