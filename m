Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951106;
	b=kdX3sKnV+PYTutGIY2xqspltmdaCKVnUlI3zhlvto+RI66ZRtZFsVOQ/rI31iBUMj6xR
	 puVRXAqGKTaO/Nu8bWbnO/cOO8+i2Bu8ojvzwpesYkd9AD2sF/gE9qFXlUAVvulhchaQY
	 UDhQYZQSoJh1sNtQvRYDkEXNWJa8ir8OhHhyrZavztqDI58znVwQjyK+LgrJlbm9miIZI
	 ox0UyjaHhC+5krMeMc54mALHF4WOvGyHfNmhNNGxuIwHkK/VNLzYYjjhmYmSEuAhgzx7k
	 QoBiboRWlX0UNEMNru+LF0Uw8p+YgqRfxvmd9tjBCbvlIetdH9fQD56Sms6hLDEIoeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XPH58qhv8EV/enCauZGXKxmsxf99DYmH/2c+1e8MUdY=;
	b=kxFnT+Ld8SGj/sm52r4Z24ugA5AjtrLXttcQFFiVScW1xiQrzaDapAASqWfSt6gcXLfD
	 Fc1Wj20PlNN1Yq+OIRu0aTwZ5lk+gXLB4JmAxA1eNT9R4XwjiA/VwcG3JuyNiHguzYOWh
	 Tet0xnKzB8OdZdxFqo6Z8ttZ45k7QjAxavJzMR5P8avBsR3aJKEvB3QJKD0v/HCj6/5wr
	 kdG0i33wzB1QE/WAcGIUdC6Kq3vR8O4dAx1t8XJ9MlkB1ljeSvxuL/QY2uyV0dQKCZwln
	 nmlct7WC3TPVdb7A1/qT8EUL8KrnNx1TZL8tsLsydajCezHg6URahOzL7lxwNvESa6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8mJoS5T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950CD606A31A;
	Fri, 11 Dec 2026 01:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8mJoS5T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83ECC1F0092B;
	Fri, 11 Dec 2026 01:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951106;
	bh=XPH58qhv8EV/enCauZGXKxmsxf99DYmH/2c+1e8MUdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j8mJoS5Tpno0vCMJN7Sd3AuNQ3gCWwrDs3wweoamd+I0SlGnsUXlz/jjngJik/zNR
	 7dIh4A0Hb4H3l6kTS2SEnb8RFNUv6GJyLiOdfh7afHw8dhRI4cmXsP0VeVM6KhzRsU
	 5BglIJpLL59KPfMqZ7ZyM1UEj3PjBvtfiQke8KM12yTO8w7vaEEGwl6FtPosEZsNOu
	 LvDp1keRO4cJw63isud1kYlS3wCD/EQJF14Iah1P/nj4E64jmlcag/XMkEY4446GEM
	 Aas82TKWAT717zS0YAgWI+QTrXKwM3N0HaGi/ptNRkMflvLCf2zvBc3EOAcl8bwrlc
	 D9X0jFp9F1nvA==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: aliceryhl@google.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	daniel.almeida@collabora.com,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	alvin.sun@linux.dev,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: drm: expose pinned registration data
Date: Fri, 11 Dec 2026 02:05:00 +0100
Message-ID: <20261211010500.2885136-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
References: <20261209161032.1613851-1-dakr@kernel.org>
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

On Wed,  9 Dec 2026 17:10:17 +0100, Danilo Krummrich wrote:
> [PATCH] rust: drm: expose pinned registration data

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/1] rust: drm: expose pinned registration data
      commit: 85ff7fba9a15

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
