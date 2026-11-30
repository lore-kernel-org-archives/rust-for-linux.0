Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056288;
	b=vlJOewt2IFgXqU6DpcUFj2jKz928mT604+NtZLKM6la+cQ5B4nxyztBV4WzEz86Ztor4
	 mvrT3MMY9dpFwzslefZ9Ltli9rM5x0XMhsXieR9VpzJA2GSP0ydArMzmjdUv+mrlL2oir
	 NtPKbX9d2+NH9//3mdgjM6widk6hslqfMAiZs84qKsdzat9v5PChl246aQ6nwvJOqam4I
	 5uS49u7XiyPJPrdzhutk63fFQrlTZ61cTjQDPy1giID8w6k9iWqA+EKxr87qNWouHCZQO
	 a/OOIFLqvZ5hKfH9JX3yhbaKQiB1d9+qIdRNLZZiMfXR33/XhqpMZY8kPiIkVoAW6JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aGP82qnTeIyCkes4by16/SHhblSuny5E/SnhzohyBIU=;
	b=P8dhh3fHrh3R2hUyBN292hzf19a62WOO8IBhW768mwbgI0QeI3BajKX/3Ky08aeWgnNz
	 eqirBO7T5S7o/V5hQ2k/IlIXwAbbY0oYTzFTZYOLySTah1ZXjeY96aJHEcxy3gX71RKPb
	 UuZHTuT4QHY3ZzLUc2jw+vleoDYX8redCsTlhom1iEg5yK2Fb7zbwF/GlYncUu6xYFxC1
	 llEQIHVmtxUEjyRL2Vl2bN8UU1HZkpmtzmCynfoSA8yDt+RXo2Zr24iHueqAMcoN2lOuy
	 iH53c4T8ksdn5qxzfh2l7LvY9Bh1/Cf4k+7+yk7KGhXsn5mBnRRIMwRGn9B6LzXQGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAuupd94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593F2606A325;
	Mon, 30 Nov 2026 16:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAuupd94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6589D1F00896;
	Mon, 30 Nov 2026 16:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056287;
	bh=aGP82qnTeIyCkes4by16/SHhblSuny5E/SnhzohyBIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bAuupd94B0zhMvqlwI3goDIlYJWsr8jneonC/bIunAi8o/BIdRoTEpzVHKpP8/rkB
	 Oxkx9RGWJbvQMO/4vJooLwwlifLJHLhKYvbHqOPbT2gvit5lnasFGakUG0xA3zFrh4
	 83UiZYSHkByztdQNwSYUkmev7q5Wr2PN9zYs2HxcFjgFh+3s2ILmisrn+iKHQTW4mK
	 YcP99g6AY/xpGspLIug3GnM8cKjLlc7k8NB7TTMUDF9GqWF3cQCzraHwEpzwoY+52b
	 qnp1ygxf7kdXk60d/eLIMu+q1BIc0Iwx20EUXIpAZ/14nqJ8bDTXoPPY/Tb0HP1hiE
	 YdXUtHgrY/R2w==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: acourbot@nvidia.com,
	aliceryhl@google.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	lossin@kernel.org,
	gary@garyguo.net,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpu: nova-core: minor NovaCoreApi cleanup
Date: Mon, 30 Nov 2026 17:31:22 +0100
Message-ID: <20261130163122.603740-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111161935.750047-1-dakr@kernel.org>
References: <20261111161935.750047-1-dakr@kernel.org>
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

On Wed, 11 Nov 2026 17:19:02 +0100, Danilo Krummrich wrote:
> [PATCH v2 1/2] gpu: nova-core: minor NovaCoreApi cleanup

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/2] gpu: nova-core: minor NovaCoreApi cleanup
      commit: 304a8a570af6
[2/2] gpu: nova-core: use pin-init self-referential support
      commit: e55a991e09e3

      [ Expand the commit message to explain lifetime variance constraints.
        - Danilo ]

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
