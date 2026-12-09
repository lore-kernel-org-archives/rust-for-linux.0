Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810358;
	b=A5hpBizeYE7GQVyHBDFw5Q7dgJxD3QAMtCAPT/q1EMUdDB4uhrZYpeou+AzfIJ2vlM1T
	 SGm/tTmhUXuP4Np2GCf3be50L8SNcRgPCgSCGb/5yHUT3plX4ZA5s55ZrZrMxv+E6Xtc5
	 HDsRWHjY9OjRcT/xhYKVm4Qi+ZCltLt8v61lEigXVOkXnlxPYlEBvK9VBfoknybAuH+Fr
	 JAfvhtvVfK4oG07Ov/OSOX+eoNzpvY1Hgvgf4514tSM9E+isQyPexkIWJRCMm+rc5uzF8
	 mF+MjrUlMXti1zl4+HiYc+RDTx5u/Qyyvk5n9DPMGYuCgqEe4CYhWCkMtoS3kKMcQDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810358;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=+DyCdMGmbkVtX8Iq5wiC8WOLrbTBKm6SvhRL6V8hZfI=;
	b=My3RUWrASgFt5Rrpzo1k+UcENPB4Iz+EBTJbZHiwUcyAnbXtKZeHmTxHN/i/bAuPpvzJ
	 Cp5Z4mskYSxiUGq5cKzXqG+o8x7gD0mkjnWC7sYeNItaG/BflmnJHwb0AiRmgFLzmXIVZ
	 mILFEhc430Cx8qI6kHiR3MgavH8d9aDXO1nRSV00G9tJlVuzn5Tp1D0zHn55ILYnVF+eU
	 au3DoeCco7Hd/ut/ygO/oriy4AWB+OlI87K3WrQFjSE6FOaheFKSRlSGMG3vuqp4/+vt0
	 0Pfkkv4WuaVer2hWGmnUjK7VUO+wchZQeHtb6Cs8za5YA86kfu5PT1gAhoWtLrW4LgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VgxQl3gw;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00780606A68B
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 09:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00780606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VgxQl3gw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+D
	yCdMGmbkVtX8Iq5wiC8WOLrbTBKm6SvhRL6V8hZfI=; b=VgxQl3gw50o0e4fddX
	94SfdaltblGR08XiDQqYEvA7ffjVS0uktry7M1Z0J6oZE8W5qbJMqc1Jj0/Zht+V
	NMNdPjL0QW5ygJEJDebzh2+L6g+9yYxXnrYsC7mbh+nBNcDtMvrApjReuqtkCaI4
	xkaGCRN4hS/P0kPTyliedSEIc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3l39UJhlrfvnINg--.5519S2;
	Wed, 09 Dec 2026 17:58:45 +0800 (CST)
From: liujinlong176@163.com
To: aliceryhl@google.com
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org,
	liujinlong <liujinlong176@163.com>
Subject: Re: [PATCH v3 1/2] rust: mm: add VmaRef range query helpers
Date: Wed,  9 Dec 2026 17:58:44 +0800
Message-Id: <20261209095844.881316-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209070216.395567-1-aliceryhl@google.com>
References: <20261209070216.395567-1-aliceryhl@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3l39UJhlrfvnINg--.5519S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTREv3jUUUUU
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xW-0msZJlW8SQAA3r

From: liujinlong <liujinlong176@163.com>

Understood, thank you for the detailed feedback. I'll drop this series.

