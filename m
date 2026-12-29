Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564494;
	b=Z5piBDQNRipJfUydgS7xYPZsBV7EtnHEHfZ8jY9Ze7qZdB9ygiK0fUmagEXVuee77iIL
	 /BcckIX0PEFzmse4ImGZMosGs+I+zRb53M9HMGBrHQ9EoFOyOiqszVubyKBgFjhqeLYPO
	 pE/M3f+B+BFox/FAlMJ2FB4QOiJJJD/8LjJ0oTownmdssZK8QBKY4+p8t574kx2LjnZvm
	 wMmer/8/eKhloCpA6tNnX79FeOmMaijDXBYNOKPjmj/6RO8MwUTb1dHrpVJauK/L5JNf6
	 KMh/VuQ+eWSVKYIjAuEZwnYthZmvtDvEJVIPfT1dBKyaqnwr4CKueZpoAn0FCTVbMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564494;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=F2xpI4JFbUI5LgPFPGzuceStgsuDjBVLwfZGa22xMv8=;
	b=qa2cA0a89QyHI+A1bpFloYPst8eiJSI1KjCgjulcM6fX3GMQzKOzw6Qqdkt5JgmGSo0k
	 2+EDBc3RN+UVaNotASQcXhnXPMp2xHMJ5CXIJw8kW5KXRDoOR6lyRxKL3bZEAVJrGXaCF
	 Bl61Iz8k5QADgsz7q8pjzvMZgck53P/lTID63Agz2tU6piG01iP/uwauY964UfbOZbWY8
	 lCyPppv2v9jMSDFb2le5XCF2o86vMhic1du8UinhUic0h5HQG3zCvgZS+gW0ahmbLzy4T
	 kXC3S0f1SDu7lY9DRCBVUtegEHXo97hyhoitzUZpACjEUjWW4WJyI19yyRNAhCLSFsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9HIgNm7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8600606A31F;
	Tue, 29 Dec 2026 17:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9HIgNm7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017CC1F000D9;
	Tue, 29 Dec 2026 17:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564494;
	bh=F2xpI4JFbUI5LgPFPGzuceStgsuDjBVLwfZGa22xMv8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Q9HIgNm75Tnnm24BRlF7HkYaUZzMeUgPlYSyWAtmWclcA97Ef6mM/BNTOULPndakJ
	 jHFtB0vD/Ug47pTrDwKSsbx12JIt6Cok8QfhZ4dhJSNC/PEvEkZqi6ZwOunC43PptT
	 Fo0kDAXhDwWMihxsro5Pda3MbbJ+sSkUg/6cXUwIKmwrM3aK94CibmTvvAVjLisRiB
	 psiP8JVNgQkvwIhb6S68HhCI/yIrzUFHLj1Ft0LsF6BcD0TV+GIJexhnSNKRad1iCl
	 Q0hmkn4/It9eltiUN9rPIZuFJ2tAtZP8qtOeFO05n1j21uAnNJs1pXXfQQElh6yVTe
	 h1uRnXaz+ybrQ==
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
Subject: Re: [PATCH v6 1/5] rust: workqueue: support stack-allocated work
 items
From: Daniel Almeida <daniel.almeida@kernel.org>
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
In-Reply-To: <20261215-rust-workqueue-v6-1-9143688862d7@google.com>
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
 <20261215-rust-workqueue-v6-1-9143688862d7@google.com>
Date: Tue, 29 Dec 2026 14:14:33 -0300
Message-Id: <179856447326.556170.7179679595207730825.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 15 Dec 2026 11:57:23 +0000, Alice Ryhl <aliceryhl@google.com> wrote:
> Pass `object_is_on_stack(work)` to `__init_work()` in
> `rust_helper_init_work_with_key()` instead of taking an explicit
> `onstack` parameter, and call `destroy_work_on_stack()` when `Work` is
> dropped. This ensures `CONFIG_DEBUG_OBJECTS_WORK` properly tracks and
> cleans up stack-allocated work items without requiring separate
> constructors.
> 
> [...]

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

