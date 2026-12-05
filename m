Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430843;
	b=uvK4uquT/D/LDlrNIjraHCJv/vlK+a7Sb0C8Mo/BMfnvfFnrba7/ItUme5rAoBkQngwZ
	 NLYW9YxLnHic7wYslQ/77QVugkygFSseoUrYVRxczzyLHMPJu/ip42DQ07c9m8O5fRnce
	 HNnpuEHKK9/As3KdGec9RF12dPli0YnUh9EkjbZRgxVoSf2KmgSjzOfHj1QVndCY+m6IQ
	 i6Thll2mwvuTZBjZq9UbGeusIpoSBM/BNNmlpLl6xvG6UxLB9rck9E70V7cLNKyywT4Mv
	 CwUg3kh/H+iHCQjZAUick09byV/96GBsnYp/baFeZFYalZxMlnemf1nOpNWfeoAPWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q3jqYrktTcXw/j/V7ELZwv/+klstuJd35pMq6ltjdFg=;
	b=wUBdaCAVSgQwR0OSGVuPDb+2EgCdsHEMjtzfDRlD5QGWQdjBA1Hnv/4LoTSxE2saAxIj
	 UDZZ8ttpTtUrYnh49abSjYHaBJL5g8qR7jGq1gjavIklYPNPxSQqZ6uRbT3CoOXFLRWiR
	 8xcUg1KdbbXMPojaJFZZF/SuDJuriQhcuXf64356agtoQYprdE+FDG65IbyhH3VUEOH2b
	 vrwHls5Lq14Z+nYCjlzk9CmGqdR6T0e1EzSZcifVnJt0u63hW8Q5s+jriKHqxT2sBySJJ
	 pqk7493iRDaYNv0oxIJPTns7WuzKp6EX2WcM1tmQ+1nrrWhO2D5seFheC4poFveQZBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOugt+oO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30CF606A322;
	Sat,  5 Dec 2026 00:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOugt+oO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD611F0092B;
	Sat,  5 Dec 2026 00:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796430843;
	bh=q3jqYrktTcXw/j/V7ELZwv/+klstuJd35pMq6ltjdFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OOugt+oODT/06V8F09LEcwAdSppOyKPCtduC2JPT+htBs3WMUxeZs1uS1TDHBIKI8
	 M2qA+Yq99DmMnrjXoWf/5fG1JOiD2WakB2M1olqzfEPHedaVbOqtgBjRy/RA7f8mHI
	 7RuiTNWxTHMFFvN1xR7FeHfDL1vMO5pUsFCJqmDLnWtIIIH2Uv9JgeANO2xHWeRE0o
	 XylB1jJul4DANhtpY92b88ani5PjctfUI5ci/AepfLUKpGXIpwGzeVTN8qvdTqNc2u
	 S9deOERpt88AGHGvLC6RFpjSMM9ffDGImV0RWuDQ+gu8xdVrgb5+hxZt+Fq19lFXDU
	 f6LgNTWm1Nvag==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: aliceryhl@google.com,
	daniel.almeida@collabora.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	lossin@kernel.org,
	gary@garyguo.net,
	ojeda@kernel.org,
	boqun@kernel.org,
	bjorn3_gh@protonmail.com,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] drm/tyr: use pin-init self-referential support
Date: Sat,  5 Dec 2026 01:33:57 +0100
Message-ID: <20261205003357.3793892-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130231950.955224-1-dakr@kernel.org>
References: <20261130231950.955224-1-dakr@kernel.org>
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

On Tue,  1 Dec 2026 00:19:34 +0100, Danilo Krummrich wrote:
> [PATCH v2 0/3] drm/tyr: use pin-init self-referential support

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/3] drm/tyr: clarify resource lifetime names
      commit: 51932b07e8b7
[2/3] drm/tyr: use pin-init self-referential support
      commit: 7285598a80e5
[3/3] drm/tyr: use ScopeGuard for firmware loading cleanup
      commit: 8229b49c97bb

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
